Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD billions and billions of shares unless noted. Treasury and adjusted US ERP.
$rf = [decimal]0.0493
$erp = [decimal]0.0441
$eur = [decimal]1.0894
$weights = [ordered]@{A=0.50; B=0.20; C=0.15; D=0.10; E=0.03; F=0.02}
$valuationShares = [decimal]2.214472367 + [decimal]0.341768886 + [decimal]2.573 - [decimal]2.552
$driversFile = Join-Path $PSScriptRoot '03-model-meta-dcf.ps1'
$calendarFields = 'Imps,Px,Other,Units,Mix,Delivery,RD,Sales,Gna,RLFixed,Cap,DA,WC,Acq,SBC,Tax'.Split(',')
$terms = @{
    A = @('0.030','0.160','0.060')
    B = @('0.035','0.160','0.0625')
    C = @('0.025','0.120','0.069')
    D = @('0.020','0','0.075')
    E = @('0.027','0.120','0.065')
}

# September 2026 10-Q plus last disclosed separate finance lease balance from 2025 10-K.
$sepAssets = [ordered]@{
    PPE=253.222; Goodwill=23.421; Receivables=22.716; OtherCurrent=14.735; OperatingROU=26.576
    OtherLong=23.093; RestrictedCurrent=0.597; RestrictedLong=12.535
    CashAndSecurities=82.449; Private=32.624; OperatingVentures=4.732
}
$sepClaims = [ordered]@{
    DebtDue=2.747; LongDebt=80.922; FinanceLease=1.184; CurrentFinanceLease=0.308; Payables=19.097; OtherCurrent=41.392
    CapitalPayables=21.109; LegalCurrent=11.577; LegalLong=8.304; OperatingLease=31.173
    OtherLong=13.345; TaxLong=20.521; UncertainTax=7.110; Equity=272.386
}
$minimumCash = [decimal]12
$operatingCashRatio = [decimal]0.04
$privateMark = [decimal]0.75
$preferredBase = [decimal]12.500
$preferredBaseNet = [decimal]12.458375 - [decimal]0.004
$overAllotmentCash = [decimal]1.869
$overAllotmentFace = [decimal]37.5 * [decimal]1000 / 20 / 1000
$beforeFeeProceeds = [decimal]14.947075 + [decimal]8.9642625 * $eur
$afterFeeProceeds = [decimal]14.947075 - [decimal]0.009 + [decimal]0.013 + 
    ([decimal]8.9642625 - [decimal]0.005 + [decimal]0.0078) * $eur
$baseForwardUnits = [decimal]0.040
$addedForwardUnits = [decimal]0.006
$forwardPrice = [decimal]622.91875
$forwardExpense = [decimal]0.005
$escrowSpend = @('0','2.7','3.6','4.5','0','0','0','0','0','0')
$addLeases = @('14','19','23','24','22','19','15','12','10','8')
$legalCash = @('2.070','1.495','10.270','3.270','7.270','1.270','1.270','1.270','1.270','1.270')
$distressClaimsExDebtAndPref = @(28,8,56,43,12)
$decFraction = [decimal]0.105
$decInterestShare = [decimal]1 / 12
$q4Revenue = [decimal]74.500
$q4Costs = [decimal]177 - [decimal]127.077
$q4CashCapex = [decimal]140 - [decimal]85.824
$q4EconomicCapex = $q4CashCapex - [decimal]1 + [decimal]1.2 + [decimal]0.75
$q4Lines = [ordered]@{
    Ads=($q4Revenue-[decimal]1.300-[decimal]1.250); Other=[decimal]1.300; RL=[decimal]1.250; AI=[decimal]0
    Delivery=[decimal]14.8; RD=[decimal]25.2; Sales=[decimal]4; GNA=($q4Costs-[decimal]44)
    DA=[decimal]7.9; SBC=[decimal]8.2; Capex=$q4EconomicCapex; Acq=[decimal]0.650
}
$baseCalendar = @{Ads=([decimal]177.449+$q4Lines.Ads); Other=([decimal]2.987+$q4Lines.Other); RL=([decimal]1.276+$q4Lines.RL)}

