param([switch]$WriteArtifacts)
$ErrorActionPreference = 'Stop'
# Read the published input series only. Do not load the prior DCF code or cash-flow outputs.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$asof = [datetime]'2026-12-04'
$curve = [decimal]0.0508
$premium = [decimal]0.0462
$hurdle = $curve + $premium
$fixedShares = [decimal]24.186
$terminalGrowth = [decimal]0.035
[decimal]$workedFactor = 1
foreach ($workedYear in 1..2) { $workedFactor *= [decimal]1.10 }
if ([decimal]121/$workedFactor -ne [decimal]100) { throw 'Known calculation failed.' }

# July 26 NVIDIA Form 10-Q Note 9, less the $1 billion note repaid in Q3.
$tranches = @(
    @(2028,3500,425), @(2028,1250,155), @(2029,3500,435), @(2030,1500,285),
    @(2031,4000,450), @(2031,1250,200), @(2033,3500,475), @(2036,4000,495),
    @(2040,1000,350), @(2046,3000,555), @(2050,2000,350), @(2056,3500,562.5), @(2060,500,370)
)
[decimal]$totalPar=0
[decimal]$cashCoupon=0
foreach ($tranche in $tranches) {
    $totalPar += [decimal]$tranche[1]/[decimal]1000
    $cashCoupon += [decimal]$tranche[1]/[decimal]1000 * [decimal]$tranche[2]/[decimal]10000
}
if ($totalPar -ne [decimal]32.5 -or $cashCoupon -ne [decimal]1.41925) { throw 'Coupon sum failed.' }
# October 25 public supplemental balance sheet, USD B.
$reportedDebt=[decimal]32.371
$bookOther=[decimal]6.383+[decimal]26.451+[decimal]11.383+[decimal]17.166-[decimal]4.669
$bookFixed=[decimal]19.227+[decimal]4.056
$bookAR=[decimal]81.033
$bookInv=[decimal]39.724
$bookPrepaid=[decimal]3.506
$bookAP=[decimal]21.074
$bookAccrued=[decimal]33.287
$bookNWC=$bookAR+$bookInv+$bookPrepaid-$bookAP-$bookAccrued
$bookOperatingCash=[decimal]10
$bookLease=[decimal]5.777
$bookOtherLiabilities=[decimal]13.013
$openingCapital=$bookOperatingCash+$bookNWC+$bookFixed+$bookOther-$bookLease-$bookOtherLiabilities
$shareDebt=$reportedDebt/$openingCapital
$grossNonop=[decimal]29.089+[decimal]24.423+[decimal]44.219+[decimal]65.528+[decimal]4.669-$bookOperatingCash
if ($openingCapital -ne ([decimal]266.666+$reportedDebt-$grossNonop)) { throw 'Independent capital bridges differ.' }
$liquidFree=[decimal]29.089+[decimal]24.423-[decimal]3.471-$bookOperatingCash
$unrestrictedSecurity=([decimal]44.219+[decimal]3.471-[decimal]21)*[decimal]0.90
$privateSecurity=[decimal]65.528*[decimal]0.60
$pastDays=[decimal]($asof-[datetime]'2026-10-25').Days
$wideQ4=[decimal]([datetime]'2027-01-31'-[datetime]'2026-10-25').Days
$forwardDays=$wideQ4-$pastDays
$fy28Days=[decimal]($asof.AddYears(1)-[datetime]'2027-01-31').Days
$endQ3fy28=[datetime]'2027-10-31'
$lastStubDays=[decimal]($asof.AddYears(1)-$endQ3fy28).Days
$stubIncome=((([decimal]130*[decimal]0.715)-[decimal]11)*$pastDays/$wideQ4-$cashCoupon*$pastDays/[decimal]365)*[decimal]0.83
$stubWC=([decimal]6+[decimal]3.5+[decimal]0.2)-([decimal]2+[decimal]1.7)
$stubOCF=$stubIncome+[decimal]0.57-[decimal]2.45-$stubWC-[decimal]0.2-[decimal]0.5
$stubNet=$stubOCF-[decimal]22.122*$pastDays/[decimal]91
# November 17 declaration, to December 2 holders; December 23 payment is reserved.
$dividendPerShare=[decimal]0.25
$basicShareProxy=[decimal]24.106
$priorHolderDividend=$dividendPerShare*$basicShareProxy
# September 3 Form 8-K, Item 8.01. Expected close in H1 2027 and purchase-price allocation unavailable.
$huggingFaceConsideration=[decimal]11.9
$researchedSize=@{ A=@(690,1100); B=@(480,570); C=@(380,510); D=@(400,420); E=@(250,470) }
$published=@{ A=[decimal]195.93; B=[decimal]85.23; C=[decimal]84.50; D=[decimal]69.97; E=[decimal]58.34; F=[decimal]0 }

