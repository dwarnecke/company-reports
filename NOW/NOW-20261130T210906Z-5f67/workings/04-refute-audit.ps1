param([switch]$Schedules)
$ErrorActionPreference = 'Stop'

# Independent calculation. Inputs are transcribed from published research/model and
# from the ServiceNow filings. Dollars and share count are in millions.
$riskFree = [decimal]0.0493
$premium = [decimal]0.0441
$r = $riskFree + $premium
$taxRate = [decimal]0.25
$shares = [decimal]1037.917 + [decimal]1043.011 - [decimal]1034.942
$probabilities = [ordered]@{A=[decimal]0.50; B=[decimal]0.25; C=[decimal]0.20; D=[decimal]0.05}
$longGrowth = @{A=[decimal]0.03; B=[decimal]0.035; C=[decimal]0.02}
$incrementalReturn = @{A=[decimal]0.15; B=[decimal]0.20}
$couponReset = @{A=[decimal]0.055; B=[decimal]0.0525; C=[decimal]0.0675}
$taxUses = [decimal[]](75,60,40,25,0,0,0,0,0,0)
$originalIntangiblesCalendarAmort = [decimal[]](197,783,730,702,649,300,180,53,0,0,0)
$notes = @(
    @{Face=[decimal]750; Rate=[decimal]0.0425; Maturity=[datetime]'2028-05-15'},
    @{Face=[decimal]1500; Rate=[decimal]0.014; Maturity=[datetime]'2030-09-01'},
    @{Face=[decimal]600; Rate=[decimal]0.047; Maturity=[datetime]'2031-08-15'},
    @{Face=[decimal]650; Rate=[decimal]0.0505; Maturity=[datetime]'2033-05-15'},
    @{Face=[decimal]1250; Rate=[decimal]0.054; Maturity=[datetime]'2036-05-15'},
    @{Face=[decimal]750; Rate=[decimal]0.063; Maturity=[datetime]'2056-05-15'}
)
$sep = @{ Debt=[decimal]7600; Liquid=[decimal]6961; Strategic=[decimal]2050;
    Assets=[decimal]31830; Liabilities=[decimal]18734; CarryingDebt=[decimal]7524;
    AR=[decimal]2222; Commission=[decimal]1764; Prepaid=[decimal]1042;
    AP=[decimal]231; Accrual=[decimal]1760; Deferred=[decimal]7733;
    PPE=[decimal]2145; Intangibles=[decimal]3594; Goodwill=[decimal]10012;
    OtherAsset=[decimal]2040; OtherLiability=[decimal]1486 }

# FY25, September 2026 year-to-date, September 2025 year-to-date, from filed statements.
$hist = @'
Line,FY25,YTD26,YTD25
Subscription,12883,11536,9417
Services,395,327,293
EBIT,1824,1050,1381
NetIncome,1748,1044,1347
DA,738,1055,526
PPEda,508,465,365
IntangibleDa,120,494,79
SBC,1955,1846,1461
CashFlowSBC,1955,1829,1461
CFO,5444,3096,3206
Capex,868,346,630
AcquisitionCash,1084,9167,215
BoughtIntangibles,43,0,43
ARChange,-312,442,740
DeferredCommissionChange,-758,-589,-462
PrepaidChange,-384,-221,-199
APChange,55,81,48
DeferredRevenueChange,1179,-845,-713
AccrualChange,249,-122,-211
CommissionAmort,621,519,454
'@ | ConvertFrom-Csv

