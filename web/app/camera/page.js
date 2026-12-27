'use client';

import { useState } from 'react';
import Link from 'next/link';

// On the web there is no live camera here: the user uploads a photo instead.
export default function CameraPage() {
  const [file, setFile] = useState(null);
  const [preview, setPreview] = useState(null);

  function onPick(e) {
    const f = e.target.files?.[0];
    if (!f) return;
    setFile(f);
    setPreview(URL.createObjectURL(f));
  }

  return (
    <>
      <h1 className="page-title">Камера</h1>
      <p className="muted">Загрузи фото чека: он разберётся и ляжет в папку.</p>
      <div className="dropzone" style={{ marginTop: 24 }}>
        {preview ? (
          <img src={preview} alt="Чек" style={{ maxHeight: 360, borderRadius: 16 }} />
        ) : (
          <>
            <p><strong>Перетащи фото сюда</strong></p>
            <p className="muted">или выбери файл</p>
          </>
        )}
        <div style={{ marginTop: 16, display: 'flex', gap: 12, justifyContent: 'center' }}>
          <label className="btn btn-ghost">
            Выбрать фото
            <input type="file" accept="image/*" onChange={onPick} style={{ display: 'none' }} />
          </label>
          {file && <Link href="/parse" className="btn">Разобрать</Link>}
        </div>
      </div>
    </>
  );
}
