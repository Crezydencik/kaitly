import Link from 'next/link';
import { months, monthTotals, monthCounts, receipts } from '../lib/data';

export default function HomePage() {
  const max = Math.max(...monthCounts);
  return (
    <>
      <h1 className="page-title">Привет, Аня</h1>
      <p className="muted">Декабрь 2026</p>

      <div className="grid grid-3" style={{ marginTop: 24 }}>
        <div className="hero" style={{ gridColumn: 'span 1' }}>
          <div style={{ opacity: 0.8, fontSize: 14 }}>Потрачено за месяц</div>
          <div className="stat-value">{monthTotals[2]}</div>
          <div className="chip" style={{ marginTop: 12 }}>+12%</div>
        </div>
        <div className="card">
          <div className="muted">Чеков в этом месяце</div>
          <div className="stat-value">{monthCounts[2]}</div>
        </div>
        <div className="card">
          <div className="muted">Сортировка</div>
          <div className="stat-value">Авто</div>
        </div>
      </div>

      <div className="grid grid-2" style={{ marginTop: 16 }}>
        <div className="card">
          <strong>Траты по месяцам</strong>
          <div className="bars">
            {monthCounts.map((c, i) => (
              <div key={months[i]} style={{ flex: 1 }}>
                <div className="bar" style={{ height: `${(c / max) * 100}%` }} />
                <div className="bar-label">{months[i].split(' ')[0]}</div>
              </div>
            ))}
          </div>
        </div>
        <div className="card">
          <div className="row">
            <strong>Недавно</strong>
            <Link href="/camera" className="btn">Сканировать чек</Link>
          </div>
          {receipts.map((r) => (
            <div className="row" key={r.shop}>
              <div>
                <div>{r.shop}</div>
                <div className="muted">{r.meta}</div>
              </div>
              <strong>{r.sum}</strong>
            </div>
          ))}
        </div>
      </div>
    </>
  );
}
