-- 自律复习备考工作台：账号、会话、进度、元信息
-- 结构与 server/store.js 里的 SCHEMA_PG 保持一致
CREATE TABLE users (
  id BIGSERIAL PRIMARY KEY,
  name TEXT UNIQUE NOT NULL,
  salt TEXT NOT NULL,
  hash TEXT NOT NULL,
  created_at BIGINT NOT NULL,
  last_login BIGINT
);

CREATE TABLE sessions (
  token TEXT PRIMARY KEY,
  uid BIGINT NOT NULL,
  created_at BIGINT NOT NULL,
  expires_at BIGINT NOT NULL
);

CREATE TABLE progress (
  uid BIGINT PRIMARY KEY,
  rev BIGINT NOT NULL,
  updated_at BIGINT NOT NULL,
  payload TEXT NOT NULL
);

CREATE TABLE meta (
  k TEXT PRIMARY KEY,
  v TEXT NOT NULL
);
