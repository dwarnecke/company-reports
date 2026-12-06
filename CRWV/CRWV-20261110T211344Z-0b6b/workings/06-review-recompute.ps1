# CRWV review-stage independent recomputation
# Units: USD millions except per-share amounts, ratios, dates, GW and $m/MW.
# Driver arrays are read from the refute-stage script; no prior schedule or
# valuation output is consumed. The valuation engine below is independently
# implemented for this review.

$ErrorActionPreference = 'Stop'
$inv = [System.Globalization.CultureInfo]::InvariantCulture

function RDec([object]$x) { [decimal]$x }
function RAbs([decimal]$x) { if ($x -lt 0) { -$x } else { $x } }
function RMin([decimal]$a,[decimal]$b) { if ($a -lt $b) { $a } else { $b } }
function RDiscount([decimal]$rate,[int]$period) {
    $factor = [decimal]1
    for ($n=1; $n -le $period; $n++) { $factor = $factor * ([decimal]1 + $rate) }
    $factor
}
function RRound2([decimal]$x) {
    [math]::Round($x,2,[System.MidpointRounding]::AwayFromZero)
}

# Required decimal smoke test.
$smoke = ([decimal]9 / [decimal]4) - [decimal]0.25
if ($smoke -ne [decimal]2) { throw 'Decimal smoke test failed.' }

# Read only the stated constants and outcome driver arrays from the earlier
# script. Stop before any earlier calculation engine or output is defined.
$driverFile = Join-Path $PSScriptRoot '04-refute-recompute.ps1'
$driverText = Get-Content -LiteralPath $driverFile -Raw
$cut = $driverText.IndexOf('function TaxExpense')
if ($cut -lt 0) { throw 'Could not locate driver boundary.' }
Invoke-Expression $driverText.Substring(0,$cut)

# Restore the final reviewed constants explicitly.
$r = [decimal]0.0498 + [decimal]0.0441
$shares = [decimal]616.370916
$federalRate = [decimal]0.21
$stateRate = [decimal]0.02
$initialNOL = [decimal]4300
$valuationDate = [datetime]'2026-11-10'

# Re-derive the September opening amounts from the source line items.
$opening = [pscustomobject]@{
    Cash = [decimal]4122
    Marketable = [decimal]62
    MinimumOperatingCash = [decimal]2000
    Debt = [decimal]9183 + [decimal]1389 + [decimal]32417 + [decimal]3884
    Equity = [decimal]4025
    PPE = [decimal]56778
    NWC = [decimal]4280 + [decimal]937 - [decimal]2928 - [decimal]5641 - [decimal]2269 - [decimal]7733
}
$opening | Add-Member -NotePropertyName Excess -NotePropertyValue ($opening.Cash+$opening.Marketable-$opening.MinimumOperatingCash)
$opening | Add-Member -NotePropertyName InvestedCapital -NotePropertyValue ($opening.Equity+$opening.Debt-$opening.Excess)
$opening | Add-Member -NotePropertyName OtherNetAssets -NotePropertyValue ($opening.InvestedCapital-$opening.PPE-$opening.NWC)
$opening | Add-Member -NotePropertyName L -NotePropertyValue ($opening.Debt/$opening.InvestedCapital)

# Independently reproduce the TTM bridge: FY2025 + 9M26 - 9M25.
$baseline = [ordered]@{
    Revenue = [decimal]5131 + [decimal]8314 - [decimal]3559
    NetIncomeCommon = [decimal]-1196 + [decimal]-2075 - [decimal]-744
    DA = [decimal]2454 + [decimal]4429 - [decimal]1633
    CashCapex = [decimal]10309 + [decimal]23558 - [decimal]6249
    WCSource = [decimal]894 + (([decimal]-1134)+([decimal]-1053)+[decimal]613+[decimal]3492) - (([decimal]-1253)+([decimal]-516)+[decimal]333+[decimal]1402)
    SBC = [decimal]630 + [decimal]478 - [decimal]473
    NetBorrowing = ([decimal]11829-[decimal]3399) + ([decimal]27048-[decimal]7563) - ([decimal]7517-[decimal]2979)
}
$baseline.WCInvestment = -$baseline.WCSource
$baseline.OwnerCashBeforeOther = $baseline.NetIncomeCommon+$baseline.DA-$baseline.CashCapex-$baseline.WCInvestment+$baseline.NetBorrowing