# Row order is CY2027, then model periods 2-10. Percentages and percentage points.
$driverRows = @'
Id,Core,New,Attach,Svc,SubGM,SvcGM,Sale,Rd,Ga,Sbc,Cap,PpeDa,Ar,Commission,Defer,Tech
A,9,4.5,3,8,78.7,-18,30.6,21.9,8,14.5,4.6,3.85,15.2,11.5,49,.7
A,7.5,4,3.5,8,79.4,-14.5,29.5,21.1,7.5,14,4.8,3.8,15.1,11.5,49.4,.8
A,6.5,3.5,3,7,80,-11,28.5,20.6,7.3,13.5,5,3.8,15,11.4,49.7,1
A,5.5,3,2.7,6,80.3,-8,27.5,20.2,7.1,13,5.2,3.8,15,11.3,50,1.2
A,4.5,2.7,2.3,5,80.4,-7,26.8,19.9,7,12.6,5.4,3.9,15,11.2,50.1,1.35
A,3.5,2.3,2,5,80.3,-7,26.6,20,7,12.4,5.4,4,15,11.2,50.1,1.5
A,3,1.8,1.7,4,80,-8,26.6,20.2,7,12.3,5.4,4,15,11.1,50,1.7
A,2.4,1.5,1.3,4,79.5,-8,26.7,20.4,7,12.2,5.4,4.1,15,11.1,49.8,2
A,2,1.2,1,3.5,79,-9,26.9,20.6,7.1,12.2,5.4,4.1,15,11,49.7,2.2
A,1.8,1,.7,3,78.6,-9,27.1,20.7,7.1,12.2,5.4,4.1,15,11,49.5,2.3
B,10,5.5,5,12,78.8,-23,31.1,22.3,7.9,15,4.9,3.85,15.2,11.7,50,1.2
B,9.5,5,7,13,79.7,-18,29.5,21.2,7.4,14.4,5.2,3.8,15.1,11.9,50.5,1.3
B,9,4.8,6.5,12,80.7,-11,28,20.4,7,13.8,5.5,3.8,15,12,51.2,1.45
B,8,4.5,5.5,10,81.7,-6,26.5,19.6,6.7,13.1,5.7,3.9,15,12,51.8,1.7
B,7,4,4.8,8,82.2,-2,25.5,19,6.3,12.5,5.9,4,15,11.9,52,2
B,6,3.5,3.7,7,82.2,0,25,19,6.3,12,6,4.1,15.2,11.8,52,2.2
B,5,3,3,6,82,0,24.8,19.2,6.3,11.7,6,4.2,15.3,11.7,51.8,2.4
B,4,2.3,2.5,5,81.6,0,24.8,19.5,6.4,11.4,5.9,4.2,15.5,11.6,51.5,2.65
B,3.3,1.8,1.8,4,81.1,0,24.9,19.7,6.5,11.2,5.8,4.2,15.6,11.5,51.1,2.8
B,2.6,1.4,1.2,3.5,80.7,0,25,19.9,6.5,11.2,5.7,4.2,15.7,11.5,50.7,3
C,8,4,1,5,77.2,-25,32,22.6,8.4,15.4,4.3,3.9,15.3,11.8,46.8,.4
C,5,3.5,.5,3,76,-23,32.5,22.5,8.5,15.7,4.3,3.9,15.6,12,46,.4
C,3,3,.5,2,74.8,-20,32.8,22.1,8.7,16,4.2,3.9,15.8,12.2,45,.3
C,1,2,0,0,74,-18,32.6,21.8,8.8,16,4.1,3.9,16,12.4,44,.3
C,-1,1.5,-.5,-2,73.5,-16,32.5,21.8,8.9,15.7,4,3.85,16.4,12.6,43,.25
C,-2,1.2,-1.2,-3,73.5,-13,32.4,22,8.9,15.4,4.1,3.8,16.7,12.7,42,.3
C,-2,1,-.5,-2,73.8,-11,32.2,22.1,8.8,15,4.2,3.8,17,12.6,41,.35
C,-1,1,0,0,74.2,-8,31.7,22.3,8.6,14.6,4.4,3.8,17,12.5,40.5,.4
C,0,1.3,.5,1,74.5,-5,31.4,22.4,8.4,14.3,4.6,3.8,17,12.4,40,.5
C,.5,1.4,.6,2,74.8,-3,31.1,22.5,8.2,14,4.7,3.8,17,12.3,40,.5
'@ | ConvertFrom-Csv

