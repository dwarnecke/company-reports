# Key assumptions tested

Retrieval date for all sources 2026-12-04. The before-evidence range CSV records the independent ranking. Post-evidence inputs appear in the model input file and the final range CSV reruns the same one-at-a-time tests.

| ID | Input | Before | After | New evidence |
|---|---|---:|---:|---|
| N1 | Owned growth capex / annual installed billable capacity at reference price | 1.35 | 1.35 | CoreWeave FY2025 Form 10-K, Item 7 and PPE note, $10.3bn cash PPE purchases and $2.4bn PPE depreciation versus $3.216bn incremental sales. Alphabet September 10-Q, $51.4bn quarterly group capex including internal AI. Oracle FY2026 release, prepaid/customer-supplied equipment. The bounds are informative and none identifies Alibaba's usable contract-level capacity. |
| N2 | Effective cloud PPE life | 5.5 years | 5.0 years | Alibaba FY2026 Form 20-F Note 2(s), three to five for computer equipment/software and ten to fifty for buildings. Microsoft FY2026 Form 10-K Note 1, two to six years for servers and network. CoreWeave six years and DigitalOcean's extension to six support the upside. Hardware-heavy owned mix points to shorter effective depreciation; allow longer life for facility components. |
| N3 | Cloud direct cash cost anchor | 43% | 43% | DigitalOcean FY2025 Item 7 cost of revenue 40%, inclusive of depreciation and support. CoreWeave FY2025 Item 7 cost of revenue plus technology and infrastructure less PPE D&A is approximately 39% of sales before other expenses, with associated accounting overlap and a narrower pure-accelerator mix. Alibaba's product documentation shows different commitment and instance rates. No realization and utilization by paid product. |
| N4 | Mainland transaction-volume factor | 1.00 | 1.00 | SPB Jan-Oct express packages +3.8%, October −0.5%, same-city −7.4% YTD. Tmall Oct 15 logged 60,000 first-time participating merchants, a leading input. Kuaishou Q3 MAU +12.0% but marketing revenue −11.1%. The observations constrain extrapolation and leave branch-specific share changes open. |
| N5 | Marketplace direct cash cost anchor | 39% | 39% | PDD Q3 RMB45.2bn direct cost on RMB108.3bn revenue, approximately 41.7%, and declining marketing. Etsy FY2025 28.4% reported cost of revenue on a more purely marketplace mix. Tmall 2026 coupon commitment RMB10bn means merchant support remains economically relevant. The blended Alibaba direct-sales, payments and hosting cost is undisclosed. |

- [CoreWeave FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm)
- [Alphabet September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm)
- [Oracle FY2026 results, RPO and capital investment](https://investor.oracle.com/investor-news/news-details/2026/Oracle-Announces-Record-Q4-and-FY-2026-Results-Driven-by-Cloud-Infrastructure--Cloud-Applications/default.aspx)
- [Microsoft FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm)
- [DigitalOcean FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1582961/000158296126000019/docn-20251231.htm)
- [Alibaba Cloud AI compute billing examples](https://www.alibabacloud.com/help/en/pai/product-overview/ai-computing-resource-billing-description)
- [State Post Bureau through October 2026](https://www.spb.gov.cn/gjyzj/c100015/c100016/202611/957933c4110d4bc9b9332ad1676635d4.shtml)
- [Tmall 11.11 pre-sale release](https://home.alibabagroup.com/en-US/document-2047546975867371520)
- [Kuaishou September 2026 results](https://ir.kuaishou.com/news-releases/news-release-details/kuaishou-technology-announces-third-quarter-2026-unaudited/)
- [PDD September 2026 results](https://investor.pddholdings.com/news-releases/news-release-details/pdd-holdings-announces-third-quarter-2026-unaudited-financial/)
- [Etsy FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1370637/000137063726000019/etsy-20251231.htm)
- [Alibaba 2026 Tmall TopTalk](https://home.alibabagroup.com/en-US/document-1975267612359131136)
