import { NextResponse } from 'next/server';

const ENGINE_URL = 'http://localhost:8000';

export async function POST(request, { params }) {
    const { action } = params;
    const body = await request.json();

    let endpoint = '';
    switch (action) {
        case 'connect': endpoint = '/api/connect-source-db'; break;
        case 'map': endpoint = '/api/map-schema'; break;
        case 'migrate': endpoint = '/api/migrate'; break;
        default: return NextResponse.json({ error: 'invalid action' }, { status: 400 });
    }

    try {
        const res = await fetch(`${ENGINE_URL}${endpoint}`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(body)
        });

        const data = await res.json();
        return NextResponse.json(data);
    } catch (e) {
        return NextResponse.json({ error: e.message }, { status: 500 });
    }
}
