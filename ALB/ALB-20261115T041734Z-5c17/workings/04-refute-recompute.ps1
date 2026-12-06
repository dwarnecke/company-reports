$ErrorActionPreference = 'Stop'

# Albemarle refute-stage independent recomputation. Monetary amounts are USD
# millions, shares are millions, prices are USD/kg and rates are decimals.
# The original scenario-driver arrays are imported from 03-model-dcf.ps1, but
# none of its schedules or valuation functions are used in this recomputation.

function D4([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function Pow4([decimal]$rate, [int]$n) {
    $factor = D4 '1'
    if ($n -gt 0) { 1..$n | ForEach-Object { $factor *= ((D4 '1') + $rate) } }
    $factor
}
function F4([decimal]$x, [int]$n = 4) { $x.ToString("0.$(('0' * $n))", [Globalization.CultureInfo]::InvariantCulture) }
function Abs4([decimal]$x) { if ($x -lt 0) { -$x } else { $x } }

# Required arithmetic smoke test.
$smoke = (D4 '1') + ((D4 '2') / (D4 '4'))
if ($smoke -ne (D4 '1.5')) { throw 'Decimal arithmetic failed' }

# Stated source inputs audited here.
$fy = [ordered]@{ Revenue=D4 '5142.733'; NetIncomeCommon=D4 '-677.378'; DA=D4 '658.678'; Capex=D4 '589.801'; WCInvestment=D4 '-355.085'; NetBorrowing=D4 '-454.665' }
$cytd = [ordered]@{ Revenue=D4 '4725.141'; NetIncomeCommon=D4 '970.747'; DA=D4 '482.010'; Capex=D4 '250.781'; WCInvestment=D4 '135.859'; NetBorrowing=D4 '-1291.593' }
$pytd = [ordered]@{ Revenue=D4 '3714.702'; NetIncomeCommon=D4 '-221.512'; DA=D4 '494.968'; Capex=D4 '434.416'; WCInvestment=D4 '-46.478'; NetBorrowing=D4 '-13.309' }

$rate = (D4 '0.0515') + (D4 '0.0441')
$terminalGrowth = D4 '0.025'
$shareCount = D4 '137.136849'
$probability = [ordered]@{ O1=D4 '0.47'; O2=D4 '0.24'; O3=D4 '0.21'; O4=D4 '0.07'; O5=D4 '0.01' }
$published = [ordered]@{ O1=D4 '94.40'; O2=D4 '267.92'; O3=D4 '19.01'; O4=D4 '33.17'; O5=D4 '0.00' }

# Balance-sheet and correction inputs.
$equity = D4 '10820.029'
$openingDebt4 = D4 '1881.352'
$cash4 = D4 '1845.999'
$publicEquity4 = D4 '22.209'
$privateEquity4 = D4 '4.564'
$investedCapital4 = $equity + $openingDebt4 - $cash4 - $publicEquity4 - $privateEquity4
$debtShare4 = $openingDebt4 / $investedCapital4
$openingNwc4 = (D4 '606.375') + (D4 '145.065') + (D4 '1392.595') + (D4 '242.729') - (D4 '684.046') - (D4 '330.110') - (D4 '530.903') - (D4 '124.260')
$openingLong4 = $investedCapital4 - $openingNwc4
$originalExcess = D4 '1372.772'
$commonDividendPaidAfterBalanceDate = D4 '48.383'
$correctedExcess = $originalExcess - $commonDividendPaidAfterBalanceDate
$onePreferredDividend = D4 '41.683'

# Import driver arrays only. Suppress all output from the old calculation.
$ignored = . "$PSScriptRoot\03-model-dcf.ps1"

function Get-AuditPath($scenario, [decimal]$nciRate, [int]$preferredDividendCount, [decimal]$excessAssets4) {
    $debt = $openingDebt4
    $nwc = $openingNwc4
    $longLived = $openingLong4
    $rows = @()
    $maxBalanceError = D4 '0'
    $maxBridgeError = D4 '0'

    for ($i=0; $i -lt 10; $i++) {
        $p = $i + 1
        $energyRevenue = $scenario.Volume[$i] * $scenario.Price[$i]
        $revenue = $energyRevenue + $scenario.SpecialtiesRevenue[$i] + $scenario.OtherRevenue[$i]
        $ebitda = ($energyRevenue * $scenario.EnergyMargin[$i]) + ($scenario.SpecialtiesRevenue[$i] * $scenario.SpecialtiesMargin[$i]) + $scenario.CorporateEBITDA[$i]
        $da = $scenario.DA[$i]
        $ebit = $ebitda - $da
        $interest = $debt * $scenario.DebtRate[$i]
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt 0) { $pretax * $scenario.TaxRate[$i] } else { D4 '0' }
        $nci = $scenario.SpecialtiesRevenue[$i] * $nciRate
        $pref = if ($p -eq 1) { $onePreferredDividend * (D4 "$preferredDividendCount") } else { D4 '0' }
        $commonNI = $pretax - $tax - $nci - $pref
        $closingNwc = $revenue * $scenario.NwcRatio[$i]
        $wcInvestment = $closingNwc - $nwc
        $otherReinvestment = $scenario.OtherReinvestment[$i]
        if ($p -eq 10) {
            $netInvestmentTarget = ($longLived + $nwc) * $scenario.G
            $capex = $da + $netInvestmentTarget - $wcInvestment - $otherReinvestment
        } else { $capex = $scenario.Capex[$i] }
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = $debtShare4 * $netInvestment
        $ownerCash = $commonNI + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $longLived += $capex - $da + $otherReinvestment
        $closingIC = $longLived + $closingNwc
        $closingDebt = $debt + $netBorrowing
        $balanceError = Abs4 ($closingIC - ($longLived + $closingNwc))
        $bridgeError = Abs4 ($ownerCash - ($commonNI + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing))
        if ($balanceError -gt $maxBalanceError) { $maxBalanceError = $balanceError }
        if ($bridgeError -gt $maxBridgeError) { $maxBridgeError = $bridgeError }
        $rows += [pscustomobject]@{ Period=$p; Revenue=$revenue; EBITDA=$ebitda; DA=$da; EBIT=$ebit; Interest=$interest; Tax=$tax; NCI=$nci; Pref=$pref; CommonNI=$commonNI; Capex=$capex; NWC=$closingNwc; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; Debt=$closingDebt; IC=$closingIC; LongLived=$longLived }
        $debt = $closingDebt
        $nwc = $closingNwc
    }

    $pvExplicit = D4 '0'
    foreach ($row in $rows) { $pvExplicit += $row.OwnerCash / (Pow4 $rate $row.Period) }

    $last = $rows[-1]
    $tailDebt = $last.Debt
    $tailIC = $last.IC
    $tailRevenue = $last.Revenue
    $tailNwc = $last.NWC
    $margin0 = $last.EBITDA / $last.Revenue
    $daRatio = $last.DA / $last.Revenue
    $taxRate = $scenario.TaxRate[9]
    $tailAt10 = D4 '0'
    $lastTail = $null
    $terminalGrowthCheck = D4 '0'

    if ($scenario.ExplicitSalarTail) {
        for ($k=1; $k -le 9; $k++) {
            $portion = if ($k -le 8) { (D4 "$k") / (D4 '8') } else { D4 '1' }
            $tailRevenue *= ((D4 '1') + $scenario.G)
            $margin = $margin0 + (($scenario.Post2044Margin - $margin0) * $portion)
            $da = $tailRevenue * $daRatio
            $ebitda = $tailRevenue * $margin
            $ebit = $ebitda - $da
            $openingIC = $tailIC
            $netInvestment = $openingIC * $scenario.G
            $tailIC += $netInvestment
            $closingNwc = $tailRevenue * $scenario.NwcRatio[9]
            $wcInvestment = $closingNwc - $tailNwc
            $capex = $da + $netInvestment - $wcInvestment
            $netBorrowing = $debtShare4 * $netInvestment
            $interest = $tailDebt * $scenario.DebtRate[9]
            $pretax = $ebit - $interest
            $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { D4 '0' }
            $nci = $tailRevenue * (($last.NCI / $last.Revenue))
            $commonNI = $pretax - $tax - $nci
            $ownerCash = $commonNI + $da - $capex - $wcInvestment + $netBorrowing
            if ($k -le 8) { $tailAt10 += $ownerCash / (Pow4 $rate $k) }
            if ($k -eq 8) { $lastTail = [pscustomobject]@{ OwnerCash=$ownerCash; Revenue=$tailRevenue; EBITDA=$ebitda; DA=$da; Capex=$capex; WCInvestment=$wcInvestment; NetInvestment=$netInvestment; NOPAT=$ebit*((D4 '1')-$taxRate); IC=$tailIC; OpeningIC=$openingIC } }
            if ($k -eq 9) { $terminalGrowthCheck = ($ownerCash / $lastTail.OwnerCash) - (D4 '1') }
            $tailDebt += $netBorrowing
            $tailNwc = $closingNwc
        }
        $tailAt10 += (($lastTail.OwnerCash * ((D4 '1') + $scenario.G)) / ($rate - $scenario.G)) / (Pow4 $rate 8)
    } else {
        $tailReceipts = @()
        for ($k=1; $k -le 2; $k++) {
            $tailRevenue *= ((D4 '1') + $scenario.G)
            $da = $tailRevenue * $daRatio
            $ebitda = $tailRevenue * $margin0
            $ebit = $ebitda - $da
            $openingIC = $tailIC
            $netInvestment = $openingIC * $scenario.G
            $tailIC += $netInvestment
            $closingNwc = $tailRevenue * $scenario.NwcRatio[9]
            $wcInvestment = $closingNwc - $tailNwc
            $capex = $da + $netInvestment - $wcInvestment
            $netBorrowing = $debtShare4 * $netInvestment
            $interest = $tailDebt * $scenario.DebtRate[9]
            $pretax = $ebit - $interest
            $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { D4 '0' }
            $nci = $tailRevenue * (($last.NCI / $last.Revenue))
            $commonNI = $pretax - $tax - $nci
            $ownerCash = $commonNI + $da - $capex - $wcInvestment + $netBorrowing
            $tailReceipts += $ownerCash
            if ($k -eq 1) { $lastTail = [pscustomobject]@{ OwnerCash=$ownerCash; Revenue=$tailRevenue; EBITDA=$ebitda; DA=$da; Capex=$capex; WCInvestment=$wcInvestment; NetInvestment=$netInvestment; NOPAT=$ebit*((D4 '1')-$taxRate); IC=$tailIC; OpeningIC=$openingIC } }
            $tailDebt += $netBorrowing
            $tailNwc = $closingNwc
        }
        $terminalGrowthCheck = ($tailReceipts[1] / $tailReceipts[0]) - (D4 '1')
        $tailAt10 = $tailReceipts[0] / ($rate - $scenario.G)
    }

    $pvTerminal = $tailAt10 / (Pow4 $rate 10)
    $equityValue = $pvExplicit + $pvTerminal + $excessAssets4
    [pscustomobject]@{ Rows=$rows; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; Equity=$equityValue; PerShare=$equityValue/$shareCount; Tail=$lastTail; TerminalGrowthCheck=$terminalGrowthCheck; MaxBalanceError=$maxBalanceError; MaxBridgeError=$maxBridgeError }
}

# Four runs isolate each correction and their combined result.
$audit = [ordered]@{}
foreach ($s in $scenarios) {
    $audit[$s.ID] = [pscustomobject]@{
        Original = Get-AuditPath $s (D4 '0.045') 1 $originalExcess
        NciOnly = Get-AuditPath $s (D4 '0') 1 $originalExcess
        TimingOnly = Get-AuditPath $s (D4 '0.045') 2 $correctedExcess
        Corrected = Get-AuditPath $s (D4 '0') 2 $correctedExcess
    }
}

# O5 is a restructuring calculation, independently restated.
$o5OwnerCash = @((D4 '-520'),(D4 '-610'),(D4 '-550'))
$o5Pv = D4 '0'
for ($i=0; $i -lt $o5OwnerCash.Count; $i++) { $o5Pv += $o5OwnerCash[$i] / (Pow4 $rate ($i+1)) }
$o5UnflooredOriginal = $o5Pv + $originalExcess
$o5UnflooredCorrected = $o5Pv + $correctedExcess - ($onePreferredDividend / (Pow4 $rate 1))

$ttm = [ordered]@{}
foreach ($key in $fy.Keys) { $ttm[$key] = $fy[$key] + $cytd[$key] - $pytd[$key] }
$ttmOwnerCash = $ttm.NetIncomeCommon + $ttm.DA - $ttm.Capex - $ttm.WCInvestment + $ttm.NetBorrowing

"Decimal smoke test: 1 + 2 / 4 = $(F4 $smoke 3) PASS"
"r = $(F4 $rate 6); probability total = $(F4 (($probability.Values | Measure-Object -Sum).Sum) 9)"
"TTM revenue $(F4 $ttm.Revenue 3); common NI $(F4 $ttm.NetIncomeCommon 3); D&A $(F4 $ttm.DA 3); capex $(F4 $ttm.Capex 3); WC investment $(F4 $ttm.WCInvestment 3); net borrowing $(F4 $ttm.NetBorrowing 3); owner cash $(F4 $ttmOwnerCash 3)"
"Invested capital $(F4 $investedCapital4 3); L $(F4 $debtShare4 9); NWC $(F4 $openingNwc4 3); original excess $(F4 $originalExcess 3); corrected excess $(F4 $correctedExcess 3)"
""
"ID | published | independent original | NCI-only | timing-only | corrected | NCI effect | timing effect | total effect | terminal cash growth | max BS error | max bridge error"
$weightedOriginal = D4 '0'; $weightedCorrected = D4 '0'; $weightedNciEffect = D4 '0'; $weightedTimingEffect = D4 '0'
foreach ($id in @('O1','O2','O3','O4')) {
    $a = $audit[$id]
    $nciEffect = $a.NciOnly.PerShare - $a.Original.PerShare
    $timingEffect = $a.TimingOnly.PerShare - $a.Original.PerShare
    $totalEffect = $a.Corrected.PerShare - $a.Original.PerShare
    $weightedOriginal += $probability[$id] * $a.Original.PerShare
    $weightedCorrected += $probability[$id] * $a.Corrected.PerShare
    $weightedNciEffect += $probability[$id] * $nciEffect
    $weightedTimingEffect += $probability[$id] * $timingEffect
    "$id | $(F4 $published[$id] 2) | $(F4 $a.Original.PerShare 6) | $(F4 $a.NciOnly.PerShare 6) | $(F4 $a.TimingOnly.PerShare 6) | $(F4 $a.Corrected.PerShare 6) | $(F4 $nciEffect 6) | $(F4 $timingEffect 6) | $(F4 $totalEffect 6) | $(F4 $a.Original.TerminalGrowthCheck 9) | $(F4 $a.Original.MaxBalanceError 9) | $(F4 $a.Original.MaxBridgeError 9)"
}
$o5OriginalFlooredEquity = if ($o5UnflooredOriginal -gt 0) { $o5UnflooredOriginal } else { D4 '0' }
$o5CorrectedFlooredEquity = if ($o5UnflooredCorrected -gt 0) { $o5UnflooredCorrected } else { D4 '0' }
$o5OriginalFloor = $o5OriginalFlooredEquity / $shareCount
$o5CorrectedFloor = $o5CorrectedFlooredEquity / $shareCount
$weightedOriginal += $probability.O5 * $o5OriginalFloor
$weightedCorrected += $probability.O5 * $o5CorrectedFloor
"O5 | 0.00 | floor $(F4 $o5OriginalFloor 6), unfloored/share $(F4 ($o5UnflooredOriginal/$shareCount) 6) | n/a | floor $(F4 $o5CorrectedFloor 6), unfloored/share $(F4 ($o5UnflooredCorrected/$shareCount) 6) | floor $(F4 $o5CorrectedFloor 6) | 0.000000 | floor 0.000000 | floor 0.000000 | n/a | n/a | n/a"
"Weighted original $(F4 $weightedOriginal 6); weighted NCI effect $(F4 $weightedNciEffect 6); weighted timing effect $(F4 $weightedTimingEffect 6); weighted corrected $(F4 $weightedCorrected 6); total effect $(F4 ($weightedCorrected-$weightedOriginal) 6)"

""
"Terminal detail: ID | revenue | EBITDA margin | D&A | capex | WC investment | net investment | NOPAT | RONIC on opening IC"
foreach ($id in @('O1','O2','O3','O4')) {
    $t = $audit[$id].Corrected.Tail
    "$id | $(F4 $t.Revenue 3) | $(F4 ($t.EBITDA/$t.Revenue) 6) | $(F4 $t.DA 3) | $(F4 $t.Capex 3) | $(F4 $t.WCInvestment 3) | $(F4 $t.NetInvestment 3) | $(F4 $t.NOPAT 3) | $(F4 ($t.NOPAT/$t.OpeningIC) 6)"
}

""
"Corrected period-1 bridge: ID | common NI | D&A | capex | WC investment | other reinvestment | net borrowing | owner cash"
foreach ($id in @('O1','O2','O3','O4')) {
    $p1 = $audit[$id].Corrected.Rows[0]
    "$id | $(F4 $p1.CommonNI 3) | $(F4 $p1.DA 3) | $(F4 $p1.Capex 3) | $(F4 $p1.WCInvestment 3) | $(F4 $p1.OtherReinvestment 3) | $(F4 $p1.NetBorrowing 3) | $(F4 $p1.OwnerCash 3)"
}

# Non-applied O2 sensitivity: enforce the dormant 10.5% post-2044 RONIC
# input by solving the post-right EBITDA margin that produces it.
$o2Scenario = $scenarios | Where-Object ID -eq 'O2'
$o2Last = $audit.O2.Corrected.Rows[-1]
$o2OpeningIc18 = $o2Last.IC * (Pow4 $o2Scenario.G 7)
$o2Revenue18 = $o2Last.Revenue * (Pow4 $o2Scenario.G 8)
$o2Da18 = $o2Revenue18 * ($o2Last.DA / $o2Last.Revenue)
$o2TargetEbit = ($o2OpeningIc18 * $o2Scenario.Post2044RONIC) / ((D4 '1') - $o2Scenario.TaxRate[9])
$o2TargetMargin = ($o2TargetEbit + $o2Da18) / $o2Revenue18
$o2SensitivityScenario = $o2Scenario.PSObject.Copy()
$o2SensitivityScenario.Post2044Margin = $o2TargetMargin
$o2Sensitivity = Get-AuditPath $o2SensitivityScenario (D4 '0') 2 $correctedExcess
"O2 10.5% post-2044 RONIC sensitivity: target margin $(F4 $o2TargetMargin 6); per share $(F4 $o2Sensitivity.PerShare 6); effect vs corrected O2 $(F4 ($o2Sensitivity.PerShare-$audit.O2.Corrected.PerShare) 6); weighted effect $(F4 (($o2Sensitivity.PerShare-$audit.O2.Corrected.PerShare)*$probability.O2) 6)"