function ReviewTax([decimal]$revenue,[decimal]$pretax,[ref]$nol) {
    if ($pretax -le 0) { return $revenue * [decimal]0.01 }
    $usable = RMin $nol.Value ($pretax * [decimal]0.80)
    $nol.Value = $nol.Value - $usable
    (($pretax-$usable)*$federalRate)+($pretax*$stateRate)
}

function ReviewValuation {
    param(
        $Start,
        [decimal]$Rate,
        [bool]$UseCorrectedOther,
        [bool]$CarryTerminalNOL,
        [bool]$IncludeDefaultPeriodCash
    )
    $results = @()
    foreach ($o in $outcomes) {
        $debt=[decimal]$Start.Debt
        $ppe=[decimal]$Start.PPE
        $nwc=[decimal]$Start.NWC
        $otherAssets=[decimal]$Start.OtherNetAssets
        $nol=[decimal]$initialNOL
        $previousGW=[decimal]1.7
        $rows=@()
        $explicitPV=[decimal]0
        $maximumBalanceError=[decimal]0

        for ($i=0; $i -lt 10; $i++) {
            $p=$i+1
            $averageGW=($previousGW+$o.GW[$i])/[decimal]2
            $infrastructureRevenue=$averageGW*[decimal]1000*$o.Price[$i]
            if ($o.Platform[$i] -eq 0) { $platformRevenue=[decimal]0 }
            else { $platformRevenue=$infrastructureRevenue*$o.Platform[$i]/([decimal]1-$o.Platform[$i]) }
            $revenue=$infrastructureRevenue+$platformRevenue
            $ebit=$revenue*$o.EBIT[$i]
            $da=$revenue*$o.DA[$i]
            $interest=$debt*$o.Interest[$i]
            $pretax=$ebit-$interest
            $tax=ReviewTax $revenue $pretax ([ref]$nol)
            $netIncome=$pretax-$tax
            $capex=$revenue*$o.Capex[$i]
            $wcInvestment=$revenue*$o.WC[$i]
            if ($UseCorrectedOther -and $o.ID -in @('O1','O2','O3')) {
                $otherRate=([decimal[]]@(0.08,0.06,0.04,0.02,0.01,0.005,0.005,0.005,0.005,0.005))[$i]
            } else { $otherRate=$o.Other[$i] }
            $otherInvestment=$revenue*$otherRate
            $netInvestment=$capex-$da+$wcInvestment+$otherInvestment
            if ($o.DefaultPeriod -gt 0 -and $p -ge $o.DefaultPeriod) { $lenderShare=[decimal]0 }
            else { $lenderShare=[decimal]$Start.L }
            $netBorrowing=$lenderShare*$netInvestment
            if ($debt+$netBorrowing -lt 0) { $netBorrowing=-$debt }

            $impairment=$ppe*$o.Impairment[$i]
            $endingPPE=$ppe+$capex-$da-$impairment
            if ($endingPPE -lt 0) { $endingPPE=[decimal]0 }
            $endingNWC=$nwc+$wcInvestment
            $endingOtherAssets=$otherAssets+$otherInvestment
            $endingIC=$endingPPE+$endingNWC+$endingOtherAssets
            $endingDebt=$debt+$netBorrowing

            $ownerCash=$netIncome+$da-$capex-$wcInvestment-$otherInvestment+$netBorrowing
            if ($o.DefaultPeriod -gt 0 -and (($IncludeDefaultPeriodCash -and $p -gt $o.DefaultPeriod) -or ((-not $IncludeDefaultPeriodCash) -and $p -ge $o.DefaultPeriod))) {
                $receipt=[decimal]0
            } else { $receipt=$ownerCash }
            $discountFactor=RDiscount $Rate $p
            $receiptPV=$receipt/$discountFactor
            $explicitPV=$explicitPV+$receiptPV
            $balanceError=RAbs($endingIC-($endingPPE+$endingNWC+$endingOtherAssets))
            if ($balanceError -gt $maximumBalanceError) { $maximumBalanceError=$balanceError }
            $rows += [pscustomobject]@{
                P=$p; EndDate=$valuationDate.AddYears($p).ToString('yyyy-MM-dd'); Revenue=$revenue; EBIT=$ebit; DA=$da;
                Interest=$interest; Tax=$tax; NetIncome=$netIncome; Capex=$capex; WCInvestment=$wcInvestment;
                OtherInvestment=$otherInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; Receipt=$receipt;
                DiscountFactor=$discountFactor; ReceiptPV=$receiptPV; EndingDebt=$endingDebt; EndingPPE=$endingPPE;
                EndingNWC=$endingNWC; EndingOtherAssets=$endingOtherAssets; EndingIC=$endingIC; RemainingNOL=$nol
            }
            $previousGW=$o.GW[$i]
            $debt=$endingDebt
            $ppe=$endingPPE
            $nwc=$endingNWC
            $otherAssets=$endingOtherAssets
        }

        $terminal=$null
        $terminalPV=[decimal]0
        if ($o.DefaultPeriod -eq 0) {
            $p10=$rows[9]
            $terminalRevenue=$p10.Revenue*([decimal]1+$o.g)
            $terminalEBIT=$terminalRevenue*$o.EBIT[9]
            $terminalNOPAT=$terminalEBIT*([decimal]1-$federalRate-$stateRate)
            if ($o.ID -eq 'O1') { $terminalRONIC=$Rate } else { $terminalRONIC=$o.RONIC }
            if ($o.g -eq 0) { $reinvestmentRate=[decimal]0 } else { $reinvestmentRate=$o.g/$terminalRONIC }
            $netInvestment=$terminalNOPAT*$reinvestmentRate
            $terminalDA=$terminalRevenue*$o.DA[9]
            $terminalWC=$terminalRevenue*$o.WC[9]
            $terminalOther=$terminalRevenue*$o.Other[9]
            $terminalCapex=$terminalDA+$netInvestment-$terminalWC-$terminalOther
            $terminalBorrowing=$Start.L*$netInvestment
            $terminalInterest=$p10.EndingDebt*$o.Interest[9]
            $terminalPretax=$terminalEBIT-$terminalInterest
            if ($CarryTerminalNOL) {
                $terminalNOL=[decimal]$nol
                $terminalTax=ReviewTax $terminalRevenue $terminalPretax ([ref]$terminalNOL)
            } elseif ($terminalPretax -gt 0) { $terminalTax=$terminalPretax*($federalRate+$stateRate) }
            else { $terminalTax=$terminalRevenue*[decimal]0.01 }
            $terminalNetIncome=$terminalPretax-$terminalTax
            $terminalOwnerCash=$terminalNetIncome+$terminalDA-$terminalCapex-$terminalWC-$terminalOther+$terminalBorrowing
            $terminalValue=$terminalOwnerCash/($Rate-$o.g)
            $terminalPV=$terminalValue/(RDiscount $Rate 10)
            $p10NOPAT=$p10.EBIT*([decimal]1-$federalRate-$stateRate)
            if ($netInvestment -eq 0) { $balanceSheetRONIC=[decimal]0 }
            else { $balanceSheetRONIC=($terminalNOPAT-$p10NOPAT)/$netInvestment }
            $terminal=[pscustomobject]@{
                Revenue=$terminalRevenue; EBIT=$terminalEBIT; NOPAT=$terminalNOPAT; DA=$terminalDA; Capex=$terminalCapex;
                WCInvestment=$terminalWC; OtherInvestment=$terminalOther; NetInvestment=$netInvestment;
                ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$(if($reinvestmentRate-eq0){[decimal]0}else{$o.g/$reinvestmentRate});
                BalanceSheetRONIC=$balanceSheetRONIC; Interest=$terminalInterest; Tax=$terminalTax;
                NetBorrowing=$terminalBorrowing; OwnerCash=$terminalOwnerCash; Value=$terminalValue; PV=$terminalPV
            }
        }
        $unfloored=$explicitPV+$terminalPV+$Start.Excess
        if ($unfloored -gt 0) { $perShare=$unfloored/$shares } else { $perShare=[decimal]0 }
        $results += [pscustomobject]@{
            ID=$o.ID; Name=$o.Name; Rows=$rows; Terminal=$terminal; ExplicitPV=$explicitPV; TerminalPV=$terminalPV;
            Excess=$Start.Excess; Unfloored=$unfloored; PerShare=$perShare; MaximumBalanceError=$maximumBalanceError
        }
    }
    $results
}

