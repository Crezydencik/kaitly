import Link from 'next/link';
import { folders } from '../../../lib/data';

export default function FolderDetailPage({ params }) {
  const name = decodeURIComponent(params.name);
  const folder = folders.find((f) => f.name === name);
  if (!folder) {
    return <p>Папка не найдена. <Link href="/folders">Назад</Link></p>;
  }
  return (
    <>
      <Link href="/folders" className="muted">← Папки</Link>
      <h1 className="page-title">{folder.name}</h1>
      <div className="card" style={{ marginTop: 16 }}>
        <table>
          <thead>
            <tr><th>Месяц</th><th className="num">Чеков</th></tr>
          </thead>
          <tbody>
            {folder.counts.map((c, i) => (
              <tr key={i}>
                <td>{['Октябрь 2026', 'Ноябрь 2026', 'Декабрь 2026'][i]}</td>
                <td className="num">{c}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </>
  );
}
