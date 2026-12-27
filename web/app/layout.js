import './globals.css';
import Sidebar from '../components/Sidebar';

export const metadata = {
  title: 'Kaitly',
  description: 'Чеки сами ложатся по папкам',
  icons: { icon: '/logo.svg' },
};

export default function RootLayout({ children }) {
  return (
    <html lang="ru">
      <body>
        <div className="shell">
          <Sidebar />
          <main className="main">{children}</main>
        </div>
      </body>
    </html>
  );
}
