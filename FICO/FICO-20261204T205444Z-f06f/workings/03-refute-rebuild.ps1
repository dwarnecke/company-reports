param([switch]$Export)

$ErrorActionPreference = 'Stop'
# Read the original assumptions only. No prior valuation engine or annual output is used here.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$D = [decimal]1
$discount = [decimal]0.0508 + [decimal]0.0462
$diluted = [decimal]21.380929 + [decimal]0.113
$minimumCash = [decimal]100
$taxRate = [decimal]0.26
$termGrowth = [decimal]0.0325
$installedSoftwareWeight = [decimal]0.20
$normalizedSoftwarePeerReturn = [decimal]0.2295
$rivalStandardReturn = $discount + $installedSoftwareWeight*($normalizedSoftwarePeerReturn-$discount)
$openNotes = [decimal]3400
$termLoan = [decimal]1185
$revolver = [decimal]700
$leaseFace = [decimal]2.977
$fundedDebt = $openNotes + $termLoan + $revolver + $leaseFace
$bookDebt = [decimal]5259.104 + $leaseFace
$receivables = [decimal]602.946 + [decimal]26.112
$prepaids = [decimal]91.126 - [decimal]47.927
$tradeLiabilities = [decimal]34.672 + [decimal]122.267 + [decimal]223.689
$ordinaryAccrued = [decimal]203.181 - ([decimal]52.269 + 65 + [decimal]22.794 + [decimal]28.162 + [decimal]2.485 + [decimal]9.107)
$openWc = $minimumCash + $receivables + $prepaids - $tradeLiabilities - $ordinaryAccrued
$openLease = [decimal]26.418 - [decimal]18.816 - [decimal]9.107
$unmodeledOperatingAssets = [decimal]791.867 + ([decimal]100.547 - [decimal]26.112 - [decimal]64.4) + ([decimal]95.663 - [decimal]15.6 - [decimal]6.658)
$unmodeledOperatingLiabilities = [decimal]88.119 - ([decimal]51.714 + [decimal]0.492 + [decimal]1.615 + [decimal]21.133)
$fixedOperating = $unmodeledOperatingAssets - $unmodeledOperatingLiabilities
$capital0 = $openWc + [decimal]97.142 + [decimal]64.4 + $openLease + $fixedOperating
$bookLeverage = $bookDebt / $capital0
$cashClaims = [decimal]65 - [decimal]15.6 + [decimal]22.794 * (1 - $taxRate) + [decimal]28.162 + [decimal]52.269 + [decimal]21.133
$excessAssets = [decimal]217.599 + [decimal]80 + [decimal]47.927 - $minimumCash - $cashClaims
$fixed = @(
    @{ Principal=[decimal]900; Coupon=[decimal]0.04; End=[datetime]'2028-06-15'; Period=2 }
    @{ Principal=[decimal]1500; Coupon=[decimal]0.06; End=[datetime]'2033-05-15'; Period=7 }
    @{ Principal=[decimal]1000; Coupon=[decimal]0.0625; End=[datetime]'2034-09-15'; Period=8 }
)

if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3 -or [decimal]::Round(([decimal]100 / ([decimal]1.10 * [decimal]1.10)),6) -ne [decimal]82.644628) { throw 'Decimal test failed' }

