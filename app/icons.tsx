const icons = {
  arrow: "M5 12h14m-6-6 6 6-6 6",
  down: "M12 5v14m-6-6 6 6 6-6",
  external: "M14 4h6v6m0-6-9 9m7 1v6H4V6h6",
  copy: "M9 9h11v11H9zM5 15H4V4h11v1",
  book: "M5 4.5A1.5 1.5 0 0 1 6.5 3H19v15H6.5A1.5 1.5 0 0 0 5 19.5zm0 15A1.5 1.5 0 0 0 6.5 21H19",
  code: "m8 8-4 4 4 4m8-8 4 4-4 4m-6 3 4-14",
} as const;

export function Icon({ name, className }: { name: keyof typeof icons; className?: string }) {
  return (
    <svg className={className} width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor"
      strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true" focusable="false">
      <path d={icons[name]} />
    </svg>
  );
}