function Assert-Close([decimal]$actual, [decimal]$expected, [string]$label) {
    if ([decimal]::Round($actual - $expected, 9) -ne 0) {
        throw "$label actual $actual expected $expected"
    }
}
function Get-Factor([decimal]$discount, [int]$years) {
    $factor = [decimal]1
    for ($i = 0; $i -lt $years; $i++) { $factor *= 1 + $discount }
    $factor
}
function Get-DecimalSum($values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += [decimal]$value }
    $total
}

Assert-Close ([decimal]::Round(100 / (Get-Factor ([decimal]0.10) 2), 4)) ([decimal]82.6446) 'Known discount'
Assert-Close (Get-DecimalSum $weights.Values) 1 'Unscaled probabilities'
$r = $rf + $erp

# Reuse only the stated calendar inputs and debt schedules, with no call to the model valuation.
$source = Get-Content -LiteralPath $driversFile -Raw
$fiscalDrivers = @{}
foreach ($block in [regex]::Matches($source, "(?ms)^([A-E]) = @'\r?\n(.*?)\r?\n'@")) {
    $fiscalDrivers[$block.Groups[1].Value] = @($block.Groups[2].Value | ConvertFrom-Csv -Header $calendarFields)
}
$aiDrivers = @([regex]::Match($source, "(?ms)^\$" + "ai = @'\r?\n(.*?)\r?\n'@").Groups[1].Value | ConvertFrom-Csv)
if ($fiscalDrivers.Count -ne 5 -or $aiDrivers.Count -ne 10) { throw 'Stated driver inputs not fully read' }
$notes = foreach ($currency in @('usd','eur')) {
    $noteRows = [regex]::Match($source, '(?ms)^\$'+$currency+'Notes = @\((.*?)^\)').Groups[1].Value
    $rate = [decimal]1
    if ($currency -eq 'eur') { $rate = $eur }
    foreach ($note in [regex]::Matches($noteRows, '@\((\d{4}),([\d.]+),([\d.]+)\)')) {
        [pscustomobject]@{Maturity=[int]$note.Groups[1].Value; Face=([decimal]$note.Groups[2].Value*$rate)
            Coupon=[decimal]$note.Groups[3].Value}
    }
}
$noteFace = Get-DecimalSum ($notes | ForEach-Object { $_.Face })
Assert-Close $noteFace (99+9*$eur) 'USD and EUR note faces'
$noteInterest = Get-DecimalSum ($notes | ForEach-Object { $_.Face*$_.Coupon })
$sepRestricted = [decimal]$sepAssets.RestrictedCurrent + [decimal]$sepAssets.RestrictedLong
$sepDebt = [decimal]$sepClaims.DebtDue + [decimal]$sepClaims.LongDebt + [decimal]$sepClaims.FinanceLease
$sepWC = [decimal]$sepAssets.Receivables + [decimal]$sepAssets.OtherCurrent - [decimal]$sepAssets.RestrictedCurrent -
    [decimal]$sepClaims.Payables - [decimal]$sepClaims.OtherCurrent + [decimal]$sepClaims.DebtDue +
    [decimal]$sepClaims.LegalCurrent + [decimal]$sepClaims.CapitalPayables
$otherAssets = [decimal]$sepAssets.OperatingROU + [decimal]$sepAssets.OtherLong - [decimal]$sepAssets.RestrictedLong +
    [decimal]$sepAssets.OperatingVentures
$otherClaims = [decimal]$sepClaims.OperatingLease + [decimal]$sepClaims.OtherLong - [decimal]$sepClaims.LegalLong -
    [decimal]$sepClaims.FinanceLease + [decimal]$sepClaims.TaxLong - [decimal]$sepClaims.UncertainTax
$sepCapital = $minimumCash + $sepWC + [decimal]$sepAssets.PPE - [decimal]$sepClaims.CapitalPayables +
    [decimal]$sepAssets.Goodwill + $sepRestricted + $otherAssets - $otherClaims
$nonOperatingPrivate = [decimal]$sepAssets.Private - [decimal]$sepAssets.OperatingVentures
$sepCapitalFromFunding = [decimal]$sepClaims.Equity + $sepDebt + [decimal]$sepClaims.LegalCurrent +
    [decimal]$sepClaims.LegalLong + [decimal]$sepClaims.UncertainTax -
    ([decimal]$sepAssets.CashAndSecurities - $minimumCash) - $nonOperatingPrivate
