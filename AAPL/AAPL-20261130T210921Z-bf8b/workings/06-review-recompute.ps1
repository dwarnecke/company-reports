param([string]$OutcomeJson)
$ErrorActionPreference = 'Stop'

# Sources are the FY2026 10-K, FY2026 quarterly statements, November 2 call,
# November notes offering, Treasury daily curve and Damodaran monthly premium.
# Dollars and shares in millions, except for per-share values.
[datetime]$asOf = '2026-11-30'
[decimal]$discountRate = [decimal]0.0493 + [decimal]0.0441
[decimal]$basicShares = 14532.182
[decimal]$shares = $basicShares + [decimal]14630.318 - [decimal]14570.195
[decimal]$securitiesAndCash = 36305 + 20417 + 80213
[decimal]$minimumCash = 30000
[decimal]$newDebtProceeds = 7470
[decimal]$excess = $securitiesAndCash - $minimumCash + $newDebtProceeds - [decimal]0.27 * $basicShares
[decimal]$shortDebt = 1997
[decimal]$leaseDebt = 700 + 756
[decimal]$termDebtAtBook = 9906 + 68208
[decimal]$termDebtAtFace = 78678
[decimal]$offeringAtFace = 500 + 750 + 1000 + 1000 + 1000 + 1250 + 2000
[decimal]$filedDebt = $shortDebt + $leaseDebt + $termDebtAtBook
[decimal]$debtAtOpen = $filedDebt + $newDebtProceeds
[decimal]$receivables = 43817 + 39896
[decimal]$inventory = 14541
[decimal]$otherCurrentAssets = 18881 - 5422
[decimal]$payables = 82252
[decimal]$otherCurrentLiab = 66124 - 700
[decimal]$deferredRevenue = 9636
[decimal]$otherLongAssets = 78116
[decimal]$otherLongLiab = 54332 - 756
[decimal]$ppeAtOpen = 52084
[decimal]$rightsAtOpen = 20278 + 5422
[decimal]$annualSales = 478834
[decimal]$annualServices = 123301
[decimal]$guidedRevenueGrowth = 0.085
[decimal]$guidedGrossMargin = 0.455
[decimal]$guidedOpex = 20600
[decimal]$guidedTax = 0.17
$salesHistory = @(
    ,([decimal[]](85269,8386,8595,11493,30013))
    ,([decimal[]](56994,8399,6914,7901,30976))
    ,([decimal[]](54252,10352,6191,7883,30739))
    ,([decimal[]](57583,10792,6229,8300,31573))
)
$growthByQuarter = @(
    ,([decimal[]](0,.02,.02,.02,.085))
    ,([decimal[]](.04,.02,.01,.02,.08))
    ,([decimal[]](.04,.03,.01,.02,.08))
    ,([decimal[]](.035,.03,.02,.02,.08))
    ,([decimal[]](.045,.038,.02,.025,.08))
)
[decimal[]]$filedRightsAmort = 6617,6044,5517,3815,756,700,500,212,0,0,0  # 1,412 thereafter, split per Model.
$ids = @('A','B','C','D','E','F')
$names = @('Integrated Continuity','Siri Monetization','App Fee Reset','Search Payment Reset','Ecosystem Unbundles','Financial Restructuring')
[decimal[]]$odds = .50,.15,.15,.10,.09,.01

function Assert-Near([decimal]$Actual,[decimal]$Expected,[string]$Check,[decimal]$Tolerance=0) {
    if ([Math]::Abs($Actual-$Expected) -gt $Tolerance) { throw "$Check expected $Expected, received $Actual" }
}
function Total([decimal[]]$Amounts) {
    [decimal]$result = 0
    foreach ($amount in $Amounts) { $result += $amount }
    return $result
}
function Compound([decimal]$Rate,[int]$Years) {
    [decimal]$result = 1
    for ($year=0; $year -lt $Years; $year++) { $result *= 1+$Rate }
    return $result
}
function Fiscal-Close([int]$Year) {
    $day = [datetime]::new($Year,9,30)
    return $day.AddDays(-(([int]$day.DayOfWeek+1)%7))
}
function Cent([decimal]$Value) { return [Math]::Round($Value,2,[MidpointRounding]::AwayFromZero) }