function Coupon-AtOpen {
    param([int]$OpeningYear,[decimal]$TotalDebt,[decimal]$Refi)
    [decimal]$oldPar=0; [decimal]$oldCoupon=0
    foreach($bond in $tranches) {
        if($bond[0] -le $OpeningYear) { continue }
        $par=[decimal]$bond[1]/[decimal]1000
        $oldPar+=$par
        $oldCoupon+=$par*[decimal]$bond[2]/[decimal]10000
    }
    # Allocate October unamortized issuance costs pro rata across the remaining notes.
    $oldBook=$oldPar*$reportedDebt/$totalPar
    return $oldCoupon+($TotalDebt-$oldBook)*$Refi
}

$filedNineMonthSales=[decimal]293.681
$guidedQ4Sales=[decimal]130
$guidedFY28Growth=[decimal]0.75
$oldFY28CoreSales=[decimal]602.3
$incrementalGuideUplift=(($filedNineMonthSales+$guidedQ4Sales)*(1+$guidedFY28Growth)-[decimal]643)/$oldFY28CoreSales
$p2GuideCarry=$incrementalGuideUplift*([decimal]57+[decimal]309/2)/[decimal]366

function Audit-Path {
    param([string]$Case,[decimal]$Rate,[switch]$RefinanceAtMaturity,[switch]$ZeroNewDebt,[switch]$FixAtFive,[switch]$FY28Guide,[switch]$ExDividend,[switch]$IncludeAcquisition)
    $driver=$paths[$Case]
    $borrowingPiece=$shareDebt
    if($ZeroNewDebt) { $borrowingPiece=[decimal]0 }
    $portfolio=$liquidFree+$unrestrictedSecurity+$privateSecurity+$stubNet+
        [decimal]21*[decimal]0.70/(1+$Rate)+[decimal]4.669*[decimal]0.60/((1+$Rate)*(1+$Rate))
    if ($ExDividend) { $portfolio-=$priorHolderDividend }
    $debtBalance=$reportedDebt
    $reserve=$bookOperatingCash+[decimal]0.2
    $nwc=$bookNWC+$stubWC
    $fixed=$bookFixed+[decimal]2.45-[decimal]0.57
    $otherLong=$bookOther+[decimal]0.5
    $lease=$bookLease
    $bookEquity=$openingCapital-$reportedDebt+$stubIncome-$stubOCF
    $pvCash=[decimal]0
    $df=[decimal]1
    $p5=$null
    $prevSales=[decimal]130/[decimal]98*[decimal]365
    $years=foreach($p in 1..10) {
        $fade=[decimal]($p-1)/[decimal]9
        $fabricPortion=[decimal]0.17+([decimal]$driver.FabEnd-[decimal]0.17)*$fade
        $gfxCost=[decimal]0.4+[decimal]0.06*$fade
        if($p -eq 1) {
            $calendarPieces=[decimal]$driver.Q[0]+[decimal]$driver.Q[1]+[decimal]$driver.Q[2]+[decimal]$driver.Q[3]*$lastStubDays/[decimal]91
            $newGraphics=[decimal]$driver.GS[0]+[decimal]$driver.GS[1]+[decimal]$driver.GS[2]+[decimal]$driver.GS[3]*$lastStubDays/[decimal]91
            $newEdge=[decimal]$driver.Edge[0]+[decimal]$driver.Edge[1]+[decimal]$driver.Edge[2]+[decimal]$driver.Edge[3]*$lastStubDays/[decimal]91
            $toGo=$forwardDays/$wideQ4
            if ($FY28Guide -and $Case -in 'A','B','E') {
                $calendarPieces+=($calendarPieces-$newGraphics-$newEdge)*$incrementalGuideUplift
            }
            $sales=[decimal]130*$toGo+$calendarPieces
            $gfx=[decimal]7.4*$toGo+$newGraphics
            $edge=[decimal]1.5*$toGo+$newEdge
            $dc=$sales-$gfx-$edge
            $cogs=[decimal]130*$toGo*[decimal]0.285+($calendarPieces-$newGraphics-$newEdge)*[decimal]$driver.QCost+
                $newGraphics*$gfxCost+$newEdge*[decimal]0.43
            $researchSpending=[decimal]8.9*$toGo+$calendarPieces*[decimal]$driver.QRD
            $adminSpending=[decimal]2.1*$toGo+$calendarPieces*[decimal]$driver.QSGA
            $purchaseFixed=$sales*[decimal]0.042
            $amortization=$sales*[decimal]0.0115
            $arDays=[decimal]64
            $invDays=[decimal]116
        } else {
            $t=$p-2
            $capacity=[decimal]$driver.Market[$t]*(1-([decimal]5/[decimal]105)*$fade)
            $price=[decimal]$driver.ASP[$t]
            $units=$capacity*[decimal]$driver.Share[$t]
            if ($FY28Guide -and $Case -in 'A','B' -and $p -le 4) {
                $units *= 1+@{2=$p2GuideCarry;3=$p2GuideCarry;4=($p2GuideCarry/3)}[$p]
            }
            $gfxUnits=[decimal]$driver.GU[$t]
            if($p -eq 3) {
                $units *= [decimal]0.70*[decimal]0.73+[decimal]0.30*[decimal]0.88
                $gfxUnits *= [decimal]0.73
            }
            $dc=$units*$price
            $gfx=$gfxUnits*[decimal]$driver.GP[$t]+[decimal]$driver.GSub[$t]
            $edge=[decimal]$driver.EU[$t]*[decimal]$driver.EP[$t]+[decimal]$driver.ESub[$t]
            $sales=$dc+$gfx+$edge
            $cogs=$dc*([decimal]$driver.DC[$t]+[decimal]$driver.InvRisk[$t])+$gfx*$gfxCost+$edge*[decimal]0.43
            $researchSpending=$sales*[decimal]$driver.RD[$t]
            $adminSpending=$sales*[decimal]$driver.SGA[$t]
            $purchaseFixed=$sales*[decimal]$driver.Cap[$t]
            $amortization=$sales*[decimal]$driver.DA[$t]
            $arDays=[decimal]$driver.AR[$t]
            $invDays=[decimal]$driver.Inv[$t]
        }
        $ar=$sales*$arDays/[decimal]365
        $inventories=$cogs*$invDays/[decimal]365
        $creditors=$cogs*[decimal]$driver.AP/[decimal]365
        $otherCurrentAsset=$sales*([decimal]0.008+[decimal]0.002*$fade)
        $otherCurrentLiab=$sales*([decimal]0.072-[decimal]0.011*$fade)
        $closingNWC=$ar+$inventories+$otherCurrentAsset-$creditors-$otherCurrentLiab
        if($p -eq 5) {
            $p5=@{Revenue=$sales; Cogs=$cogs; RD=$researchSpending; SGA=$adminSpending; Cap=$purchaseFixed; DA=$amortization; WC=$closingNWC}
        }
        if($p -gt 5 -and $FixAtFive) {
            $ratio=$sales/$p5.Revenue
            $cogs=$p5.Cogs*$ratio; $researchSpending=$p5.RD*$ratio; $adminSpending=$p5.SGA*$ratio
            $purchaseFixed=$p5.Cap*$ratio; $amortization=$p5.DA*$ratio; $closingNWC=$p5.WC*$ratio
        }
        $reserveEnd=$sales*([decimal]10.2/([decimal]130/[decimal]98*[decimal]365))
        $supportCash=[decimal]$driver.Support[$p-1]
        $acquisition=[decimal]0
        if ($IncludeAcquisition -and $p -eq 1) { $acquisition=$huggingFaceConsideration }
        $claimCash=[decimal]$driver.Loss[$p-1]
        $wcUse=$closingNWC-$nwc
        $otherInvestment=$reserveEnd-$reserve+$supportCash+$claimCash+$acquisition
        $net=$purchaseFixed-$amortization+$wcUse+$otherInvestment
        $changeDebt=[math]::Max(-$debtBalance,$borrowingPiece*$net)
        $opProfit=$sales-$cogs-$researchSpending-$adminSpending
        if($RefinanceAtMaturity) {
            $interest=Coupon-AtOpen ($asof.Year+$p-1) $debtBalance ([decimal]$driver.DebtRate)
        } elseif($p -eq 1) {
            $interest=$cashCoupon
        } else {
            $interest=$debtBalance*[decimal]$driver.DebtRate
        }
        $tax=($opProfit-$interest)*$taxRates[$p-1]-$taxCredits[$p-1]
        $afterTax=$opProfit-$interest-$tax
        $ownerFlow=$afterTax+$amortization-$purchaseFixed-$wcUse-$otherInvestment+$changeDebt
        $bookEquity+=$afterTax-$ownerFlow-$claimCash
        $debtBalance+=$changeDebt
        $fixed+=$purchaseFixed-$amortization
        $nextLease=[decimal]0.012*$sales
        $otherLong+=$supportCash+$nextLease-$lease+$acquisition
        $lease=$nextLease
        $operatingCapital=$reserveEnd+$closingNWC+$fixed+$otherLong-$lease-$bookOtherLiabilities
        $balanceError=$operatingCapital-$debtBalance-$bookEquity
        if ([math]::Abs([decimal]$balanceError) -gt [decimal]0.0000001) { throw "Unbalanced $Case/$p" }
        $df*=1+$Rate
        $pvCash+=$ownerFlow/$df
        [pscustomobject]@{
            Case=$Case; P=$p; Sales=$sales; Compute=$dc*(1-$fabricPortion); Network=$dc*$fabricPortion; OtherCompute=$edge; Graphics=$gfx
            COGS=$cogs; RD=$researchSpending; SGA=$adminSpending; EBIT=$opProfit; Margin=$opProfit/$sales
            Interest=$interest; Tax=$tax; NetIncome=$afterTax; Capex=$purchaseFixed; DA=$amortization; WCUse=$wcUse
            OtherInvestment=$otherInvestment; Acquisition=$acquisition; NetInvestment=$net; Borrow=$changeDebt; Owner=$ownerFlow
            PV=$ownerFlow/$df; EndCapital=$operatingCapital; Debt=$debtBalance; Equity=$bookEquity
            Growth=$sales/$prevSales-1; BalanceError=$balanceError
        }
        $reserve=$reserveEnd
        $nwc=$closingNWC
        $prevSales=$sales
    }
    $last=$years[-1]
    $matureR=[decimal]$driver.R
    if($matureR -eq 0) { $matureR=$Rate }
    $terminalEBIT=$last.EBIT*(1+$terminalGrowth)
    $terminalNOPAT=$terminalEBIT*[decimal]0.8
    $terminalNet=$terminalGrowth/$matureR*$terminalNOPAT
    if($RefinanceAtMaturity) { $terminalInterest=Coupon-AtOpen ($asof.Year+10) $debtBalance ([decimal]$driver.DebtRate) }
    else { $terminalInterest=$debtBalance*[decimal]$driver.DebtRate }
    $terminalEarnings=($terminalEBIT-$terminalInterest)*[decimal]0.8
    $terminalOwner=$terminalEarnings-(1-$borrowingPiece)*$terminalNet
    $tv=$terminalOwner/($Rate-$terminalGrowth)
    $value=($pvCash+$tv/$df+$portfolio)/$fixedShares
    [pscustomobject]@{
        ID=$Case; P=[decimal]$driver.P; Rows=$years; NOPAT=$terminalNOPAT; R=$matureR; TerminalNI=$terminalEarnings
        TerminalNet=$terminalNet; TerminalInterest=$terminalInterest; TerminalOwner=$terminalOwner; TerminalValue=$tv
        PVExplicit=$pvCash; PVTerminal=$tv/$df; Excess=$portfolio; Raw=$value; Value=[math]::Max([decimal]0,$value)
    }
}