Assert-Close $sepCapital $sepCapitalFromFunding 'September asset and financing methods'
$leverage = $sepDebt / $sepCapital
$octNov = 1 - [decimal]1 / 3
$octNovWC = [decimal]2.5
$cashBeforeProceeds = [decimal]$sepAssets.CashAndSecurities + [decimal]0.62*$q4Revenue -
    $octNov*$q4Costs - [decimal]0.82 - [decimal]2.2 +
    $octNov*($q4Lines.DA+$q4Lines.SBC) - $octNovWC -
    $octNov*($q4CashCapex+[decimal]0.75+$q4Lines.Acq) - [decimal]2.8
$financeLease = [decimal]$sepClaims.FinanceLease + $octNov*([decimal]1.2-1)
$openingDebt = $noteFace + $financeLease
$openingPPE = [decimal]$sepAssets.PPE + $octNov*($q4EconomicCapex-$q4Lines.DA)
$openingGoodwill = [decimal]$sepAssets.Goodwill + $octNov*$q4Lines.Acq
$openingWC = $sepWC + $octNovWC
$openingCapital = $openingPPE - [decimal]$sepClaims.CapitalPayables + $openingGoodwill + $openingWC +
    $minimumCash + $sepRestricted + $otherAssets - $otherClaims
$openingCoupon = $noteInterest + $financeLease*[decimal]0.041

$dec26 = @{}
foreach ($key in $q4Lines.Keys) {
    if ($key -in @('Ads','Other','RL','AI')) { $dec26[$key] = [decimal]0.38*$q4Lines[$key] }
    else { $dec26[$key] = $q4Lines[$key]/3 }
}
function Get-EBIT($lines) {
    ($lines.Ads + $lines.Other + $lines.RL + $lines.AI) - ($lines.Delivery + $lines.RD + $lines.Sales + $lines.GNA)
}
function Get-Periods([string]$id) {
    $calendar = $baseCalendar
    $december = $dec26
    $priorTax = [decimal]0.16
    for ($i = 0; $i -lt 10; $i++) {
        $d = $fiscalDrivers[$id][$i]
        $ads = $calendar.Ads * (100 + [decimal]$d.Imps) * (100 + [decimal]$d.Px) / 10000
        $other = $calendar.Other * (100 + [decimal]$d.Other) / 100
        $rl = $calendar.RL * (100 + [decimal]$d.Units) * (100 + [decimal]$d.Mix) / 10000
        $ai = $serving = $aiOverhead = [decimal]0
        if ($id -eq 'B') {
            $a = $aiDrivers[$i]
            $ai = [decimal]$a.Paid*[decimal]$a.Arpu/1000 + [decimal]$a.Gmv*[decimal]$a.Take/100 +
                [decimal]$a.Api*[decimal]$a.Price
            $serving = $ai*[decimal]$a.Serving/100
            $aiOverhead = $ai*[decimal]$a.Overhead/100
        }
        $core = $ads+$other
        $sales = $core+$rl+$ai
        $da = $sales*[decimal]$d.DA/100
        $calendar = @{
            Ads=$ads; Other=$other; RL=$rl; AI=$ai
            Delivery=($core*[decimal]$d.Delivery/100+$rl*[decimal]0.95+$serving+$da*[decimal]0.65)
            RD=($core*[decimal]$d.RD/100+[decimal]$d.RLFixed*[decimal]0.80+$aiOverhead*[decimal]0.75+$da*[decimal]0.35)
            Sales=($core*[decimal]$d.Sales/100+[decimal]$d.RLFixed*[decimal]0.13+$aiOverhead*[decimal]0.15)
            GNA=($core*[decimal]$d.Gna/100+[decimal]$d.RLFixed*[decimal]0.07+$aiOverhead*[decimal]0.10)
            DA=$da; Capex=($sales*[decimal]$d.Cap/100); Acq=($sales*[decimal]$d.Acq/100); SBC=($sales*[decimal]$d.SBC/100)
        }
        $currentTax = [decimal]$d.Tax/100
        $period = @{DecEBIT=(Get-EBIT $december); DecTax=$priorTax; JanNovTax=$currentTax; WC=([decimal]$d.WC/100)}
        $nextDecember = @{}
        foreach ($key in $q4Lines.Keys) {
            $period[$key] = $december[$key] + (1-$decFraction)*$calendar[$key]
            $nextDecember[$key] = $decFraction*$calendar[$key]
        }
        $december = $nextDecember
        $priorTax = $currentTax
        [pscustomobject]$period
    }
}
$periods = @{}
foreach ($id in @('A','B','C','D','E')) { $periods[$id] = @(Get-Periods $id) }

