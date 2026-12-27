// Kaitly logo, same geometry as public/logo.svg and lib/widgets/app_logo.dart.
export default function Logo({ size = 36 }) {
  return (
    <svg width={size} height={size} viewBox="0 0 100 100" aria-label="Kaitly">
      <rect x="0" y="0" width="100" height="100" rx="28" fill="#0F2A24" />
      <g transform="rotate(8 50 40)">
        <path d="M34 18 L66 18 L66 58 L60 54 L54 58 L48 54 L42 58 L34 54 Z" fill="#FFFFFF" />
        <path d="M40 27 L60 27 M40 35 L56 35" fill="none" stroke="#3DDC97" strokeWidth="3" strokeLinecap="round" />
      </g>
      <path d="M18 44 L18 42 Q18 38 22 38 L42 38 L48 44 L82 44 L82 46 L18 46 Z" fill="#0F7A57" />
      <path d="M18 50 L82 50 L82 76 Q82 82 76 82 L24 82 Q18 82 18 76 Z" fill="#3DDC97" />
      <path d="M84 8 Q85 15 92 16 Q85 17 84 24 Q83 17 76 16 Q83 15 84 8 Z" fill="#3DDC97" />
    </svg>
  );
}
