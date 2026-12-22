<!doctype html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>{{ $puzzle->title }} | ERD Puzzle</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
</head>
<body class="min-h-screen bg-slate-50 pb-24 text-slate-900 md:pb-8">
    <x-student-header />
    <main class="pt-[73px]">
        <div class="mx-auto flex w-full max-w-7xl flex-col gap-6 px-4 py-6 sm:px-8 lg:px-12">
            <header class="flex flex-wrap items-end justify-between gap-4">
                <div>
                    <a class="text-sm font-semibold text-slate-600 hover:text-slate-950" href="{{ route('erd-puzzle.index') }}">← Kembali ke ERD Puzzle</a>
                    <p class="mt-4 text-xs font-bold uppercase tracking-[.16em] text-teal-700">Tantangan desain database</p>
                    <h1 class="mt-1 text-3xl font-bold tracking-tight sm:text-4xl">{{ $puzzle->title }}</h1>
                </div>
                <span class="rounded-full bg-teal-100 px-4 py-2 text-sm font-bold text-teal-900">{{ $puzzle->max_score }} poin</span>
            </header>

            <section class="grid gap-4 rounded-2xl border border-slate-200 bg-white p-5 shadow-sm md:grid-cols-[1fr_auto] md:items-center">
                <div>
                    <p class="text-xs font-bold uppercase tracking-wider text-slate-500">Studi kasus</p>
                    <p class="mt-2 leading-7 text-slate-700">{{ $puzzle->case_text }}</p>
                    <p class="mt-2 text-sm text-slate-500">{{ $puzzle->instructions }}</p>
                </div>
                <details class="rounded-xl bg-slate-50 p-4 text-sm text-slate-600 md:max-w-xs">
                    <summary class="cursor-pointer font-semibold text-slate-900">Cara bermain</summary>
                    <ol class="mt-2 list-inside list-decimal space-y-1">
                        <li>Centang entity di panel.</li>
                        <li>Tarik entity di canvas untuk atur posisi.</li>
                        <li>Pilih relasi, tarik dari kartu pertama ke kartu tujuan.</li>
                        <li>Pilih kardinalitas, lalu periksa jawaban.</li>
                    </ol>
                </details>
            </section>

            @if($history->isNotEmpty())
                <section class="rounded-2xl border border-slate-200 bg-white p-5 shadow-sm">
                    <h2 class="font-bold">Riwayat percobaan</h2>
                    <div class="mt-3 grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
                        @foreach($history as $attempt)
                            <div class="rounded-xl bg-slate-50 p-3 text-sm">
                                <strong>Percobaan #{{ $attempt->attempt_number }}</strong>
                                <span class="mt-1 block">{{ $attempt->score }} poin · {{ $attempt->passed ? 'Lulus' : 'Belum lulus' }}</span>
                                <small class="text-slate-500">{{ $attempt->completed_at?->format('d M Y, H:i') }}</small>
                            </div>
                        @endforeach
                    </div>
                    <div class="mt-3">{{ $history->links() }}</div>
                </section>
            @endif

            @if(session('result'))
                @php($result = session('result'))
                @php($feedback = data_get($result, 'answer_json.feedback', []))
                <section class="rounded-2xl border p-5 {{ data_get($result, 'passed') ? 'border-teal-200 bg-teal-50 text-teal-950' : 'border-amber-200 bg-amber-50 text-amber-950' }}" role="status">
                    <h2 class="text-lg font-bold">{{ data_get($result, 'passed') ? 'Puzzle selesai!' : 'Belum tepat — coba lagi' }}</h2>
                    <p class="mt-1 text-sm">Skor {{ data_get($result, 'score', 0) }}% · {{ data_get($result, 'xp_earned', 0) }} XP</p>
                    <p class="mt-2 text-sm">Entity benar: {{ $feedback['components_correct'] ?? 0 }}/{{ $feedback['components_total'] ?? 0 }} · Relasi benar: {{ $feedback['relations_correct'] ?? 0 }}/{{ $feedback['relations_total'] ?? 0 }} · Pasangan entity benar: {{ $feedback['endpoints_correct'] ?? 0 }}/{{ $feedback['relations_total'] ?? 0 }} · Kardinalitas benar: {{ $feedback['cardinality_correct'] ?? 0 }}/{{ $feedback['relations_total'] ?? 0 }}</p>
                    <ul class="mt-3 grid gap-2 text-sm sm:grid-cols-2">
                        @foreach($feedback['relations'] ?? [] as $relationFeedback)
                            <li class="rounded-xl border p-3 {{ ($relationFeedback['endpoints_correct'] && $relationFeedback['cardinality_correct']) ? 'border-teal-200 bg-white/70' : 'border-amber-200 bg-white/70' }}">
                                <strong>{{ $relationFeedback['name'] }}</strong>
                                <span class="mt-1 block">Pasangan: {{ $relationFeedback['selected_from'] ?? 'belum dipilih' }} ↔ {{ $relationFeedback['selected_to'] ?? 'belum dipilih' }}</span>
                                <span class="block">Seharusnya: {{ $relationFeedback['expected_from'] ?? 'belum diatur' }} ↔ {{ $relationFeedback['expected_to'] ?? 'belum diatur' }}</span>
                                <span class="block">Kardinalitas: {{ $relationFeedback['cardinality_selected'] ?? 'belum dipilih' }} · Seharusnya {{ $relationFeedback['cardinality'] }}</span>
                            </li>
                        @endforeach
                    </ul>
                    @if(!data_get($result, 'passed'))
                        <button type="button" id="restore-attempt" class="mt-3 rounded-lg border border-amber-300 bg-white px-3 py-2 text-sm font-semibold">Muat jawaban ini ke canvas</button>
                    @else
                        <button type="button" id="clear-draft" class="mt-3 rounded-lg border border-teal-300 bg-white px-3 py-2 text-sm font-semibold">Mulai ulang puzzle</button>
                    @endif
                </section>
            @endif

            <form method="post" action="{{ route('erd-puzzle.attempts.store', $puzzle) }}" class="grid items-start gap-6 lg:grid-cols-[minmax(0,1fr)_380px]">
                @csrf
                <section class="overflow-hidden rounded-2xl border border-slate-200 bg-white shadow-sm">
                    <div class="flex flex-wrap items-center justify-between gap-2 border-b border-slate-200 px-5 py-4">
                        <div><h2 class="font-bold">Meja puzzle</h2><p class="mt-1 text-xs text-slate-500">Klik kartu untuk memilihnya. Seret dari kartu ke kartu untuk membuat garis.</p></div>
                        <span id="entity-count" class="rounded-full bg-slate-100 px-3 py-1 text-xs font-semibold text-slate-600">0 entity dipilih</span>
                    </div>
                    <div id="erd-canvas" class="relative min-h-[640px] overflow-auto bg-slate-100 p-5" aria-label="Area kerja ERD; seret komponen ke sini" style="background-image:radial-gradient(#cbd5e1 1px,transparent 1px);background-size:18px 18px">
                        <p id="erd-status" class="sticky top-0 z-30 mx-auto mb-3 w-fit rounded-full bg-white px-3 py-1.5 text-xs font-semibold text-slate-600 shadow" role="status">Klik kartu entity untuk memilih. Pilih relasi, lalu klik dua kartu untuk garis.</p>
                        <div id="erd-empty" class="absolute inset-0 flex flex-col items-center justify-center gap-2 px-6 text-center text-sm text-slate-500"><span class="text-3xl" aria-hidden="true">＋</span><strong class="text-slate-700">Mulai dari sini</strong><span>Klik atau seret kartu entity dari panel kanan.</span></div>
                        <div id="erd-entity-library" class="relative z-10 grid max-w-3xl grid-cols-1 gap-3 sm:grid-cols-2">
                            @foreach($puzzle->components as $component)
                                <button type="button" data-add-entity="{{ $component->id }}" class="rounded-xl border border-dashed border-teal-400 bg-white/90 p-4 text-left text-sm font-semibold text-teal-900 shadow-sm hover:border-teal-600 hover:bg-teal-50">
                                    + {{ $component->name }} <span class="block pt-1 text-xs font-normal text-slate-500">Klik untuk menambahkan ke diagram</span>
                                </button>
                            @endforeach
                        </div>
                        <svg id="erd-lines" class="pointer-events-none absolute inset-0 h-full w-full" aria-hidden="true"></svg>
                    </div>
                    <div class="flex flex-wrap gap-x-5 gap-y-2 border-t border-slate-200 px-5 py-3 text-xs text-slate-600">
                        <span><b class="text-teal-700">PK</b> · Primary key</span>
                        <span><b class="text-indigo-700">FK</b> · Foreign key</span>
                        <span><b>1:N</b> · Satu ke banyak</span>
                    </div>
                </section>

                <aside class="flex flex-col gap-4 rounded-2xl border border-slate-200 bg-white p-5 shadow-sm">
                    <div>
                        <p class="text-xs font-bold uppercase tracking-wider text-teal-700">Langkah 1</p>
                        <h2 class="mt-1 text-lg font-bold">Pilih entity</h2>
                        <p class="mt-1 text-sm leading-5 text-slate-500">Tandai objek yang perlu disimpan datanya.</p>
                    </div>
                    <div class="flex flex-col gap-2">
                        @foreach($puzzle->components as $component)
                            <label class="erd-piece flex cursor-pointer items-center gap-3 rounded-xl border border-slate-200 p-3 transition hover:border-teal-400 hover:shadow-sm has-[:checked]:border-teal-600 has-[:checked]:bg-teal-50">
                                <input type="checkbox" name="components[]" value="{{ $component->id }}" data-entity-id="{{ $component->id }}" data-entity-name="{{ $component->name }}" data-attributes="{{ json_encode(data_get($component->definition_json, 'attributes', [])) }}" class="h-4 w-4 accent-teal-700">
                                <span class="flex-1"><strong class="block text-sm">{{ $component->name }}</strong><small class="text-xs text-slate-500">{{ ucfirst($component->type) }}</small></span>
                            </label>
                        @endforeach
                    </div>


                    <div class="border-t border-slate-200 pt-4">
                        <p class="text-xs font-bold uppercase tracking-wider text-indigo-700">Langkah 2 · Hubungkan entity</p>
                        <h2 class="mt-1 text-lg font-bold">Hubungkan entity</h2>
                        <p class="mt-1 text-sm leading-5 text-slate-500">Pilih relasi. Tarik dari kartu pertama ke kartu kedua, lalu pilih kardinalitas.</p>
                    </div>
                    <div class="flex flex-col gap-3">
                        @foreach($puzzle->relations as $relation)
                            <div class="rounded-xl bg-slate-50 p-3">
                                <label class="erd-piece flex cursor-pointer items-start gap-2 text-sm font-semibold">
                                    <input type="checkbox" name="relations[]" value="{{ $relation->id }}" data-relation-id="{{ $relation->id }}" data-relation-name="{{ $relation->name }}" class="mt-0.5 h-4 w-4 accent-indigo-700">
                                    <input type="hidden" name="relation_endpoints[{{ $relation->id }}][from]" data-endpoint="from" disabled>
                                    <input type="hidden" name="relation_endpoints[{{ $relation->id }}][to]" data-endpoint="to" disabled>
                                    <span class="flex-1">{{ $relation->name }}</span>
                                </label>
                                <label class="mt-3 block text-xs font-medium text-slate-600" for="cardinality-{{ $relation->id }}">Kardinalitas</label>
                                <select id="cardinality-{{ $relation->id }}" name="relation_cardinality[{{ $relation->id }}]" data-cardinality-for="{{ $relation->id }}" disabled class="mt-1 w-full rounded-lg border border-slate-300 bg-white px-3 py-2 text-sm focus:border-indigo-600 focus:outline-none focus:ring-2 focus:ring-indigo-200">
                                    <option value="1:1">1:1 · satu ke satu</option>
                                    <option value="1:N" selected>1:N · satu ke banyak</option>
                                    <option value="N:1">N:1 · banyak ke satu</option>
                                    <option value="N:M">N:M · banyak ke banyak</option>
                                </select>
                            </div>
                        @endforeach
                    </div>

                    <div class="rounded-xl bg-slate-50 p-3 text-xs leading-5 text-slate-600">
                        <strong class="text-slate-800">Kardinalitas itu apa?</strong>
                        <p><b>1:N</b>: satu pelanggan punya banyak pesanan. <b>N:M</b>: banyak mahasiswa mengambil banyak mata kuliah.</p>
                    </div>
                    <div class="border-t border-slate-200 pt-4">
                        <p class="text-xs font-bold uppercase tracking-wider text-violet-700">Langkah 3 · Atur kardinalitas</p>
                        <p id="connection-hint" class="mt-2 rounded-lg bg-indigo-50 px-3 py-2 text-xs font-semibold text-indigo-900" role="status">Belum ada relasi dipilih.</p>
                    </div>
                    <div class="flex gap-3 border-t border-slate-200 pt-4">
                        <button type="reset" class="rounded-xl border border-slate-300 px-4 py-3 text-sm font-semibold text-slate-700 hover:bg-slate-50">Reset</button>
                        <button type="submit" class="flex-1 rounded-xl bg-slate-900 px-4 py-3 text-sm font-bold text-white hover:bg-slate-700">Periksa jawaban</button>
                    </div>
                    <p class="text-center text-xs text-slate-500">Nilai lulus minimal 70%</p>
                </aside>
            </form>
        </div>
    </main>
    <x-student-nav />
    <script>
        const canvas = document.querySelector('#erd-canvas');
        const lines = document.querySelector('#erd-lines');
        const empty = document.querySelector('#erd-empty');
        const entityInputs = [...document.querySelectorAll('[data-entity-id]')];
        const relationInputs = [...document.querySelectorAll('[data-relation-id]')];
        const count = document.querySelector('#entity-count');
        const status = document.querySelector('#erd-status');
        const connectionHint = document.querySelector('#connection-hint');
        const entityLibrary = document.querySelector('#erd-entity-library');
        const restoreAnswer = @json(data_get(session('result'), 'answer_json', []));
        const positions = new Map();
        const links = new Map();
        let dragged = null;
        let activeRelationId = null;
        let linking = null;
        const draftKey = `erd-puzzle:${@json(auth()->id())}:{{ $puzzle->id }}`;
        const attemptCompleted = @json((bool) session('result'));
        let draftTimer = null;

        function saveDraft() {
            const draft = {
                components: entityInputs.filter((input) => input.checked).map((input) => input.value),
                relations: relationInputs.filter((input) => input.checked).map((input) => input.value),
                relation_endpoints: Object.fromEntries(links),
                relation_cardinality: Object.fromEntries([...document.querySelectorAll('[data-cardinality-for]')].map((select) => [select.dataset.cardinalityFor, select.value])),
                positions: Object.fromEntries(positions),
            };
            localStorage.setItem(draftKey, JSON.stringify(draft));
        }

        function scheduleDraftSave() {
            clearTimeout(draftTimer);
            draftTimer = setTimeout(saveDraft, 250);
        }

        function restoreDraft(draft) {
            (draft.components ?? []).forEach((id) => {
                const input = entityInputs.find((item) => item.value === String(id));
                if (input) input.checked = true;
            });
            (draft.relations ?? []).forEach((id) => {
                const input = relationInputs.find((item) => item.value === String(id));
                if (input) input.checked = true;
            });
            Object.entries(draft.relation_endpoints ?? {}).forEach(([id, endpoints]) => {
                if (endpoints.from && endpoints.to) links.set(String(id), { from: String(endpoints.from), to: String(endpoints.to) });
            });
            Object.entries(draft.relation_cardinality ?? {}).forEach(([id, value]) => {
                const select = document.querySelector(`[data-cardinality-for="${id}"]`);
                if (select) { select.value = value; select.disabled = !relationInputs.find((item) => item.value === id)?.checked; }
            });
            Object.entries(draft.positions ?? {}).forEach(([id, value]) => positions.set(String(id), value));
            relationInputs.forEach((input) => { document.querySelector(`[data-cardinality-for="${input.value}"]`).disabled = !input.checked; });
            renderDiagram();
            scheduleDraftSave();
        }

        function syncEndpoints(id) {
            const values = links.get(id);
            const piece = document.querySelector(`[data-relation-id="${id}"]`).closest('.erd-piece');
            piece.querySelector('[data-endpoint="from"]').value = values?.from ?? '';
            piece.querySelector('[data-endpoint="to"]').value = values?.to ?? '';
            piece.querySelectorAll('[data-endpoint]').forEach((input) => { input.disabled = !values; });
        }

        function renderDiagram() {
            const selected = entityInputs.filter((input) => input.checked);
            const selectedIds = new Set(selected.map((input) => input.value));
            count.textContent = `${selected.length} entity dipilih`;
            empty.classList.toggle('hidden', selected.length > 0);
            entityLibrary.classList.toggle('hidden', selected.length > 0);
            canvas.querySelectorAll('[data-card-id], [data-link-id]').forEach((node) => node.remove());
            lines.replaceChildren();

            selected.forEach((input) => {
                const card = document.createElement('article');
                card.dataset.cardId = input.value;
                card.className = 'absolute z-10 w-52 cursor-move touch-none overflow-hidden rounded-xl border-2 border-slate-200 bg-white shadow-lg transition';
                card.setAttribute('role', 'group');
                card.setAttribute('aria-label', `Entity ${input.dataset.entityName}`);
                card.style.left = `${positions.get(input.value)?.x ?? (24 + (selected.indexOf(input) % 3) * 220)}px`;
                card.style.top = `${positions.get(input.value)?.y ?? (48 + Math.floor(selected.indexOf(input) / 3) * 200)}px`;
                const title = document.createElement('h3');
                title.className = 'border-b border-teal-100 bg-teal-50 px-4 py-3 text-sm font-bold text-teal-950';
                title.textContent = `⠿  ${input.dataset.entityName}`;
                card.append(title);
                let attributes = [];
                try { attributes = JSON.parse(input.dataset.attributes || '[]'); } catch {}
                attributes.forEach((attribute, index) => {
                    const row = document.createElement('p');
                    row.className = 'flex items-center justify-between gap-3 border-b border-slate-100 px-4 py-2 font-mono text-xs last:border-0';
                    const name = document.createElement('span');
                    name.textContent = attribute;
                    const key = document.createElement('span');
                    key.className = index === 0 ? 'rounded bg-slate-900 px-1.5 py-0.5 text-[10px] font-bold text-white' : 'text-slate-400';
                    key.textContent = index === 0 ? 'PK' : 'field';
                    row.append(name, key);
                    card.append(row);
                });
                card.addEventListener('pointerdown', (event) => {
                    if (event.pointerType === 'mouse' && event.button !== 0) return;
                    if (event.target.closest('button')) return;
                    event.preventDefault();
                    const activeRelation = relationInputs.find((relation) => relation.checked && !links.has(relation.value));
                    if (activeRelation) {
                        linking = { id: activeRelation.value, from: input.value, pointerId: event.pointerId };
                        status.textContent = `Tarik garis dari ${input.dataset.entityName} ke entity tujuan.`;
                        return;
                    }
                    card.setPointerCapture(event.pointerId);
                    dragged = { type: 'entity', id: input.value, pointerId: event.pointerId, startX: event.clientX, startY: event.clientY, offsetX: event.clientX - card.getBoundingClientRect().left, offsetY: event.clientY - card.getBoundingClientRect().top };
                });
                card.addEventListener('pointerup', (event) => {
                    if (!dragged || dragged.pointerId !== event.pointerId) return;
                    const movement = Math.hypot(event.clientX - dragged.startX, event.clientY - dragged.startY);
                    const completed = dragged;
                    if (completed.type === 'entity' && movement < 8) {
                        dragged = null;
                        input.checked = !input.checked;
                        input.dispatchEvent(new Event('change'));
                        return;
                    }
                    dragged = null;
                    if (movement >= 8) {
                        positions.set(input.value, { x: Math.max(0, event.clientX - canvas.getBoundingClientRect().left - completed.offsetX), y: Math.max(0, event.clientY - canvas.getBoundingClientRect().top - completed.offsetY) });
                    }
                    renderDiagram();
                });
                card.addEventListener('pointercancel', () => { dragged = null; renderDiagram(); });
                card.addEventListener('pointermove', (event) => {
                    if (!linking || linking.pointerId !== event.pointerId) return;
                    const from = canvas.querySelector(`[data-card-id="${linking.from}"]`);
                    if (!from) return;
                    const fromRect = from.getBoundingClientRect();
                    const rect = canvas.getBoundingClientRect();
                    lines.setAttribute('viewBox', `0 0 ${canvas.clientWidth} ${canvas.clientHeight}`);
                    const preview = document.createElementNS('http://www.w3.org/2000/svg', 'line');
                    preview.dataset.preview = 'true';
                    preview.setAttribute('x1', fromRect.left - rect.left + fromRect.width / 2);
                    preview.setAttribute('y1', fromRect.top - rect.top + fromRect.height / 2);
                    preview.setAttribute('x2', event.clientX - rect.left);
                    preview.setAttribute('y2', event.clientY - rect.top);
                    preview.setAttribute('stroke', '#4f46e5');
                    preview.setAttribute('stroke-width', '3');
                    preview.setAttribute('stroke-dasharray', '7 5');
                    lines.querySelector('[data-preview]')?.remove();
                    lines.append(preview);
                });
                canvas.append(card);
                positions.set(input.value, positions.get(input.value) ?? { x: 24 + (selected.indexOf(input) % 3) * 220, y: 48 + Math.floor(selected.indexOf(input) / 3) * 200 });
            });

            relationInputs.filter((input) => input.checked && links.has(input.value)).forEach((input) => {
                const select = document.querySelector(`[data-cardinality-for="${input.value}"]`);
                const endpoints = links.get(input.value);
                if (!endpoints || !selectedIds.has(endpoints.from) || !selectedIds.has(endpoints.to)) return;
                syncEndpoints(input.value);
                const fromCard = canvas.querySelector(`[data-card-id="${endpoints.from}"]`);
                const toCard = canvas.querySelector(`[data-card-id="${endpoints.to}"]`);
                if (!fromCard || !toCard) return;
                const canvasRect = canvas.getBoundingClientRect();
                const fromRect = fromCard.getBoundingClientRect();
                const toRect = toCard.getBoundingClientRect();
                const x1 = fromRect.left - canvasRect.left + fromRect.width / 2;
                const y1 = fromRect.top - canvasRect.top + fromRect.height / 2;
                const x2 = toRect.left - canvasRect.left + toRect.width / 2;
                const y2 = toRect.top - canvasRect.top + toRect.height / 2;
                lines.setAttribute('viewBox', `0 0 ${canvas.clientWidth} ${canvas.clientHeight}`);
                const line = document.createElementNS('http://www.w3.org/2000/svg', 'line');
                line.setAttribute('x1', x1); line.setAttribute('y1', y1); line.setAttribute('x2', x2); line.setAttribute('y2', y2);
                line.setAttribute('stroke', '#4f46e5'); line.setAttribute('stroke-width', '3');
                lines.append(line);
                const badge = document.createElement('button');
                badge.type = 'button'; badge.dataset.linkId = input.value;
                badge.className = 'absolute z-20 -translate-x-1/2 -translate-y-1/2 rounded-full border border-indigo-200 bg-white px-3 py-1.5 text-xs font-bold text-indigo-900 shadow';
                badge.style.left = `${(x1 + x2) / 2}px`; badge.style.top = `${(y1 + y2) / 2}px`;
                badge.textContent = `${input.dataset.relationName} · ${select.value} ×`;
                const fromName = entityInputs.find((entity) => entity.value === endpoints.from)?.dataset.entityName;
                const toName = entityInputs.find((entity) => entity.value === endpoints.to)?.dataset.entityName;
                badge.title = `${fromName} → ${toName}`;
                badge.setAttribute('aria-label', `Hapus relasi ${input.dataset.relationName} dari kanvas`);
                badge.addEventListener('click', () => {
                    links.delete(input.value); syncEndpoints(input.value);
                    status.textContent = 'Relasi dihapus. Tarik ulang garis dari entity pertama ke entity tujuan.';
                    connectionHint.textContent = `Pilih entity awal untuk ${input.dataset.relationName}.`;
                    relationInputs.forEach((relation) => { relation.checked = relation.value === input.value; });
                    renderDiagram();
                });
                canvas.append(badge);
            });

        }

        document.querySelectorAll('.erd-piece').forEach((piece) => {
            const relation = piece.querySelector('[data-relation-id]');
            piece.addEventListener('click', (event) => {
                if (!relation || event.target.closest('input')) return;
                const wasChecked = relation.checked;
                relation.checked = !wasChecked;
                relation.dispatchEvent(new Event('change'));
            });
        });
        relationInputs.forEach((input) => {
            input.addEventListener('change', () => {
                if (input.checked) {
                    activeRelationId = input.value;
                    status.textContent = `Relasi aktif: ${input.dataset.relationName}. Tarik dari kartu entity pertama ke kartu kedua.`;
                    connectionHint.textContent = `Tarik garis dari entity pertama ke entity tujuan untuk ${input.dataset.relationName}.`;
                } else {
                    if (activeRelationId === input.value) activeRelationId = null;
                    linking = null;
                    connectionHint.textContent = 'Belum ada relasi dipilih.';
                    status.textContent = 'Pilih entity di panel. Pilih relasi untuk mulai menghubungkan.';
                }
                const select = document.querySelector(`[data-cardinality-for="${input.value}"]`);
                select.disabled = !input.checked;
                if (!input.checked) { links.delete(input.value); syncEndpoints(input.value); }
                renderDiagram();
                scheduleDraftSave();
            });
        });
        entityInputs.forEach((input) => input.addEventListener('change', () => {
            if (!input.checked) {
                positions.delete(input.value);
                for (const [id, endpoints] of links) if (endpoints.from === input.value || endpoints.to === input.value) { links.delete(id); syncEndpoints(id); }
            }
            renderDiagram();
            scheduleDraftSave();
        }));
        document.querySelectorAll('[data-add-entity]').forEach((button) => {
            button.addEventListener('click', () => {
                const input = entityInputs.find((item) => item.value === button.dataset.addEntity);
                input.checked = !input.checked;
                input.dispatchEvent(new Event('change'));
            });
        });
        canvas.addEventListener('dragover', (event) => { if (dragged?.type === 'entity') event.preventDefault(); });
        canvas.addEventListener('drop', (event) => {
            if (dragged?.type !== 'entity') return;
            event.preventDefault();
            positions.set(dragged.id, { x: Math.max(0, event.offsetX - dragged.offsetX), y: Math.max(0, event.offsetY - dragged.offsetY) });
            renderDiagram();
        });
        document.querySelectorAll('[data-cardinality-for]').forEach((input) => input.addEventListener('change', () => {
            renderDiagram();
            scheduleDraftSave();
        }));
        entityInputs.forEach((input) => input.addEventListener('change', scheduleDraftSave));
        relationInputs.forEach((input) => input.addEventListener('change', scheduleDraftSave));
        canvas.addEventListener('pointermove', (event) => {
            if (!linking || linking.pointerId !== event.pointerId) return;
            const from = canvas.querySelector(`[data-card-id="${linking.from}"]`);
            if (!from) return;
            const fromRect = from.getBoundingClientRect();
            const rect = canvas.getBoundingClientRect();
            lines.setAttribute('viewBox', `0 0 ${canvas.clientWidth} ${canvas.clientHeight}`);
            let preview = lines.querySelector('[data-preview]');
            if (!preview) {
                preview = document.createElementNS('http://www.w3.org/2000/svg', 'line');
                preview.dataset.preview = 'true';
                preview.setAttribute('stroke', '#4f46e5');
                preview.setAttribute('stroke-width', '3');
                preview.setAttribute('stroke-dasharray', '7 5');
                lines.append(preview);
            }
            preview.setAttribute('x1', fromRect.left - rect.left + fromRect.width / 2);
            preview.setAttribute('y1', fromRect.top - rect.top + fromRect.height / 2);
            preview.setAttribute('x2', event.clientX - rect.left);
            preview.setAttribute('y2', event.clientY - rect.top);
        });
        canvas.addEventListener('pointerup', (event) => {
            if (linking?.pointerId === event.pointerId) {
                const connection = linking;
                linking = null;
                const target = document.elementFromPoint(event.clientX, event.clientY)?.closest('[data-card-id]');
                if (target && target.dataset.cardId !== connection.from) {
                    links.set(connection.id, { from: connection.from, to: target.dataset.cardId });
                    syncEndpoints(connection.id);
                    status.textContent = 'Garis dibuat. Atur kardinalitas relasi.';
                    connectionHint.textContent = 'Tersambung. Pilih kardinalitas.';
                    renderDiagram();
                } else {
                    lines.querySelector('[data-preview]')?.remove();
                    status.textContent = 'Lepas garis di atas entity tujuan yang berbeda.';
                }
            }
            scheduleDraftSave();
        });
        canvas.addEventListener('pointercancel', (event) => {
            if (linking?.pointerId === event.pointerId) linking = null;
            lines.querySelector('[data-preview]')?.remove();
        });
        canvas.addEventListener('click', (event) => {
            if (event.target.closest('[data-link-id]')) scheduleDraftSave();
        });
        try {
            const savedDraft = localStorage.getItem(draftKey);
            if (attemptCompleted) localStorage.removeItem(draftKey);
            else if (savedDraft) restoreDraft(JSON.parse(savedDraft));
        } catch {
            localStorage.removeItem(draftKey);
        }
        document.querySelector('#clear-draft')?.addEventListener('click', () => {
            localStorage.removeItem(draftKey);
            window.location.reload();
        });
        document.querySelector('#restore-attempt')?.addEventListener('click', () => {
            (restoreAnswer.components ?? []).forEach((id) => {
                const input = entityInputs.find((item) => item.value === String(id));
                if (input) input.checked = true;
            });
            (restoreAnswer.relations ?? []).forEach((id) => {
                const input = relationInputs.find((item) => item.value === String(id));
                if (input) input.checked = true;
            });
            Object.entries(restoreAnswer.relation_endpoints ?? {}).forEach(([id, endpoints]) => {
                if (endpoints.from && endpoints.to) links.set(String(id), { from: String(endpoints.from), to: String(endpoints.to) });
                syncEndpoints(String(id));
            });
            Object.entries(restoreAnswer.relation_cardinality ?? {}).forEach(([id, value]) => {
                const select = document.querySelector(`[data-cardinality-for="${id}"]`);
                if (select) { select.disabled = false; select.value = value; }
            });
            relationInputs.forEach((input) => { document.querySelector(`[data-cardinality-for="${input.value}"]`).disabled = !input.checked; });
            status.textContent = 'Jawaban terakhir dimuat. Perbaiki bagian yang ditandai.';
            renderDiagram();
            saveDraft();
            canvas.scrollIntoView({ behavior: 'smooth', block: 'start' });
        });
        document.querySelector('form').addEventListener('submit', () => {
            localStorage.removeItem(draftKey);
        });
        document.querySelector('form').addEventListener('reset', () => {
            localStorage.removeItem(draftKey);
            links.clear(); positions.clear(); dragged = null; activeRelationId = null;
            document.querySelectorAll('[data-cardinality-for]').forEach((input) => { input.disabled = true; });
            relationInputs.forEach((input) => { input.checked = false; });
            activeRelationId = null;
            status.textContent = 'Pilih entity. Seret relasi ke garis untuk menghubungkan.';
            requestAnimationFrame(() => { renderDiagram(); saveDraft(); });
        });
        renderDiagram();
    </script>
</body>
</html>
