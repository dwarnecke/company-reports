$ErrorActionPreference = 'Stop'

# Load only the model's stated driver inputs. No prior forecast rows, owner flows, or valuation functions are used.
$driverFile = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$driverSource = Get-Content -Raw -LiteralPath $driverFile
$driverEnd = $driverSource.IndexOf("`nfunction Get-Capital")
if ($driverEnd -lt 0) { throw 'Could not isolate the model input block.' }
. ([scriptblock]::Create($driverSource.Substring(0, $driverEnd)))

# Refute findings are additive so the signed effects reconcile in log order.
$fy26AnnualCapex = 25.0
$fy26NineMonthCapex = 20.821
$fy26AnnualDA = 17.0
$fy26NineMonthDA = 12.025
$endFY26 = [datetime]'2027-01-30'
$endFY27 = [datetime]'2028-01-29'
$endQ3FY26 = [datetime]'2026-10-31'
$researchProbabilities = [ordered]@{A=.40;B=.15;C=.20;D=.10;E=.03;F=.02;G=.10}
$printedModel = [ordered]@{A=29.62;B=45.48;C=3.03;D=9.65;E=4.64;F=0.00;G=49.98}
$currentNumericTreasury = [decimal]0.0498

function Sum-OperatingWC($x) {
    $x.Cash + $x.Inv + $x.AR + $x.Prepaid - $x.AP - $x.Accr - $x.Gifts
}

