param([ValidateSet('summary','schedules','diagnostics','all','values')][string]$Section='summary', [switch]$Original)
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'

# Re-keyed from the Q3 2026 10-Q, FY2025 10-K, October release, Treasury and Damodaran.
# Operating amounts and share counts are in millions. No prior modeled schedules are imported.
$treasuryPar = [decimal]0.0493
$adjustedERP = [decimal]0.0462
$r = $treasuryPar + $adjustedERP
$basic = [decimal]45.725039
$dilution = [decimal]47.954 - [decimal]47.413
$shareCount = $basic + $dilution
$cash = [decimal]163.457
$float = [decimal]120
$debt = [decimal]113 + 500 + 350 + 350
$septCurrent = [decimal[]]@(355.022,413.030,93.190,272.506,266.533)
$decCurrent = [decimal[]]@(278.191,368.687,75.869,266.090,300.959)
$ppe = [decimal]240.778
$finiteAssets = [decimal]1312.049 - [decimal]1145.955
$constantCapital = $float + [decimal]1145.955 + [decimal]404.630 + [decimal]55.175 - [decimal]6.926
$fy25Brand = [decimal[]]@(3325.807,714.840)
$nine25 = [decimal[]]@(2557.427,525.580)
$nine26 = [decimal[]]@(2640.574,502.934)
$guidedGrowth = [decimal[]]@(0.07,0.11)
$fy27Growth = [decimal[]]@(0.04,0.02)
$q4Cogs = [decimal[]]@(0.410,0.570)
$q4Opex = [decimal[]]@(0.316,0.365)
$q4Corp = [decimal]80
$guidedQ4Margin = [decimal]0.205
$q4Interest = [decimal]18.8
$q4Capex = [decimal]75 - [decimal]53.615
$q4Da = [decimal]21
$q4Amort = [decimal]4.3
$covenantCoverage = [decimal]3
$covenantLeverage = [decimal]3.5
$durationStub = [decimal]20 / 92
$periodEnd = [datetime]'2026-12-11'
$operatingInvestments = [decimal[]]@(1,1,1,-1,-1)
$lastFadeYear = 7
$recoveryPeriod = 3

# Import only the earlier input declarations, including the probability, cost and unit paths.
# The valuation functions, balances, cash-flow outputs and reported values are not evaluated.
$driversText = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$start = $driversText.IndexOf('$baseCases = @{',[StringComparison]::Ordinal)
$end = $driversText.IndexOf('function Get-WorkingCapital',[StringComparison]::Ordinal)
if ($start -lt 0 -or $end -le $start) { throw 'Cannot locate the model driver declarations.' }
. ([scriptblock]::Create($driversText.Substring($start,$end-$start)))

function Get-CapitalSum([decimal[]]$Balances) {
    $result = [decimal]0
    for ($j=0; $j -lt 5; $j++) { $result += $Balances[$j]*$operatingInvestments[$j] }
    $result
}
function Get-Discount([decimal]$Rate,[int]$Periods) {
    $yearFactor = [decimal]1 / (1 + $Rate)
    $discountFactor = [decimal]1
    for ($j=0; $j -lt $Periods; $j++) { $discountFactor *= $yearFactor }
    $discountFactor
}
function Fmt([decimal]$Number,[int]$Digits=2) { $Number.ToString("F$Digits",[cultureinfo]::InvariantCulture) }

$known = Get-Discount ([decimal]0.10) 2
if ([decimal]::Round($known * 100,2) -ne [decimal]82.64) { throw 'Known PV calculation failed.' }