Assert-Near ([decimal]121 / (Compound .1 2)) 100 'known decimal calculation'
Assert-Near (Total $odds) 1 'probability sum' .000000001
foreach ($weight in $odds) {
    if ($weight -lt .10) { Assert-Near ($weight % [decimal]0.01) 0 'fine probability step' }
    else { Assert-Near ($weight % [decimal]0.05) 0 'probability step' }
}

# Read literal forecast drivers without running any Model, Refute or Compare code.
$assumptions = @{}
foreach ($line in Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1')) {
    if ($line -like 'function *') { break }
    if ($line -match '^\[(?:int|decimal|decimal\[\])\]\$(?<name>\w+)\s*=\s*(?<numbers>[-+]?(?:\d+(?:\.\d+)?|\.\d+)(?:\s*,\s*[-+]?(?:\d+(?:\.\d+)?|\.\d+))*)\s*(?:#.*)?$') {
        $assumptions.Add($Matches.name,[decimal[]]($Matches.numbers -split ','))
    }
}
function Driver([string]$Name,[int]$Index=0) {
    if (!$assumptions.ContainsKey($Name) -or $Index -lt 0 -or $Index -ge $assumptions[$Name].Count) { throw "Driver $Name index $Index" }
    return $assumptions[$Name][$Index]
}

[decimal]$initialWc = $minimumCash + $receivables + $inventory + $otherCurrentAssets - $payables - $otherCurrentLiab - $deferredRevenue
[decimal]$filedOperatingCapital = $initialWc + $ppeAtOpen + $rightsAtOpen + $otherLongAssets - $otherLongLiab
[decimal]$borrowShare = $filedDebt / $filedOperatingCapital
Assert-Near $filedOperatingCapital (112093 + $filedDebt - $securitiesAndCash + $minimumCash) 'opening capital ties to equity'
Assert-Near (Total @($salesHistory | ForEach-Object {Total $_})) $annualSales 'TTM sales from quarters'
Assert-Near (Total @($salesHistory | ForEach-Object {$_[4]})) $annualServices 'TTM Services from quarters'
Assert-Near (700+500+212) 1412 'filed thereafter amortization'
Assert-Near (Total $filedRightsAmort) 24161 'filed amortization total'

$fiscal26 = Fiscal-Close 2026
$fiscal27 = Fiscal-Close 2027
$fiscal28 = Fiscal-Close 2028
$q1Length = 91 + ($fiscal28-$fiscal27).Days - 364
$guidedStubDays = ($fiscal26.AddDays(91)-$asOf).Days
$nextHolidayDays = ($asOf.AddYears(1)-$fiscal27).Days
$daysInP1 = ($asOf.AddYears(1)-$asOf).Days

function Rights-Expense([datetime]$Start,[datetime]$End) {
    [decimal]$expense=0
    for ($year=2027; $year -le 2037; $year++) {
        $startFiscal = Fiscal-Close ($year-1)
        $endFiscal = Fiscal-Close $year
        $first = if ($Start -gt $startFiscal) {$Start} else {$startFiscal}
        $last = if ($End -lt $endFiscal) {$End} else {$endFiscal}
        if ($last -gt $first) { $expense += $filedRightsAmort[$year-2027] * ($last-$first).Days / ($endFiscal-$startFiscal).Days }
    }
    return $expense
}
[decimal]$elapsedExpense = Rights-Expense $fiscal26 $asOf
[decimal[]]$datedAmort = for ($i=0; $i -lt 10; $i++) { Rights-Expense $asOf.AddYears($i) $asOf.AddYears($i+1) }
Assert-Near ($elapsedExpense+(Total $datedAmort)) 24161 'amortization by dates' .00000001

