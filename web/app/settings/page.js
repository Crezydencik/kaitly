import { settingsGroups } from '../../lib/data';

export default function SettingsPage() {
  return (
    <>
      <h1 className="page-title">Настройки</h1>
      <p className="muted">Профиль, сортировка и подключения</p>
      <div className="grid grid-2" style={{ marginTop: 24 }}>
        {settingsGroups.map((g) => (
          <div className="card" key={g.title}>
            <strong>{g.title}</strong>
            {g.rows.map((r) => (
              <div className="row" key={r.label}>
                <span>{r.label}</span>
                <span className="muted">{r.value}</span>
              </div>
            ))}
          </div>
        ))}
      </div>
    </>
  );
}