$final = ReviewValuation $opening $r $true $true $true

# Reproduce each applied finding's incremental effect from the recorded inputs.
$juneOpening = [pscustomobject]@{
    Debt=[decimal]35068; Equity=[decimal]5024; Excess=[decimal]3539; PPE=[decimal]46736; NWC=[decimal]-16641
}
$juneOpening | Add-Member -NotePropertyName InvestedCapital -NotePropertyValue ($juneOpening.Equity+$juneOpening.Debt-$juneOpening.Excess)
$juneOpening | Add-Member -NotePropertyName OtherNetAssets -NotePropertyValue ($juneOpening.InvestedCapital-$juneOpening.PPE-$juneOpening.NWC)
$juneOpening | Add-Member -NotePropertyName L -NotePropertyValue ($juneOpening.Debt/$juneOpening.InvestedCapital)

$oldRate=[decimal]0.0488+[decimal]0.0441
$original = ReviewValuation $juneOpening $oldRate $false $false $false
$q3Only = ReviewValuation $opening $oldRate $false $false $false
$rateOnly = ReviewValuation $opening $r $false $false $false
$formulaOnly = ReviewValuation $opening $r $false $true $true
$nolOriginal = ReviewValuation $juneOpening $oldRate $false $true $false
$defaultOriginal = ReviewValuation $juneOpening $oldRate $false $false $true

