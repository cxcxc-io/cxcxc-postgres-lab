-- 產生 100 萬筆練習評論。內容由 40 個短句隨機組合，不是真實學員評論，來源一律標「練習資料」
\timing on
SELECT setseed(0.42);

INSERT INTO reviews (course, reviewer, content, source, status, created_at)
SELECT
  (ARRAY['aws-aif','aws-saa','gcp-ace'])[1 + floor(random()*3)::int],
  'student' || g,
  t.content,
  '練習資料',
  CASE WHEN r.s < 0.97 THEN '公開' WHEN r.s < 0.99 THEN '待審核' ELSE '隱藏' END,
  now() - (1000000 - g) * interval '1 minute'
FROM generate_series(1, 1000000) AS g
CROSS JOIN LATERAL (
  SELECT random() AS s, floor(random()*11)::int AS skip,
         1+floor(random()*10)::int AS a, 1+floor(random()*10)::int AS b,
         1+floor(random()*10)::int AS c, 1+floor(random()*10)::int AS d
  WHERE g > 0
) AS r
CROSS JOIN LATERAL (
  -- skip 決定這一則少用哪幾類，所以每則是 2～4 句
  SELECT concat_ws('',
    CASE WHEN r.skip NOT IN (1,5,6,7)  THEN (ARRAY[
      '老師用生活例子講雲端，很快就聽懂。','每個服務都先講為什麼需要，再講怎麼用。','複雜的觀念講得很白話。','上課很有趣，一整天都不會想睡。','心智圖一張一張畫，脈絡很清楚。',
      '從簡單的架構慢慢講到複雜的。','會停下來確認大家有沒有跟上。','新的內容會一直跟前面的串起來。','真實案例很多，不是照著投影片念。','老師會分享自己踩過的坑。'])[r.a] END,
    CASE WHEN r.skip NOT IN (2,5,8,9)  THEN (ARRAY[
      '架構的演變講得很完整。','看得到整體，不只是一個一個背服務。','權限管理這段特別有收穫。','內容很扎實，資訊量很大。','不只講考試範圍，也講實務怎麼做。',
      '從單機講到高流量，每一步都有原因。','每個服務的差別整理得很清楚。','重點抓得很準，複習起來很快。','資安和費用也都有講到。','課程安排有條理，前後接得起來。'])[r.b] END,
    CASE WHEN r.skip NOT IN (3,6,8,10) THEN (ARRAY[
      '實作步驟很細，照著做就會動。','每個觀念都有動手做的機會。','做完實作才真的懂前面在講什麼。','實作卡住時，很快就有人幫忙。','實作情境跟工作上遇到的很像。',
      '第一次自己把服務跑起來，很有成就感。','操作畫面跟講解對得起來。','練習做完，名詞就不再那麼抽象。','實作做錯，也學得到怎麼查問題。','回家照著筆記，自己也做得出來。'])[r.c] END,
    CASE WHEN r.skip NOT IN (4,7,9,10) THEN (ARRAY[
      '回公司馬上用得到。','沒有雲端背景也跟得上。','準備考試更有方向。','現在看得懂公司的架構圖了。','跟工程師開會終於聽得懂。',
      '以前零散的知識都串起來了。','之後遇到新服務也知道怎麼理解。','會推薦給想入門的同事。','很值得，期待下一門課。','對轉職很有幫助。'])[r.d] END
  ) AS content
) AS t;

ANALYZE reviews;
