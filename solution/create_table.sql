CREATE TABLE reviews (
  id          bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  course      text        NOT NULL,
  reviewer    text        NOT NULL,
  content     text        NOT NULL,
  source      text        NOT NULL DEFAULT '官網留言',
  status      text        NOT NULL DEFAULT '待審核' CHECK (status IN ('待審核','公開','隱藏')),
  created_at  timestamptz NOT NULL DEFAULT now()
);
