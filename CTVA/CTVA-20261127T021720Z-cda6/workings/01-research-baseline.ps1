# Corteva (CTVA) research-stage baseline calculations
# All monetary inputs are USD millions unless otherwise stated.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known calculation check. Repeated multiplication is used rather than [math]::Pow.
[decimal]$knownFactor = 1.00
1..2 | ForEach-Object { $knownFactor *= [decimal]1.10 }
if ($knownFactor -ne [decimal]1.21) { throw "Decimal arithmetic check failed: $knownFactor" }

# Audited historical Crop Protection carve-out: FY2025 / FY2024 / FY2023.
[decimal]$rev25 = 7840; [decimal]$rev24 = 7553; [decimal]$rev23 = 8070
[decimal]$cogs25 = 4739; [decimal]$cogs24 = 4744; [decimal]$cogs23 = 5105
[decimal]$rd25 = 479; [decimal]$rd24 = 486; [decimal]$rd23 = 496
[decimal]$sga25 = 1390; [decimal]$sga24 = 1287; [decimal]$sga23 = 1299
[decimal]$amort25 = 155; [decimal]$amort24 = 160; [decimal]$amort23 = 145
[decimal]$restruct25 = 143; [decimal]$restruct24 = 218; [decimal]$restruct23 = 238
[decimal]$contIncome25 = 669; [decimal]$contIncome24 = -81; [decimal]$contIncome23 = 9
[decimal]$netIncome25 = 570; [decimal]$netIncome24 = -25; [decimal]$netIncome23 = -185
[decimal]$attribIncome25 = 560; [decimal]$attribIncome24 = -35; [decimal]$attribIncome23 = -195
[decimal]$da25 = 422; [decimal]$da24 = 424; [decimal]$da23 = 405
[decimal]$capex25 = 245; [decimal]$capex24 = 259; [decimal]$capex23 = 292
[decimal]$sbc25 = 33; [decimal]$sbc24 = 28; [decimal]$sbc23 = 25
[decimal]$acqCash25 = 0; [decimal]$acqCash24 = 0; [decimal]$acqCash23 = 1456
[decimal]$acquiredIntangibles25 = 0; [decimal]$acquiredIntangibles24 = 0; [decimal]$acquiredIntangibles23 = 945
[decimal]$affiliateInvest25 = 9; [decimal]$affiliateInvest24 = 0; [decimal]$affiliateInvest23 = 32

# Interim historical carve-out: nine months ended September 30, 2026 / 2025.
[decimal]$rev9m26 = 5536; [decimal]$rev9m25 = 5519
[decimal]$cogs9m26 = 3225; [decimal]$cogs9m25 = 3376
[decimal]$rd9m26 = 346; [decimal]$rd9m25 = 328
[decimal]$sga9m26 = 1014; [decimal]$sga9m25 = 987
[decimal]$amort9m26 = 117; [decimal]$amort9m25 = 116
[decimal]$restruct9m26 = 130; [decimal]$restruct9m25 = 128
[decimal]$separation9m26 = 1; [decimal]$separation9m25 = 0
[decimal]$contIncome9m26 = 197; [decimal]$contIncome9m25 = 406
[decimal]$netIncome9m26 = 102; [decimal]$netIncome9m25 = 319
[decimal]$attribIncome9m26 = 95; [decimal]$attribIncome9m25 = 312
[decimal]$da9m26 = 314; [decimal]$da9m25 = 311
[decimal]$capex9m26 = 146; [decimal]$capex9m25 = 155
[decimal]$sbc9m26 = 34; [decimal]$sbc9m25 = 23
[decimal]$acqCash9m26 = 43; [decimal]$acqCash9m25 = 0
[decimal]$acquiredIntangibles9m26 = 53; [decimal]$acquiredIntangibles9m25 = 0
[decimal]$affiliateInvest9m26 = 6; [decimal]$affiliateInvest9m25 = 0