$smallCheck = [decimal]100 / ([decimal]1.1 * [decimal]1.1)
if ([math]::Round($smallCheck,2) -ne [decimal]82.64) { throw 'Known decimal calculation failed.' }
$probabilityCheck = [decimal]0
foreach ($p in $probabilities.Values) { $probabilityCheck += $p }
if ($probabilityCheck -ne 1) { throw 'The outcomes do not sum to one.' }
$ttm = @{}
foreach ($h in $hist) { $ttm[$h.Line] = [decimal]$h.FY25 + [decimal]$h.YTD26 - [decimal]$h.YTD25 }
$ttmRevenue = $ttm.Subscription+$ttm.Services
$ttmWorkingCash = $ttm.ARChange+$ttm.DeferredCommissionChange+$ttm.PrepaidChange+$ttm.APChange+$ttm.DeferredRevenueChange+$ttm.AccrualChange

$reserveRatio = [decimal]0.03
$wcSep = $sep.AR+$sep.Commission+$sep.Prepaid+$ttmRevenue*$reserveRatio-$sep.AP-$sep.Accrual-$sep.Deferred
$icSep = $sep.Assets-$sep.Liquid-$sep.Strategic+$ttmRevenue*$reserveRatio-($sep.Liabilities-$sep.CarryingDebt)
$debtShare = $sep.Debt/$icSep
$q4Sub = ([decimal]4245+[decimal]4255)/2
$q4Svc = [decimal]120
$q4Revenue = $q4Sub+$q4Svc
$annualSub = [decimal]11536+$q4Sub
$annualSvc = [decimal]327+$q4Svc
$annualRevenue = $annualSub+$annualSvc
$q4OperatingCash = $annualRevenue*[decimal]0.37-[decimal]3096
$q4Capex = $annualRevenue*[decimal]0.03-[decimal]346
$q4Gross = $q4Sub*[decimal]0.792-$q4Svc*[decimal]0.25
$q4Sales = $q4Revenue*[decimal]0.307
$q4Rd = $q4Revenue*[decimal]0.216
$q4GAndA = $q4Gross-$q4Sales-$q4Rd-[decimal]197-$q4Revenue*[decimal]0.13
$q4Coupons = [decimal]0
foreach ($note in $notes) { $q4Coupons += $note.Face*$note.Rate }
$q4Coupons = ($q4Coupons+[decimal]2100*[decimal]0.0405)/4
$q4Ni = ($q4Revenue*[decimal]0.12-$q4Coupons+[decimal]65)*(1-$taxRate)
$q4MemoSbc = $q4Revenue*[decimal]0.14
$stubLiquidChange = ($q4OperatingCash-$q4Capex*2)/3
$stubNoncashWc = ($q4Ni+[decimal]160+[decimal]197+$q4MemoSbc)*2/3-$q4OperatingCash/3
$prevQ4 = [decimal]13278-[decimal]9710
$novRevenue = $ttmRevenue+($q4Revenue-$prevQ4)*2/3
$opening = @{
    Debt=$sep.Debt; PPE=$sep.PPE+($q4Capex-[decimal]160)*2/3;
    LegacyIntangibles=$sep.Intangibles-[decimal]197*2/3;
    Goodwill=$sep.Goodwill; OtherAsset=$sep.OtherAsset;
    WC=$wcSep+$stubNoncashWc+($novRevenue-$ttmRevenue)*$reserveRatio;
    Liquid=$sep.Liquid+$stubLiquidChange; Deferred=$sep.Deferred-$stubNoncashWc
}
$opening.Capital = $opening.WC+$opening.PPE+$opening.LegacyIntangibles+$opening.Goodwill+$opening.OtherAsset-$sep.OtherLiability
$opening.Equity = $opening.Capital-$opening.Debt
$excess = $opening.Liquid-$novRevenue*$reserveRatio+$sep.Strategic*[decimal]0.75
$valuationDate = [datetime]'2026-11-30'

function Verify-Near([decimal]$left,[decimal]$right,[string]$label) {
    if ([math]::Abs($left-$right) -gt [decimal]0.0000001) { throw "$label failed ($left versus $right)." }
}