function Get-Coupon([int]$year, [decimal]$newRate, [decimal]$draws) {
    $coupon = $openingCoupon + $draws*$newRate
    foreach ($note in $notes) {
        if ($note.Maturity -le 2025+$year) { $coupon += $note.Face*($newRate-$note.Coupon) }
    }
    $coupon
}
function Get-Excess([int]$step) {
    $debtCash = $beforeFeeProceeds
    if ($step -ge 2) { $debtCash = $afterFeeProceeds }
    $preferredCash = $preferredClaim = $preferredBase
    if ($step -ge 1) {
        $preferredCash += $overAllotmentCash
        $preferredClaim += $overAllotmentFace
    }
    if ($step -ge 2) { $preferredCash += $preferredBaseNet - $preferredBase }
    $cash = $cashBeforeProceeds+$debtCash+$preferredCash
    $gross = $cash-$minimumCash+$nonOperatingPrivate*$privateMark
    [pscustomobject]@{Cash=$cash; Gross=$gross; Preferred=$preferredClaim; Net=($gross-$preferredClaim)}
}
function Get-Value([string]$id, [decimal]$rate, [int]$step, [switch]$NoBorrowing, [switch]$Hold) {
    $preferred = (Get-Excess $step).Preferred
    if ($id -eq 'F') {
        $recoveries = 30 + [decimal]0.42*$openingPPE + [decimal]0.72*[decimal]$sepAssets.Receivables +
            [decimal]0.45*[decimal]$sepAssets.Private + 55 + 2
        $claims = $openingDebt+$preferred+(Get-DecimalSum $distressClaimsExDebtAndPref)
        $unfloored = ($recoveries-$claims)/(Get-Factor $rate 2)/$valuationShares
        return [pscustomobject]@{Value=([math]::Max([decimal]0,$unfloored)); Unfloored=$unfloored; Recovery=$recoveries; Claims=$claims}
    }
    $g, $return, $renewalRate = $terms[$id] | ForEach-Object { [decimal]$_ }
    if ($return -eq 0) { $return = $rate }
    $borrowShare = $leverage
    if ($NoBorrowing) { $borrowShare = [decimal]0 }
    $ppe = $openingPPE
    $goodwill = $openingGoodwill
    $wc = $openingWC
    $noncurrentOperatingClaims = $otherClaims
    if ($step -ge 5) {
        $wc += [decimal]$sepClaims.CurrentFinanceLease
        $noncurrentOperatingClaims += [decimal]$sepClaims.CurrentFinanceLease
    }
    $cash = $minimumCash
    $escrow = $sepRestricted
    $leaseAdditions = $draws = $pvFlows = $pvLegal = [decimal]0
    $capital = $openingCapital
    $bookEquity = $capital-$openingDebt
    $priorSales = $baseCalendar.Ads + $baseCalendar.Other + $baseCalendar.RL
    $priorEBIT = [decimal]54.635+($q4Revenue-$q4Costs)
    $rows = [Collections.Generic.List[object]]::new()
    for ($year = 1; $year -le 10; $year++) {
        $row = $periods[$id][$year-1]
        $sales = $row.Ads+$row.Other+$row.RL+$row.AI
        $ebit = Get-EBIT $row
        $decemberFraction = $row.DecEBIT/$ebit
        $capex = $row.Capex
        $da = $row.DA
        $wcRatio = $row.WC
        if ($Hold -and $year -gt 4) {
            $anchor = $rows[3]
            $ebit = $sales*$anchor.EBIT/$anchor.Revenue
            $capex = $sales*$anchor.Capex/$anchor.Revenue
            $da = $sales*$anchor.DA/$anchor.Revenue
            $wcRatio = $anchor.WC/$anchor.Revenue
        }
        $interest = Get-Coupon $year $renewalRate $draws
        $pretax = $ebit-$interest
        $tax = $pretax*$row.JanNovTax
        if ($step -ge 3) {
            $decPreTax = $ebit*$decemberFraction-$interest*$decInterestShare
            $tax = $decPreTax*$row.DecTax+($pretax-$decPreTax)*$row.JanNovTax
        } elseif ($year -eq 1) {
            $tax = $pretax*($decemberFraction*$row.DecTax+(1-$decemberFraction)*$row.JanNovTax)
        }
        $ni = $pretax-$tax
        $wcNext = $sales*$wcRatio
        $cashNext = [math]::Max($minimumCash,$sales*$operatingCashRatio)
        $wcInvestment = $wcNext+$cashNext-$wc-$cash
        $wc = $wcNext
        $cash = $cashNext
        $escrowUsed = [decimal]$escrowSpend[$year-1]
        $escrow -= $escrowUsed
        $otherInvest = $row.Acq-$escrowUsed
        $ppe += $capex-$da
        $goodwill += $row.Acq
        $leaseAdditions += [decimal]$addLeases[$year-1]
        $assetsNetOfOperatingClaims = $ppe + $goodwill + $wc + $cash + $escrow + $otherAssets +
            $leaseAdditions - ($noncurrentOperatingClaims+$leaseAdditions+[decimal]$sepClaims.CapitalPayables)
        $netInvestment = $assetsNetOfOperatingClaims-$capital
        Assert-Close $netInvestment ($capex-$da+$wcInvestment+$otherInvest) "$id $year investment"
        $capital = $assetsNetOfOperatingClaims
        $draw = $borrowShare*$netInvestment
        $draws += $draw
        $owner = $ni+$da-$capex-$wcInvestment-$otherInvest+$draw
        $reinvestedEquity = $ni-$owner
        $bookEquity += $reinvestedEquity
        $debt = $openingDebt+$draws
        Assert-Close ($debt+$bookEquity) $capital "$id $year balance"
        $factor = Get-Factor $rate $year
        $pvFlows += $owner/$factor
        $pvLegal += [decimal]$legalCash[$year-1]/$factor
        $incrementalMargin = ($ebit-$priorEBIT)/($sales-$priorSales)
        $rows.Add([pscustomobject][ordered]@{
            Year=$year; Revenue=$sales; Growth=($sales/$priorSales-1); Ads=$row.Ads; Other=$row.Other; RL=$row.RL; AI=$row.AI
            Delivery=$row.Delivery; RD=$row.RD; SalesCost=$row.Sales; GNA=$row.GNA; EBIT=$ebit; IncrementalMargin=$incrementalMargin
            SBC=$row.SBC; Interest=$interest; Tax=$tax; NI=$ni; DA=$da; Capex=$capex; WCInvest=$wcInvestment; OtherInvest=$otherInvest
            NetInvest=$netInvestment; Draw=$draw; OwnerCF=$owner; PPE=$ppe; Intangible=$goodwill; WC=$wc; Cash=$cash
            Restricted=$escrow; OtherAssets=($otherAssets+$leaseAdditions); OtherClaims=($noncurrentOperatingClaims+$leaseAdditions)
            IC=$capital; Debt=$debt; Equity=$bookEquity
        })
        $priorSales = $sales
        $priorEBIT = $ebit
    }
    $last = $rows[9]
    $terminalTax = $periods[$id][9].JanNovTax
    $yr11Operating = $last.EBIT*(1+$g)
    $nopat = $yr11Operating*(1-$terminalTax)
    $yr11Interest = Get-Coupon 11 $renewalRate $draws
    $yr11NI = ($yr11Operating-$yr11Interest)*(1-$terminalTax)
    $yr11Invest = $nopat/$return*$g
    Assert-Close ($yr11Invest/$nopat) ($g/$return) "$id terminal new-capital investment"
    $yr11Owner = $yr11NI-$yr11Invest+$borrowShare*$yr11Invest
    $terminal = $yr11Owner/($rate-$g)
    $discountedTerminal = $terminal/(Get-Factor $rate 10)
    $forwardUnits = $baseForwardUnits
    if ($step -ge 4) { $forwardUnits += $addedForwardUnits }
    $forwardNominal = $forwardUnits*$forwardPrice
    if ($step -ge 2) { $forwardNominal -= $forwardExpense }
    $forwardCash = $forwardNominal/(Get-Factor $rate 1)
    $beforeForward = $pvFlows+$discountedTerminal+(Get-Excess $step).Net-$pvLegal
    $unfloored = ($beforeForward+$forwardCash)/($valuationShares+$forwardUnits)
    [pscustomobject]@{
        Value=([math]::Max([decimal]0,$unfloored)); Unfloored=$unfloored; Rows=$rows; ForwardPV=$forwardCash
        PVFlows=$pvFlows; Terminal=$terminal; PVTerminal=$discountedTerminal; PVLegal=$pvLegal
        NOPAT11=$nopat; Interest11=$yr11Interest; NI11=$yr11NI; Invest11=$yr11Invest; Owner11=$yr11Owner
        R=$return; G=$g; InvestmentShare10=($last.NetInvest/($last.EBIT*(1-$terminalTax)))
        InvestmentShare11=($g/$return); Margin10=($last.EBIT/$last.Revenue)
    }
}

