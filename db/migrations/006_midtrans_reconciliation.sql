ALTER TABLE donations
  ADD COLUMN IF NOT EXISTS midtrans_last_checked_at TIMESTAMPTZ;

CREATE INDEX IF NOT EXISTS idx_donations_reconcile_pending
  ON donations(created_at,id)
  WHERE status='PENDING';
