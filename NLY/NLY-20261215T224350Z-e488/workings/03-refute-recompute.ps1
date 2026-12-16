param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'

# Inputs from Treasury on Dec 15, Damodaran on Dec 1 and Annaly Sept Form 10-Q.
$rf = 0.0484d
$erpUS = 0.0462d
$decisionDate = [datetime]'2026-12-15'
$parPreferred = 25d
$prefJOutstanding = 0.011d
$prefFO = 0.0288d
$prefGO = 0.017d
$declaredQ4 = @(0.583074d,0.543578d,0.554688d)
$document = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$tokens = $null
$parseErrors = $null
$syntax = [System.Management.Automation.Language.Parser]::ParseFile($document,[ref]$tokens,[ref]$parseErrors)
if ($parseErrors.Count) { throw 'The input script did not parse' }
# Import the stated scenario inputs only. No functions or schedule output from the original engine.
$readInputs = @('initial','revisions','outcomes','agencyYields','agencyRateOffsets','creditYields','creditTermOffsets','creditLossAdd','termSofr','msrSeasoning','tbaShare','tbaCarry','directServiceBps','processingCost','sbcInGA','baseDep','bufferRate','stressDuty','normalizedCreditCycleLoss','normalizedExitLoss')
foreach ($statement in $syntax.EndBlock.Statements) {
    if ($statement -is [System.Management.Automation.Language.AssignmentStatementAst] -and $statement.Left -is [System.Management.Automation.Language.VariableExpressionAst] -and $statement.Left.VariablePath.UserPath -in $readInputs) {
        . ([scriptblock]::Create($statement.Extent.Text))
    }
}
$settings = @{}
foreach ($k in $initial.Keys) { $settings[$k]=$initial[$k] }
foreach ($k in $revisions.Keys) { $settings[$k]=$revisions[$k] }

# Independent reconstruction, USD billions. Working-capital model inputs not GAAP line names.
$filedAssets = 146.147474d
$filedLiabilities = 130.253088d
$a0 = 85.294151d; $c0 = 50.932981d; $m0 = 4.310173d; $u0 = 267d
$cashNci = 0.074463d
$preferredAtQ3 = 1.8625d
$retiredI = 0.4425d
$preferredRemain = ($prefFO+$prefGO+$prefJOutstanding)*$parPreferred
$repoStart = @(78.524363d,7.000702d,38.380269d,2.200562d,1.125d)
$commonCount = 0.787862972d + 0.0037d
$septemberCommon = 0.784673349d
$netATM = 0.7577d / 0.0341d
$basicBridgeEarnings = 0.470d
$knownGrossWC = 0.705160d+0.882299d-1.108206d-0.319589d
$pp0 = 0.030d
$stubShare = (([datetime]'2027-01-01')-($decisionDate.AddDays(1))).Days / 365d
$sumP = 0d
foreach ($i in $outcomes.Keys) { $sumP += $outcomes[$i].P }
if ($sumP -ne 1d -or $preferredAtQ3-$retiredI -ne $preferredRemain) { throw 'Source reconciliation failed' }
if (121d/((1d+0.10d)*(1d+0.10d)) -ne 100d -or $stubShare -ne 16d/365d) { throw 'Arithmetic check failed' }

