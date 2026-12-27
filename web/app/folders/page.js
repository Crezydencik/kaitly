import Link from 'next/link';
import { folders, months } from '../../lib/data';

export default function FoldersPage() {
  return (
    <>
      <h1 className="page-title">Папки</h1>
      <p className="muted">Чеки лежат по группам. Нажми на папку, чтобы увидеть её чеки.</p>
      <div className="grid grid-3" style={{ marginTop: 24 }}>
        {folders.map((f) => (
          <Link key={f.name} href={`/folders/${encodeURIComponent(f.name)}`} className="card">
            <strong>{f.name}</strong>
            <div className="muted">{f.counts[2]} чеков · {months[2]}</div>
          </Link>
        ))}
      </div>
    </>
  );
}