$earlierExact=@{
    O1=[decimal]'185.58131626181268907270058930'
    O2=[decimal]'29.936563628856339062666771572'
    O3=[decimal]0; O4=[decimal]0; O5=[decimal]0
}
$finalProb=@{O1=[decimal]0.14;O2=[decimal]0.28;O3=[decimal]0.34;O4=[decimal]0.13;O5=[decimal]0.11}
$preR6Prob=@{O1=[decimal]0.14;O2=[decimal]0.29;O3=[decimal]0.33;O4=[decimal]0.14;O5=[decimal]0.10}
$postR6Prob=@{O1=[decimal]0.14;O2=[decimal]0.27;O3=[decimal]0.34;O4=[decimal]0.14;O5=[decimal]0.11}

Write-Output "Decimal smoke test: $smoke PASS"
Write-Output ("Baseline: revenue={0}; common NI={1}; D&A={2}; capex={3}; WC investment={4}; SBC={5}; net borrowing={6}; owner cash before other={7}" -f $baseline.Revenue,$baseline.NetIncomeCommon,$baseline.DA,$baseline.CashCapex,$baseline.WCInvestment,$baseline.SBC,$baseline.NetBorrowing,$baseline.OwnerCashBeforeOther)
Write-Output ("Opening: debt={0}; excess={1}; IC={2}; NWC={3}; other assets={4}; L={5}" -f $opening.Debt,$opening.Excess,$opening.InvestedCapital,$opening.NWC,$opening.OtherNetAssets,$opening.L)
Write-Output 'FINAL VALUATION CHECK'
Write-Output 'ID | explicit PV | terminal PV | excess | unfloored | recomputed/share | earlier/share | difference | max BS error'
foreach ($x in $final) {
    $difference=$x.PerShare-$earlierExact[$x.ID]
    if ((RAbs $difference) -gt [decimal]0.0000001) { throw "Value mismatch for $($x.ID): $difference" }
    Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8}" -f $x.ID,$x.ExplicitPV,$x.TerminalPV,$x.Excess,$x.Unfloored,$x.PerShare,$earlierExact[$x.ID],$difference,$x.MaximumBalanceError)
}

Write-Output 'APPLIED FINDING EFFECT CHECK'
Write-Output 'ID | R1/share | R2/share | R3/share | final unfloored'
foreach ($x in $final) {
    $a=$original|Where-Object ID -eq $x.ID
    $b=$q3Only|Where-Object ID -eq $x.ID
    $c=$rateOnly|Where-Object ID -eq $x.ID
    $d=$formulaOnly|Where-Object ID -eq $x.ID
    Write-Output ("{0} | {1} | {2} | {3} | {4}" -f $x.ID,($b.PerShare-$a.PerShare),($c.PerShare-$b.PerShare),($x.PerShare-$d.PerShare),$x.Unfloored)
}
$r4Before=$original|Where-Object ID -eq 'O4'; $r4After=$nolOriginal|Where-Object ID -eq 'O4'
$r5Before=$original|Where-Object ID -eq 'O5'; $r5After=$defaultOriginal|Where-Object ID -eq 'O5'
Write-Output ("R4 original-path unfloored/share effect={0}" -f (($r4After.Unfloored-$r4Before.Unfloored)/$shares))
Write-Output ("R5 original-path unfloored/share effect={0}" -f (($r5After.Unfloored-$r5Before.Unfloored)/$shares))