function Get-Coupon([decimal]$principal,[datetime]$start,[datetime]$end,[decimal]$newRate,[bool]$splitMaturities) {
    $fixedPrincipal = [decimal]0
    $coupon = [decimal]0
    foreach ($note in $notes) {
        if ($note.Maturity -le $start) { continue }
        $weight = [decimal]1
        if ($splitMaturities -and $note.Maturity -lt $end) {
            $months = ($note.Maturity.Year-$start.Year)*12+$note.Maturity.Month-$start.Month
            $weight = ([decimal]30*$months+$note.Maturity.Day-$start.Day)/360
        }
        $fixedPrincipal += $note.Face
        $coupon += $note.Face*($note.Rate*$weight+$newRate*(1-$weight))
    }
    if ($fixedPrincipal -gt $principal) { return $coupon*$principal/$fixedPrincipal }
    return $coupon+($principal-$fixedPrincipal)*$newRate
}

function Rebuild-Scenario([string]$id,[decimal]$rate,[bool]$splitMaturities,[bool]$straightLine,[bool]$noBorrow=$false,[bool]$hold=$false) {
    $matrix = @($driverRows | Where-Object Id -eq $id)
    $series = [Collections.Generic.List[object]]::new()
    $purchasesByPeriod = [Collections.Generic.List[decimal]]::new()
    $debt = $opening.Debt
    $ppe = $opening.PPE
    $oldInt = $opening.LegacyIntangibles
    $newInt = [decimal]0
    $goodwill = $opening.Goodwill
    $otherAssets = $opening.OtherAsset
    $equity = $opening.Equity
    $workingCapital = $opening.WC
    $priorCapital = $opening.Capital
    $subscription = $annualSub
    $service = $annualSvc
    $previousRevenue = $novRevenue
    $factor = [decimal]1
    $pv = [decimal]0
    $utilization = [decimal]0
    for ($k=0; $k -lt 10; $k++) {
        $d = $matrix[$k]
        $period = $k+1
        $start = $valuationDate.AddYears($k)
        $end = $valuationDate.AddYears($period)
        $stub = [decimal]0
        $calendar = [decimal]1
        $rollIn = [decimal]0
        if ($k -eq 0) { $stub=[decimal]1/3; $calendar=[decimal]11/12; $rollIn=[decimal]1 }
        $subRun = $subscription*(1+([decimal]$d.Core+[decimal]$d.New+[decimal]$d.Attach+$rollIn)/100)
        $svcRun = $service*(1+[decimal]$d.Svc/100)
        $runRevenue = $subRun+$svcRun
        $subscription = $calendar*$subRun+$stub*$q4Sub
        $service = $calendar*$svcRun+$stub*$q4Svc
        $revenue = $subscription+$service
        $gross = $calendar*($subRun*[decimal]$d.SubGM+$svcRun*[decimal]$d.SvcGM)/100+$stub*$q4Gross
        $sales = $calendar*$runRevenue*[decimal]$d.Sale/100+$stub*$q4Sales
        $rd = $calendar*$runRevenue*[decimal]$d.Rd/100+$stub*$q4Rd
        $ga = $calendar*$runRevenue*[decimal]$d.Ga/100+$stub*$q4GAndA
        $memoSbc = $calendar*$runRevenue*[decimal]$d.Sbc/100+$stub*$q4MemoSbc
        $capex = $calendar*$runRevenue*[decimal]$d.Cap/100+$stub*$q4Capex
        $ppeDep = $calendar*$runRevenue*[decimal]$d.PpeDa/100+$stub*[decimal]160
        $operatingLeaseDa = $calendar*$runRevenue*[decimal]0.008+$stub*[decimal]32
        $tech = $calendar*$runRevenue*[decimal]$d.Tech/100
        $oldAmort = ($originalIntangiblesCalendarAmort[$k]+11*$originalIntangiblesCalendarAmort[$k+1])/12
        if ($k -eq 0) { $oldAmort += [decimal]197/4 }
        $newAmort = $newInt*[decimal]0.20
        if ($straightLine) {
            $newAmort = [decimal]0
            for ($c=[math]::Max(0,$k-5); $c -lt $k; $c++) { $newAmort += $purchasesByPeriod[$c]/5 }
        }
        $acquisitionAmort = $oldAmort+$newAmort
        $ebit = $gross-$sales-$rd-$ga-$acquisitionAmort
        $ar = $revenue*[decimal]$d.Ar/100
        $commission = $revenue*[decimal]$d.Commission/100
        $deferred = $revenue*[decimal]$d.Defer/100
        if ($hold -and $period -gt 5) {
            $anchor = $series[4]
            $scale = $revenue/$anchor.Revenue
            $ebit = $anchor.EBIT*$scale
            $operatingLeaseDa = $anchor.LeaseDa*$scale
            $ppeDep = $anchor.DA*$scale-$operatingLeaseDa-$acquisitionAmort
            $capex = $anchor.Capex*$scale
            $ar = $anchor.AR*$scale
            $commission = $anchor.Commission*$scale
            $deferred = $anchor.Deferred*$scale
        }
        $wcAssets = $revenue*([decimal]0.065+$reserveRatio)+$ar+$commission
        $wcLiabilities = $revenue*[decimal]0.126+$deferred
        $wcNew = $wcAssets-$wcLiabilities
        $deltaWc = $wcNew-$workingCapital
        $workingCapital = $wcNew
        $interest = Get-Coupon $debt $start $end $couponReset[$id] $splitMaturities
        $provision = [math]::Max([decimal]0,($ebit-$interest)*$taxRate)
        $used = [math]::Min($provision,$taxUses[$k])
        $utilization += $used
        $earnings = $ebit-$interest-$provision
        $da = $ppeDep+$acquisitionAmort+$operatingLeaseDa
        $otherRequirement = $tech+$operatingLeaseDa-$used

        $ppe += $capex-$ppeDep
        $oldInt -= $oldAmort
        $technologyCapital = $tech*[decimal]0.55
        $newInt += $technologyCapital-$newAmort
        $purchasesByPeriod.Add($technologyCapital)
        $goodwill += $tech-$technologyCapital
        $otherAssets -= $used
        $grossAssets = $wcAssets+$ppe+$oldInt+$newInt+$goodwill+$otherAssets
        $operatingLiabilities = $wcLiabilities+$sep.OtherLiability
        $investedCapital = $grossAssets-$operatingLiabilities
        $reinvestment = $investedCapital-$priorCapital
        Verify-Near $reinvestment ($capex-$da+$deltaWc+$otherRequirement) "$id P$period net investment"
        $debtChange = [math]::Max(-$debt,$debtShare*$reinvestment)
        if ($noBorrow -and $debtChange -gt 0) { $debtChange = [decimal]0 }
        $owner = $earnings+$da-$capex-$deltaWc-$otherRequirement+$debtChange
        $equity += $earnings-$owner
        $debt += $debtChange
        $totalLiabilities = $operatingLiabilities+$debt
        Verify-Near $grossAssets ($equity+$totalLiabilities) "$id P$period balance sheet"
        $factor *= 1+$rate
        $pv += $owner/$factor
        $series.Add([pscustomobject]@{
            Period=$period; Subscription=$subscription; Services=$service; Revenue=$revenue; Growth=$revenue/$previousRevenue-1;
            Gross=$gross; Sales=$sales; RD=$rd; GA=$ga; PurchasedAmort=$acquisitionAmort; Provision=$provision;
            EBIT=$ebit; Margin=$ebit/$revenue; EBITDA=$ebit+$da-$operatingLeaseDa; Interest=$interest; NI=$earnings; SBC=$memoSbc; DA=$da;
            Capex=$capex; LeaseDa=$operatingLeaseDa; AR=$ar; Commission=$commission; Deferred=$deferred;
            WC=$workingCapital; WCChange=$deltaWc; OtherInvestment=$otherRequirement; NetInvestment=$reinvestment;
            CashTax=$provision-$used; Tech=$tech; NewAmort=$newAmort; Owner=$owner; Borrowing=$debtChange;
            WCAssets=$wcAssets; WCLiabilities=$wcLiabilities; PPE=$ppe; Intangibles=$oldInt+$newInt; Goodwill=$goodwill;
            Debt=$debt; Assets=$grossAssets; Liabilities=$totalLiabilities; Equity=$equity; IC=$investedCapital;
            PV=$owner/$factor
        })
        $previousRevenue=$revenue
        $priorCapital=$investedCapital
    }
    $endRow = $series[9]
    $g = $longGrowth[$id]
    $terminalReturn = $rate
    if ($incrementalReturn.ContainsKey($id)) { $terminalReturn = $incrementalReturn[$id] }
    $p11Ebit = $endRow.EBIT*(1+$g)
    $p11Nopat = $p11Ebit*(1-$taxRate)
    $p11Reinvest = $p11Nopat*$g/$terminalReturn
    Verify-Near ($p11Reinvest*$terminalReturn) ($p11Nopat*$g) "$id terminal reinvestment"
    $p11Interest = Get-Coupon $debt ($valuationDate.AddYears(10)) ($valuationDate.AddYears(11)) $couponReset[$id] $splitMaturities
    $p11NetIncome = ($p11Ebit-$p11Interest)*(1-$taxRate)
    $terminalDebt = $p11Reinvest*$debtShare
    if ($noBorrow) { $terminalDebt = [decimal]0 }
    $p11Owner = $p11NetIncome-$p11Reinvest+$terminalDebt
    $tv = $p11Owner/($rate-$g)
    $unfloored = ($pv+$tv/$factor+$excess)/$shares
    [pscustomobject]@{
        Value=[math]::Max([decimal]0,$unfloored); Unfloored=$unfloored; Rows=$series; PV=$pv; PvTV=$tv/$factor; TV=$tv;
        R=$terminalReturn; Reinvest=$p11Reinvest; Nopat=$p11Nopat; TerminalNI=$p11NetIncome; TerminalBorrow=$terminalDebt;
        TerminalInterest=$p11Interest; TerminalOwner=$p11Owner; TaxUse=$utilization
    }
}

