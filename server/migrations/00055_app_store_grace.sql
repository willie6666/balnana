-- +goose Up

-- Apple signs renewal info separately from the transaction. Keep both of its
-- timestamps in the same milliseconds as the signed payload (zero if absent).
alter table appstore_subscriptions
  add column grace_expires_ms bigint not null default 0,
  add column renewal_signed_ms bigint not null default 0;

-- Older rows kept only the effective end, which can include a grace period.
-- Preserve that end until signed renewal info or a new purchase replaces it.
update appstore_subscriptions set grace_expires_ms = (extract(epoch from expires_at) * 1000)::bigint
where expires_at is not null;

-- +goose Down

alter table appstore_subscriptions drop column grace_expires_ms, drop column renewal_signed_ms;