"CONSTANTS r=$r, shares=$valuationShares, L=$leverage, SeptIC=$sepCapital, SeptDebt=$sepDebt, SepWC=$sepWC"
"OPEN NovDebt=$openingDebt, NovCoupon=$openingCoupon, NovCapital=$openingCapital, NovPPE=$openingPPE, cashBeforeProceeds=$cashBeforeProceeds"
"R5 corrected SeptWC=$($sepWC+[decimal]$sepClaims.CurrentFinanceLease), NovWC=$($openingWC+[decimal]$sepClaims.CurrentFinanceLease), SeptOtherOperatingClaims=$($otherClaims+[decimal]$sepClaims.CurrentFinanceLease)"
foreach ($s in 0..5) {
    $x = Get-Excess $s
    ('EXCESS {0}: Cash={1:F9} Gross={2:F9} Preferred={3:F6} Net={4:F9}' -f $s,$x.Cash,$x.Gross,$x.Preferred,$x.Net)
}
# Steps are the original model followed by R1 through R5. R6 corrects display only.
$weighted = @(foreach ($stage in 0..5) { [decimal]0 })
foreach ($id in $weights.Keys) {
    $steps = @(foreach ($stage in 0..5) { Get-Value $id $r $stage })
    $fixed = $steps[5]
    for ($stage = 0; $stage -le 5; $stage++) { $weighted[$stage] += $steps[$stage].Value*[decimal]$weights[$id] }
    "$id stage values: " + (($steps | ForEach-Object { '{0:F9}' -f $_.Value }) -join ' / ')
    $low = Get-Value $id ($r-[decimal]0.01) 5
    $high = Get-Value $id ($r+[decimal]0.01) 5
    if ($id -eq 'F') {
        ('Raw before {0:F9}; Raw after {1:F9}; Proceeds {2:F6}; Claims {3:F6}; sensitivities {4:F2}/{5:F2}/N/A/N/A' -f
            $steps[0].Unfloored,$fixed.Unfloored,$fixed.Recovery,$fixed.Claims,$low.Value,$high.Value)
        continue
    }
    $noDebt = Get-Value $id $r 5 -NoBorrowing
    $held = Get-Value $id $r 5 -Hold
    ('SENS: {0:F2}/{1:F2}/{2:F2}/{3:F2}' -f $low.Value,$high.Value,$noDebt.Value,$held.Value)
    foreach ($k in @('ForwardPV','PVFlows','Terminal','PVTerminal','PVLegal','NOPAT11','Interest11','NI11','Invest11','Owner11','R','G','InvestmentShare10','InvestmentShare11','Margin10')) {
        ('{0}={1:F6}' -f $k,$fixed.$k)
    }
    'Annual columns: ' + (($fixed.Rows[0].PSObject.Properties | ForEach-Object Name) -join '|')
    foreach ($row in $fixed.Rows) {
        (($row.PSObject.Properties | ForEach-Object { '{0:F6}' -f $_.Value }) -join '|')
    }
    'Original annual tax: '+(($steps[0].Rows | ForEach-Object { '{0:F6}' -f $_.Tax }) -join '|')
}
for ($stage = 0; $stage -le 5; $stage++) { 'WEIGHTED {0}={1:F9}' -f $stage,$weighted[$stage] }