$septCapital = $constantCapital + (Get-CapitalSum $septCurrent) + $ppe + $finiteAssets
$fundingRatio = $debt / $septCapital
$q4Revenue = [decimal[]]@(0,0)
$fy26 = [decimal[]]@(0,0)
$fy27 = [decimal[]]@(0,0)
$p1 = [decimal[]]@(0,0)
for ($j=0; $j -lt 2; $j++) {
    $q4Revenue[$j] = ($fy25Brand[$j]-$nine25[$j])*(1+$guidedGrowth[$j])
    $fy26[$j] = $nine26[$j]+$q4Revenue[$j]
    $fy27[$j] = $fy26[$j]*(1+$fy27Growth[$j])
    $late26 = $q4Revenue[$j]*$durationStub
    $late27 = $late26*(1+$fy27Growth[$j])
    $p1[$j] = $late26 + $fy27[$j] - $late27
}
$quarterRevenue = $q4Revenue[0]+$q4Revenue[1]
$quarterGross = $q4Revenue[0]*(1-$q4Cogs[0])+$q4Revenue[1]*(1-$q4Cogs[1])
$quarterSbc = $quarterRevenue*[decimal]0.0108
$uncalibratedSga = $q4Revenue[0]*$q4Opex[0]+$q4Revenue[1]*$q4Opex[1]+$q4Corp
$quarterEbitBefore = $quarterGross-$uncalibratedSga
$quarterEbitAfter = if ($Original) { $quarterEbitBefore } else { $quarterRevenue*$guidedQ4Margin }
# Preserve the original gross costs and the full SBC expense. Distribute the
# difference in ordinary SG&A in the original proportions. No brand guidance is filed.
$spendingFactor = ($quarterGross-$quarterEbitAfter-$quarterSbc)/($uncalibratedSga-$quarterSbc)
$quarterSgaRatio = [decimal[]]@(($q4Opex[0]*$spendingFactor),($q4Opex[1]*$spendingFactor))
$quarterCorporate = ($q4Corp-$quarterSbc)*$spendingFactor+$quarterSbc
$scaleDec = ($fy26[0]+$fy26[1])/($fy25Brand[0]+$fy25Brand[1])
$startNwc = [decimal]0
for ($j=0; $j -lt 5; $j++) {
    $startNwc += ($septCurrent[$j]*$durationStub + $decCurrent[$j]*$scaleDec*(1-$durationStub))*$operatingInvestments[$j]
}
$startPpe = $ppe + (1-$durationStub)*($q4Capex-$q4Da+$q4Amort)
$startFinite = $finiteAssets - (1-$durationStub)*$q4Amort
$startIC = $constantCapital + $startNwc + $startPpe + $startFinite