function Build-Case($Id, [decimal]$Rate, [string]$RiskMode, [string]$Calculation) {
    $c = $Cases[$Id]
    if ($Id -eq 'E') {
        $pvFactor = 1 / (1 + $Rate)
        $franchise = [decimal]300 / ($Rate - [decimal]0.01)
        $residual = ($franchise + 125 + $excessAssets - 225 - $fundedDebt) * $pvFactor * $pvFactor / $diluted
        return [pscustomobject]@{ Id=$Id; Value=[math]::Max([decimal]0,$residual); Unfloored=$residual; Rows=@() }
    }

    $schedule = [System.Collections.Generic.List[object]]::new()
    $commissionCash = [System.Collections.Generic.List[decimal]]::new()
    $legacyCommission = [decimal]64.4
    $debtNow = $fundedDebt
    $financingLease = $leaseFace
    $reportedEquity = $capital0 - $fundedDebt
    $wcLast = $openWc
    $ppeLast = [decimal]97.142
    $leaseLast = $openLease
    $commissionLast = [decimal]64.4
    $subscription = [decimal]452.6
    $licensed = [decimal]398.3
    $origination = [decimal]330
    $monitoring = [decimal]142.193
    $personal = [decimal]230.029
    $originIndex = [decimal]1
    $monitorIndex = [decimal]1
    $priceIndex = [decimal]1
    $annuity = 1 / (1 + $Rate)
    $discountFactor = [decimal]1
    $pvCashFlow = [decimal]0
    $revenueLast = [decimal]2534.873

    for ($t=1; $t -le $c.Years; $t++) {
        $i = $t-1
        $yearOpen = $ValuationDate.AddYears($t-1)
        $yearEnd = $ValuationDate.AddYears($t)
        $contraction = [decimal]1
        if ($t -in 7,8,15,16) { $contraction = [decimal]0.94 }
        $originIndex = $originIndex * $OrigVolume[$i]
        $monitorIndex = $monitorIndex * $AccountVolume[$i]
        $yieldFraction = 1 - [decimal]0.012 * [math]::Max(0,$t-9)
        $origination = $origination * $OrigVolume[$i] * (1 + $c.OrigYield * $yieldFraction - [decimal]0.005)
        $monitoring = $monitoring * $AccountVolume[$i] * (1 + $c.AcctYield * $yieldFraction - [decimal]0.005)
        $personal = $personal * (1 + $c.ConsumerGrowth - [decimal]0.0011 * [math]::Max(0,$t-8))
        $scoreUnits = $Market[$i] * $c.MortgageShare[$i]
        $mortgageRevenue = $scoreUnits * $c.Price[$i]
        $originationRevenue = $origination * $contraction
        $monitoringRevenue = $monitoring * $contraction
        $consumerRevenue = $personal

        $wins = $BaseNewArr[$i]
        $expansionRate = $BaseExpansion[$i]
        if ($c.SwBreakout) { $wins=$BreakoutNewArr[$i]; $expansionRate=$BreakoutExpansion[$i] }
        $wins *= $c.SoftwareScale
        $convert = $licensed * $LegacyMigration[$i]
        $subscriptionEnd = $subscription * (1 - $PlatformChurn + $expansionRate * $c.SoftwareScale * $contraction) + $convert + $wins
        $licensedEnd = $licensed * (1 + [decimal]0.027 - $LegacyChurn[$i]) - $convert
        $subscriptionAvg = ($subscription + $subscriptionEnd)/2
        $licensedAvg = ($licensed + $licensedEnd)/2
        $cloudRevenue = [decimal]0.933 * ([decimal]0.89*$subscriptionAvg + [decimal]0.24*$licensedAvg)
        $maintenanceRevenue = [decimal]0.933 * ([decimal]0.11*$subscriptionAvg + [decimal]0.76*$licensedAvg)
        $licenseRevenue = [decimal]0.16*$licensed + [decimal]0.08*$wins
        $advisoryRevenue = 55 - [decimal]2.2*[math]::Min(9,$i) + [decimal]0.14*$wins
        $fy27Sales = $mortgageRevenue + $originationRevenue + $monitoringRevenue + $consumerRevenue + $cloudRevenue + $maintenanceRevenue + $licenseRevenue + $advisoryRevenue
        if ($t -eq 1) {
            $elapsedQuarter = [decimal]65/[decimal]92
            $mortgageRevenue += $elapsedQuarter * ($c.Fy28Q1[0]-222)
            $extraCredit = $elapsedQuarter * ($c.Fy28Q1[1]-120)
            $originationRevenue += $extraCredit * [decimal]0.7
            $monitoringRevenue += $extraCredit * [decimal]0.3
            $consumerRevenue += $elapsedQuarter * ($c.Fy28Q1[2]-59)
            $extraSoftware = $elapsedQuarter * ($c.Fy28Q1[3]-225)
            $cloudRevenue += [decimal]0.70*$extraSoftware
            $maintenanceRevenue += [decimal]0.20*$extraSoftware
            $licenseRevenue += [decimal]0.07*$extraSoftware
            $advisoryRevenue += [decimal]0.03*$extraSoftware
        }
        $scoring = $mortgageRevenue + $originationRevenue + $monitoringRevenue + $consumerRevenue
        $software = $cloudRevenue + $maintenanceRevenue + $licenseRevenue + $advisoryRevenue
        $totalSales = $scoring + $software
        $priceIndex *= [decimal]1.025

        $scoringCost = $priceIndex * (24*$scoreUnits/111 + 34*([decimal]0.65*$originIndex + [decimal]0.35*$monitorIndex) + 94)
        $scoringCost += [decimal]0.013*$mortgageRevenue + [decimal]0.014*($scoring-[decimal]1652.222)
        if ($Id -eq 'C') { $scoringCost -= [math]::Min([decimal]19,[decimal]3.2*$i) }

        $newCapex = 3*$priceIndex + [decimal]0.0385*$software
        if ($c.SwBreakout) { $newCapex += [decimal]0.0060*$software }
        $bookDa = [decimal]0.18*$ppeLast + [decimal]0.12*$newCapex
        $newCommissions = [decimal]0.15*$wins + [decimal]2.5*$priceIndex
        $amort = [math]::Min($legacyCommission,[decimal]10.8)
        $legacyCommission -= $amort
        for($j=[math]::Max(0,$i-10);$j -lt $i;$j++) { $amort += $commissionCash[$j]/10 }
        $commissionCash.Add($newCommissions)
        $commissionEnd = $commissionLast + $newCommissions - $amort
        $leaseEnd = $openLease * $software/[decimal]882.651
        $otherInvestment = ($commissionEnd-$commissionLast) + ($leaseEnd-$leaseLast)

        $cloudCost = $cloudRevenue * [decimal]0.198 * [math]::Max([decimal]0.81, 1-[decimal]0.012*$i)
        $advisoryCost = [decimal]1.073*$advisoryRevenue
        $maintenanceCost = [decimal]68 * ([decimal]0.52*$priceIndex + [decimal]0.48*($maintenanceRevenue+$licenseRevenue)/[decimal]302.429)
        $softwareRatio = $software/[decimal]882.651
        $developerCost = 178 * ([decimal]0.32*$priceIndex + [decimal]0.68*$softwareRatio)
        $distributionCost = [decimal]196.23 * ([decimal]0.21*$priceIndex + [decimal]0.79*$softwareRatio) + $amort
        $softwareCost = $cloudCost + $advisoryCost + $maintenanceCost + $developerCost + $distributionCost
        $centralCost = 181*$priceIndex + [decimal]0.042*($totalSales-[decimal]2534.873)
        $incentiveExpense = [decimal]185.457 * ([decimal]0.28*$priceIndex + [decimal]0.44*$softwareRatio + [decimal]0.28*$scoring/[decimal]1652.222)
        $totalExpense = $scoringCost + $softwareCost + $centralCost + $incentiveExpense
        $operatingIncome = $totalSales - $totalExpense

        $cashOperating = $minimumCash * ($priceIndex+$totalSales/[decimal]2534.873)/2
        $customerAr = [decimal]0.98857 * ([decimal]0.18*$scoring + [decimal]0.182*$software + [decimal]0.45*$licensedEnd)
        $supplierAr = [decimal]0.01705*$totalSales
        $deferred = [decimal]0.24*($cloudRevenue+$maintenanceRevenue) + [decimal]0.03*$scoring
        $nondebtLiabilities = [decimal]0.02290*$totalSales + [decimal]0.104*$totalExpense + $deferred
        $workingEnd = $cashOperating + $customerAr + $supplierAr - $nondebtLiabilities
        if ($RiskMode -eq 'Freeze' -and $t -gt $c.Freeze) {
            $anchor = $schedule[$c.Freeze-1]
            $multiple = $totalSales/$anchor.Revenue
            $operatingIncome = $anchor.EBIT*$multiple
            $newCapex = $anchor.Capex*$multiple
            $bookDa = $anchor.DA*$multiple
            $workingEnd = $anchor.WC*$multiple
        }

        $cashRate = $NormalDebtRate[$i]
        if ($t -gt 1) { $cashRate += $c.RiskSpread }
        if ($Calculation -ne 'Prior' -and $t -eq 1) { $cashRate = ($revolver*[decimal]0.05873+$termLoan*[decimal]0.05761)/($revolver+$termLoan) }
        $interestDue = ($debtNow-$financingLease)*$cashRate + $financingLease*[decimal]0.0525
        foreach ($note in $fixed) {
            if ($t -gt $note.Period) { continue }
            $fixedFraction = [decimal]1
            if ($Calculation -ne 'Prior' -and $t -eq $note.Period) {
                $fixedFraction = [decimal](($note.End-$yearOpen).Days) / [decimal](($yearEnd-$yearOpen).Days)
            }
            $interestDue += $note.Principal*($note.Coupon-$cashRate)*$fixedFraction
        }
        $taxBenefit = [decimal]0
        if ($t -le 4) { $taxBenefit = [decimal]0.5 }
        $taxCash = [math]::Max([decimal]0,($operatingIncome-$interestDue)*$taxRate)-$taxBenefit
        $income = $operatingIncome-$interestDue-$taxCash
        $netReinvestment = $newCapex-$bookDa+$workingEnd-$wcLast+$otherInvestment
        $equityBeforeFinance = $income-$netReinvestment
        $lendEarnings = $operatingIncome+$bookDa+$incentiveExpense

        if ($t -le 2) {
            $newFinance = -$c.PayDown[$i]
        } else {
            $trend = ($lendEarnings+$schedule[$i-1].Ebitda+$schedule[$i-2].Ebitda)/3
            $creditCapacity = $cashOperating+[math]::Min($c.DebtTarget*$trend,[decimal]3.15*$lendEarnings)-$debtNow
            if ($creditCapacity -lt 0) {
                $protectedDebt = [decimal]0
                foreach ($note in $fixed) { if ($t -lt $note.Period) { $protectedDebt += $note.Principal } }
                $newFinance = [math]::Max($protectedDebt-$debtNow,-[math]::Min(-$creditCapacity,[math]::Max([decimal]0,[decimal]0.45*$equityBeforeFinance)))
            } elseif ($RiskMode -eq 'NoBorrow') {
                $newFinance = [decimal]0
            } else {
                $newFinance = [math]::Min($creditCapacity,[math]::Min([decimal]0.07*$debtNow,[math]::Max([decimal]0,$bookLeverage*$netReinvestment)))
            }
        }
        $distributable = $equityBeforeFinance+$newFinance
        $discountFactor *= $annuity
        $pvInYear = $distributable*$discountFactor
        $pvCashFlow += $pvInYear
        $debtEnd = $debtNow+$newFinance
        $ppeEnd = $ppeLast+$newCapex-$bookDa
        $reportedEquity += $income-$distributable
        $icEnd = $workingEnd+$ppeEnd+$commissionEnd+$leaseEnd+$fixedOperating
        $gap = $icEnd-$debtEnd-$reportedEquity
        if ([math]::Abs($gap) -gt [decimal]0.00000001) { throw "Balance difference $Id P$t" }
        $schedule.Add([pscustomobject]@{Id=$Id; P=$t; End=$yearEnd.ToString('yyyy-MM-dd'); Revenue=$totalSales; FY27Revenue=$fy27Sales;
            Growth=$totalSales/$revenueLast-1; Mortgage=$mortgageRevenue; Origination=$originationRevenue; Accounts=$monitoringRevenue; Consumer=$consumerRevenue; Software=$software;
            ScoresCost=$scoringCost; SoftwareCost=$softwareCost; Corporate=$centralCost; SBC=$incentiveExpense;
            PlatformEnd=$subscriptionEnd; LegacyEnd=$licensedEnd; NewArr=$wins; Migration=$convert; RetainedNetPlatform=$subscription*($expansionRate*$c.SoftwareScale*$contraction-$PlatformChurn);
            EBIT=$operatingIncome; Ebitda=$lendEarnings; Interest=$interestDue; Tax=$taxCash; NI=$income; DA=$bookDa; Capex=$newCapex;
            WC=$workingEnd; DeltaWC=$workingEnd-$wcLast; Other=$otherInvestment; NetInvestment=$netReinvestment; NetBorrow=$newFinance; Owner=$distributable; PV=$pvInYear;
            PPE=$ppeEnd; Commissions=$commissionEnd; Lease=$leaseEnd; FixedOther=$fixedOperating; IC=$icEnd; Debt=$debtEnd; Equity=$reportedEquity; Residual=$gap;
            OpenDebt=$debtNow; NetLeverage=($debtEnd-$cashOperating)/$lendEarnings})
        $debtNow=$debtEnd; $wcLast=$workingEnd; $ppeLast=$ppeEnd; $leaseLast=$leaseEnd; $commissionLast=$commissionEnd
        $subscription=$subscriptionEnd; $licensed=$licensedEnd; $revenueLast=$totalSales
        if ($t -eq 1) { $financingLease -= [decimal]2.485 }
        if ($t -eq 2) { $financingLease = [decimal]0 }
    }

    $last = $schedule[$c.Years-1]
    $return = [math]::Max($Rate,$c.Return)
    if ($Calculation -eq 'Final' -and $Id -eq 'C') { $return = $rivalStandardReturn }
    $proceeds = $last.EBIT*(1+$termGrowth)
    $netOperating = $proceeds*(1-$taxRate)
    $termInterest = $last.Debt*($NormalDebtRate[$c.Years-1]+$c.RiskSpread)
    $termNi = ($proceeds-$termInterest)*(1-$taxRate)
    $required = $termGrowth*$netOperating/$return
    $funded = [decimal]0
    if ($RiskMode -ne 'NoBorrow') { $funded = [math]::Min($bookLeverage*$required,$last.Debt*$termGrowth) }
    $annualCash = $termNi-$required+$funded
    $perpPv = $annualCash*$discountFactor/($Rate-$termGrowth)
    $perShare = ($pvCashFlow+$perpPv+$excessAssets)/$diluted
    [pscustomobject]@{Id=$Id; Value=[math]::Max([decimal]0,$perShare); Unfloored=$perShare; Rows=$schedule;
        ExplicitPV=$pvCashFlow; TerminalPV=$perpPv; R=$return; TermSales=$last.Revenue*(1+$termGrowth); TermEbit=$proceeds;
        TermNOPAT=$netOperating; TermInterest=$termInterest; TermNI=$termNi; TermInvestment=$required; TermBorrow=$funded; TermCash=$annualCash}
}