function Get-Weighted($values) {
    $total = [decimal]0
    foreach ($id in $values.Keys) { $total += $probabilities[$id]*$values[$id] }
    return $total
}

# The earlier schedules are used only as comparison targets, after reconstruction.
$publishedFile = Join-Path (Split-Path $PSScriptRoot -Parent) '03-model.md'
$publishedFields = @{
    'Subscription revenue'='Subscription'; 'Services and other revenue'='Services'; 'Revenue'='Revenue';
    'Revenue growth'='Growth'; 'Gross profit before purchased amortization'='Gross'; 'Sales and marketing'='Sales';
    'R&D'='RD'; 'G&A'='GA'; 'Purchased intangible amortization'='PurchasedAmort'; 'Normalized EBIT'='EBIT';
    'EBIT margin'='Margin'; 'Interest expense'='Interest'; 'Tax provision'='Provision'; 'Net income to common'='NI';
    'D&A'='DA'; 'Capex'='Capex'; 'Working-capital investment'='WCChange'; 'Other reinvestment, net'='OtherInvestment';
    'Net borrowing'='Borrowing'; 'Owner cash flow'='Owner'; 'Working-capital assets'='WCAssets'; 'Net PP&E'='PPE';
    'Net intangibles'='Intangibles'; 'Goodwill'='Goodwill'; 'Total operating assets'='Assets';
    'Working-capital liabilities'='WCLiabilities'; 'Financing debt'='Debt'; 'Total liabilities'='Liabilities';
    'Operating common equity'='Equity'
}
$published = @{}
$active = ''
foreach ($line in (Get-Content -LiteralPath $publishedFile -Encoding UTF8)) {
    if ($line -match '^\| ([ABC]) (income and owner cash flow|closing operating balance sheet) \|') {
        $active=$Matches[1]
        if (-not $published.ContainsKey($active)) { $published[$active]=@{} }
        continue
    }
    if (-not $line.StartsWith('|')) { $active=''; continue }
    if (-not $active) { continue }
    $parts = $line.Split('|')
    if ($parts.Count -ne 13) { continue }
    $label = $parts[1].Trim().Replace('*','')
    if ($publishedFields.ContainsKey($label)) { $published[$active][$label] = @($parts[2..11]) }
}