function Build-Case([string]$id, [bool]$useCalendar, [bool]$isolateDestinations, $heldRatios=$null) {
    $d = $cases[$id]
    $b = $opening.Clone()
    $dividend = $shareCountDec9 * $oldDividendPerShare
    $available = $filed.Cash + $cashPreValueFCF - $buybacksPostBalanceSheet - $dividend
    $b.Cash = [Math]::Min($operatingCashFloor, $available)
    $lastWC = Sum-OperatingWC $b
    $equity = $lastWC + $b.PPE + $b.Other + $b.ROU - $b.Lease - $b.Debt
    $lossUK = $openingUKLosses
    $lossUS = 0.0
    $p1DTC = $fy26StubShare.DTC * ($fy26Full.Total - $fy26Full.Commercial - $fy26Full.Franchise - $fy26NineMonth.DTC)
    $p1Comm = $fy26StubShare.Commercial * ($fy26Full.Commercial - $fy26NineMonth.Commercial)
    $p1Fran = $fy26StubShare.Franchise * ($fy26Full.Franchise - $fy26NineMonth.Franchise)
    $p1EBIT = $fy26StubShare.EBIT * ($fy26Full.ManagementAdjustedPretax + $priorTariffRefund - $fy26NineMonth.Pretax)
    $oldQuarterWeight = ($endFY26 - $valuationDate).Days / ($endFY26 - $endQ3FY26).Days
    $newFiscalWeight = ($valuationDate.AddYears(1) - $endFY26).Days / ($endFY27 - $endFY26).Days
    for ($p = 1; $p -le 10; $p++) {
        $i = $p - 1
        # Each driver is converted into dollars independently, with an average equivalent store as the retail unit.
        $n = $d.Doors[$i]
        $physical = $n * $d.Transactions[$i] * $d.Basket[$i] / 1000.0
        $web = $d.Web[$i] * $d.WebTicket * [Math]::Pow(1 + $d.WebInfl, $i)
        if ($isolateDestinations -and $id -eq 'B') {
            $common = $cases.A.Doors[$i]
            $destination = [Math]::Max(0.0, ($n - $common))
            $physical = ($common * $cases.A.Transactions[$i] * $cases.A.Basket[$i] +
                $destination * $d.Transactions[$i] * $d.Basket[$i]) / 1000.0
            $web = $cases.A.Web[$i] * $cases.A.WebTicket * [Math]::Pow(1 + $cases.A.WebInfl, $i)
        }
        $dtc = $physical + $web + ($physical + $web) * $shared.GiftBreakage
        if ($i -eq 0) { $companyDelta = $n - 380; $partnerDelta = $d.Partners[$i] - 180; $franDelta = $d.Fran[$i] - 123 }
        else { $companyDelta = $n - $d.Doors[$i-1]; $partnerDelta = $d.Partners[$i] - $d.Partners[$i-1]; $franDelta = $d.Fran[$i] - $d.Fran[$i-1] }
        $newCompany = [Math]::Max(0, $companyDelta)
        $newPartner = [Math]::Max(0, $partnerDelta)
        $newFran = [Math]::Max(0, $franDelta)
        $commercial = $d.Partners[$i] * $d.PartnerRate[$i] / 1000.0 + $newPartner * $shared.PartnerOpenFill + $d.OtherComm[$i]
        $buildIndex = [Math]::Pow(1.024, $i)
        $franchising = $d.Fran[$i] * ($d.FranSell * $buildIndex * $shared.FranchiseRoyalty + $shared.FranchiseFixtures) + $newFran * $shared.FranchiseOpenFill
        $sales = $dtc + $commercial + $franchising

        $landed = $d.Landed[$i] * $dtc
        $commGoods = $d.CommCOGS[$i] * $commercial
        $franGoods = $shared.FranchiseCosts * $franchising
        $fixedRent = $n * $shared.ExitRentPerDoor * $d.RentFactor[$i] * [Math]::Pow(1 + $shared.RentInflation, $i)
        $fixedLabor = $n * $shared.StorePayrollPerDoor * $d.LaborFactor[$i] * [Math]::Pow(1 + $shared.WageInflation, $i)
        $central = $shared.CorpFixed * $d.CorpFactor[$i] * [Math]::Pow(1 + $shared.CorporateInflation, $i) + $d.Initiative[$i]
        $expense = $landed + $commGoods + $franGoods + $fixedRent + $fixedLabor + $central
        $expense += $dtc * ($shared.FulfillmentBase + $shared.SellingBase) + $web * ($shared.FulfillmentOnline + $shared.DirectOnlineMarketing)
        $expense += $physical * $shared.VariableRent + $commercial * $shared.CommercialSupport + $sales * ($shared.Sbc + $shared.CorpVariable)

        $capex = ($n * $shared.MaintenancePerDoor + $newCompany * $shared.NetOpeningCapex) * $buildIndex
        $capex += $dtc * $shared.MaintenanceRetailRatio + $newPartner * $shared.PartnerCapexPerDoor + $sales * $shared.CorporateCapex + $d.ExtraCapex[$i]
        $da = $shared.DepreciationRate * ($b.PPE + $capex / 2)
        $ebit = $sales - $expense - $da
        if ($p -eq 1) {
            $oldSales = $sales
            $dtc = $p1DTC + $dtc * (1 - $followingFiscalQ4Share.DTC * $nextFiscalQ4Remaining)
            $commercial = $p1Comm + $commercial * (1 - $followingFiscalQ4Share.Commercial * $nextFiscalQ4Remaining)
            $franchising = $p1Fran + $franchising * (1 - $followingFiscalQ4Share.Franchise * $nextFiscalQ4Remaining)
            $sales = $dtc + $commercial + $franchising
            $ebit = $p1EBIT + $ebit * (1 - $followingFiscalQ4Share.EBIT * $nextFiscalQ4Remaining)
            foreach ($item in 'landed','commGoods','fixedRent') {
                Set-Variable -Name $item -Value ((Get-Variable -Name $item -ValueOnly) * $sales / $oldSales)
            }
            if ($useCalendar) {
                $capex = $capex * $newFiscalWeight + ($fy26AnnualCapex - $fy26NineMonthCapex) * $oldQuarterWeight
                $da = $da * $newFiscalWeight + ($fy26AnnualDA - $fy26NineMonthDA) * $oldQuarterWeight
            }
        }

        $new = @{
            Cash = [Math]::Max($operatingCashFloor, $sales * $shared.OpCashRatio)
            Inv = ($landed + $commGoods) * $d.InvFactor[$i]
            AR = ($dtc * $shared.DTCARDays + $commercial * $shared.CommercialARDays + $franchising * $shared.FranchiseARDays) / 365.0
            Prepaid = $sales * $shared.PrepaidRatio
            AP = ($landed + $commGoods + $franGoods) * $shared.PayableDays / 365.0
            Accr = $sales * $shared.AccrualRatio
            Gifts = $dtc * $shared.GiftRatio
            Lease = $fixedRent * $shared.RentMultiple
            Other = $b.Other + $d.Content[$i]
            Debt = 0.0
        }
        $new.ROU = $new.Lease * (1 + $shared.LeaseBookGap)
        if ($null -ne $heldRatios -and $p -gt $heldRatios.P) {
            $factor = $sales / $heldRatios.Sales
            $ebit = $heldRatios.EBIT * $factor
            $capex = $heldRatios.Capex * $factor
            $da = $heldRatios.DA * $factor
            foreach ($item in 'Cash','Inv','AR','Prepaid','AP','Accr','Gifts','Lease','ROU') { $new[$item] = $heldRatios.Balance[$item] * $factor }
        }
        $new.PPE = $b.PPE + $capex - $da
        $wc = Sum-OperatingWC $new
        $deltaWC = $wc - $lastWC
        $other = $d.Content[$i] + ($new.ROU - $new.Lease) - ($b.ROU - $b.Lease)
        $pretax = $ebit - $commitmentFee - $b.Debt * $interestRateOnDraws
        if ($pretax -lt 0) { $lossUS += -$pretax * .86 }
        $offsetUK = [Math]::Min($lossUK, [Math]::Max(0.0, $pretax * $d.UKShare))
        $offsetUS = [Math]::Min($lossUS, [Math]::Max(0.0, $pretax * .86 * .8))
        $lossUK -= $offsetUK
        $lossUS -= $offsetUS
        $tax = [Math]::Max(0.0, $effectiveTax * $pretax - $ukTax * $offsetUK - $statutoryUS * $offsetUS)
        $ni = $pretax - $tax
        $netInvestment = $capex - $da + $deltaWC + $other
        $owner = $ni - $netInvestment
        $equity += $ni - $owner
        $opAssets = $new.Cash + $new.Inv + $new.AR + $new.Prepaid + $new.PPE + $new.ROU + $new.Other
        $opLiab = $new.AP + $new.Accr + $new.Gifts + $new.Lease
        if ([Math]::Abs($opAssets - $opLiab - $equity) -gt 1e-8) { throw "Out-of-balance $id P$p" }
        [pscustomobject]@{ ID=$id; P=$p; DTC=$dtc; Commercial=$commercial; Franchise=$franchising; Sales=$sales; EBIT=$ebit;
            Margin=$ebit/$sales; Taxes=$tax; NI=$ni; Capex=$capex; DA=$da; DeltaWC=$deltaWC; Other=$other; Owner=$owner;
            OpAssets=$opAssets; OpLiab=$opLiab; Equity=$equity; Balance=$new; UnusedUK=$lossUK; UnusedUS=$lossUS }
        $lastWC = $wc
        $b = $new
    }
}