# Working-capital cash effects from the cash-flow statements.
# A positive 'investment' below means cash was absorbed; a negative figure is a release.
[decimal]$ar25 = -307; [decimal]$inv25 = -43; [decimal]$ap25 = 97; [decimal]$deferredRev25 = 34
[decimal]$ar24 = -461; [decimal]$inv24 = 455; [decimal]$ap24 = 42; [decimal]$deferredRev24 = -71
[decimal]$ar23 = 499; [decimal]$inv23 = 269; [decimal]$ap23 = -353; [decimal]$deferredRev23 = 78
[decimal]$ar9m26 = 26; [decimal]$inv9m26 = -203; [decimal]$ap9m26 = 277; [decimal]$deferredRev9m26 = -279
[decimal]$ar9m25 = -512; [decimal]$inv9m25 = -252; [decimal]$ap9m25 = 564; [decimal]$deferredRev9m25 = -244

function OperatingIncome([decimal]$revenue, [decimal]$cogs, [decimal]$rd, [decimal]$sga, [decimal]$amort, [decimal]$restruct, [decimal]$separation) {
    return $revenue - $cogs - $rd - $sga - $amort - $restruct - $separation
}

function Ttm([decimal]$fy25, [decimal]$nineMonth26, [decimal]$nineMonth25) {
    return $fy25 + $nineMonth26 - $nineMonth25
}

function WorkingCapitalInvestment([decimal]$ar, [decimal]$inventory, [decimal]$ap, [decimal]$deferredRevenue) {
    return -($ar + $inventory + $ap + $deferredRevenue)
}

[decimal]$op25 = OperatingIncome $rev25 $cogs25 $rd25 $sga25 $amort25 $restruct25 0
[decimal]$op24 = OperatingIncome $rev24 $cogs24 $rd24 $sga24 $amort24 $restruct24 0
[decimal]$op23 = OperatingIncome $rev23 $cogs23 $rd23 $sga23 $amort23 $restruct23 0
[decimal]$op9m26 = OperatingIncome $rev9m26 $cogs9m26 $rd9m26 $sga9m26 $amort9m26 $restruct9m26 $separation9m26
[decimal]$op9m25 = OperatingIncome $rev9m25 $cogs9m25 $rd9m25 $sga9m25 $amort9m25 $restruct9m25 $separation9m25

[decimal]$wc25 = WorkingCapitalInvestment $ar25 $inv25 $ap25 $deferredRev25
[decimal]$wc24 = WorkingCapitalInvestment $ar24 $inv24 $ap24 $deferredRev24
[decimal]$wc23 = WorkingCapitalInvestment $ar23 $inv23 $ap23 $deferredRev23
[decimal]$wc9m26 = WorkingCapitalInvestment $ar9m26 $inv9m26 $ap9m26 $deferredRev9m26
[decimal]$wc9m25 = WorkingCapitalInvestment $ar9m25 $inv9m25 $ap9m25 $deferredRev9m25

# SEC Article 11 unaudited pro forma figures for the current standalone company.
[decimal]$pfRev25 = 7592; [decimal]$pfCogs25 = 4696; [decimal]$pfRd25 = 480; [decimal]$pfSga25 = 1375
[decimal]$pfAmort25 = 155; [decimal]$pfRestruct25 = 143; [decimal]$pfSeparation25 = 0
[decimal]$pfContIncome25 = 533; [decimal]$pfAttribIncome25 = 523
[decimal]$pfRev9m26 = 5357; [decimal]$pfCogs9m26 = 3205; [decimal]$pfRd9m26 = 346; [decimal]$pfSga9m26 = 1011
[decimal]$pfAmort9m26 = 117; [decimal]$pfRestruct9m26 = 130; [decimal]$pfSeparation9m26 = 1
[decimal]$pfContIncome9m26 = 112; [decimal]$pfAttribIncome9m26 = 105
[decimal]$pfRev9m25 = 5419; [decimal]$pfCogs9m25 = 3366; [decimal]$pfRd9m25 = 328; [decimal]$pfSga9m25 = 982
[decimal]$pfAmort9m25 = 116; [decimal]$pfRestruct9m25 = 128; [decimal]$pfSeparation9m25 = 0
[decimal]$pfContIncome9m25 = 347; [decimal]$pfAttribIncome9m25 = 340