"Known decimal PV {0:F2}; r={1:P2}; probability sum {2:F2}; shares {3:F3}" -f $smallCheck,$r,$probabilityCheck,$shares
"Derived trailing revenue={0:F0}; cash WC investment={1:F0}; net of commission amortization={2:F0}" -f $ttmRevenue,(-$ttmWorkingCash),(-$ttmWorkingCash-$ttm.CommissionAmort)
foreach ($row in $hist) { "TTM {0}={1:F0}" -f $row.Line,$ttm[$row.Line] }
"IC Sep={0:F3} L={1:P8} October-November cash movement={2:F3} Nov cash={3:F3} Nov WC={4:F3} Excess={5:F3}" -f $icSep,$debtShare,$stubLiquidChange,$opening.Liquid,$opening.WC,$excess
"Opening operating equity={0:F3}, debt={1:F3}, Q4 CFO={2:F3}, Q4 capex={3:F3}" -f $opening.Equity,$opening.Debt,$q4OperatingCash,$q4Capex

$reported = [ordered]@{}
$timingCorrected = [ordered]@{}
$fullyCorrected = [ordered]@{}
foreach ($id in @('A','B','C')) {
    $original = Rebuild-Scenario $id $r $false $false
    $timing = Rebuild-Scenario $id $r $true $false
    $corrected = Rebuild-Scenario $id $r $true $true
    $lower = Rebuild-Scenario $id ($r-[decimal]0.01) $true $true
    $upper = Rebuild-Scenario $id ($r+[decimal]0.01) $true $true
    $unleveredSpend = Rebuild-Scenario $id $r $true $true $true
    $frozen = Rebuild-Scenario $id $r $true $true $false $true
    $originalFrozen = Rebuild-Scenario $id $r $false $false $false $true
    $reported[$id] = $original.Value
    $timingCorrected[$id] = $timing.Value
    $fullyCorrected[$id] = $corrected.Value
    $cells = 0
    foreach ($label in $publishedFields.Keys) {
        $measure = $publishedFields[$label]
        for ($j=0; $j -lt 10; $j++) {
            $disclosed = [decimal]($published[$id][$label][$j].Trim().Replace('*','').Replace('%',''))
            $unit = [decimal]1000
            if ($measure -in @('Margin','Growth')) { $unit = [decimal]0.01 }
            $rebuilt = [math]::Round($original.Rows[$j].$measure/$unit,2)
            if ($disclosed -ne $rebuilt) { "Printed cell mismatch: $id $label P$($j+1), document $disclosed, rebuild $rebuilt" }
            $cells++
        }
    }
    "${id}: compared $cells published income, cash-flow and balance-sheet cells."
    "`n{0} Original={1:F8}; timing corrected={2:F8}; plus straight-line={3:F8}; original P5 held={4:F8}" -f $id,$original.Value,$timing.Value,$corrected.Value,$originalFrozen.Value
    "Final sensitivities: r-100={0:F8}; r+100={1:F8}; no new borrowing={2:F8}; P5 held={3:F8}" -f $lower.Value,$upper.Value,$unleveredSpend.Value,$frozen.Value
    foreach ($item in @(@{Label='Original'; Run=$original},@{Label='Corrected'; Run=$corrected})) {
        $q=$item.Run
        "{0} explicit PV={1:F3}; TV={2:F3}; PV(TV)={3:F3}; P11 NOPAT={4:F3}; P11 investment={5:F3}; P11 borrowing={6:F3}; P11 FCFE={7:F3}" -f $item.Label,$q.PV,$q.TV,$q.PvTV,$q.Nopat,$q.Reinvest,$q.TerminalBorrow,$q.TerminalOwner
    }
    $p1=$original.Rows[0]; $p5=$original.Rows[4]; $p9=$original.Rows[8]; $p10=$original.Rows[9]
    "Original P1 rev={0:F3} EBIT={1:F3} NI={2:F3} netInv={3:F3} borrow={4:F3} owner={5:F3}" -f $p1.Revenue,$p1.EBIT,$p1.NI,$p1.NetInvestment,$p1.Borrowing,$p1.Owner
    "Original P5 EBIT margin={0:P2}, capex={1:P2}, D&A={2:P2}, WC={3:P2}" -f ($p5.EBIT/$p5.Revenue),($p5.Capex/$p5.Revenue),($p5.DA/$p5.Revenue),($p5.WC/$p5.Revenue)
    "Original P9 Assets={0:F3} Liabs={1:F3} equity={2:F3}. P10 revenue={3:F3}, margin={4:P2}, growth={5:P2}" -f $p9.Assets,$p9.Liabilities,$p9.Equity,$p10.Revenue,($p10.EBIT/$p10.Revenue),$p10.Growth
    "Original P1-P5 incremental EBIT {0:P2}; P5-P10 incremental EBIT {1:P2}" -f (($p5.EBIT-$p1.EBIT)/($p5.Revenue-$p1.Revenue)),(($p10.EBIT-$p5.EBIT)/($p10.Revenue-$p5.Revenue))
    $p10c=$corrected.Rows[9]
    "Corrected P10 EBIT={0:F3} margin={1:P2} amort of new technology={2:F3} cash flow={3:F3}; original new amort={4:F3}" -f $p10c.EBIT,($p10c.EBIT/$p10c.Revenue),$p10c.NewAmort,$p10c.Owner,$p10.NewAmort
    $minOwner = $corrected.Rows | Sort-Object Owner | Select-Object -First 1
    "Corrected minimum owner cash={0:F3} in P{1}." -f $minOwner.Owner,$minOwner.Period
    $metrics=@('Owner','Interest','Debt','Assets','Liabilities','Equity')
    foreach($m in $metrics) {
        $before = foreach ($row in $original.Rows) { '{0:F3}' -f ($row.$m/1000) }
        $after = foreach ($row in $corrected.Rows) { '{0:F3}' -f ($row.$m/1000) }
        "{0} original {1} / corrected {2}" -f $m,($before -join ', '),($after -join ', ')
    }
    if ($Schedules) { $corrected.Rows | ConvertTo-Csv -NoTypeInformation }
}