[decimal[]]$firstProducts = 0,0,0,0,0
[decimal]$baseFirstEbit = 0
[decimal]$guidedEbit = 0
for ($quarter=0; $quarter -lt 5; $quarter++) {
    $baseSales = if ($quarter -eq 4) {$guidedProducts} else {$salesHistory[$quarter]}
    [decimal[]]$projected = for ($product=0; $product -lt 5; $product++) {
        $baseSales[$product]*(1+$growthByQuarter[$quarter][$product])
    }
    [decimal]$fraction = 1
    if ($quarter -eq 0) {
        $projected[0] = (Total $baseSales)*(1+$guidedRevenueGrowth)-(Total $projected[1..4])
        $guidedProducts = $projected.Clone()
        $ebitQuarter = (Total $projected)*$guidedGrossMargin-$guidedOpex
        $guidedEbit = $ebitQuarter
        $fraction = [decimal]$guidedStubDays/91
    } else {
        $ebitQuarter = (Total $projected[0..3])*(Driver quarterProductMargin $quarter) + $projected[4]*(Driver quarterServiceMargin $quarter) -
            (Total $projected)*((Driver quarterRdRatio $quarter)+(Driver quarterSgaRatio $quarter))
    }
    if ($quarter -eq 4) {
        $ordinaryQuarter = Total $projected
        $longQuarter = $ordinaryQuarter*$q1Length/91
        $fraction = ([decimal]$nextHolidayDays/$q1Length)*([decimal]$q1Length/91)
        Assert-Near ($longQuarter*$nextHolidayDays/$q1Length) ($ordinaryQuarter*$nextHolidayDays/91) 'R1 included sales' .00000001
    }
    for ($product=0; $product -lt 5; $product++) { $firstProducts[$product] += $projected[$product]*$fraction }
    $baseFirstEbit += $ebitQuarter*$fraction
}

