import { NextResponse } from 'next/server';
import { supabase } from '@/lib/supabase';
import {
    createMapping as createLocalMapping,
    listMappings as listLocalMappings,
    updateMapping as updateLocalMapping
} from '@/lib/localStore';

export const runtime = 'nodejs';

export async function GET(request) {
    const { searchParams } = new URL(request.url);
    const projectId = searchParams.get('projectId');

    if (!projectId) return NextResponse.json({ error: 'projectId required' }, { status: 400 });

    try {
        const localData = await listLocalMappings(projectId);

        if (supabase) {
            const { data, error } = await supabase
                .from('mappings')
                .select('*')
                .eq('project_id', projectId)
                .order('created_at', { ascending: false });

            if (!error) {
                const merged = [...(Array.isArray(data) ? data : [])];
                for (const mapping of localData) {
                    const exists = merged.some((item) => String(item?.id) === String(mapping?.id));
                    if (!exists) {
                        merged.push(mapping);
                    }
                }

                merged.sort((a, b) => {
                    const aTime = Date.parse(a?.created_at || '') || 0;
                    const bTime = Date.parse(b?.created_at || '') || 0;
                    return bTime - aTime;
                });

                return NextResponse.json(merged);
            }
            console.warn('[mappings][GET] Falling back to local store:', error.message);
        }

        return NextResponse.json(localData);
    } catch (error) {
        return NextResponse.json({ error: error.message || 'Failed to load mappings' }, { status: 500 });
    }
}

export async function POST(request) {
    const body = await request.json();
    const {
        project_id,
        version,
        mapping_data,
        source_info,
        source_schema,
        target_structure
    } = body;

    if (!project_id) {
        return NextResponse.json({ error: 'project_id required' }, { status: 400 });
    }

    const payload = {
        project_id,
        version,
        mapping_data,
        source_info,
        source_schema,
        target_structure
    };

    if (supabase) {
        const { data, error } = await supabase
            .from('mappings')
            .insert([payload])
            .select()
            .single();

        if (!error && data) {
            return NextResponse.json(data);
        }
        console.warn('[mappings][POST] Falling back to local store:', error?.message || 'Unknown Supabase error');
    }

    try {
        const record = await createLocalMapping(payload);
        return NextResponse.json(record);
    } catch (error) {
        return NextResponse.json({ error: error.message || 'Failed to create mapping' }, { status: 500 });
    }
}

export async function PATCH(request) {
    const body = await request.json();
    const { id, ...updates } = body || {};

    if (!id) return NextResponse.json({ error: 'id required' }, { status: 400 });

    const allowed = [
        'version',
        'mapping_data',
        'source_info',
        'source_schema',
        'target_structure'
    ];

    const payload = {};
    for (const key of allowed) {
        if (Object.prototype.hasOwnProperty.call(updates, key)) {
            payload[key] = updates[key];
        }
    }

    if (Object.keys(payload).length === 0) {
        return NextResponse.json({ error: 'No valid fields to update' }, { status: 400 });
    }

    if (supabase) {
        const { data, error } = await supabase
            .from('mappings')
            .update(payload)
            .eq('id', id)
            .select()
            .single();

        if (!error && data) {
            return NextResponse.json(data);
        }
        console.warn('[mappings][PATCH] Falling back to local store:', error?.message || 'Unknown Supabase error');
    }

    try {
        const record = await updateLocalMapping(id, payload);
        if (!record) {
            return NextResponse.json({ error: 'Mapping not found' }, { status: 404 });
        }
        return NextResponse.json(record);
    } catch (error) {
        return NextResponse.json({ error: error.message || 'Failed to update mapping' }, { status: 500 });
    }
}
