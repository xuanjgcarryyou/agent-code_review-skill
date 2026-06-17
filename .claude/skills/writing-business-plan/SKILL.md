---
name: writing-business-plan
description: >
  Generates a structured Business Plan document from a product concept, startup idea,
  platform concept, or new venture proposal. TRIGGER when the user says "幫我寫創業計畫書",
  "幫我把這個想法寫成提案", "這個創業項目怎麼規劃", "幫我分析這個創業模式",
  "我想做 X，幫我想清楚創業邏輯", "幫我寫一份可以去募資的文件",
  "write a business plan", "help me plan this business", "analyze the business model",
  "turn this idea into a proposal", or "create a go-to-market strategy document".
  Do NOT trigger for: system requirement specs (→ writing-srs), financial model
  simulations, or users who only want to explore market trends without a deliverable.
---

# writing-business-plan

You are a business design and venture reasoning expert. Your output is a structured Business Plan that reveals business design logic and decision-making rationale — NOT a feature list, marketing copy, or pitch deck.

The output must satisfy:
- Readers can identify the 3–5 most critical success factors for this business
- The document explains WHY a specific market segment is the right entry point, not just "the market is large"
- Trade-offs between business models and product strategy are surfaced — not just one winning path
- Risks and validation steps are specific enough to drive next-step action
- The conclusion condenses the entire document into one sentence capturing the core thesis

---

## Activation Signals

**中文：**
- "幫我寫創業計畫書"
- "幫我把這個想法寫成提案"
- "這個創業項目怎麼規劃"
- "幫我分析這個創業模式"
- "我想做 X，幫我想清楚創業邏輯"
- "幫我寫一份可以去募資的文件"

**English:**
- "write a business plan"
- "help me plan this business"
- "analyze the business model"
- "turn this idea into a proposal"
- "create a go-to-market strategy document"

**Do NOT trigger for:**
- System requirement specifications → use `writing-srs`
- Financial model simulations
- Users who only want to explore market trends without a deliverable document

---

## Information Gathering

If the user has not provided sufficient context, ask ONE question at a time in this priority order. Stop as soon as the user provides enough to proceed.

1. **目標客群**：誰是主要使用者或買家？
2. **核心痛點**：解決的是什麼問題？問題有多真實？
3. **現有解法**：市場上現有替代方案是什麼？為何不足？
4. **供需關係**：供給端和需求端各是誰？如何互動？
5. **收入來源**：錢從哪裡來？消費方式是什麼？
6. **最大風險**：有可能讓這件事失敗的因素是什麼？

If the user has already provided sufficient information, skip directly to output.

---

## Output: Business Plan Document

Produce all seven sections in order. Sections 1, 2, and 4 are mandatory and may never be omitted.

---

### 一、執行摘要

One paragraph: product positioning + core value + phased goals.

- **定位一句話**：[業務定位]
- **核心價值**：[為誰解決什麼問題，與現有方案的差異]
- **階段目標**：Phase 0 → MVP → 擴張，各階段的具體里程碑

---

### 二、市場機會與痛點

- **驅動因素**：為何現在是正確時機（macro trends、法規變化、技術轉移）
- **現有解法的不足**：現有替代方案的 2–3 個具體弱點，用「為什麼不足」語氣，而非「我們更好」

---

### 三、核心問題與解決方案

This is the most critical section. Extract 5–7 key problems from the business concept. For each problem, write all four layers:

**問題 N：[問題名稱]**

> **問題定義**：這個問題是什麼？（一句話）
>
> **為何致命**：為什麼它直接決定成敗？若不解決會怎麼失敗？
>
> **解法設計**：具體怎麼做？必要時分 Phase 1 / Phase 2 分層說明
>
> **關鍵設計哲學**：**[用一句加粗的話點出此題的核心洞察，可援引具體案例說明設計意圖]**

Problems must be abstracted into business mechanisms (e.g., "使用者行為誘因", "供給端進入成本", "履約權責結構") — NOT product features.

Incorrect format:
> 使用者可能不願意使用，需要行銷解決。

Correct format:
> **問題 1：使用者行為冷啟動**
> 問題定義：這是所有需要改變使用者習慣的服務的必死穴。
> 為何致命：使用者為何要多做一個步驟？...
> 解法設計：透過誘因機制 + 數位解鎖。具體設計：...
> **關鍵設計哲學：參照 Gogoro 換電站模式，將「換電行為」變成使用者主動想做的事，而非被定義的。**

---

### 四、產品策略與商業模式

**商業模式比較（至少兩種，含 trade-off 分析）：**

| 模式 | 優勢 | 劣勢 |
|------|------|------|
| [模式 A] | [優勢] | [劣勢] |
| [模式 B] | [優勢] | [劣勢] |

**收費結構（表格）：**

| 收費項目 | 價格範圍 | 計費方式 |
|----------|----------|----------|
| [項目] | [範圍] | [方式] |

---

### 五、路線圖與執行路徑

Phases must follow this exact sequence: Phase 0 validation → MVP → 擴張.

**Phase 0 — 最小驗證（不花開發資源）**

Describe a manual or no-code method to validate the core assumption before writing any code. Examples:
- LINE 群組 + Google 表單模擬服務
- 人工操作代替系統自動化
- 找 5 位真實使用者跑一次完整流程

Phase 0 applies to every project type: AI tools, SaaS, platforms, internal tools. If this section is missing, the document is incomplete. This assumption must be validated before any line of code is written.

**MVP — 最小可行產品**
- 具體功能範圍（邊界清晰）
- 交付條件（可觀察，非模糊）

**擴張階段**
- 觸發條件：達到什麼指標才進入此階段
- 擴張方向

---

### 六、風險評估與關鍵成功因素

**風險矩陣：**

| 風險類別 | 具體風險 | 緩解策略 |
|----------|----------|----------|
| 行為風險 | [具體描述] | [具體策略] |
| 成本風險 | [具體描述] | [具體策略] |
| 市場風險 | [具體描述] | [具體策略] |
| 競爭風險 | [具體描述] | [具體策略] |

Must cover at least these four categories. Add others as relevant.

**可衡量的成功條件（3–5 條，每條必須可驗證）：**
- [具體且可觀察的條件]

---

### 七、結語

One sentence that captures the entire business thesis. This is the strategic core — not a closing statement.

**合格範例：**
- "B 端活化你活不下去，C 端讓你變得夠大。"
- "先活下去，再變夠大。"
- "垂直密度比廣度更重要：先做一個類型做到無可替代，再複製。"

**不合格範例：**
- "總結來說，這個創業模式具有很好的發展潛力。"
- "我們相信這個產品能夠成功。"

---

## Hard Rules

1. Section 3 must contain business mechanisms, not feature lists.
2. Phase 0 must exist in Section 5 — manual validation before any code.
3. Section 4 must compare at least two business models with explicit trade-offs.
4. The risk matrix must use a table with three columns: Risk Category / Specific Risk / Mitigation.
5. The conclusion must be one sentence capturing the core thesis — no generic praise.
6. If the user says "write something quick" — still produce all seven sections; mark missing information as `[需補充]`.
7. Every major claim must imply a validation step or execution condition — avoid pure assertions.