function Get-Nonnegative([decimal]$Number) { [math]::Max(0d,$Number) }
function Get-Discount([decimal]$Rate,[int]$Year) {
    $discountFactor = 1d
    for ($i=0; $i -lt $Year; $i++) { $discountFactor *= 1d+$Rate }
    1d/$discountFactor
}
function Get-Reconstructed($Id,[decimal]$Rate,[int]$Stage,[string]$Scenario='Base') {
    $p = $outcomes[$Id]
    $q = $settings
    $a=$a0; $c=$c0; $m=$m0; $u=$u0
    $repo,$warehouse,$bonds,$parts,$line=$repoStart
    $initialOperatingCapital = $a+$c+$m-$repo-$warehouse-$bonds-$parts-$line
    $equityQ3 = $filedAssets-$filedLiabilities
    $extraAccrual = if ($Stage -ge 2) { 0d } else { 0.001d }
    $opOther = $equityQ3-$initialOperatingCapital-$retiredI-$extraAccrual+$basicBridgeEarnings+($commonCount-0.0037d-$septemberCommon)*$netATM
    $commonEquity = $initialOperatingCapital+$opOther-$preferredRemain-$cashNci
    if ($Id -eq 'D') {
        $agencyResidual=$a*(1d-$q.DefaultAgencyDiscount)-$repo
        $vieResidual=Get-Nonnegative (42.459566d*(1d-$q.DefaultVIEDiscount)-$bonds)
        $directResidual=($c-42.459566d-$parts)*(1d-$q.DefaultOtherCreditDiscount)-$warehouse
        $msrResidual=$m*(1d-$q.DefaultMSRDiscount)-$line
        $liquidResidual=$opOther-0.004708d-$q.DefaultOtherHaircut
        $netRecovery=$agencyResidual+$vieResidual+$directResidual+$msrResidual+$liquidResidual-$q.DefaultExitCost-$preferredRemain-$cashNci
        $workoutPV=$netRecovery*(Get-Discount $Rate $q.DefaultYear)
        return @{ ID=$Id; Recovery=$netRecovery; Explicit=$workoutPV; Tail=0d; Raw=$workoutPV/$commonCount; Value=(Get-Nonnegative ($workoutPV/$commonCount)); Rows=@() }
    }

    $working=$knownGrossWC; $plant=$pp0; $reserve=$opOther-$working-$plant
    $nolBalance=0.0122d
    $explicit=0d
    $rows=@()
    foreach ($yr in 1..10) {
        $idx=$yr-1
        $event=$(if ($yr -eq 1 -or ($Id -eq 'E' -and $yr -eq 2)) { 0d } else { 1d })
        $stress=$yr -in 3,4
        $endA=$p.Agency[$idx]; $endC=$p.Credit[$idx]; $endU=$p.UPB[$idx]; $endM=$endU*$q.MSRPrice
        $avgA=($a+$endA)/2d; $avgC=($c+$endC)/2d; $avgU=($u+$endU)/2d
        $fa=$q.AgencyAdvance+$event*$p.AdvanceA; $fc=$q.CreditAdvance+$event*$p.AdvanceC
        if ($stress) { $fa-=0.004d; $fc-=0.009d }
        $targetRepo=$fa*$endA
        $targetCreditDebt=$fc*$endC
        $targetBonds=0.807d*$targetCreditDebt
        $targetParts=0.046d*$targetCreditDebt
        $targetWarehouse=$targetCreditDebt-$targetBonds-$targetParts
        $targetLine=$endM*$(if ($yr -eq 1) { $outcomes.A.MSRAdvance } else { $p.MSRAdvance })
        if ($Scenario -eq 'CollateralFreeze') {
            $targetRepo=[math]::Min($repo,$targetRepo)
            $targetBonds=[math]::Min($bonds,$targetBonds)
            $targetParts=[math]::Min($parts,$targetParts)
            $targetWarehouse=[math]::Min($warehouse,$targetWarehouse)
            $targetLine=[math]::Min($line,$targetLine)
        }
        $closeFunding=$targetRepo+$targetWarehouse+$targetBonds+$targetParts+$targetLine
        $openFunding=$repo+$warehouse+$bonds+$parts+$line
        $intA=$avgA*($agencyYields[$idx]+$event*$p.AgencyMix)
        $intC=$avgC*($creditYields[$idx]+$event*$p.CreditMix)
        $svc=$avgU*$q.ServicingFee
        $rateA=$q.AgencyFunding+$agencyRateOffsets[$idx]
        $rateC=$q.CreditTermFunding+$creditTermOffsets[$idx]
        $rateWH=$termSofr[$idx]+0.0125d
        if ($stress) { $rateA += $q.FundingStress }
        if ($Id -eq 'C') { $rateA += $event*0.002d; $rateWH += $event*0.0035d }
        if ($Id -eq 'E') { $rateA += $event*0.0017d; $rateC += $event*0.0014d }
        $expenseA=$repo*$rateA
        $expenseC=$warehouse*$rateWH+$bonds*$rateC+$parts*($rateC+0.009d)
        $expenseM=$line*($termSofr[$idx]+0.023d)
        $roll=$tbaShare*$tbaCarry*$avgA
        $feeRate=$p.FeeMix
        if ($yr -eq 1) { $feeRate=$outcomes.A.FeeMix }
        $fee=$p.Fundings[$idx]*($feeRate-$processingCost)
        if ($Id -eq 'B') { $fee += $p.Fundings[$idx]*$q.PartnerFee*$idx/9d }
        $loss=$avgC*($q.CreditLoss+$creditLossAdd[$idx]+$p.LossMix*$event)
        $servCost=$directServiceBps*$avgU
        if ($stress) { $servCost += 0.000035d*$avgU }
        $runoff=($m+$endM)/2d*($q.MSRRunoff+$msrSeasoning[$idx])
        $exit=$p.Exit[$idx]
        if ($yr -eq 10) {
            $expenseA += $repo*$q.FundingStress*$stressDuty
            $loss += $avgC*$normalizedCreditCycleLoss
            $servCost += 0.000035d*$avgU*$stressDuty
            $exit += $normalizedExitLoss*($avgA+$avgC)/($a0+$c0)
        }
        if ($yr -eq 1) {
            $intA += $stubShare*(4.62d-$intA)
            $intC += $stubShare*(3.20d-$intC)
            $svc += $stubShare*(0.70d-$svc)
            $expenseA += $stubShare*(2.92d-$expenseA)
            $expenseC += $stubShare*(2.54d-$expenseC)
            $expenseM += $stubShare*(0.072d-$expenseM)
            $roll += $stubShare*(0.070d-$roll)
            $servCost += $stubShare*(0.069d-$servCost)
            $runoff += $stubShare*(0.36d-$runoff)
        }
        $top=$intA+$intC+$svc
        $scale=$top/8.52d
        $overhead=$q.GA*(0.60d+0.40d*$scale)
        if ($yr -gt 1) { $overhead *= $p.Overhead }
        $dep=$baseDep*$scale
        $capex=$q.ConventionalCapex*$scale
        $endWorking=($endA+$endC)*$q.WCIntensity
        $endReserve=($endA+$endC)*($bufferRate+0.0007d)
        if ($Id -eq 'C') { $endReserve += $event*0.003d*($endA+$endC) }
        if ($Id -eq 'E') { $endReserve += $event*0.001d*($endA+$endC) }
        if ($stress) { $endReserve+=0.15d }
        $creditEBIT=$intC-$expenseC+$fee-$loss-0.33d*$overhead
        $msrEBIT=$svc-$expenseM-$servCost-$runoff-0.19d*$overhead
        $pretax=$top+$roll+$fee-$expenseA-$expenseC-$expenseM-$loss-$servCost-$runoff-$overhead-$dep-$exit
        $endBeforeFade=7
        if ($Stage -ge 4) { $endBeforeFade=if ($Id -in 'A','C') { 5 } else { 6 } }
        if ($Scenario -eq 'Hold' -and $yr -gt $endBeforeFade) {
            $atPeak=$rows[$endBeforeFade-1]
            $rescale=$top/$atPeak.Revenue
            $pretax=$atPeak.Pretax*$rescale
            $dep=$atPeak.Dep*$rescale
            $capex=$atPeak.Capex*$rescale
            $endWorking=$atPeak.WC*$rescale
            if ($Stage -ge 4) {
                $endReserve=$atPeak.Reserve*$rescale
                $msrEBIT += $runoff-$atPeak.Runoff*$rescale
            }
            $runoff=$atPeak.Runoff*$rescale
        }
        $rateTaxBase=0.24d*(Get-Nonnegative $creditEBIT)+0.36d*(Get-Nonnegative $msrEBIT)
        $offset=[math]::Min($nolBalance,0.80d*$rateTaxBase)
        $nolBalance-=$offset
        $cashTax=($rateTaxBase-$offset)*$q.TRSRate+0.002d*$scale
        $nopat=$pretax-$cashTax
        $fixedPCount=if ($Stage -ge 1) { $prefJOutstanding } else { 0.0115d }
        $prefDividend=$parPreferred*($prefFO*($termSofr[$idx]+0.04993d+0.0026161d)+$prefGO*($termSofr[$idx]+0.04172d+0.0026161d)+$fixedPCount*0.08875d)
        if ($Stage -ge 3 -and $yr -eq 1) {
            $reportedAnnual=4d*($prefFO*$declaredQ4[0]+$prefGO*$declaredQ4[1]+$prefJOutstanding*$declaredQ4[2])
            $prefDividend += $stubShare*($reportedAnnual-$prefDividend)
        }
        $minority=0.020d*$avgC/$c0
        $netCommon=$nopat-$prefDividend-$minority
        $changeWC=$endWorking+$endReserve-$working-$reserve
        $endPlant=$plant+$capex-$dep
        $assetIncrease=$endA+$endC+$endM-$a-$c-$m
        $otherSpend=$assetIncrease-($closeFunding-$openFunding)+$runoff
        $netSpend=$capex-$dep-$runoff+$changeWC+$otherSpend
        # Independently derive owner's cash via change in common operating equity.
        $closeCommon=$endA+$endC+$endM+$endWorking+$endReserve+$endPlant-$closeFunding-$preferredRemain-$cashNci
        $ownerCash=$netCommon-($closeCommon-$commonEquity)
        if ([math]::Abs($ownerCash-($netCommon-$netSpend)) -gt 0.000000001d) { throw "$Id $yr cash and balance-sheet derivations differ" }
        $valueThisYear=$ownerCash*(Get-Discount $Rate $yr)
        $explicit+=$valueThisYear
        $rows += [pscustomobject]@{
            ID=$Id; Period=$yr; Revenue=$top; AgencyRevenue=$intA; CreditRevenue=$intC; MSRRevenue=$svc; Pretax=$pretax; Margin=$pretax/$top; Tax=$cashTax; NOPAT=$nopat
            Preferred=$prefDividend; Minority=$minority; CommonIncome=$netCommon; DA=$dep+$runoff; Dep=$dep; Runoff=$runoff; Capex=$capex
            WC=$endWorking; Reserve=$endReserve; ChangeWC=$changeWC; OtherSpend=$otherSpend; NetSpend=$netSpend; OwnerCash=$ownerCash; PV=$valueThisYear
            Agency=$endA; Credit=$endC; MSR=$endM; GrossAssets=$endA+$endC+$endM; AttachedDebt=$closeFunding; Plant=$endPlant; CommonEquity=$closeCommon
        }
        $a=$endA; $c=$endC; $m=$endM; $u=$endU; $commonEquity=$closeCommon
        $repo=$targetRepo; $warehouse=$targetWarehouse; $bonds=$targetBonds; $parts=$targetParts; $line=$targetLine
        $working=$endWorking; $reserve=$endReserve; $plant=$endPlant
    }
    $period10=$rows[-1]
    $g=$q.Growth
    $p11nopat=$period10.NOPAT*(1d+$g)
    $p11common=($period10.NOPAT-$period10.Minority)*(1d+$g)-$period10.Preferred
    $p11invest=$g*$p11nopat/$Rate
    $p11cash=$p11common-$p11invest
    $terminal=$p11cash/($Rate-$g)*(Get-Discount $Rate 10)
    $raw=($explicit+$terminal)/$commonCount
    @{ ID=$Id; Explicit=$explicit; Tail=$terminal; Raw=$raw; Value=(Get-Nonnegative $raw); TerminalNOPAT=$p11nopat; TerminalIncome=$p11common; TerminalInvestment=$p11invest; TerminalCash=$p11cash; Rows=$rows }
}
function Get-ReconstructedPortfolio([int]$Stage,[decimal]$Rate,[string]$Case='Base') {
    $variants=[ordered]@{}
    $weighted=0d
    foreach ($id in $outcomes.Keys) {
        $variants[$id]=Get-Reconstructed $id $Rate $Stage $Case
        $weighted+=$variants[$id].Value*$outcomes[$id].P
    }
    @{ Cases=$variants; Weighted=$weighted }
}