function Present-Value($series, [double]$rate) {
    $z = $series[-1]
    $preTaxTerminal = (1 + $g) * ($z.EBIT - $commitmentFee)
    $nopat = $z.EBIT * (1 + $g) * (1 - $effectiveTax)
    $terminalNet = $preTaxTerminal * (1 - $effectiveTax)
    $reinvest = $g * $nopat / $rate
    $terminalFlow = $terminalNet - $reinvest
    $tv = $terminalFlow / ($rate - $g)
    $pvTV = $tv / [Math]::Pow(1 + $rate, 10)
    $flows = 0.0
    foreach ($line in $series) { $flows += $line.Owner / [Math]::Pow(1 + $rate, $line.P) }
    [pscustomobject]@{ PVExplicit=$flows; PVT=$pvTV; TV=$tv; NOPAT=$nopat; TermNI=$terminalNet; Reinvest=$reinvest; TermFlow=$terminalFlow; PS=($flows+$pvTV)/$shares }
}

function Workout([double]$rate, [switch]$NoDraw) {
    $assets = $failure.Cash + $failure.InventoryBook * $failure.InventoryRecovery + $failure.ReceivablesBook * $failure.ARRecovery + $failure.PPEBook * $failure.PPERecovery + $failure.Brand + $failure.Other
    $liabilities = $failure.RevolverDraw + $failure.AP + $failure.EmployeeTaxAccrual + $failure.GiftSettlements + $failure.LeaseClaims + $failure.Admin + $failure.OtherClaims
    if ($NoDraw) {
        $assets -= ($failure.Cash - $failure.EarlyCash) + ($failure.InventoryBook - $failure.EarlyInventory) * $failure.InventoryRecovery + ($failure.ReceivablesBook - $failure.EarlyAR) * $failure.ARRecovery
        $liabilities += $failure.TradeAndPayrollArrears - $failure.RevolverDraw
    }
    $unfloored = ($assets - $liabilities) / $shares / [Math]::Pow(1 + $rate,$failure.Year)
    [pscustomobject]@{ Assets=$assets; Claims=$liabilities; Raw=$unfloored; PS=[Math]::Max(0.0,$unfloored) }
}

