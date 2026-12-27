import { invoice } from '../../lib/data';

export default function InvoicePage() {
  return (
    <>
      <h1 className="page-title">Накладная</h1>
      <p className="muted">{invoice.supplier} · № {invoice.number} · {invoice.date}</p>
      <div className="card" style={{ marginTop: 24 }}>
        <table>
          <thead>
            <tr>
              <th>Позиция</th>
              <th className="num">Кол-во</th>
              <th className="num">Цена, €</th>
              <th className="num">Сумма, €</th>
            </tr>
          </thead>
          <tbody>
            {invoice.lines.map((l) => (
              <tr key={l.name}>
                <td>{l.name}</td>
                <td className="num">{l.qty}</td>
                <td className="num">{l.price}</td>
                <td className="num">{l.sum}</td>
              </tr>
            ))}
          </tbody>
        </table>
        <div style={{ marginTop: 16, textAlign: 'right' }}>
          <div className="muted">Без НДС: {invoice.netTotal} €</div>
          <div className="muted">НДС 21%: {invoice.vat} €</div>
          <div className="stat-value">Итого: {invoice.total} €</div>
        </div>
      </div>
    </>
  );
}
