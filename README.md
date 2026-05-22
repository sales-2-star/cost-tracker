# 大地興 TATI 成本紀錄系統

> 雲端共用版｜GitHub + Vercel + Supabase

---

## 部署步驟

### Step 1 — 建立 Supabase 資料表

1. 前往 [supabase.com](https://supabase.com) 登入（用 GitHub 帳號）
2. 建立新 Project（名稱隨意，例：`tati-cost`）
3. 左側選 **SQL Editor** → 點 **New Query**
4. 把 `supabase_setup.sql` 的內容全部貼上 → 點 **Run**
5. 看到 `Success` 即完成

### Step 2 — 取得 Supabase 金鑰

1. 左側選 **Project Settings** → **API**
2. 複製以下兩個值：
   - **Project URL**（例：`https://xxxx.supabase.co`）
   - **anon / public key**（長字串）

### Step 3 — 填入 index.html

打開 `index.html`，找到以下兩行（約第 10 行）：

```js
const SUPABASE_URL = 'YOUR_SUPABASE_URL';
const SUPABASE_KEY = 'YOUR_SUPABASE_ANON_KEY';
```

替換成你剛複製的值，例：

```js
const SUPABASE_URL = 'https://abcdefgh.supabase.co';
const SUPABASE_KEY = 'eyJhbGci...（很長的字串）';
```

### Step 4 — Push 到 GitHub

```bash
git clone https://github.com/sales-2-star/cost-tracker.git
cd cost-tracker

# 複製這兩個檔案進來
# index.html
# supabase_setup.sql（部署後可刪除）

git add .
git commit -m "init: TATI cost tracker"
git push origin main
```

### Step 5 — 部署到 Vercel

1. 前往 [vercel.com](https://vercel.com) 登入（用 GitHub 帳號）
2. 點 **Add New Project** → 選 `cost-tracker` repo
3. 不需要任何設定，直接點 **Deploy**
4. 部署完成後 Vercel 會給你一個網址，例：
   `https://cost-tracker-tati.vercel.app`

### Step 6 — 把網址給同仁

直接把 Vercel 網址傳給業務同仁，開啟即可使用 ✅

---

## 更新程式

只要 push 新的 commit 到 GitHub，Vercel 會**自動重新部署**，網址不變。

```bash
git add .
git commit -m "update: 新增欄位"
git push origin main
```

---

## 注意事項

| 項目 | 說明 |
|------|------|
| 資料存放 | Supabase 雲端資料庫（PostgreSQL） |
| 免費方案限制 | 500MB 儲存、50,000 requests/月，內部使用完全夠 |
| 權限控管 | 目前任何人有網址都可讀寫，如需登入保護請告知 |
| 備份 | Supabase 後台可手動匯出 CSV |