function Get-Independent([string]$CaseId,[decimal]$Rate,[bool]$Freeze=$false,[bool]$NoNew=$false) {
    $case = $scenarios[$CaseId]
    if ($CaseId -eq 'E') {
        $estate = [decimal]0
        foreach ($n in $distressGross.Values) { $estate += [decimal]$n }
        foreach ($n in $distressClaims.Values) { $estate -= [decimal]$n }
        $raw = $estate * (Get-Discount $Rate $recoveryPeriod) / $shareCount
        return [pscustomobject]@{Id=$CaseId;Probability=$case.Probability;V=[math]::Max([decimal]0,$raw);Raw=$raw;Estate=$estate}
    }
    $c = $core[$case.Core]
    $h = $hey[$case.Hey]
    $assumptions = $finalCases
    $loanWeight = if ($NoNew) { [decimal]0 } else { $fundingRatio }
    $openingDebt = $debt
    $previousNwc = $startNwc
    $plantRemaining = $startPpe
    $intangibleRemaining = $startFinite
    $equity = $startIC-$debt
    $rows = [System.Collections.Generic.List[object]]::new()
    $sumPV = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        $n = $i+1
        $uCore = $c.Units[$i]; $uHey = $h.Units[$i]
        $pCore = $c.Price[$i]; $pHey = $h.Price[$i]
        if ($n -eq 1) {
            $uCore=$p1[0]/$pCore; $uHey=$p1[1]/$pHey
        } elseif ($n -eq 3) {
            $uCore=$c.Units[1]*$assumptions.CyclePairs; $uHey=$h.Units[1]*$assumptions.CyclePairs
            $pCore=$c.Price[1]*[decimal]0.97; $pHey=$h.Price[1]*[decimal]0.97
        }
        $saleC=$uCore*$pCore; $saleH=$uHey*$pHey
        $top = $saleC+$saleH
        $dom = 1-$c.Foreign[$i]
        $coreDirectImportance = [decimal]1.5*($dom*$c.DomesticDtc[$i] + [decimal]1.06*$c.Foreign[$i]*$c.ForeignDtc[$i])
        $coreWholesaleImportance = $dom*(1-$c.DomesticDtc[$i]) + [decimal]1.06*$c.Foreign[$i]*(1-$c.ForeignDtc[$i])
        $directC = $saleC*$coreDirectImportance/($coreDirectImportance+$coreWholesaleImportance)
        $directH = $saleH*[decimal]1.42*$h.Dtc[$i]/(1+$h.Dtc[$i]*[decimal]0.42)
        $costC = $uCore*$c.Landed[$i]; $costH = $uHey*$h.Landed[$i]
        $weight = $coreSensitivityWeight[$i]
        $fee = [decimal]0.1085+[decimal]0.0065*$weight
        $brandC = $c.Fixed[$i]+$saleC*($c.Marketing[$i]+[decimal]0.042)+$directC*($fee-[decimal]0.027)
        $brandH = $h.Fixed[$i]+$saleH*($h.Marketing[$i]+[decimal]0.037)+$directH*[decimal]0.113
        if ($CaseId -eq 'C') { $brandC += $erosionExit[$i] }
        $sbc = $top*[decimal]0.0108
        $corp = $corpFixed[$CaseId][$i]+$top*[decimal]0.0077+$sbc
        $finiteDa = [math]::Min([decimal]17,$intangibleRemaining)
        $da = $top*([decimal]0.015-[decimal]0.0005*$weight)+$finiteDa
        $cx = $top*$capexRates[$CaseId][$i]
        if ($n -eq 1) {
            $lateCore = $q4Revenue[0]*$durationStub; $lateHey = $q4Revenue[1]*$durationStub
            $otherCore = $saleC-$lateCore; $otherHey = $saleH-$lateHey
            $costC = $costC/$saleC*$otherCore + $q4Cogs[0]*$lateCore
            $costH = $costH/$saleH*$otherHey + $q4Cogs[1]*$lateHey
            $brandC = $brandC/$saleC*$otherCore + $quarterSgaRatio[0]*$lateCore
            $brandH = $brandH/$saleH*$otherHey + $quarterSgaRatio[1]*$lateHey
            $corp = $corp/$top*($otherCore+$otherHey) + $quarterCorporate*$durationStub
            $da = $da/$top*($otherCore+$otherHey) + $q4Da*$durationStub
            $capexFY27 = ($fy27[0]+$fy27[1])*$capexRates[$CaseId][$i]
            $cx = $capexFY27*(1-[decimal]0.285*$durationStub)+$q4Capex*$durationStub
        }
        $totalCost = $costC+$costH
        $ebit = $top-$totalCost-$brandC-$brandH-$corp
        $directRatio = ($directC+$directH)/$top
        $bInventory = if ($CaseId -eq 'B') { [decimal]0.015*$weight } else { [decimal]0 }
        $components = [decimal[]]@(
            ($top*([decimal]0.0986-[decimal]0.06*$directRatio+[decimal]0.19*$inventoryCycle[$i])),
            ($totalCost*([decimal]0.22+$inventoryCycle[$i]+$bInventory)),
            ($top*[decimal]0.019),
            ($totalCost*[decimal]0.155),
            ($top*[decimal]0.075)
        )
        if ($Freeze -and $n -gt $lastFadeYear) {
            $pre = $rows[$lastFadeYear-1]
            $factor = $top/$pre.Revenue
            $ebit = $pre.EBIT*$factor
            $da = $pre.DA*$factor
            $cx = $pre.Capex*$factor
            for ($j=0; $j -lt 5; $j++) { $components[$j]=$pre.WcAccounts[$j]*$factor }
        }
        $interestRate = $baseInterest[$i]
        if ($CaseId -eq 'C') { $interestRate += $erosionCreditSpread[$i] }
        $interest = $openingDebt*$interestRate
        $t = [decimal]0.185+[decimal]0.045*$taxFade[$i]
        $tax = [math]::Max([decimal]0,($ebit-$interest))*$t
        $settlement = if ($n -eq 4) { [decimal]120 } else { [decimal]0 }
        $common = $ebit-$interest-$tax-$settlement
        $wc = Get-CapitalSum $components
        $wcSpend = $wc-$previousNwc
        $fin = $cx+$wcSpend-$da
        $netBorrowing = $loanWeight*$fin
        if ($CaseId -eq 'C' -and $n -le 2) { $netBorrowing -= [decimal]250 }
        $fcfe = $common-$fin+$netBorrowing
        $debtEnd = $openingDebt+$netBorrowing
        $equity += $common-$fcfe
        $plantRemaining += $cx-$da+$finiteDa
        $intangibleRemaining -= $finiteDa
        $capital = $plantRemaining+$intangibleRemaining+$constantCapital+$wc
        $balancePlug = $capital-$debtEnd-$equity
        if ([math]::Abs($balancePlug) -gt [decimal]0.00000001) { throw "$CaseId $n does not balance." }
        $pv = $fcfe*(Get-Discount $Rate $n)
        $sumPV += $pv
        $rows.Add([pscustomobject]@{P=$n;PeriodEnd=$periodEnd.AddYears($n);Revenue=$top;CoreRevenue=$saleC;HeyRevenue=$saleH
            EBIT=$ebit;COGS=$totalCost;SGA=($top-$totalCost-$ebit);NI=$common;Tax=$tax;Legacy=$settlement;Interest=$interest;DA=$da
            Capex=$cx;WcAccounts=$components;WC=$wc;DeltaWC=$wcSpend;Investment=$fin;Bor=$netBorrowing;CF=$fcfe
            PV=$pv;OpeningDebt=$openingDebt;Debt=$debtEnd;Capital=$capital;Equity=$equity;BalancePlug=$balancePlug;PP=$plantRemaining;IP=$intangibleRemaining;InterestRate=$interestRate;TaxRate=$t})
        $openingDebt=$debtEnd; $previousNwc=$wc
    }
    $last = $rows[9]
    $g = [decimal]0.0225
    $return = if ($case.Premium) { [decimal]0.14 } else { $Rate }
    $terminalEBIT = $last.EBIT*(1+$g)
    $terminalInterest = $last.InterestRate*$last.Debt
    $terminalNopat = $terminalEBIT*(1-$last.TaxRate)
    $terminalNet = ($terminalEBIT-$terminalInterest)*(1-$last.TaxRate)
    $terminalSpend = $terminalNopat*$g/$return
    $terminalDebt = $terminalSpend*$loanWeight
    $terminalCF = $terminalNet-$terminalSpend+$terminalDebt
    $tv = $terminalCF/($Rate-$g)
    $terminalPV = $tv*(Get-Discount $Rate 10)
    $raw = ($sumPV+$terminalPV+$cash-$float)/$shareCount

    # Diagnostic: a growing debt draw with interest on cumulative debt implies different interest
    # growth from the prescribed single-stage terminal capitalization. This does not change the base case.
    $steadyOpenDebt = $terminalDebt/$g
    $extraAnnualInterest = ($steadyOpenDebt-$last.Debt)*$last.InterestRate*(1-$last.TaxRate)
    $exactTerminalDebtPathAdjustment = -$extraAnnualInterest*(1/($Rate-$g)-1/$Rate)
    $vDebtDiagnostic = $raw+$exactTerminalDebtPathAdjustment*(Get-Discount $Rate 10)/$shareCount
    return [pscustomobject]@{Id=$CaseId;Probability=$case.Probability;V=[math]::Max([decimal]0,$raw);Raw=$raw;Years=$rows
        PVOperating=$sumPV;PVTerminal=$terminalPV;TV=$tv;NOPAT=$terminalNopat;Reinvest=$terminalSpend;TermDebt=$terminalDebt
        TermCF=$terminalCF;TermNI=$terminalNet;TermInterest=$terminalInterest;R=$return;TargetTerminalDebt=$steadyOpenDebt
        DebtPathDiagnostic=$vDebtDiagnostic}
}

