$ErrorActionPreference = 'Stop'
# USD billions. Meta FY25 10-K: balance sheet and segment note.
$metaEbit = 83.276d
$metaEquity = 217.243d
$metaReportedDebt = 58.744d
$normalizedTax = .205d
# Amazon September 2026 10-Q: net sales by group and operating income by segment.
$awsSales = [decimal[]]@(33.006,45.984)
$awsEbit = [decimal[]]@(11.434,17.773)
$amazonAds = [decimal[]]@(17.703,19.637,47.318,56.689)
if (24d/100d -ne .24d) { throw 'Decimal arithmetic check failed.' }
# Broad proxy intentionally retains cash in the denominator and excludes leases.
'Meta FY25 normalized NOPAT / year-end equity plus note debt {0:P2}' -f ($metaEbit*(1d-$normalizedTax)/($metaEquity+$metaReportedDebt))
'AWS Q3 prior and current operating margins {0:P2}, {1:P2}' -f ($awsEbit[0]/$awsSales[0]),($awsEbit[1]/$awsSales[1])
'Amazon ad revenue quarterly and nine-month growth {0:P2}, {1:P2}' -f ($amazonAds[1]/$amazonAds[0]-1d),($amazonAds[3]/$amazonAds[2]-1d)