function Cent {
    param([decimal]$Amount)
    return [math]::Round($Amount,2,[MidpointRounding]::AwayFromZero)
}
function Money {
    param([decimal]$Amount,[int]$Decimals=2)
    return $Amount.ToString("F$Decimals",[cultureinfo]::InvariantCulture)
}

"Opening date $($asof.ToString('yyyy-MM-dd')); Q4 $wideQ4 days, $pastDays elapsed, $forwardDays forward, FY28 in P1 $fy28Days days. Capital=$openingCapital; coupon=$cashCoupon; L=$shareDebt."
"Stub normalized NI $(Money $stubIncome 3); owner cash $(Money $stubOCF 3); net addition $(Money $stubNet 3)."
$names=@{ A='Platform Standard'; B='Substitutable Compute'; C='Funding Retrenchment'; D='Export Fragmentation'; E='Foundry Interruption'; F='Creditor Restructuring' }
$baseWeight=[decimal]0; $fixedWeight=[decimal]0; $tableBefore=[decimal]0; $tableDebt=[decimal]0; $tableDividend=[decimal]0; $tableGuidance=[decimal]0; $tableAfter=[decimal]0; $sumP=[decimal]0
$revisedRows=@(); $out=@()
foreach($case in $paths.Keys) {
    $prior=Audit-Path $case $hurdle
    if((Cent $prior.Value) -ne $published[$case]) { throw "Baseline mismatch for $case." }
    $debtFix=Audit-Path $case $hurdle -RefinanceAtMaturity
    $divFix=Audit-Path $case $hurdle -RefinanceAtMaturity -ExDividend
    $guideFix=Audit-Path $case $hurdle -RefinanceAtMaturity -ExDividend -FY28Guide
    $fix=Audit-Path $case $hurdle -RefinanceAtMaturity -ExDividend -FY28Guide -IncludeAcquisition
    $low=Audit-Path $case ($hurdle-[decimal]0.01) -RefinanceAtMaturity -ExDividend -FY28Guide -IncludeAcquisition
    $high=Audit-Path $case ($hurdle+[decimal]0.01) -RefinanceAtMaturity -ExDividend -FY28Guide -IncludeAcquisition
    $flat=Audit-Path $case $hurdle -RefinanceAtMaturity -ExDividend -FY28Guide -IncludeAcquisition -FixAtFive
    $noDebt=Audit-Path $case $hurdle -RefinanceAtMaturity -ExDividend -FY28Guide -IncludeAcquisition -ZeroNewDebt
    $oldFlat=Audit-Path $case $hurdle -FixAtFive
    $revisedRows+=@($fix.Rows)
    $sumP+=$fix.P
    $baseWeight+=$prior.Value*$prior.P; $fixedWeight+=$fix.Value*$fix.P
    $tableBefore+=(Cent $prior.Value)*$prior.P; $tableDebt+=(Cent $debtFix.Value)*$debtFix.P
    $tableDividend+=(Cent $divFix.Value)*$divFix.P; $tableGuidance+=(Cent $guideFix.Value)*$guideFix.P; $tableAfter+=(Cent $fix.Value)*$fix.P
    $out += [pscustomobject][ordered]@{name=$names[$case]; probability=$fix.P; fair_value=(Cent $fix.Value)}
    if ($fix.Rows.Count -ne 10 -or [math]::Abs($fix.Rows[-1].Growth-$terminalGrowth) -gt [decimal]0.02) { throw "Forecast horizon for $case." }
    if ([math]::Abs($fix.TerminalNet-$terminalGrowth/$fix.R*$fix.NOPAT) -gt [decimal]0.0000001) { throw "Terminal investment for $case." }
    for($j=0; $j -lt 2; $j++){
        if ([math]::Abs($fix.Rows[4+5*$j].Sales/[decimal]$researchedSize[$case][$j]-1) -gt [decimal]0.25) { throw "Research size mismatch for $case." }
    }
    "$case | $(Money $prior.Value) -> $(Money $debtFix.Value) -> $(Money $divFix.Value) -> $(Money $guideFix.Value) -> $(Money $fix.Value) | effects $(Money ($fix.Value-$prior.Value) 4) | sensitivities $(Money $low.Value) / $(Money $high.Value) / $(Money $noDebt.Value) / $(Money $flat.Value) | base pre-fade $(Money $oldFlat.Value)"
    "P1/2 Sales $(Money $fix.Rows[0].Sales)/$(Money $fix.Rows[1].Sales) and NI $(Money $fix.Rows[0].NetIncome)/$(Money $fix.Rows[1].NetIncome); P5/10 Sales $(Money $fix.Rows[4].Sales)/$(Money $fix.Rows[-1].Sales)."
    "Terminal $case | interest $(Money $prior.TerminalInterest) -> $(Money $fix.TerminalInterest) | NOPAT $(Money $fix.NOPAT) | net $(Money $fix.TerminalNet) | NI $(Money $fix.TerminalNI) | OCF $(Money $fix.TerminalOwner) | TV $(Money $fix.TerminalValue) | PV explicit $(Money $fix.PVExplicit) | PV terminal $(Money $fix.PVTerminal) | Excess $(Money $fix.Excess 3)"
    foreach($period in $fix.Rows) {
        $recheckRevenue=$period.Compute+$period.Network+$period.OtherCompute+$period.Graphics
        $recheckOwner=$period.NetIncome-$period.NetInvestment+$period.Borrow
        if ([math]::Abs($recheckRevenue-$period.Sales) -gt [decimal]0.0000001 -or [math]::Abs($recheckOwner-$period.Owner) -gt [decimal]0.0000001) { throw "Schedule totals for $case/$($period.P)." }
        "$case | $($period.P) | $(Money $period.Interest) | $(Money $period.Tax) | $(Money $period.NetIncome) | $(Money $period.Owner) | $(Money $period.PV) | $(Money $period.Equity)"
    }
}
$recoveryFactor=[decimal]1
foreach ($recoveryYear in 1..4) { $recoveryFactor *= 1+$hurdle }
$oldRawF=([decimal]265-[decimal]285.5)/$recoveryFactor/$fixedShares
# SB Energy S-1/A lists full completion of buildings 1-9 in 2031 and a one-year election period.
# Keep the conditional residual amount, and receive it after that process in period six.
foreach ($additionalYear in 5..6) { $recoveryFactor *= 1+$hurdle }
$rawF=([decimal]265-[decimal]285.5)/$recoveryFactor/$fixedShares
$sumP+=[decimal]0.01
$out += [pscustomobject][ordered]@{name=$names.F; probability=[decimal]0.01; fair_value=[decimal]0}
if ([math]::Abs([decimal]($sumP-1)) -gt [decimal]0.000000001) { throw 'Probabilities fail.' }
foreach ($entry in $out) {
    $step=[decimal]0.05
    if ($entry.probability -lt [decimal]0.10) { $step=[decimal]0.01 }
    if ($entry.probability % $step -ne 0) { throw "Probability step for $($entry.name)." }
}
"F: raw $(Money $oldRawF) -> $(Money $rawF); floored 0."
"Unrounded weighted $(Money $baseWeight 6) -> $(Money $fixedWeight 6); printed row sum $(Money $tableBefore 6) -> $(Money $tableDebt 6) -> $(Money $tableDividend 6) -> $(Money $tableGuidance 6) -> $(Money $tableAfter 6)."
"Weighted fair value from final printed rows: $(Money (Cent $tableAfter)); probabilities $sumP."
if($WriteArtifacts) {
    $revisedRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.csv') -NoTypeInformation
    $lines=@('[')
    for($row=0; $row -lt $out.Count; $row++){
        $entry=$out[$row]
        $line='  {"name": "'+$entry.name+'", "probability": '+(Money $entry.probability)+', "fair_value": '+(Money $entry.fair_value)+'}'
        if($row -lt $out.Count-1) { $line+=',' }
        $lines+=$line
    }
    $lines+=']'
    $jsonText=$lines -join [environment]::NewLine
    Add-Type -AssemblyName System.Web.Extensions
    $parser=New-Object System.Web.Script.Serialization.JavaScriptSerializer
    $parsedRows=$parser.DeserializeObject($jsonText)
    if($parsedRows.Length -ne $out.Count) { throw "JSON row count $($parsedRows.Length) vs $($out.Count)." }
    [decimal]$checkWeighted=0; [decimal]$checkP=0
    for($row=0; $row -lt $out.Count; $row++){
        $v=$parsedRows[$row]
        if($v.Count -ne 3 -or -not ($v.ContainsKey('name') -and $v.ContainsKey('probability') -and $v.ContainsKey('fair_value'))) { throw 'JSON keys.' }
        if($v['name'] -ne $out[$row].name -or [decimal]$v['probability'] -ne $out[$row].probability -or [decimal]$v['fair_value'] -ne $out[$row].fair_value) { throw 'JSON mismatch.' }
        $checkP+=[decimal]$v['probability']; $checkWeighted+=[decimal]$v['probability']*[decimal]$v['fair_value']
    }
    if ([math]::Abs([decimal]($checkP-1)) -gt [decimal]0.000000001 -or (Cent $checkWeighted) -ne (Cent $tableAfter)) { throw 'JSON weighted check.' }
    $lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes-verified.json') -Encoding Ascii
}