function Value-Case([string]$Id,[decimal]$Rate,[bool]$DateRights,[bool]$RollTerminal,[bool]$UseTaxGuide,[switch]$NoNew,[switch]$Hold) {
    $products = $firstProducts.Clone()
    [decimal]$previousWc = $initialWc
    [decimal]$ppe = $ppeAtOpen
    [decimal]$rights = $rightsAtOpen
    if ($DateRights) { $rights -= $elapsedExpense }
    [decimal]$debt = $debtAtOpen
    [decimal]$equity = $initialWc+$ppe+$rights+$otherLongAssets-$otherLongLiab-$debt
    [decimal]$discount = 1
    [decimal]$pv = 0
    [decimal]$p1Benefit = 0
    $ledger = [Collections.Generic.List[object]]::new()
    for ($year=0; $year -lt 10; $year++) {
        $j = $year-1
        [decimal]$extraSales = 0
        [decimal]$extraEbit = 0
        switch ($Id) {
            B { $extraSales = (Driver siriUsersMillions $year)*(Driver siriNetFee $year); $extraEbit = $extraSales*(Driver siriGm $year) }
            C { $extraSales = -(Driver addressableAppPurchases)*(Driver appCommission)*(Compound (Driver appTransactionGrowth) ($year+1))*(Driver appLeakage $year); $extraEbit = $extraSales*(Driver appLostContribution) }
            D { $extraSales = -(Driver searchBaseline)*(Compound (Driver searchPoolGrowth) ($year+1))*(Driver searchLoss $year); $extraEbit = $extraSales*(Driver searchLostContribution) }
        }
        if ($year -eq 0) {
            [decimal]$ebit = $baseFirstEbit
            if ($Id -eq 'E') {
                for ($product=0; $product -lt 4; $product++) {
                    $change = Driver firstSwitchHardwareChange $product
                    $products[$product] += $change
                    $ebit += $change*[decimal]0.366
                }
                $products[4] += Driver firstSwitchServicesChange
                $ebit += (Driver firstSwitchServicesChange)*[decimal]0.745
            }
        } else {
            $phone = 'corePhone'
            $hardware = @('macGrowth','ipadGrowth','wearableGrowth')
            [decimal]$hardwareUplift = 0
            [decimal]$productsMargin = Driver productGm $j
            [decimal]$servicesMargin = Driver servicesGm $j
            [decimal]$rdRatio = Driver rdRatio $j
            [decimal]$sgaRatio = Driver sgaRatio $j
            $servicesFactor = (1+(Driver serviceUserGrowth $j))*(1+(Driver serviceYieldGrowth $j))
            switch ($Id) {
                B { $phone='siriPhone'; $hardwareUplift=Driver siriOtherHardwareUplift $j; $productsMargin+=Driver siriProductGmUplift $j; $rdRatio+=Driver siriRdUplift $j }
                C { $sgaRatio+=Driver appSgaUplift }
                D { $rdRatio+=Driver searchRdUplift }
                E {
                    $phone='switchPhone'; $hardware=@('switchMacGrowth','switchIpadGrowth','switchWearableGrowth')
                    $servicesFactor=1+(Driver switchServiceGrowth $j)
                    $productsMargin=Driver switchProductGm $j; $servicesMargin=Driver switchServicesGm $j
                    $rdRatio=Driver switchRdRatio $j; $sgaRatio=Driver switchSgaRatio $j
                }
            }
            $products[0] *= (1+(Driver ($phone+'Units') $j))*(1+(Driver ($phone+'Mix') $j))
            for ($product=1; $product -lt 4; $product++) { $products[$product] *= 1+(Driver $hardware[$product-1] $j)+$hardwareUplift }
            $products[4] *= $servicesFactor
            $ebit = (Total $products[0..3])*$productsMargin + $products[4]*$servicesMargin - (Total $products)*($rdRatio+$sgaRatio)
        }
        $ebit += $extraEbit
        [decimal]$sales = (Total $products)+$extraSales
        [decimal]$serviceSales = $products[4]+$extraSales
        [decimal]$capexRatio = Driver capexCore $year
        [decimal]$depRatio = Driver depreciationCore $year
        [decimal]$rightRatio = Driver rightsCore $year
        [decimal]$stockRatio = Driver inventoryRatio $year
        [decimal]$apRatio = $payables/$annualSales
        [decimal]$coupon = Driver interestRate $year
        [decimal]$tax = Driver taxRate $year
        if ($Id -eq 'B') {
            $capexRatio+=Driver siriCapexUplift $year; $depRatio+=Driver siriDepreciationUplift $year; $rightRatio+=Driver rightsSiriUplift $year
        }
        if ($Id -eq 'E') {
            $capexRatio=Driver switchCapex $year; $depRatio=Driver switchDepreciation $year; $rightRatio=Driver rightsSwitch $year
            $stockRatio=Driver switchInventoryRatio $year; $apRatio=Driver switchApRatio $year; $coupon+=Driver switchSpread $year
        }
        $ca = $sales*(($minimumCash+$receivables+$otherCurrentAssets)/$annualSales+$stockRatio)
        $cl = $sales*($otherCurrentLiab/$annualSales+$apRatio)+$serviceSales*$deferredRevenue/$annualServices
        $capex = $sales*$capexRatio
        $dep = $sales*$depRatio
        $newRights = $serviceSales*$rightRatio
        $amort = $filedRightsAmort[$year]
        if ($DateRights) { $ebit += $amort-$datedAmort[$year]; $amort=$datedAmort[$year] }
        $life = [int](Driver intangibleLife)
        for ($vintage=[Math]::Max(0,$year-$life); $vintage -lt $year; $vintage++) { $amort += $ledger[$vintage].NewRights/$life }
        if ($Hold -and $year -ge (Driver preFadePeriod)) {
            $base = $ledger[(Driver preFadePeriod)-1]
            $scale = $sales/$base.Sales
            $ebit=$base.Ebit*$scale; $capex=$base.Capex*$scale; $dep=$base.Dep*$scale
            $amort=$base.Amort*$scale; $ca=$base.Ca*$scale; $cl=$base.Cl*$scale
        }
        $wc = $ca-$cl
        $netInvestment = ($capex-$dep)+($newRights-$amort)+($wc-$previousWc)
        $drawing = $netInvestment*$borrowShare
        if ($NoNew -and $drawing -gt 0) { $drawing=0 }
        $drawing = [Math]::Max([decimal](-$debt),[decimal]$drawing)
        $interest = $debt*$coupon
        $pretax = $ebit-$interest
        $taxExpense = $pretax*$tax
        if ($year -eq 0 -and $UseTaxGuide) {
            $stubPretax = $guidedEbit*$guidedStubDays/91 - $interest*$guidedStubDays/$daysInP1
            $p1Benefit = $stubPretax*($tax-$guidedTax)
            $taxExpense = ($pretax-$stubPretax)*$tax + $stubPretax*$guidedTax
        }
        $ni = $pretax-$taxExpense
        $owner = $ni-$netInvestment+$drawing
        $discount *= 1+$Rate
        $pv += $owner/$discount
        $previousWc=$wc; $ppe+=$capex-$dep; $rights+=$newRights-$amort; $debt+=$drawing; $equity+=$ni-$owner
        Assert-Near ($ca+$ppe+$rights+$otherLongAssets) ($cl+$otherLongLiab+$debt+$equity) "$Id year $($year+1) balance sheet" .000001
        $ledger.Add([pscustomobject]@{ Sales=$sales; Ebit=$ebit; Capex=$capex; Dep=$dep; Amort=$amort; NewRights=$newRights; Ca=$ca; Cl=$cl; Owner=$owner })
    }
    $g = Driver terminalGrowth $ids.IndexOf($Id)
    $returnOnCapital = Driver terminalRoc $ids.IndexOf($Id)
    if ($returnOnCapital -eq 0) { $returnOnCapital=$Rate }
    $nopat = $ebit*(1+$g)*(1-$tax)
    $terminalInvestment = $nopat*$g/$returnOnCapital
    $terminalDraw = $borrowShare*$terminalInvestment
    if ($NoNew) { $terminalDraw=0 }
    $couponAfterTax = $coupon*(1-$tax)
    $cashBeforeInterest = $nopat-$terminalInvestment+$terminalDraw
    $p11Owner = $cashBeforeInterest-$couponAfterTax*$debt
    $terminal = $p11Owner/($Rate-$g)
    if ($RollTerminal) {
        [decimal]$terminal = 0
        [decimal]$terminalDiscount = 1
        [decimal]$discountStep = 1/(1+$Rate)
        $terminalDebt = $debt
        $yearDraw = $terminalDraw
        $yearFlow = $cashBeforeInterest
        for ($year=1; $year -le 650; $year++) {
            $terminalDiscount *= $discountStep
            $terminal += ($yearFlow-$couponAfterTax*$terminalDebt)*$terminalDiscount
            $terminalDebt += $yearDraw
            $yearDraw *= 1+$g
            $yearFlow *= 1+$g
        }
        $closed = $p11Owner/($Rate-$g)-$couponAfterTax*($terminalDraw-$g*$debt)/($Rate*($Rate-$g))
        Assert-Near $terminal $closed "$Id terminal sum and closed form" .00005
    }
    $unfloored = ($pv+$terminal/$discount+$excess)/$shares
    return [pscustomobject]@{ Equity=[Math]::Max([decimal]0,[decimal]$unfloored); Unfloored=$unfloored; P1Sales=$ledger[0].Sales;
        P1Owner=$ledger[0].Owner; Pv=$pv; PvTerminal=$terminal/$discount; P11Owner=$p11Owner; TaxBenefit=$p1Benefit }
}

