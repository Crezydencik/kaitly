import Link from 'next/link';
import { receipts } from '../../lib/data';

export default function ParsePage() {
  const r = receipts[0];
  return (
    <>
      <h1 className="page-title">Разбор чека</h1>
      <p className="muted">Распознано на 96%</p>
      <div className="grid grid-2" style={{ marginTop: 24 }}>
        <div className="card">
          <strong>{r.shop}</strong>
          <div className="muted">{r.meta}</div>
          <div className="row"><span>Сумма</span><strong>{r.sum}</strong></div>
          <div className="row"><span>Папка</span><span className="chip">Продукты</span></div>
          <div style={{ marginTop: 16, display: 'flex', gap: 12 }}>
            <button className="btn">Сохранить</button>
            <Link href="/camera" className="btn btn-ghost">Переснять</Link>
          </div>
        </div>
        <div className="card muted">Фото чека появится здесь после загрузки.</div>
      </div>
    </>
  );
}
