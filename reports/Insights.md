# Dashboard Insights

> Based on the Superstore sample dataset (10,194 order lines, 5,111 orders, January 2023 to December 2026). This is sample data, not a real company, so these are observations about this dataset and not real market findings.

**How to read the numbers:** "Sales" and "Profit" are the values recorded in the dataset. "Margin" means profit divided by sales. An "order line" is one product row within an order. "Heavy discount" means a discount of 30% or more. Figures marked "about" or "roughly" were rounded from chart labels or worked out from the cards.

## Headline numbers

| Metric | Value |
|---|---|
| Total sales | 2.33M |
| Total profit | 292.30K |
| Profit margin | 12.56% |
| Total orders | 5,111 |
| Average order value | 455.20 |
| Order lines per order | 1.99 |
| Average discount | 15.54% |
| Order lines with a discount | 51.7% |
| Order lines with a heavy discount | 13.88% (1,415 lines) |

---

## 1. Sales Overview Dashboard


### Insight 1: Sales dipped in 2024, then grew strongly
- **What I see:** Yearly sales were about 494K (2023), 473K (2024), 614K (2025) and 746K (2026). That is a 4.3% fall in 2024, followed by growth of 29.8% in 2025 and 21.4% in 2026.
- **Why it matters:** The business is growing overall, but the 2024 dip shows growth is not guaranteed. Knowing what caused it would help avoid a repeat.
- **Check next:** Did the 2024 dip come from fewer orders or smaller orders?
- **Caution:** This is sample data, so the trend shows the analysis method and may not reflect a real business.

### Insight 2: Profit grew more steadily than sales
- **What I see:** Profit rose from about 51.7K in 2023 to 62.0K in 2024, 82.7K in 2025 and 95.9K in 2026. Margin improved from 10.5% in 2023 to 13.1% in 2024 and 13.5% in 2025, then slipped to 12.9% in 2026.
- **Why it matters:** Profit rose in 2024 even though sales fell, so the business earned more on each sale that year. The 2026 slip suggests growth in 2026 came with slightly lower profitability.
- **Check next:** Did discounts increase in 2026?

### Insight 3: Sales peak at the end of the year
- **What I see:** September to December bring 51.5% of total sales. The highest month is November 2026 (about 118K) and the average month is about 48K. The early months of each year are weakest.
- **Why it matters:** Half the year's sales come in four months, so stock, staffing and delivery capacity matter most from September to December.
- **Check next:** Is the late-year peak driven by particular categories?

### Insight 4: West and East bring over 60% of sales
- **What I see:** West leads with 31.8% of sales (about 740K), followed by East (29.7%), Central (21.6%) and South (16.8%). Sales per order are lowest in Central (about 427) and highest in South (about 477).
- **Why it matters:** The two largest regions carry most of the business. Central has both the lowest order value and, as page 2 shows, the lowest margin.
- **Check next:** Is South's smaller share caused by fewer customers or fewer orders per customer?

### Insight 5: Technology and Office Supplies earn the profit
- **What I see:** The three categories have similar sales: Technology 36.1%, Furniture 32.4% and Office Supplies 31.5%. Profit is very different. Technology brings about 50% of total profit and Office Supplies about 43%, while Furniture brings only about 7%.
- **Why it matters:** Furniture takes about a third of sales but earns very little. Its margin is 2.6%, against about 17% for the other two categories.
- **Check next:** Which Furniture products cause the low margin?

### Insight 6: Consumers bring half of sales
- **What I see:** Using the Segment slicer, Consumer brings 50.3% of sales, Corporate 30.8% and Home Office 18.9%.
- **Why it matters:** Marketing to consumers reaches the largest group, while Corporate buyers are a smaller but significant second segment.
- **Check next:** Does margin differ by segment?

---

## 2. Profitability and Discount Impact Dashboard


### Insight 1: Three sub-categories lose money
- **What I see:** Tables lose about 17.8K, Bookcases about 3.6K and Supplies about 1.2K. Copiers (56.1K), Phones (45.1K) and Accessories (41.9K) earn the most. Tables are the fourth-largest sub-category by sales (about 208K) yet lose money.
- **Why it matters:** High sales do not guarantee profit. Tables look like a strong product on the sales chart and a problem on the profit chart.
- **Check next:** Are Table losses caused by discounts, costs or both?

### Insight 2: Heavy discounts lose money almost every time
- **What I see:** Lines with no discount earn about 326.7K and lines with a 1-20% discount earn about 101.6K. Lines with a discount over 20% lose about 136.0K. All of those lines have a discount of 30% or more, with an average discount of about 58%. Of the 1,415 heavy-discount lines, 1,370 (about 97%) make a loss.
- **Why it matters:** The discount band chart is the clearest result in the dashboard. Heavy discounts account for about 72% of all loss-making lines (1,370 of 1,901).
- **Check next:** Do heavy discounts bring extra sales that offset the loss?
- **Caution:** The data shows that heavy discounts and losses go together, not that discounts alone cause the loss.

### Insight 3: Moderate discounts still make money
- **What I see:** Lines discounted by 1-20% earn about 26 profit per line, compared with about 66 for undiscounted lines.
- **Why it matters:** Discounting is not the problem in itself. The loss starts when discounts become deep, so a cap on discount size may protect profit without ending promotions.
- **Check next:** Does the 1-20% band stay profitable in every category? (Your Excel discount PivotTable shows total profit is positive up to a 20% discount and negative from 30%.)

### Insight 4: Central has the weakest margin and the heaviest discounting
- **What I see:** Central's margin is 7.92%, against 13.71% in East, 11.93% in South and 14.98% in West. Central's average discount is 24.10% and 27.71% of its lines have a heavy discount. West has the lowest discounts (10.89% average, 3.63% heavy) and the best margin.
- **Why it matters:** The regions rank in reverse order on discount and margin. Central's heavy-discount lines lose about 52.4K, which is more than Central's total profit of 39.9K.
- **Check next:** Why does Central discount so much more than the other regions?
- **Caution:** Regional managers are linked to regions in the data, so this is a regional pattern, not a verdict on any manager.

### Insight 5: Central's weakness goes beyond Furniture
- **What I see:** In the region and category matrix, Central's Furniture loses 2.8K (a margin of about -1.7%). Central's Office Supplies earn only about 9.0K, a margin of about 5.3%, while the other regions earn between about 16% and 24% on Office Supplies. Central's Technology is healthy, with a margin of about 19.8%.
- **Why it matters:** Fixing Furniture alone would not close Central's gap. Office Supplies, which has an average discount of about 25% in Central, needs attention as well.
- **Check next:** Which Office Supplies sub-categories drive the low margin in Central?

### Insight 6: Tables and Bookcases lose money on deep discounts
- **What I see:** Tables with a discount over 20% (178 lines) lose about 30.8K, while Tables at 20% or less (148 lines) earn about 13.0K. Bookcases with a discount over 20% (72 lines) lose about 11.3K, while those at 20% or less (160 lines) earn about 7.7K. 54.6% of all Table lines carry a heavy discount.
- **Why it matters:** Both products are profitable when discounts are moderate. Their overall loss comes from the deeply discounted lines.
- **Check next:** Who receives these heavy discounts, and under what conditions?

### Insight 7: Discounts do not explain every loss
- **What I see:** Binders have the highest average discount (36.9%) and still earn about 31.4K. Supplies lose about 1.2K with an average discount of only 7.6%, a margin of about -2.5%.
- **Why it matters:** The right response differs by product. Supplies need a pricing or cost review, not just a discount cap.
- **Check next:** What do Binders do differently? Their margin on undiscounted sales may be high enough to absorb the discount.