$recovery = (Driver distressLiquidCash)+$receivables*(Driver receivablesRecovery)+$inventory*(Driver inventoryRecovery)+
    $otherCurrentAssets*(Driver otherCurrentRecovery)+$ppeAtOpen*(Driver ppeRecovery)+$rightsAtOpen*(Driver licenseRecovery)+
    $otherLongAssets*(Driver otherLongRecovery)+(Driver unbookedFranchiseSale)
$opLeaseClaims=Driver operatingLeases
$operatingClaims=$payables+$opLeaseClaims+($otherCurrentLiab+$deferredRevenue+$otherLongLiab-$opLeaseClaims)*(Driver residualOperatingClaimsPaid)+(Driver administrationCosts)
$oldClaims = $operatingClaims+$debtAtOpen
$faceClaims = $operatingClaims+$shortDebt+$leaseDebt+$termDebtAtFace+$offeringAtFace
$distressDiscount = Compound $discountRate (Driver distressRecoveryPeriod)
$fOld = ($recovery-$oldClaims)/$distressDiscount/$shares
$fNew = ($recovery-$faceClaims)/$distressDiscount/$shares
[decimal[]]$weightsByStage=0,0,0,0
$recomputed = [ordered]@{}
for ($i=0; $i -lt 5; $i++) {
    $id=$ids[$i]
    $model=Value-Case $id $discountRate $false $false $false
    $amortCorrection=Value-Case $id $discountRate $true $false $false
    $refute=Value-Case $id $discountRate $true $true $false
    $compare=Value-Case $id $discountRate $true $true $true
    $low=Value-Case $id ($discountRate-.01) $true $true $true
    $high=Value-Case $id ($discountRate+.01) $true $true $true
    $noNew=Value-Case $id $discountRate $true $true $true -NoNew
    $hold=Value-Case $id $discountRate $true $true $true -Hold
    $refuteLow=Value-Case $id ($discountRate-.01) $true $true $false
    $refuteHigh=Value-Case $id ($discountRate+.01) $true $true $false
    $refuteNoNew=Value-Case $id $discountRate $true $true $false -NoNew
    $refuteHold=Value-Case $id $discountRate $true $true $false -Hold
    $recomputed.Add($id,[pscustomobject]@{ Model=$model.Equity; R2=$amortCorrection.Equity; Refute=$refute.Equity; Compare=$compare.Equity;
        CompareSensitivities=@($low.Equity,$high.Equity,$noNew.Equity,$hold.Equity);
        RefuteSensitivities=@($refuteLow.Equity,$refuteHigh.Equity,$refuteNoNew.Equity,$refuteHold.Equity) })
    $valuations=@($model.Equity,$amortCorrection.Equity,$refute.Equity,$compare.Equity)
    for ($stage=0; $stage -lt $valuations.Count; $stage++) { $weightsByStage[$stage]+=$odds[$i]*$valuations[$stage] }
    Assert-Near ($compare.P1Owner-$refute.P1Owner) $compare.TaxBenefit "$id C1 cash change" .00000001
    Assert-Near ($compare.Equity-$refute.Equity) ($compare.TaxBenefit/(1+$discountRate)/$shares) "$id C1 equity change" .00000001
    '{0} Model/R2/Refute/Compare={1:F8}/{2:F8}/{3:F8}/{4:F8}; P1 Sales/owner={5:F3}/{6:F3}; P11 owner={7:F3}; PV interim/term={8:F3}/{9:F3}; sensitivities={10}' -f
        $id,$model.Equity,$amortCorrection.Equity,$refute.Equity,$compare.Equity,$compare.P1Sales,$compare.P1Owner,$compare.P11Owner,$compare.Pv,$compare.PvTerminal,
        (($recomputed[$id].CompareSensitivities | ForEach-Object { '{0:F6}' -f $_ }) -join '/')
}
$fEquity=[Math]::Max([decimal]0,[decimal]$fNew)
Assert-Near $fEquity 0 'F common recovery'
$recomputed.Add('F',[pscustomobject]@{ Model=0; R2=0; Refute=$fEquity; Compare=$fEquity; RefuteSensitivities=@(0,0,0,0) })
'R1 old/full FY28 Q1 revenue={0:F3}/{1:F3}; days={2}, P1 includes {3}; R2 elapsed/P1 amortization={4:F6}/{5:F6}' -f $ordinaryQuarter,$longQuarter,$q1Length,$nextHolidayDays,$elapsedExpense,$datedAmort[0]
'R4 recoveries/old claims/new claims={0:F3}/{1:F3}/{2:F3}; unfloored old/new={3:F6}/{4:F6}' -f $recovery,$oldClaims,$faceClaims,$fOld,$fNew
'C1 benefit before discount, USDm={0:F6}; r={1}; L={2}; shares={3}; excess={4}' -f $compare.TaxBenefit,$discountRate,$borrowShare,$shares,$excess
'Weighted Model/R2/Refute/Compare={0:F8}/{1:F8}/{2:F8}/{3:F8}; effects R2/R3/C1={4:F8}/{5:F8}/{6:F8}' -f $weightsByStage[0],$weightsByStage[1],$weightsByStage[2],$weightsByStage[3],
    ($weightsByStage[1]-$weightsByStage[0]),($weightsByStage[2]-$weightsByStage[1]),($weightsByStage[3]-$weightsByStage[2])