$valueTable = foreach ($id in $Cases.Keys) {
    $prior = Build-Case $id $discount 'Base' 'Prior'
    $interestCase = Build-Case $id $discount 'Base' 'Interest'
    $next = Build-Case $id $discount 'Base' 'Final'
    $down = Build-Case $id ($discount-[decimal]0.01) 'Base' 'Final'
    $up = Build-Case $id ($discount+[decimal]0.01) 'Base' 'Final'
    $zero = Build-Case $id $discount 'NoBorrow' 'Final'
    $flat = Build-Case $id $discount 'Freeze' 'Final'
    if ($Export -and $next.Rows.Count) {
        $prior.Rows | Export-Csv (Join-Path $PSScriptRoot "03-refute-recomputed-$id.csv") -NoTypeInformation
        $next.Rows | Export-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv") -NoTypeInformation
    }
    [pscustomobject]@{ Id=$id; Name=$Cases[$id].Name; Probability=$Cases[$id].P; Recomputed=$prior.Value; InterestOnly=$interestCase.Value; Value=$next.Value; Unfloored=$next.Unfloored;
        Minus100=$down.Value; Plus100=$up.Value; NoBorrow=$zero.Value; Freeze=$flat.Value; ExplicitPV=$next.ExplicitPV; TerminalPV=$next.TerminalPV;
        R=$next.R; TermSales=$next.TermSales; TermEbit=$next.TermEbit; TermNOPAT=$next.TermNOPAT; TermInterest=$next.TermInterest; TermNI=$next.TermNI;
        TermInvestment=$next.TermInvestment; TermBorrow=$next.TermBorrow; TermCash=$next.TermCash }
}
$totalProb = [decimal]0
$priorValue = [decimal]0
$adjustedValue = [decimal]0
foreach ($entry in $valueTable) {
    $totalProb += $entry.Probability
    $priorValue += $entry.Probability*[decimal]::Round($entry.Recomputed,2)
    $adjustedValue += $entry.Probability*[decimal]::Round($entry.Value,2)
}
if ([math]::Abs($totalProb-1) -gt [decimal]0.000000001) { throw 'Invalid probability sum' }
'Rates {0:P4} and {1:P4}; shares {2:N6}; IC {3:N3}; book L {4:P4}; excess {5:N6}' -f $discount,$termGrowth,$diluted,$capital0,$bookLeverage,$excessAssets
$valueTable | Select-Object Id,@{n='Recomputed';e={'{0:N2}' -f $_.Recomputed}},@{n='Final';e={'{0:N2}' -f $_.Value}},@{n='PV Explicit';e={'{0:N2}' -f $_.ExplicitPV}},@{n='PV Terminal';e={'{0:N2}' -f $_.TerminalPV}} | Format-Table -AutoSize
'Weighted from printed values: prior {0:N2}, adjusted {1:N2}; probability sum {2}' -f $priorValue,$adjustedValue,$totalProb
if ($Export) { $valueTable | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation }
