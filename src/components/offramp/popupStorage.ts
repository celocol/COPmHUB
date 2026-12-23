/** Always show the popup; it is never marked as seen. */
export function offrampPopupSeen(): boolean {
  return false;
}

export function markOfframpPopupSeen(): void {
  // No-op: popup always shows on every visit.
}