$rate=$rf+$erpUS
$previous=Get-ReconstructedPortfolio 0 $rate
$originalPublished=@{A=18.252883717941066516905525241d;B=20.989750334771984691184554322d;C=9.637211418309431339777716068d;D=1.0933120816420357302587084206d;E=13.932060404483805975339143863d}
foreach ($id in $outcomes.Keys) {
    if ([math]::Abs($previous.Cases[$id].Value-$originalPublished[$id]) -gt 0.0000000001d) { throw "$id independent and published original fail to reconcile" }
    'Original {0} {1:F12}' -f $id,$previous.Cases[$id].Value
}
'Original weighted {0:F12}' -f $previous.Weighted
foreach ($stage in 1..3) {
    $after=Get-ReconstructedPortfolio $stage $rate
    'F{0} delta {1:F10}; weighted {2:F12}' -f $stage,($after.Weighted-$previous.Weighted),$after.Weighted
    foreach ($id in $outcomes.Keys) {
        '{0} {1:F10} -> {2:F10}' -f $id,$previous.Cases[$id].Value,$after.Cases[$id].Value
    }
    $previous=$after
}
$final=Get-ReconstructedPortfolio 4 $rate
$minus=Get-ReconstructedPortfolio 4 ($rate-0.01d)
$plus=Get-ReconstructedPortfolio 4 ($rate+0.01d)
$none=Get-ReconstructedPortfolio 4 $rate 'ZeroStandaloneDebt'
$oldHold=Get-ReconstructedPortfolio 3 $rate 'Hold'
$held=Get-ReconstructedPortfolio 4 $rate 'Hold'
$printedSum=0d
foreach ($id in $outcomes.Keys) {
    'Final {0}: {1:F10}; r low {2:F5}; r high {3:F5}; no new debt {4:F5}; pre-fade holds {5:F5} -> {6:F5}; explicit {7:F6}; terminal {8:F6}; terminal investment {9:F6}' -f $id,$final.Cases[$id].Value,$minus.Cases[$id].Value,$plus.Cases[$id].Value,$none.Cases[$id].Value,$oldHold.Cases[$id].Value,$held.Cases[$id].Value,$final.Cases[$id].Explicit,$final.Cases[$id].Tail,$final.Cases[$id].TerminalInvestment
    $printedSum += $outcomes[$id].P*[math]::Round($final.Cases[$id].Value,2)
}
'Fair value raw {0:F12}; from printed {1:F12}' -f $final.Weighted,$printedSum
if ([math]::Round($final.Weighted,2) -ne [math]::Round($printedSum,2)) { throw 'Raw and printed fair value disagree to the cent' }
foreach ($yr in 1..2) {
    $weightedRev=0d; $weightedNI=0d
    foreach ($id in 'A','B','C','E') {
        $weightedRev += $final.Cases[$id].Rows[$yr-1].Revenue*$outcomes[$id].P
        $weightedNI += $final.Cases[$id].Rows[$yr-1].CommonIncome*$outcomes[$id].P
    }
    $main=$final.Cases.A.Rows[$yr-1]
    'P{0} weighted Rev {1:F7} NI {2:F7} EPS {3:F7}; most likely Rev {4:F7} NI {5:F7} EPS {6:F7}' -f $yr,$weightedRev,$weightedNI,($weightedNI/$commonCount),$main.Revenue,$main.CommonIncome,($main.CommonIncome/$commonCount)
}
if ($WriteSchedules) {
    $allRows=foreach ($id in 'A','B','C','E') { $final.Cases[$id].Rows }
    $allRows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.csv')
}
