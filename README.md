# CampusFest Sponsorship Growth Command Center — RISA Labs Growth APM Assignment (Challenge B)

**Candidate:** Vaibhav Jain — IIT (BHU) Varanasi  
**Selected Track:** Challenge B — Sponsorship Growth (*Maximize Pre-Festival Sponsorship Cash Collected*)  
**Chosen Tier-1 City:** Mumbai  
**Live Product Link:** https://risa-sponsorship-growth-center-omega.vercel.app/  
**GitHub Repository:** [*(Paste your GitHub repo URL here)* ](https://github.com/Vaibhavjain22/risa-sponsorship-growth-center) 

---

## 1. Deliverables Included in This Submission
1. **`Vaibhav_Jain_RISA_Growth_Strategy_3Slides.pdf`** — Strictly 3 landscape slides covering:
   - **Slide 1:** 2026 Mumbai Quantitative Sponsorship Cash Model (₹45.00L Base / ₹64.40L Stretch) & 2025 Forensic Audit.
   - **Slide 2:** 5 Ranked Strategic Bets using the RICE framework with explicit Double Down / Test / Reject calls and overlap reconciliation.
   - **Slide 3:** Experimentation Matrix (leading indicators, Scale/Change/Stop thresholds) & Command Center Insight-to-Action loop.
2. **`index.html` (+ `vercel.json`, `supabase_schema.sql`, `data/sponsor_dataset.json`)** — Fully functional, zero-build-step Sponsorship Growth Command Center with persistent live mutations and an embedded, grounded AI Growth Copilot trained on the intact original `Sponsor Dataset (1).xlsx`.
3. **`README.md`** — Complete documentation of data hygiene rules, sourced facts vs. assumptions, quantitative calculations, AI Copilot architecture & test suite, tools used, setup/deployment instructions, and known limitations.

---

## 2. Quick Start & Deployment Instructions

### Run Locally (5 Seconds — Zero Dependencies)
1. Unzip the submission folder.
2. Double-click **`index.html`** to open it directly in Chrome, Edge, or Safari.
   - All 10 sheets of `Sponsor Dataset (1).xlsx` are embedded intact inside `index.html`.
   - All live deal edits and newly created tasks persist automatically in `localStorage` across page reloads (click **`⚙ API / Reset` → Reset All Data** anytime to restore the original Excel snapshot).

### Deploy to Vercel (Free Live Link in 30 Seconds)
- **Via Vercel Drop:** Visit `vercel.com/drop` and drag this unzipped folder onto the page.
- **Via GitHub + Vercel:** Push all files in this folder to a public GitHub repository, import into Vercel, leave build settings blank (static HTML), and click **Deploy**.

### Optional: Enable Live Gemini 2.5 Flash Mode & Supabase Persistence
- **AI Copilot:** Works 100% out-of-the-box using a **Zero-Hallucination Deterministic Grounded Engine** that queries live mutated CRM state. To upgrade natural-language synthesis to **Gemini 2.5 Flash**, click **`⚙ API / Reset`** in the top navigation bar and paste a free Google AI Studio API key.
- **Supabase Cloud Persistence (Optional):** Run `supabase_schema.sql` in your Supabase SQL Editor if you want multi-browser team sync on top of browser persistence.

---

## 3. Data Hygiene & Auditing Rules (`Sponsor Dataset (1).xlsx`)

Every metric in both the 3-slide deck and the live dashboard enforces the source rules documented in the Excel `Read me` and `Field guide`:

| Data Hygiene Rule | Raw File Count | Audited Ground Truth | Implementation in Dashboard & Copilot |
| :--- | :--- | :--- | :--- |
| **Deduplicate import retries** | 953 interactions / 434 qual / 230 opp hist | **950** interactions / **433** qual / **228** opp hist | Deduplicates by `interaction_id` (`SI00001`, `SI00019`, `SI00110`), `history_id` (`BQ0003`; `OH00001`, `OH00015`). Interactive **Cleaned vs. Raw** toggle in header proves exact impact. |
| **Point-in-time IST snapshots** | Full range Jan 15 – Apr 20, 2025 | Zero future leakage (`<= YYYY-MM-DD 23:59:59+05:30`) | Global **As-Of Date (IST)** picker slices interactions, qualification history, opportunity history, and dated targets dynamically (e.g., Mar 15 snapshot shows 55 qualified, 17 confirmed, ₹15.05L). |
| **Latest full-state version** | Multiple status rows per entity | Latest `(effective_at, history_id)` per `brand_id` / `opportunity_id` | Prevents double-counting entities that moved across stages. |
| **Cash vs. In-Kind separation** | 24 confirmed partnerships = ₹22,40,000 | **20 Cash** = **₹20,00,000**; **4 In-Kind** = **₹2,40,000** | Strictly separates Cash KPI from In-Kind (`Harbor Beverages`, `Bramble Collective`, `Bramble Wellness`, `Bramble Threads` — all owned by Nisha Rao). |
| **Brand vs. Opportunity grain** | 58 opportunities | **57 unique brands** (`Beardo` has 2 opps: `O001` won ₹2L + `O002` lost ₹30k) | Tracks distinct brands separately from opportunity counts. |
| **Reported value ≠ bank cash** | `confirmed_value_inr` | Signed commitment only (no bank UTR receipt field) | Flagged in UI banner and enforced in AI Copilot uncertainty rules. |
| **Observational activations** | 3 links (`Beardo→C03`, `Mosaic→C04`, `Maple→C07`) | Association only — no causal proof of visitor uplift | Explicitly labeled observational in Diagnostics tab and AI Copilot. |

---

## 4. Key Forensic Findings from 2025 Historical Data (As of 2025-04-20)

| Sponsor Campaign (ID) | Channel | Owner | Attempts | Brands Reached | Qualified | Opps | Won (Cash / In-Kind) | Confirmed Cash (₹) | Open Stuck (₹) | Verdict |
| :--- | :--- | :--- | ---: | ---: | ---: | ---: | :---: | ---: | ---: | :--- |
| **Creator Network Referrals (`SC05`)** | introduction | Nisha Rao | 21 | 19 | 15 | 9 | **9** (8 / 1) | **₹7,25,000** | ₹0 | **SCALE** |
| **Warm Partner Introductions (`SC02`)** | introduction | Riya Kapoor | 9 | 8 | 8 | 9 | **8** (6 / 2) | **₹6,40,000** | ₹0 | **SCALE** |
| **Partner Interest Form (`SC04`)** | web_inbound | Kabir Shah | 18 | 17 | 13 | 7 | **7** (6 / 1) | **₹6,35,000** | ₹0 | **SCALE** |
| **Brand Leader LinkedIn (`SC03`)** | linkedin | Riya Kapoor | 54 | 37 | 10 | 12 | **0** | ₹0 | ₹5,30,000 | **FIX / PIVOT** |
| **Brand Discovery Email (`SC01`)** | email | Kabir Shah | 224 | 91 | 7 | 11 | **0** | ₹0 | ₹4,90,000 | **STOP / KILL** |
| **Past Conversation Revival (`SC06`)** | email | Kabir Shah | 44 | 20 | 7 | 10 | **0** | ₹0 | ₹4,20,000 | **STOP / PIVOT** |
| **TOTAL** | — | — | **370** | **180** | **60** (Goal 55) | **58** | **24** (Goal 28) | **₹20,00,000** | **₹14,40,000** | — |

**Four Root Causes of the 4-Deal Shortfall:**
1. **Zero-Close Cold Wall:** `SC01`, `SC03`, and `SC06` consumed **322 of 370 attempts (87.0%)** for **0 wins**, stranding **26 open deals (₹14.40L)** past the event date (including 8 deals / ₹7.20L in `negotiating`).
2. **18 Untapped Qualified Brands:** 18 brands reached `qualified` status with **zero opportunity ever created** — 12 of them sitting in our best channels (`SC05` Creator Referrals: 6, `SC04` Partner Interest Form: 6).
3. **15 Non-Qualified Pipeline Opps:** 15 open/lost opportunities belong to brands whose qualification status is `dormant` (6), `engaged` (6), or `unqualified` (3) — 100% cold-sourced.
4. **Late-Signing Collection Risk:** 2 cash deals (`Mosaic Mobility` ₹1.50L on Apr 2; `Bramble Living` ₹1.05L on Mar 31) closed `<14` days before the April 12 festival.

---

## 5. Sourced Facts vs. Strategic Assumptions (2026 Mumbai Model)

| Dimension | Sourced Fact (`Sponsor Dataset (1).xlsx`) | Strategic Assumption (2026 Mumbai Plan) |
| :--- | :--- | :--- |
| **Deal Cycle Time** | Mean **10.2 days** (median 10.1d) from Opp Created → Confirmed; **15.9 days** from First Touch → Confirmed. | Mumbai in-person BKC/Lower Parel access maintains 14–18d warm close cycles despite higher deal sizes. |
| **Average Cash Deal Size** | 2025 avg cash deal = **₹1,00,000** (range ₹50k–₹2.00L; Personal Care top deal = ₹2.00L). | Mumbai Tier-1 HQ WTP + Agency bundles lift blended cash deal to **₹1,56,250 (Base)** and **₹1,75,000 (Stretch)**. |
| **Pre-Fest Cash Collection** | `confirmed_value_inr` is commitment only; 2 of 20 cash deals closed `<14` days pre-fest. | Unguarded 2025 effective pre-fest collection estimated at **80% (₹16.00L)**; 50/50 payment milestones + T-21 hard cutoff lift collection to **90% (Base)** and **92% (Stretch)**. |
| **In-Kind Policy** | 4 of 24 deals (16.7%, ₹2.40L) were in-kind (100% under Nisha Rao). | Cap in-kind ≤15% of total deals as budget offsets, excluded strictly from Cash KPIs. |
| **Team Capacity** | 3 closing AEs (`Riya`, `Nisha`, `Meera`) + 1 sourcing lead (`Kabir`). | 4-person team (1 Lead + 3 AEs) over 12 weeks closes 32 Base deals (**0.89 closes/AE/wk**) or 40 Stretch deals (**1.11 closes/AE/wk**). |

---

## 6. Complete Funnel & RICE Reconciliation

### Slide 1 Funnel Verification
- **Base Case:** `180 Prospects → 79 Conversations (43.9%) → 57 Proposals (72.2%) → 32 Signed Cash Deals (56.1%)`
  - Segment Cash Signed: `(9 × ₹2.50L) + (8 × ₹1.60L) + (6 × ₹1.25L) + (9 × ₹0.80L) = ₹22.50L + ₹12.80L + ₹7.50L + ₹7.20L = ₹50.00 Lakh`
  - Pre-Fest Cash Collected (`90%`): `₹50.00L × 0.90 = ₹45.00 Lakh`
- **Stretch Target:** `210 Prospects → 100 Conversations (47.6%) → 74 Proposals (74.0%) → 40 Signed Cash Deals (54.1%)`
  - Segment Cash Signed: `(12 × ₹2.75L) + (10 × ₹1.70L) + (8 × ₹1.50L) + (10 × ₹0.80L) = ₹33.00L + ₹17.00L + ₹12.00L + ₹8.00L = ₹70.00 Lakh`
  - Pre-Fest Cash Collected (`92%`): `₹70.00L × 0.92 = ₹64.40 Lakh`

### Slide 2 RICE Prioritization & Reconciliation
Formula: `RICE = (Qualified Deals Influenced × Cash Leverage Impact [1–3] × Confidence [%]) / Effort [Person-Months]`

| Rank | Bet | R | I | C | E | RICE | Gross → Net Cash | Budget | Decision |
| :---: | :--- | ---: | ---: | ---: | ---: | ---: | :---: | ---: | :--- |
| **1** | Cash-First Deal Architecture (T-21 + 50/50 + 24h SLA) | 40 | 2.5 | 95% | 1.0 | **95.0** | ₹5.80L → **+₹5.50L** | ₹15,000 | **DOUBLE DOWN** |
| **2** | Alumni & Past-Sponsor Warm Intro Blitz (Mumbai) | 35 | 3.0 | 90% | 1.5 | **63.0** | ₹12.50L → **+₹11.50L** | ₹30,000 | **DOUBLE DOWN** |
| **3** | Mumbai Media-Agency Multi-Brand Bundles | 28 | 3.0 | 80% | 2.0 | **33.6** | ₹10.00L → **+₹9.00L** | ₹35,000 | **DOUBLE DOWN** |
| **4** | Creator-Bundled D2C Sampling & Activation Packs | 18 | 2.0 | 70% | 2.0 | **12.6** | ₹3.75L → **+₹3.00L** | ₹40,000 | **TEST & CAP** |
| **5** | High-Volume Cold Email & LinkedIn Blasts | 10 | 1.0 | 30% | 3.0 | **1.0** | ₹2.50L → **₹0** | ₹0 | **REJECT / KILL** |

- **Exact Reconciliation:** `₹16.00L (2025 Effective Baseline Cash) + ₹29.00L (Funded Bets #1–#4 Net) = ₹45.00 Lakh (Exact Base Target)` on `₹1,20,000` enablement budget (`24.2×` cash leverage).

---

## 7. Embedded AI Copilot Architecture & Verification Test Suite

The AI Copilot is built directly into the right-hand command drawer and reads from the **live reactive analytics engine** (`computeAnalytics()`), meaning every deal mutation, date-picker change, or raw/clean toggle updates Copilot outputs immediately.

### Complete Insight-to-Action Workflow & Test Cases Verified
1. **Diagnostic Accuracy:** *"Why did we miss our 28 confirmed partnership goal?"* → Cites exact live numbers (`24/28`, `₹20.00L cash`, `₹2.40L in-kind`, `322` cold attempts → `0` wins, `18` untapped qualified brands, `15` non-qualified opps, `2` late cash deals).
2. **Time-Travel Integrity:** Set top-bar date to **`2025-03-15`** and re-ask → Reports `55/55` qualified brands and `17/28` confirmed deals (`₹15.05L`) with zero April data leakage.
3. **Live Data Mutation Check:** Edit `O002` (Beardo) or convert an untapped brand in **Tab 3 (Live Pipeline & Deals)** to `partner_confirmed` (`cash`) → Dashboard KPIs, charts, and AI Copilot *"Tell me about Beardo"* update instantaneously and persist after browser refresh.
4. **Confirmed Execution Workflow:** Ask *"Recommend how to recover cash from untapped qualified brands and create a task"* → Copilot separates **Evidence** (`12` warm untapped brands) from **Assumptions** (`60%` close rate × avg cash deal), renders a **Confirmation Card**, and writes the task to **Tab 4 (Campaigns & Execution)** only after clicking Confirm.
5. **Honest Handling of Uncertainty (Missing Data):**
   - *"Which sponsor wired cash into our bank account first?"* → Explicitly refuses, citing that `confirmed_value_inr` is a reported commitment, not bank UTR receipt proof.
   - *"Did Beardo's activation cause higher festival attendance?"* → Refuses causal claim, citing observational-only activation metadata.
   - *"What is the CAC or Mumbai HQ headcount of our sponsors?"* → States clearly that outreach INR spend and HQ city/revenue fields are absent from the schema.

---

## 8. Tools Used & Transparency
- **Data Analysis & Verification:** Python (`pandas`, `numpy`) used to audit all 10 sheets of `Sponsor Dataset (1).xlsx`, detect all 6 duplicate rows, verify cycle times, and reconcile Slide 1 & Slide 2 math.
- **Web App Stack (100% Free Tier):** React 18, Tailwind CSS, Chart.js 4, vanilla client-side deterministic analytics engine + optional Google AI Studio **Gemini 2.5 Flash** REST integration (`vercel.json` ready for Vercel Hobby free plan; `supabase_schema.sql` ready for Supabase free tier).
- **Slide Generation:** HTML/CSS rendered via WeasyPrint and verified at strictly 3 landscape pages using `pypdf`.

---

## 9. Known Limitations & Next Production Iterations
1. **Browser-Local Persistence by Default:** To guarantee zero-friction offline and Vercel demo reliability without requiring reviewer authentication, edits persist in `localStorage` out-of-the-box; connecting the provided `supabase_schema.sql` enables multi-user cloud persistence.
2. **Bank Settlement Ledger:** Because `Sponsor Dataset (1).xlsx` lacks invoice/UTR fields, pre-festival cash collection percentages (80% baseline / 90% base / 92% stretch) are modeled assumptions; production deployment should integrate Razorpay/NEFT webhook reconciliation.
3. **Linear Pipeline Elasticity:** What-if cash recovery assumes constant average deal size across untapped qualified brands; real enterprise negotiations exhibit non-linear discounting near T-14.
