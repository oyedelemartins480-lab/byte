/** "Early adopter #12": the numbered badge for Byte's first 200 people. */
export function EarlyAdopterChip({ number, compact = false }: { number: number; compact?: boolean }) {
  return (
    <span
      title={`Early adopter #${number} of 200: one of Byte's first 200 people`}
      className={`inline-flex w-fit shrink-0 items-center gap-1 rounded-full bg-hi font-semibold text-hi-fg ${
        compact ? "px-1.5 py-px text-[11px]" : "px-2.5 py-1 text-xs"
      }`}
    >
      <svg aria-hidden="true" width={compact ? 9 : 11} height={compact ? 9 : 11} viewBox="0 0 24 24" fill="currentColor">
        <path d="M12 0c.6 5.6 2.4 9.4 12 12-9.6 2.6-11.4 6.4-12 12-.6-5.6-2.4-9.4-12-12C9.6 9.4 11.4 5.6 12 0z" />
      </svg>
      {compact ? `#${number}` : `Early adopter #${number}`}
    </span>
  );
}

