import { months, monthTotals, monthCounts } from '../../lib/data';

export default function TrackingPage() {
  return (
    <>
      <h1 className="page-title">Траты</h1>
      <p className="muted">Сумма и число чеков по месяцам</p>
      <div className="grid grid-3" style={{ marginTop: 24 }}>
        {months.map((m, i) => (
          <div className="card" key={m}>
            <div className="muted">{m}</div>
            <div className="stat-value">{monthTotals[i]}</div>
            <div className="muted">{monthCounts[i]} чеков</div>
          </div>
        ))}
      </div>
    </>
  );
}
