# Duolingo, Inc. — research stage

**Valuation date:** November 24, 2026, based on the local shell date in America/Chicago.

## Security and scope

The security to value is **Duolingo, Inc. Class A common stock**, ticker **DUOL**, listed on the Nasdaq Stock Market. This is an ordinary U.S. common share, not an ADR or ADS. Class B shares are unlisted, have 20 votes per share, and convert one-for-one into Class A; their economic rights are otherwise identical. Class B shares therefore belong in the Class A-equivalent valuation denominator. [S1](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm) [S3](https://www.sec.gov/Archives/edgar/data/1562088/000162828026025728/duol-20260417.htm)

Duolingo reports under U.S. GAAP in **U.S. dollars**, so no foreign-currency translation is required.

Notation used below:

- **S** — sourced from a primary filing.
- **D** — derived from sourced inputs.
- **J** — research-stage judgment.
- Financial amounts are **USD millions**, except per-share and user figures.

## Central findings

Duolingo is a single-segment, consumer-oriented learning platform whose economics are increasingly subscription-driven. TTM subscription revenue was $1.021 billion, 86.4% of total revenue. The free product supplies the user funnel, advertising inventory, learning data, and word-of-mouth distribution; Super Duolingo and the higher-priced, AI-enabled Duolingo Max monetize part of that audience.

The operating record shows strong scale but also a meaningful change in current growth composition:

- FY2024 and FY2025 revenue grew 40.8% and 38.7%, respectively.
- Q3 2026 revenue grew 14%, while DAUs grew 29%, MAUs 13%, paid subscribers 14%, and subscription bookings 16%. Management said both subscription volume and price helped bookings.
- Q3 DAU growth therefore ran well ahead of monetization growth. This is an observation, not a forecast; the missing cohort, churn, price, and Max-mix data prevent deciding whether the gap is temporary or structural. [S1](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm)

The balance sheet is unusually strong: $1.484 billion of cash and marketable investments at September 30, 2026, no funded debt, and positive operating cash flow. However, reported cash flow is not equivalent to clean owner earnings. TTM operating cash flow included a $75.9 million working-capital source and $156.6 million of noncash SBC; SBC exceeded TTM operating income.

The evidence supports present advantages in brand-led distribution, scale, shared infrastructure, data-driven experimentation, and learning habit formation. None eliminates competition: the company itself describes switching costs and entry barriers as low, relies heavily on Apple and Google, and uses third-party cloud and AI infrastructure.

## Financial baseline and calculations

### TTM bridge

TTM is the twelve months ended September 30, 2026:

> FY2025 − nine months ended September 30, 2025 + nine months ended September 30, 2026.

| Line | FY2025 input | Less 9M 2025 | Plus 9M 2026 | TTM result |
|---|---:|---:|---:|---:|
| Revenue | 1,037.589 | (754.721) | 899.428 | **1,182.296** |
| Operating income | 135.570 | (92.116) | 102.668 | **146.122** |
| Net income | 414.065 | (372.111) | 103.783 | **145.737** |
| R&D expense | 306.323 | (226.767) | 282.917 | **362.473** |
| D&A | 14.391 | (10.583) | 12.718 | **16.526** |
| PP&E capex | 18.096 | (7.369) | 18.001 | **28.728** |
| Capitalized software/intangibles | 9.303 | (6.484) | 8.718 | **11.537** |
| Cash acquisitions | 33.100 | (33.100) | 5.006 | **5.006** |
| SBC | 137.437 | (101.175) | 120.334 | **156.596** |
| Operating cash flow | 387.823 | (280.545) | 328.475 | **435.753** |
| Working-capital cash source | 52.997 | (39.133) | 62.040 | **75.904** |

Working-capital investment is shown as the negative of the cash-flow contribution from deferred revenue, receivables, deferred contract costs, prepaids, accounts payable, and accrued current liabilities. Thus, TTM working-capital investment was **negative $75.904 million**, meaning working capital supplied rather than consumed cash. Income-tax and noncurrent operating changes are excluded.

TTM free cash flow before acquisitions was:

> $435.753 million OCF − $28.728 million PP&E capex − $11.537 million capitalized software/intangibles = **$395.488 million**.

This equals a 33.45% reported FCF margin, but it includes the working-capital source and the benefit of adding back $156.596 million of SBC. [S1](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm) [S2](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm)

The calculations and all inputs are preserved in [01-research-baseline.ps1](</C:/Users/Dylan/projects/company-reports/DUOL/DUOL-20261125T035124Z-dac1/workings/01-research-baseline.ps1>), which passed a decimal-arithmetic check before running.

### Earnings quality and exceptional items

| Item | Evidence and treatment |
|---|---|
| 2025 deferred-tax valuation-allowance release | The 2025 10-K reports a **$256.728 million** one-time release. Mechanical FY2025 net income excluding it is $414.065 − $256.728 = **$157.337 million**, but this is not a fully normalized result because other discrete tax and SBC effects remain. |
| Tax disclosure disagreement | The 2026 Q3 comparative disclosure describes the Q3 2025 one-time benefit, net of a return-to-provision adjustment, as **$222.7 million**, while the FY2025 10-K calls the annual valuation-allowance release/one-time benefit **$256.7 million**. The figures use differing period/adjustment descriptions and should not be treated as interchangeable. |
| Founder-award modification | In 2026 Duolingo reversed **$8.2 million** of previously recognized SBC after modifying one founder’s final two award tranches. Founder awards produced a net **$4.1 million benefit** in the first nine months of 2026 versus $9.8 million expense in the prior-year period. The reversal temporarily increased operating income. |
| Legal settlement provision | Duolingo accrued approximately **$5.0 million** in 2026 for unspecified proposed legal settlements, with the remainder expected to be insured. The underlying matters and total insured obligation were not disclosed. |
| Software impairment | Nine-month 2026 expense included a **$2.134 million** impairment of an internal-use software project that was abandoned before launch. |
| Acquisition-related costs | Derived TTM transaction/integration costs were **$0.310 million** and earn-out costs **$1.412 million**. Cash acquisition spending was separately $5.006 million. |

The tax benefit is the principal reason FY2025 net income cannot be compared directly with other periods. The TTM bridge subtracts the first nine months of 2025, removing the reported Q3 tax event from the algebra, although any subsequent year-end tax true-ups remain embedded in Q4 2025. [S1](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm) [S2](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm)

## Revenue model and operating drivers

### Revenue streams

| Revenue stream | TTM revenue | TTM mix | What drives it |
|---|---:|---:|---|
| Subscriptions | 1,021.214 D | 86.4% | Paid-subscriber volume, renewal, pricing, family plans, and mix between Super and higher-priced Max. Most subscriptions are monthly or annual and annual receipts are initially deferred. |
| Advertising | 82.707 D | 7.0% | Free-user scale, lesson frequency, impressions, targeting, ad-network demand, and the amount of advertising tolerated without harming engagement. |
| Duolingo English Test | 41.563 D | 3.5% | Tests purchased, test price, immigration and international-study demand, and institutional acceptance. |
| In-app purchases | 32.879 D | 2.8% | One-time purchases such as Streak Freezes and Timer Boosts. Nine-month 2026 IAP revenue fell 25%. |
| Other | 3.933 D | 0.3% | Minor miscellaneous revenue. |
| **Total** | **1,182.296 D** | **100.0%** |  |

TTM stream calculations use the same bridge. For example, subscription revenue is $873.442 million − $631.156 million + $778.928 million = $1,021.214 million. Advertising is $79.725 million − $59.504 million + $62.486 million = $82.707 million. [S1](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm) [S2](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm)

Math, Music, and Chess share the main application and infrastructure. The company said Math and Music had not produced material revenue through FY2025; no separate revenue or cost data are reported for these subjects.

### User and unit indicators

For Q3 2026:

| Indicator | Result | Classification and limitation |
|---|---:|---|
| MAUs | 153.1 million | S; average monthly users during the quarter |
| DAUs | 64.9 million | S; average daily users during the quarter |
| Paid subscribers | 13.1 million | S; period-end paying accounts; excludes free trials and non-paying family members |
| DAU/MAU | 42.39% | D: 64.9 ÷ 153.1 |
| Paid subscribers/MAU | 8.56% | D: 13.1 ÷ 153.1; mixes a period-end stock with quarterly average MAUs |
| Q3 subscription revenue | $269.985 million | S |
| Annualized subscription revenue/ending paid subscriber | **$82.44** | D: $269.985 × 4 ÷ 13.1; a rough run-rate, not disclosed ARPU |
| Q3 subscription bookings/ending paid subscriber | **$21.25** | D: $278.368 ÷ 13.1; also uses an ending-period denominator |
| Q3 gross margin | **72.86%** | D: $225.132 gross profit ÷ $309.007 revenue |

Duolingo does not disclose subscriber churn, renewal rates, customer-acquisition cost, cohort lifetime value, revenue or gross margin by Super versus Max, or gross margin per revenue stream. Consequently, the available per-subscriber figures cannot establish customer lifetime economics.

The Q3 gross-margin improvement to 72.9% was attributed mainly to lower feature-based AI costs. In FY2025, gross margin had declined to 72.2% because of higher AI costs and a shift toward lower-margin advertising. This demonstrates that AI can improve the product while remaining a variable cost and margin risk. [S1](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm) [S2](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm)

The user figures are generated by Duolingo’s own analytics platform, have not been independently validated, and can be affected by methodology changes and mobile-device behavior.

## Customers, geography, suppliers, and distribution

The customer base is highly dispersed among individual users, test takers, and advertising networks; no individual end customer is identified as a material concentration.

FY2025 revenue was 38% U.S. and 62% rest of world. The U.S. share declined from 45% in 2023 to 42% in 2024 and 38% in 2025, indicating that international revenue grew faster. No country other than the United States contributed more than 10% of revenue. [S2](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm)

Supplier and distribution concentration is much higher:

- Apple, Google, and Stripe processed 59.8%, 23.1%, and 11.8% of nine-month 2026 revenue, respectively.
- Mobile applications are almost entirely distributed through Apple and Google.
- Duolingo generally pays Apple or Google 15%–30% of transactions processed through their in-app systems.
- Apple and Google agreements are generally terminable without cause on 30 days’ notice where local law allows.
- AWS and Google Cloud host significant parts of the service; an AWS us-east-1 outage took Duolingo offline for more than 12 hours in October 2025.
- At December 2025, contractual commitments included $44.4 million due within one year for hosting, web services, and AI. [S1](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm) [S2](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm)

The platform owners therefore exert meaningful bargaining power over distribution, payment economics, data access, and app approval.

## Industry position and competition

There is no reliable primary-source dollar estimate of the global online language-learning market in the filings. Duolingo repeats a HolonIQ estimate of approximately two billion potential language learners, but does not provide the underlying methodology. This is a secondhand market estimate and should not be used as a precise TAM.

Duolingo describes itself as the world’s most popular language-learning app and the top-grossing Education application on Apple and Google. The observable support is its 153.1 million Q3 2026 MAUs, 64.9 million DAUs, 13.1 million paying subscribers, and over 250 language courses. The ranking itself remains a management assertion rather than an independently validated figure in this research.

The industry is fragmented across language apps, human tutors, classrooms, textbooks, audio/video content, social platforms, chatbots, general-purpose AI, and translation tools. Duolingo’s 10-K expressly describes switching costs and entry barriers as low and estimates that thousands of free language-learning applications exist. General-purpose conversational AI and increasingly capable translation products can both compete with and supply Duolingo.

For the English Test, UNESCO reports 7.3 million internationally mobile higher-education students, more than three times the 2000 level. That is relevant to the demand pool for English proficiency testing, but it is not the size of the test market. [S4](https://www.iesalc.unesco.org/en/publication/higher-education-global-trends-report)

Duolingo reported that more than 6,100 educational programs accepted the English Test at December 2025, including more than 5,300 higher-education programs. Institutions have also rescinded acceptance in the past, and immigration or international-student policy can directly affect testing demand.

## Management, incentives, and governance

Luis von Ahn co-founded Duolingo and has been CEO since 2011; he is also board chair. The CEO is the chief operating decision maker and allocates resources using consolidated net income supplemented by disaggregated revenue information. The operating model is product-led: Duolingo reported nearly two billion exercises completed daily and hundreds of A/B tests each quarter. [S2](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm)

Gillian Munson became CFO in February 2026 after serving on Duolingo’s board and chairing its audit committee. She succeeded Matthew Skaruppa. [S3](https://www.sec.gov/Archives/edgar/data/1562088/000162828026025728/duol-20260417.htm)

Governance is founder-controlled:

- As of the April 7, 2026 proxy record date, von Ahn held 40.0% of voting power and co-founder Severin Hacker held 35.8%.
- Directors and executive officers collectively held 76.0% of voting power.
- Class B shares carry 20 votes each versus one vote for Class A.
- The board is classified into three classes.

This structure can support long-duration investment but leaves public Class A holders with limited influence over management replacement, compensation, acquisitions, or capital allocation. The co-founders’ 1.8 million original performance awards and ongoing RSU issuance also make dilution and SBC an economic issue, not merely an accounting presentation.

## Capital structure and dilution

At September 30, 2026 Duolingo held:

- Cash and equivalents: **$1,239.607 million**
- Short-term investments: **$134.294 million**
- Long-term investments: **$110.120 million**
- Total cash and marketable investments: **$1,484.021 million D**
- Restricted cash: a further $2.735 million, excluded from the figure above
- Funded debt: **none identified**

Short-term investments mature within one year and long-term investments within one to five years. [S1](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm)

Operating leases are not funded debt, but are contractual claims on cash:

- September 2026 noncurrent operating-lease liability: $84.216 million; the current portion is embedded in accrued liabilities.
- At December 2025, the lease liability’s present value was $100.983 million.
- Undiscounted December 2025 commitments were $137.818 million: $13.931 million in 2026, $15.969 million in 2027, $14.606 million in 2028, $15.053 million in 2029, $14.217 million in 2030, and $64.042 million thereafter.

The February 2026 repurchase authorization was $400 million. Through September, Duolingo had spent $76.7 million on 743,000 shares at an average $103.21, leaving $323.3 million authorized. This partly offsets, but does not eliminate, employee-equity issuance.

### Share denominator

As of November 3, 2026:

- Class A shares: 40.779003 million
- Class B shares: 6.399257 million
- Basic Class A-equivalent shares: **47.178260 million D**

Q3 weighted-average shares were 46.879 million basic and 49.930 million diluted, implying 3.051 million incremental diluted shares. Applying that reported incremental dilution to the November 3 basic count gives a **current diluted estimate of 50.229 million Class A equivalents D**.

A gross alternative is 47.178 million basic + 2.638 million September RSUs + 0.482 million September options = **50.298 million** before treasury-stock treatment. The difference is small because the options’ average exercise price is low, but the exact diluted count depends on market or modeled share price. Both estimates may have changed with grants, releases, exercises, or repurchases after September 30 and exclude founder awards whose performance conditions remain unmet. [S1](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm)

## Legal and regulatory factors

- **Securities litigation:** On October 7, 2026, a putative shareholder class action was filed in federal court in Pennsylvania alleging Exchange Act Sections 10(b) and 20(a) violations. It seeks unspecified damages and fees. Duolingo recorded no accrual and intends to defend the claim. The filing separately states that the company is not party to a material legal proceeding, indicating management did not classify the action as material at filing date.
- **Other settlements:** The $5.0 million proposed-settlement accrual lacks enough disclosure to establish the underlying conduct, total settlement amount, or continuing compliance cost.
- **Privacy and minors:** GDPR, U.S. state privacy laws, COPPA, the U.K. Children’s Code, age-assurance rules, and China’s minor-protection rules can constrain collection, personalization, social features, and advertising.
- **AI:** Model accuracy, bias, training-data rights, generated-content IP, privacy, cost, and reliance on third-party models can affect both product quality and margins. AI regulation is evolving across the U.S., EU, China, and individual U.S. states.
- **English Test:** Institutional acceptance and immigration/student-mobility rules can materially change demand. Loss of confidence in test validity or security could cause institutions to withdraw acceptance.
- **App-store rules:** Changes to platform commissions, recurring-subscription rules, app approval, data access, or alternative-payment requirements could materially alter revenue and gross margin.

## Sources and limitations

- **S1 — SEC / Duolingo, Inc.,** [Form 10-Q for the quarter ended September 30, 2026, filed November 4, 2026](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm). Exact locations: cover page p.1; financial statements pp.5–11; Notes 1 and 4–13 pp.12–23; MD&A pp.23–36; Legal Proceedings and Risk Factors p.39. Retrieved November 24, 2026.
- **S2 — SEC / Duolingo, Inc.,** [Form 10-K for the year ended December 31, 2025, filed February 27, 2026](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm). Exact locations: Business pp.6–12; Risk Factors pp.15–40; MD&A pp.58–75; financial statements pp.83–87; Notes 1, 4–11 and 13, pp.88–110. Retrieved November 24, 2026.
- **S3 — SEC / Duolingo, Inc.,** [2026 definitive proxy statement, filed April 17, 2026](https://www.sec.gov/Archives/edgar/data/1562088/000162828026025728/duol-20260417.htm). Exact locations: voting rights pp.4–5; directors pp.9–13; executive officers pp.20–21; compensation process pp.35–36; beneficial ownership pp.59–60. Retrieved November 24, 2026.
- **S4 — UNESCO International Institute for Higher Education in Latin America and the Caribbean,** [2026 Higher Education Global Trends Report page](https://www.iesalc.unesco.org/en/publication/higher-education-global-trends-report). Exact location: “269 million enrolled students” and “7.3 million mobile students” key-indicator panels. Retrieved November 24, 2026.

Principal limitations are the absence of cohort retention, churn, CAC, Max mix, product-level margins, revenue by new subject, and independently validated user metrics. Duolingo reports only one segment, preventing product-level operating-profit analysis. Industry market-size evidence is particularly weak: the issuer’s two-billion-learner figure is based on an outside estimate whose methodology was not available here.

## Baseline

| Line | Trailing twelve months | Latest fiscal year: 2025 | Prior fiscal year: 2024 | Two fiscal years ago: 2023 |
|---|---:|---:|---:|---:|
| Revenue | **1,182.296 D** | 1,037.589 S | 748.024 S | 531.109 S |
| Operating income (loss) | **146.122 D** | 135.570 S | 62.595 S | (13.259) S |
| Net income | **145.737 D** | 414.065 S | 88.574 S | 16.067 S |
| R&D expense | **362.473 D** | 306.323 S | 235.298 S | 194.352 S |
| D&A | **16.526 D** | 14.391 S | 10.854 S | 7.095 S |
| PP&E capex | **28.728 D** | 18.096 S | 12.116 S | 3.191 S |
| Working-capital investment; negative is a cash source | **(75.904) D** | (52.997) D | (70.758) D | (35.162) D |
| Stock-based compensation | **156.596 D** | 137.437 S | 110.477 S | 95.221 S |
| Capitalized software and purchased intangibles | **11.537 D** | 9.303 S | 9.024 S | 10.493 S |
| Cash acquisitions | **5.006 D** | 33.100 S | 6.595 S | — S |
| Operating cash flow | **435.753 D** | 387.823 S | 285.513 S | 153.614 S |
| Free cash flow before acquisitions | **395.488 D** | 360.424 S | 264.373 S | 139.930 D |

## Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Duolingo — single reportable segment | Time-based Super and Max subscriptions; advertising shown to free users; one-time English Test fees; virtual-goods IAPs; minor other revenue. CEO allocates resources on consolidated net income plus revenue detail. | **1,037.589 S** | **748.024 S** | **135.570 S** |
| Unallocated costs | None separately reported. All R&D, sales and marketing, G&A, and cost of revenue are included in the single segment. | — | — | — |

The operating-income figure above is consolidated GAAP operating income, not a separately disclosed segment-profit measure.

## Moats

| Item | Segment (or whole company) | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Brand and organic distribution | Whole company | Strategic position | Lowers reliance on paid acquisition, replenishes the free-user funnel, and supports conversion and advertising inventory. | A globally recognized character/brand, large active community, user-created memes and content, and years of word-of-mouth distribution. | Sustained reputational damage, engagement decline, loss of cultural relevance, or paid marketing becoming the dominant source of retained users. The company admits low entry barriers and increased marketing spending. | **Structural J**, but requires continued product relevance |
| User scale and shared platform | Whole company | Cost and scale | Spreads content, experimentation, engineering, and infrastructure across 153.1 million MAUs; supports a free product and reuse across language, Math, Music, Chess, and the English Test. | Large installed audience, common infrastructure, and substantial existing curriculum and product tooling. | AI, app-store, hosting, or support costs scale as fast as usage; competitors achieve comparable reach; or new subjects require separate infrastructure without monetizing. | **Structural J** |
| Learning data and experimentation engine | Whole company | Scarce resources and know-how | Improves personalization, lesson difficulty, engagement, efficacy, and product-development speed. | Nearly two billion exercises completed daily, hundreds of quarterly A/B tests, proprietary analytics, and accumulated language/cognitive-science expertise. | General-purpose models make proprietary data less valuable; privacy rules constrain use; third-party AI captures the economics; or testing stops producing measurable engagement/learning gains. | **Outcome-dependent J** |
| Habit, streaks, progress, and social engagement | Duolingo App | Customer captivity | Encourages frequent return, raises DAU/MAU, and creates repeated opportunities to convert or advertise. | Accumulated progress, streak identity, leagues, reminders, characters, and social comparison create behavioral rather than contractual switching friction. | Competitors offer more compelling practice, users can transfer or disregard progress, notifications lose effectiveness, or learning efficacy disappoints. Duolingo expressly says switching costs are low. | **Outcome-dependent J** |
| English Test institutional acceptance | English Test within single segment | Legal and regulatory position | Acceptance creates test-taker demand and makes the product harder for an unknown test to displace. | More than 6,100 accepting programs, accumulated validity/security work, adaptive testing, and institutional familiarity. | Material institutions or governments withdraw recognition, test integrity is questioned, immigration/student flows decline, or competing tests match convenience and acceptance. | **Outcome-dependent J** |

Trademarks, copyrights, domains, and two disclosed test-related patent applications protect particular assets but do not constitute a broad technology monopoly. They are therefore not counted as a separate company-wide moat.

## Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| Can monetization keep pace with engagement? | Q3 2026 DAUs grew 29%, but paid subscribers 14%, subscription bookings 16%, and revenue 14%. Paid subscribers were about 8.56% of MAUs. | Subscriber conversion and churn by cohort/geography; renewal rates; bookings split between price, new subscribers, and renewals; family-plan economics. |
| What are Duolingo Max’s incremental economics? | Max is higher-priced and AI-enabled; AI costs hurt FY2025 gross margin, while lower feature-based AI costs helped Q3 2026. No Max mix, retention, ARPU, or product gross margin is disclosed. | Max subscribers, realized price, incremental retention/conversion, inference cost per user, and Max gross margin. |
| How much of user growth is still organic? | Duolingo retains a strong word-of-mouth model, but nine-month 2026 advertising expense rose to $84.4 million from $62.7 million. The company does not disclose organic acquisition or CAC. | Organic versus paid new/reengaged users, retained-user CAC, payback period, and geographic marketing efficiency. |
| What is steady-state dilution and SBC? | TTM SBC was $156.6 million, 13.25% of revenue and greater than operating income. September RSUs outstanding were 2.638 million, with $375.8 million of unrecognized RSU expense over about three years. | Annual grant policy, expected forfeitures, net-share settlement, repurchase policy, and scenario-specific treasury-stock dilution. |
| How sustainable is reported FCF conversion? | TTM FCF was $395.5 million, but working capital supplied $75.9 million and SBC supplied a large noncash add-back. Deferred revenue was $513.6 million. | Renewal and annual/prepaid billing mix, normalized deferred-revenue growth, cash taxes, and an explicit SBC/dilution charge in valuation. |
| Can Math, Music, and Chess become economic businesses? | They reuse the platform, but Math and Music had not generated material revenue through FY2025. No usage, retention, cost, or monetization detail is disclosed. | Subject-level users, engagement, conversion, incremental content cost, and paid-product plans. |
| Is the English Test defensible and capable of renewed growth? | TTM revenue was $41.6 million; nine-month 2026 revenue fell 1%. More than 6,100 programs accepted it, but institutions can rescind acceptance and immigration policy affects demand. | Tests taken, price, acceptance additions/losses, institutional concentration, fraud rates, and government recognition. |
| Will platform concentration improve or worsen economics? | Apple and Google processed about 83% of nine-month 2026 revenue and can charge 15%–30% on in-app payments. | Direct-web billing share, commission rates, app-store regulatory outcomes, and conversion differences between web and app. |
| What is the legal-settlement exposure? | A $5.0 million provision was recorded with additional insurance funding, but the underlying matters and gross exposure were not disclosed; a separate securities class action seeks unspecified damages. | Settlement agreements, insurance limits, class-action motions, damages theories, and any regulator findings. |
| How durable is founder control and succession? | The founders held about 75.8% of voting power at the April 2026 record date; the CEO has led since 2011 and the dual-class structure sharply limits Class A influence. | Updated ownership, Class B conversion/sunset events, succession plans, and board actions independent of the founders. |