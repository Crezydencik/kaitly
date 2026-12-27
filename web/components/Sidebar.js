'use client';

import Link from 'next/link';
import { usePathname } from 'next/navigation';
import Logo from './Logo';

const items = [
  { href: '/', label: 'Главная' },
  { href: '/folders', label: 'Папки' },
  { href: '/camera', label: 'Камера' },
  { href: '/tracking', label: 'Траты' },
  { href: '/settings', label: 'Настройки' },
];

export default function Sidebar() {
  const pathname = usePathname();

  return (
    <aside className="sidebar">
      <div className="brand">
        <Logo size={36} />
        Kaitly
      </div>
      {items.map((item) => {
        const active =
          item.href === '/' ? pathname === '/' : pathname.startsWith(item.href);
        return (
          <Link
            key={item.href}
            href={item.href}
            className={`nav-link${active ? ' active' : ''}`}
          >
            {item.label}
          </Link>
        );
      })}
    </aside>
  );
}