function Markdown-Rows([string]$Text,[string]$Section) {
    $body = ($Text -split [regex]::Escape("## $Section"),2)[1] -split '(?m)^## ',2 | Select-Object -First 1
    foreach ($line in $body -split '\r?\n') {
        if (!$line.StartsWith('|')) { continue }
        ,@($line.Trim().Trim('|').Split('|') | ForEach-Object {$_.Trim()})
    }
}
$refuteText=Get-Content (Join-Path $PSScriptRoot '..\04-refute.md') -Raw -Encoding UTF8
$compareText=Get-Content (Join-Path $PSScriptRoot '..\05-compare.md') -Raw -Encoding UTF8
function Parse-Usd([string]$Text) { return [decimal]::Parse($Text.Replace('$','').Trim(),[Globalization.CultureInfo]::InvariantCulture) }
$displayRows = [Collections.Generic.List[object]]::new()
foreach ($stage in 'Refute','Compare') {
    $report=if ($stage -eq 'Refute') {$refuteText} else {$compareText}
    $rows=@(Markdown-Rows $report 'Outcome table' | Where-Object {$_[0] -match '^[A-F]$'})
    Assert-Near $rows.Count 6 "$stage outcome count"
    [decimal]$shownTotal=0
    for ($i=0; $i -lt 6; $i++) {
        $row=$rows[$i]; $id=$ids[$i]
        if ($row[0] -cne $id -or $row[1] -cne $names[$i]) { throw "$stage wrong name or id $($row[0..1])" }
        Assert-Near ([decimal]$row[2]) $odds[$i] "$stage $id row probability"
        $printedValue=Parse-Usd $row[3]
        Assert-Near $printedValue (Cent $recomputed[$id].$stage) "$stage $id row valuation"
        $shownTotal+=$odds[$i]*$printedValue
        if ($stage -eq 'Compare') { $displayRows.Add([pscustomobject]@{Name=$names[$i]; Probability=$odds[$i]; FairValue=$printedValue}) }
    }
    if ($stage -eq 'Compare') { Assert-Near (Cent $shownTotal) (Cent $weightsByStage[3]) 'final rounded weighted value' }
    $publishedTotal=(Markdown-Rows $report 'Outcome table' | Where-Object {$_[1] -match 'Probability-weighted value'})
    Assert-Near (Parse-Usd $publishedTotal[3].Replace('*','')) (Cent $shownTotal) "$stage weighted value as displayed"
    "$stage total from displayed outcomes: $shownTotal"
    $sensitivityRows=@(Markdown-Rows $report 'Sensitivities' | Where-Object {$_[0] -in $ids})
    $expectedCount=if ($stage -eq 'Refute') {6} else {5}
    Assert-Near $sensitivityRows.Count $expectedCount "$stage sensitivity row count"
    $series="${stage}Sensitivities"
    foreach ($row in $sensitivityRows) {
        for ($i=1; $i -le 4; $i++) {
            Assert-Near (Parse-Usd $row[$i]) (Cent $recomputed[$row[0]].$series[$i-1]) "$stage $($row[0]) sensitivity $i"
        }
    }
    $startByFinding=@{R2='Model';R3='R2';C1='Refute'}
    $endByFinding=@{R2='R2';R3='Refute';C1='Compare'}
    $log=@(Markdown-Rows $report 'Change log' | Where-Object { $_[0] -in 'R2','R3','C1' })
    $requirements=if ($stage -eq 'Refute') {@('R2','R3')} else {@('C1')}
    Assert-Near $log.Count ($requirements.Count*5) "$stage change log row count"
    foreach ($finding in $requirements) {
        foreach ($id in $ids[0..4]) {
            $matched=@($log | Where-Object {$_[0] -eq $finding -and $_[1] -eq $id})
            Assert-Near $matched.Count 1 "$finding $id one log row"
            $entry=$matched[0]; $p=$odds[$ids.IndexOf($id)]
            $probabilityChange=$entry[2] -split '\s+\S+\s+'
            $valueChange=$entry[3] -split '\s+\S+\s+'
            $from=$startByFinding[$finding]; $to=$endByFinding[$finding]
            Assert-Near ([decimal]$probabilityChange[0]) $p "$finding $id before probability"
            Assert-Near ([decimal]$probabilityChange[1]) $p "$finding $id after probability"
            Assert-Near (Parse-Usd $valueChange[0]) (Cent $recomputed[$id].$from) "$finding $id before value"
            Assert-Near (Parse-Usd $valueChange[1]) (Cent $recomputed[$id].$to) "$finding $id after value"
        }
    }
}
$culture=[Globalization.CultureInfo]::InvariantCulture
if (!$OutcomeJson) {
    $jsonLines=foreach ($row in $displayRows) {
        '  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $row.Name,$row.Probability.ToString('F2',$culture),$row.FairValue.ToString('F2',$culture)
    }
    $OutcomeJson="[`n"+($jsonLines -join ",`n")+"`n]"
}
if (!$OutcomeJson.Trim().StartsWith('[') -or !$OutcomeJson.Trim().EndsWith(']')) { throw 'JSON requires a bare outcome array' }
$decoded=ConvertFrom-Json $OutcomeJson
Assert-Near $decoded.Count 6 'JSON outcome count'
for ($i=0; $i -lt 6; $i++) {
    $actual=$decoded[$i]; $expected=$displayRows[$i]
    if (($actual.PSObject.Properties.Name -join '|') -cne 'name|probability|fair_value' -or $actual.name -cne $expected.Name -or
        $actual.probability -isnot [ValueType] -or $actual.fair_value -isnot [ValueType] -or
        $actual.probability -is [bool] -or $actual.fair_value -is [bool]) { throw "JSON shape or name for $($ids[$i])" }
    Assert-Near ([decimal]$actual.probability) $expected.Probability 'JSON probability'
    Assert-Near ([decimal]$actual.fair_value) $expected.FairValue 'JSON fair value'
}
$OutcomeJson
'All report and JSON checks passed.'