$recoveryAssets = [decimal]0.25*$opening.Liquid+[decimal]0.70*$sep.AR+[decimal]0.40*$opening.PPE+[decimal]0.50*$opening.LegacyIntangibles+[decimal]0.25*$sep.Strategic
$recoveryClaims = $sep.Debt+$sep.AP+$sep.Accrual+[decimal]0.50*$sep.OtherLiability+[decimal]0.15*$opening.Deferred+[decimal]250
$negativeValue = ($recoveryAssets-$recoveryClaims)/((1+$r)*(1+$r))/$shares
$reported.D = [math]::Max([decimal]0,$negativeValue)
$timingCorrected.D = $reported.D
$fullyCorrected.D = $reported.D
"`nD proceeds={0:F3}; claims={1:F3}; unfloored={2:F8}; common={3:F8}." -f $recoveryAssets,$recoveryClaims,$negativeValue,$reported.D
$oldTotal=Get-Weighted $reported
$timingTotal=Get-Weighted $timingCorrected
$finalTotal=Get-Weighted $fullyCorrected
"Weighted original={0:F8}; timing={1:F8} (delta {2:F8}); straight-line and timing={3:F8} (incremental delta {4:F8})." -f $oldTotal,$timingTotal,($timingTotal-$oldTotal),$finalTotal,($finalTotal-$timingTotal)