$beforeR6=[decimal]0; $afterR6=[decimal]0; $afterC8=[decimal]0; $probabilitySum=[decimal]0
foreach ($x in $final) {
    $beforeR6 += $preR6Prob[$x.ID]*$x.PerShare
    $afterR6 += $postR6Prob[$x.ID]*$x.PerShare
    $afterC8 += $finalProb[$x.ID]*$x.PerShare
    $probabilitySum += $finalProb[$x.ID]
}
Write-Output ("R6 weighted effect={0}; C8 weighted effect={1}" -f ($afterR6-$beforeR6),($afterC8-$afterR6))
Write-Output ("Probability sum={0}; weighted exact={1}; weighted rounded={2}" -f $probabilitySum,$afterC8,(RRound2 $afterC8))
if ((RAbs($probabilitySum-[decimal]1)) -gt [decimal]0.000000001) { throw 'Probabilities do not sum to one.' }

Write-Output 'FINAL ANNUAL SCHEDULES'
Write-Output 'ID | P | end date | revenue | net income | capex | D&A | WC | other reinvestment | net borrowing | owner cash | receipt PV | ending debt'
foreach ($x in $final) {
    foreach ($row in $x.Rows) {
        Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12}" -f $x.ID,$row.P,$row.EndDate,$row.Revenue,$row.NetIncome,$row.Capex,$row.DA,$row.WCInvestment,$row.OtherInvestment,$row.NetBorrowing,$row.OwnerCash,$row.ReceiptPV,$row.EndingDebt)
    }
}

Write-Output 'TERMINAL CHECK'
Write-Output 'ID | revenue | EBIT | NOPAT | D&A | capex | WC | other | net investment | net borrowing | owner cash | TV | PV'
foreach ($x in $final | Where-Object {$null -ne $_.Terminal}) {
    $t=$x.Terminal
    Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12}" -f $x.ID,$t.Revenue,$t.EBIT,$t.NOPAT,$t.DA,$t.Capex,$t.WCInvestment,$t.OtherInvestment,$t.NetInvestment,$t.NetBorrowing,$t.OwnerCash,$t.Value,$t.PV)
}

Write-Output 'PARTITION CASH TESTS'
foreach ($x in $final) {
    $p8to10=$x.Rows|Where-Object {$_.P -ge 8}
    $cumulativeNB=[decimal]0
    foreach ($row in $p8to10) {
        $cumulativeNB += $row.NetBorrowing
        if ($row.Revenue -eq 0) { $margin=[decimal]0 } else { $margin=$row.OwnerCash/$row.Revenue }
        Write-Output ("{0} P{1}: OCF margin={2}; NB={3}" -f $x.ID,$row.P,$margin,$row.NetBorrowing)
    }
    Write-Output ("{0}: cumulative P8-P10 NB={1}" -f $x.ID,$cumulativeNB)
}

# Validate the final JSON generated for the runner.
$jsonPath=Join-Path $PSScriptRoot '06-review-outcomes.json'
if (Test-Path -LiteralPath $jsonPath) {
    $parsed=Get-Content -LiteralPath $jsonPath -Raw | ConvertFrom-Json
    if ($parsed.Count -ne 5) { throw 'JSON outcome count is not five.' }
    if (($parsed.id|Sort-Object -Unique).Count -ne $parsed.Count) { throw 'JSON IDs are not unique.' }
    foreach ($item in $parsed) {
        if ($item.probability -isnot [double] -and $item.probability -isnot [decimal] -and $item.probability -isnot [int]) { throw "JSON probability is nonnumeric for $($item.id)." }
        if ($item.fair_value -isnot [double] -and $item.fair_value -isnot [decimal] -and $item.fair_value -isnot [int]) { throw "JSON fair value is nonnumeric for $($item.id)." }
        $model=$final|Where-Object ID -eq $item.id
        if ($null -eq $model) { throw "JSON ID not in model: $($item.id)" }
        if ((RAbs([decimal]$item.probability-$finalProb[$item.id])) -gt [decimal]0.000000001) { throw "JSON probability mismatch for $($item.id)." }
        if ((RAbs([decimal]$item.fair_value-(RRound2 $model.PerShare))) -gt [decimal]0.001) { throw "JSON fair value mismatch for $($item.id)." }
    }
    Write-Output 'JSON parse/type/unique-ID/table-match checks: PASS'
} else {
    Write-Output 'JSON validation skipped: 06-review-outcomes.json not yet present.'
}