[decimal]$pfOp25 = OperatingIncome $pfRev25 $pfCogs25 $pfRd25 $pfSga25 $pfAmort25 $pfRestruct25 $pfSeparation25
[decimal]$pfOp9m26 = OperatingIncome $pfRev9m26 $pfCogs9m26 $pfRd9m26 $pfSga9m26 $pfAmort9m26 $pfRestruct9m26 $pfSeparation9m26
[decimal]$pfOp9m25 = OperatingIncome $pfRev9m25 $pfCogs9m25 $pfRd9m25 $pfSga9m25 $pfAmort9m25 $pfRestruct9m25 $pfSeparation9m25

# September 30, 2026 pro forma capital structure and dilution proxy.
[decimal]$cash = 1798
[decimal]$shortDebt = 60
[decimal]$longDebt = 944
[decimal]$retained2030Principal = 500 - 435
[decimal]$retained2032Principal = 500 - 476
[decimal]$retained2033Principal = 600 - 528
[decimal]$retained2036Principal = 700
[decimal]$retainedMediumTermPrincipal = 95
[decimal]$issuedShares = 667.304
[decimal]$excludedPotentialShares = 2.200
[decimal]$dilutedProxyShares = $issuedShares + $excludedPotentialShares
[decimal]$pfTtmRevenue = Ttm $pfRev25 $pfRev9m26 $pfRev9m25
[decimal]$pfTtmOperatingIncome = Ttm $pfOp25 $pfOp9m26 $pfOp9m25
[decimal]$retainedGrossLongDebt = $retained2030Principal + $retained2032Principal + $retained2033Principal + $retained2036Principal + $retainedMediumTermPrincipal

$results = [ordered]@{
    KnownDecimalCheck = $knownFactor
    HistoricalTTMRevenue = Ttm $rev25 $rev9m26 $rev9m25
    HistoricalTTMOperatingIncome = Ttm $op25 $op9m26 $op9m25
    HistoricalTTMContinuingIncome = Ttm $contIncome25 $contIncome9m26 $contIncome9m25
    HistoricalTTMNetIncome = Ttm $netIncome25 $netIncome9m26 $netIncome9m25
    HistoricalTTMAttributableIncome = Ttm $attribIncome25 $attribIncome9m26 $attribIncome9m25
    HistoricalTTMDA = Ttm $da25 $da9m26 $da9m25
    HistoricalTTMCapex = Ttm $capex25 $capex9m26 $capex9m25
    HistoricalTTMWorkingCapitalInvestment = Ttm $wc25 $wc9m26 $wc9m25
    HistoricalTTMSBC = Ttm $sbc25 $sbc9m26 $sbc9m25
    HistoricalTTMAcquisitionCash = Ttm $acqCash25 $acqCash9m26 $acqCash9m25
    HistoricalTTMAcquiredIntangibles = Ttm $acquiredIntangibles25 $acquiredIntangibles9m26 $acquiredIntangibles9m25
    HistoricalTTMAffiliateInvestment = Ttm $affiliateInvest25 $affiliateInvest9m26 $affiliateInvest9m25
    HistoricalTTMRDExpense = Ttm $rd25 $rd9m26 $rd9m25
    FY2025OperatingIncome = $op25
    FY2024OperatingIncome = $op24
    FY2023OperatingIncome = $op23
    FY2025WCInvestment = $wc25
    FY2024WCInvestment = $wc24
    FY2023WCInvestment = $wc23
    ProFormaTTMRevenue = $pfTtmRevenue
    ProFormaTTMOperatingIncome = $pfTtmOperatingIncome
    ProFormaTTMOperatingMarginPct = [decimal]100 * $pfTtmOperatingIncome / $pfTtmRevenue
    ProFormaTTMContinuingIncome = Ttm $pfContIncome25 $pfContIncome9m26 $pfContIncome9m25
    ProFormaTTMAttributableIncome = Ttm $pfAttribIncome25 $pfAttribIncome9m26 $pfAttribIncome9m25
    ProFormaFY2025OperatingIncome = $pfOp25
    ProFormaFY2025OperatingMarginPct = [decimal]100 * $pfOp25 / $pfRev25
    ProFormaNetCash = $cash - $shortDebt - $longDebt
    RetainedGrossLongDebt = $retainedGrossLongDebt
    IssuedSharesMillions = $issuedShares
    DilutedProxySharesMillions = $dilutedProxyShares
}

$results.GetEnumerator() | ForEach-Object { '{0}={1}' -f $_.Key, $_.Value }
