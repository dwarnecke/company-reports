# USD and shares in millions unless stated. FY2025 10-K balance sheets, FY2026 8-K Exhibits 99.1/99.2, FY2026 Q3 10-Q Notes 13-14.
$cash = [decimal[]]('934.863','1091.952','2106.710')
$shortInvestments = [decimal[]]('316.343','216.148','241.712')
$longInvestments = [decimal[]]('80.920','57.142','287.175')
$bookBorrowings = [decimal[]]('1544.774','1535.738','3232.126')
$equity = [decimal[]]('2816.138','2729.323','3138.000')
$ebit = [decimal[]]('166.617','197.531','965.486')
$interest = [decimal[]]('97.028','89.403','53.864')
$normalTax = [decimal]'0.21'
$actualShares = [decimal]'141.908273'
$q4Basic = [decimal]'142.253'
$q4Diluted = [decimal]'145.579'
$nowPrincipal = [decimal]'2875' + [decimal]'400'
$financeLeaseCurrent = [decimal]'5.386'
$financeLeaseLongTerm = [decimal]'33.317'
$conversionPerThousand = [decimal]'1.3393'
$revolverCommitment = [decimal]'300'
$augustLettersOfCredit = [decimal]'40.7'
$buybackAmount26 = [decimal]'450.5'
$buybackShares26 = [decimal]'1.3'
$fy26GrossProfit = [decimal]'2803.829'
$fy26UnallocatedCog = [decimal]'61.062'
$fy26Rd = [decimal]'944.210'
$fy26RdSbc = [decimal]'79.543'

$cashAndInvestments = for ($i = 0; $i -lt $cash.Count; $i++) { $cash[$i] + $shortInvestments[$i] + $longInvestments[$i] }
$capital = for ($i = 0; $i -lt $cash.Count; $i++) { $equity[$i] + $bookBorrowings[$i] - $cashAndInvestments[$i] }
"Book invested capital, FY24, FY25, FY26: $capital"
"FY25 and FY26 adjusted-tax book ROIC: {0:P2}, {1:P2}" -f ($ebit[1] * (1 - $normalTax) / (($capital[0] + $capital[1]) / 2)),($ebit[2] * (1 - $normalTax) / (($capital[1] + $capital[2]) / 2))
"FY26 adjusted-tax incremental book return: {0:P2}" -f (($ebit[2] - $ebit[1]) * (1 - $normalTax) / ($capital[2] - $capital[1]))
"FY26 cash and investments: {0:N3}. Net debt carrying: {1:N3}. Net debt face: {2:N3}." -f $cashAndInvestments[2],($bookBorrowings[2] - $cashAndInvestments[2]),($nowPrincipal - $cashAndInvestments[2])
"FY26 net face debt and finance leases before reserve for operating cash: {0:N3}" -f ($nowPrincipal + $financeLeaseCurrent + $financeLeaseLongTerm - $cashAndInvestments[2])
"FY24, FY25, FY26 GAAP EBIT divided by reported interest: {0:N2}x, {1:N2}x, {2:N2}x" -f ($ebit[0]/$interest[0]),($ebit[1]/$interest[1]),($ebit[2]/$interest[2])
"Point-in-time diluted proxy: {0:N3}. Gross note share equivalent in millions: {1:N3}. August revolver available: {2:N1}." -f ($actualShares + $q4Diluted - $q4Basic),([decimal]'2875' * $conversionPerThousand / 1000),($revolverCommitment - $augustLettersOfCredit)
"Approximate FY26 buyback price based on rounded input shares: {0:N2}" -f ($buybackAmount26/$buybackShares26)
$derivedSegmentProfit = $fy26GrossProfit + $fy26UnallocatedCog - $fy26Rd + $fy26RdSbc
"FY26 aggregate segment profit reconstructed using reported nine-month matching definition: {0:N3}. Unallocated operating reconciliation to EBIT: {1:N3}." -f $derivedSegmentProfit,($ebit[2] - $derivedSegmentProfit)