$baselineRate = $treasury + $erp
$updateRate = $currentNumericTreasury + $erp
$result = [ordered]@{}
$finalRows = [ordered]@{}
$corr1 = 0.0; $corr2 = 0.0; $corrRate = 0.0; $printedWeighted = 0.0
foreach ($id in $researchProbabilities.Keys) {
    $weight = $researchProbabilities[$id]
    if ($id -eq 'F') {
        $w = Workout $updateRate
        $result[$id] = [pscustomobject]@{ ID=$id; P=$weight; Old=$printedModel[$id]; Independent=(Workout $baselineRate).PS;
            Calendar=(Workout $baselineRate).PS; Channel=(Workout $baselineRate).PS; Base=$w.PS;
            Low=(Workout ($updateRate-.01)).PS; High=(Workout ($updateRate+.01)).PS; CashOnly=(Workout $updateRate -NoDraw).PS; Peak=$null; PeakP=$null; Terminal=$w }
        continue
    }
    $oldRows = @(Build-Case $id $false $false)
    $old = (Present-Value $oldRows $baselineRate).PS
    if ([Math]::Round($old,2) -ne $printedModel[$id]) { throw "Independent original mismatch $id, $old" }
    $calRows = @(Build-Case $id $true $false)
    $cal = (Present-Value $calRows $baselineRate).PS
    $f = @(Build-Case $id $true $true)
    $channel = (Present-Value $f $baselineRate).PS
    $p5Variance = $f[4].Sales / $cases[$id].Anchor5 - 1
    $p10Variance = $f[-1].Sales / $cases[$id].Anchor10 - 1
    if ([Math]::Abs($p5Variance) -gt .25 -or [Math]::Abs($p10Variance) -gt .25) { throw "Size tolerance breached $id" }
    $finalRows[$id] = $f
    $base = Present-Value $f $updateRate
    $peak = $f | Sort-Object @{Expression='Margin';Descending=$true},P | Select-Object -First 1
    $peakRows = @(Build-Case $id $true $true $peak)
    $result[$id] = [pscustomobject]@{ ID=$id; P=$weight; Old=$printedModel[$id]; Independent=$old; Calendar=$cal; Channel=$channel;
        Base=$base.PS; Low=(Present-Value $f ($updateRate-.01)).PS; High=(Present-Value $f ($updateRate+.01)).PS;
        CashOnly=$base.PS; Peak=(Present-Value $peakRows $updateRate).PS; PeakP=$peak.P;
        Size5=$p5Variance; Size10=$p10Variance; Terminal=$base }
    $corr1 += $weight * ($cal - $old)
    $corr2 += $weight * ($channel - $cal)
    $corrRate += $weight * ($base.PS - $channel)
    $printedWeighted += $weight * [Math]::Round($base.PS,2)
}
$probabilityTotal = ($result.Values | Measure-Object -Property P -Sum).Sum
if ([Math]::Abs($probabilityTotal - 1) -gt 1e-8) { throw 'Outcome probabilities do not add to one.' }
'Calendar signed effect {0:F6}; destination signed effect {1:F6}; rate signed effect {2:F6}; weighted printed ${3:F2}' -f $corr1,$corr2,$corrRate,$printedWeighted

$comparison = foreach ($r in $result.Values) {
    $peakText = if ($null -eq $r.Peak) { 'n/a' } else { ('{0:F2} (P{1})' -f $r.Peak,$r.PeakP) }
    '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9} |' -f `
        $r.ID,$r.Old,$r.Independent,$r.Calendar,$r.Channel,$r.Base,$r.Low,$r.High,$r.CashOnly,$peakText
}
$comparisonHeader = '| ID | Model | Independent original | Calendar only | Channel update | Final | -100 bp | +100 bp | No borrowing | Peak ratios |'
$comparisonDivider = '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
$comparisonHeader,$comparisonDivider,$comparison | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-workings.md')
$comparisonHeader; $comparisonDivider; $comparison

$schedule = foreach ($id in $finalRows.Keys) {
    "### $id"; ''
    '| P | Sales | EBIT | Tax | Net income | Capex | D&A | WC | Other | Owner CF | Op. assets | Op. liabilities | Equity |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($f in $finalRows[$id]) {
        '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} | {12:F2} |' -f `
            $f.P,$f.Sales,$f.EBIT,$f.Taxes,$f.NI,$f.Capex,$f.DA,$f.DeltaWC,$f.Other,$f.Owner,$f.OpAssets,$f.OpLiab,$f.Equity
    }
    ''
    $v = $result[$id]
    'P5 versus anchor {0:P2}; P10 versus anchor {1:P2}; P10 margin {2:P2}; PV explicit {3:F3}; PV terminal {4:F3}; value {5:F2}' -f `
        $v.Size5,$v.Size10,$finalRows[$id][-1].Margin,$v.Terminal.PVExplicit,$v.Terminal.PVT,$v.Base
    ''
}
$schedule | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md')

$modelDiagnostic = for ($i=0;$i -lt 2;$i++) {
    $weightedRevenue = 0.0; $weightedNI = 0.0
    foreach ($id in $finalRows.Keys) {
        $weightedRevenue += $researchProbabilities[$id] * $finalRows[$id][$i].Sales
        $weightedNI += $researchProbabilities[$id] * $finalRows[$id][$i].NI
    }
    # F is an asset recovery path and has no separately modeled sales or net income.
    '{0} Weighted sales {1:F3} NI {2:F3} EPS {3:F3}; A sales {4:F3} NI {5:F3} EPS {6:F3}' -f `
        ($i+1),$weightedRevenue,$weightedNI,($weightedNI/$shares),$finalRows.A[$i].Sales,$finalRows.A[$i].NI,($finalRows.A[$i].NI/$shares)
}
$modelDiagnostic
