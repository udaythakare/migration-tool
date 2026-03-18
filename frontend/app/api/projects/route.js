import { NextResponse } from 'next/server';
import { supabase } from '@/lib/supabase';
import {
    createProject as createLocalProject,
    deleteMappingsByProject as deleteLocalMappingsByProject,
    deleteProject as deleteLocalProject,
    listProjects
} from '@/lib/localStore';

export const runtime = 'nodejs';

export async function GET() {
    try {
        const localData = await listProjects();

        if (supabase) {
            const { data, error } = await supabase.from('projects').select('*').order('created_at', { ascending: false });
            if (!error) {
                const merged = [...(Array.isArray(data) ? data : [])];
                for (const project of localData) {
                    const exists = merged.some((item) =>
                        String(item?.id) === String(project?.id) ||
                        (
                            String(item?.name || '').trim() === String(project?.name || '').trim() &&
                            String(item?.target_db || '').trim() === String(project?.target_db || '').trim()
                        )
                    );
                    if (!exists) {
                        merged.push(project);
                    }
                }

                merged.sort((a, b) => {
                    const aTime = Date.parse(a?.created_at || '') || 0;
                    const bTime = Date.parse(b?.created_at || '') || 0;
                    return bTime - aTime;
                });

                return NextResponse.json(merged);
            }
            console.warn('[projects][GET] Falling back to local store:', error.message);
        }

        return NextResponse.json(localData);
    } catch (error) {
        return NextResponse.json({ error: error.message || 'Failed to load projects' }, { status: 500 });
    }
}

export async function POST(request) {
    const body = await request.json();
    const name = String(body?.name || '').trim();
    const target_db = String(body?.target_db || '').trim();

    if (!name || !target_db) {
        return NextResponse.json({ error: 'Both name and target_db are required' }, { status: 400 });
    }

    if (supabase) {
        const { data, error } = await supabase.from('projects').insert([{ name, target_db }]).select().single();
        if (!error && data) {
            return NextResponse.json(data);
        }
        console.warn('[projects][POST] Falling back to local store:', error?.message || 'Unknown Supabase error');
    }

    try {
        const record = await createLocalProject({ name, target_db });
        return NextResponse.json(record);
    } catch (error) {
        return NextResponse.json({ error: error.message || 'Failed to create project' }, { status: 500 });
    }
}

export async function DELETE(request) {
    const { searchParams } = new URL(request.url);
    const projectId = String(searchParams.get('id') || '').trim();

    if (!projectId) {
        return NextResponse.json({ error: 'id is required' }, { status: 400 });
    }

    if (supabase) {
        const { error: mappingError, count: deletedMappings } = await supabase
            .from('mappings')
            .delete({ count: 'exact' })
            .eq('project_id', projectId);

        if (mappingError) {
            return NextResponse.json(
                { error: mappingError.message || 'Failed to delete related mappings from Supabase' },
                { status: 500 }
            );
        }

        const { data, error } = await supabase
            .from('projects')
            .delete()
            .eq('id', projectId)
            .select()
            .single();

        if (!error && data) {
            await deleteLocalMappingsByProject(projectId).catch(() => null);
            await deleteLocalProject(projectId).catch(() => null);
            return NextResponse.json({
                id: projectId,
                deleted_mappings: deletedMappings || 0,
                deleted_project: data
            });
        }

        if (error && error.code !== 'PGRST116') {
            return NextResponse.json(
                { error: error.message || 'Failed to delete project from Supabase' },
                { status: 500 }
            );
        }
    }

    try {
        const deletedMappings = await deleteLocalMappingsByProject(projectId);
        const deletedProject = await deleteLocalProject(projectId);

        if (!deletedProject) {
            return NextResponse.json({ error: 'Project not found' }, { status: 404 });
        }

        return NextResponse.json({
            id: projectId,
            deleted_mappings: deletedMappings,
            deleted_project: deletedProject
        });
    } catch (error) {
        return NextResponse.json({ error: error.message || 'Failed to delete project' }, { status: 500 });
    }
}