$recomputed = [ordered]@{}
foreach ($id in $scenarios.Keys) { $recomputed[$id] = Get-Independent $id $r }
$probabilitySum = [decimal]0
$fair = [decimal]0
$printedFair = [decimal]0
foreach ($id in $scenarios.Keys) {
    $case = $recomputed[$id]
    $probabilitySum += $case.Probability
    $fair += $case.Probability*$case.V
    $printedFair += $case.Probability*[decimal]::Round($case.V,2)
}
if ($probabilitySum -ne [decimal]1) { throw 'Probabilities do not sum to one.' }

if ($Section -eq 'values') { $recomputed }

if ($Section -in @('all','summary','diagnostics')) {
    "rate $(Fmt $r 4) shares $shareCount investcap $septCapital lendshare $fundingRatio excess $($cash-$float)"
    "P1 $(Fmt ($p1[0]+$p1[1]) 3) opening WC $(Fmt $startNwc 3) starting op capital $(Fmt $startIC 3)"
    $quarterPreDateCash = (($quarterEbitAfter-$q4Interest)*[decimal]0.815+$q4Da-$q4Capex)*(1-$durationStub)+(Get-CapitalSum $septCurrent)-$startNwc
    "Q4 gross $(Fmt $quarterGross 3) EBIT $(Fmt $quarterEbitAfter 3) margin $(Fmt (100*$quarterEbitAfter/$quarterRevenue) 3)% SBC $(Fmt $quarterSbc 3) SG&A rates $(Fmt (100*$quarterSgaRatio[0]) 3)% / $(Fmt (100*$quarterSgaRatio[1]) 3)% corporate SG&A $(Fmt $quarterCorporate 3) illustrative pre-date cash $(Fmt $quarterPreDateCash 3)"
    'ID | Raw/share | Floored/share | Rev5 | Rev10 | PV interim | PV terminal | Terminal NOPAT / reinvest / net borrowing / CF / TV | r-100 | r+100 | no borrowing | freeze'
    foreach ($id in $scenarios.Keys) {
        $q = $recomputed[$id]
        if ($id -eq 'E') { "E | $(Fmt $q.Raw) | $(Fmt $q.V) | estate $(Fmt $q.Estate)"; continue }
        $low = Get-Independent $id ($r-[decimal]0.01)
        $high = Get-Independent $id ($r+[decimal]0.01)
        $noDebt = Get-Independent $id $r $false $true
        $fixed = Get-Independent $id $r $true
        "$id | $(Fmt $q.Raw) | $(Fmt $q.V) | $(Fmt $q.Years[4].Revenue 3) | $(Fmt $q.Years[9].Revenue 3) | $(Fmt $q.PVOperating 3) | $(Fmt $q.PVTerminal 3) | $(Fmt $q.NOPAT 3) / $(Fmt $q.Reinvest 3) / $(Fmt $q.TermDebt 3) / $(Fmt $q.TermCF 3) / $(Fmt $q.TV 3) | $(Fmt $low.V) | $(Fmt $high.V) | $(Fmt $noDebt.V) | $(Fmt $fixed.V)"
    }
    "Probabilities $probabilitySum; weighted $(Fmt $fair 6); weighted from rounded case values $(Fmt $printedFair 6)"
    'P | A revenue | A NI | Probability-weighted revenue | Probability-weighted NI'
    for ($i=0; $i -lt 2; $i++) {
        $revenues = [decimal]0; $income = [decimal]0
        foreach ($id in @('A','B','C','D')) {
            $case = $recomputed[$id]
            $revenues += $case.Probability*$case.Years[$i].Revenue
            $income += $case.Probability*$case.Years[$i].NI
        }
        "$($i+1) | $(Fmt $recomputed.A.Years[$i].Revenue 3) | $(Fmt $recomputed.A.Years[$i].NI 3) | $(Fmt $revenues 3) | $(Fmt $income 3)"
    }
}
if ($Section -in @('all','schedules')) {
    foreach ($id in @('A','B','C','D')) {
        $q=$recomputed[$id]
        "### $id"
        '| P | Sales | EBIT | Interest | NI | DA | Capex | WC investment | Debt draw | FCFE | PV | End debt | Invested capital | Equity | Balance error |'
        '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $q.Years) {
            '| '+$row.P+' | '+((@($row.Revenue,$row.EBIT,$row.Interest,$row.NI,$row.DA,$row.Capex,$row.DeltaWC,$row.Bor,$row.CF,$row.PV,$row.Debt,$row.Capital,$row.Equity,$row.BalancePlug)|ForEach-Object { Fmt $_ 3 }) -join ' | ')+' |'
        }
    }
}
if ($Section -in @('all','diagnostics')) {
    'ID | P10 debt | P11 borrowing | P11 debt growth | Total incremental steady state debt | Debt recurrence diagnostic V'
    foreach ($id in @('A','B','C','D')) {
        $q=$recomputed[$id]; $d=$q.Years[9].Debt
        "$id | $(Fmt $d) | $(Fmt $q.TermDebt) | $(Fmt (100*$q.TermDebt/$d))% | $(Fmt $q.TargetTerminalDebt) | $(Fmt $q.DebtPathDiagnostic)"
    }
}
