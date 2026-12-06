# DraftKings refute-stage independent recomputation
# Monetary amounts are USD millions unless stated otherwise.
# The prior model file is used only as the register of stated raw scenario inputs;
# all cash-flow, balance-sheet, terminal, and valuation formulas below are rebuilt.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$priorModelOutput = . "$PSScriptRoot\03-model-dcf.ps1"
$scenarioInputs = $specs

# PowerShell's default `rd` alias points to Remove-Item. Override it in this
# script scope with the decimal parser used by the audit calculations.
function RefDecimal([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
Set-Alias -Name RD -Value RefDecimal -Scope Script -Option AllScope -Force
function RMin([decimal]$a, [decimal]$b) { if ($a -lt $b) { return $a }; return $b }
function RFloor([decimal]$value) { if ($value -lt 0) { return (RD '0') }; return $value }
function RMoney([decimal]$value) { return ('{0:N6}' -f $value) }
function RPercent([decimal]$value) { return ('{0:N4}%' -f ($value * (RD '100'))) }

# Required arithmetic self-test.
if (((RD '12.5') * (RD '0.8')) -ne (RD '10.0')) { throw 'Decimal arithmetic self-test failed.' }

# Re-derived constants, not inherited derived amounts.
$refTreasury = RD '0.0515'
$refErp = RD '0.0441'
$refR = $refTreasury + $refErp
$refShares = RD '545.378090'
$refExcessAssets = RD '350.921'
$refTaxRate = RD '0.27'
$refOpeningNol = RD '4300.000'
$refTotalAssets = RD '4611.396'
$refRestrictedCash = RD '11.402'
$refEquityInvestments = RD '46.572'
$refTotalLiabilities = RD '4431.760'
$refDebt = (RD '942.139') + (RD '1251.341')
$refOperatingAssets = $refTotalAssets - $refExcessAssets - $refRestrictedCash - $refEquityInvestments
$refNonDebtLiabilities = $refTotalLiabilities - $refDebt
$refOpeningIC = $refOperatingAssets - $refNonDebtLiabilities
$refL = $refDebt / $refOpeningIC
$refOperatingCash = RD '750.000'
$refCoreWC = (RD '100.449') + (RD '121.519') - (RD '858.953')
$refCustomerNet = (RD '557.020') - (RD '1029.824')
$refProductive = $refOpeningIC - $refOperatingCash - $refCoreWC - $refCustomerNet
$refCustomerRatio = $refCustomerNet / (RD '6407.567')

# Independent TTM baseline from three reported periods.
$baseFY = [ordered]@{Revenue=RD '6054.525'; NetIncome=RD '3.710'; DA=RD '275.488'; PPE=RD '15.352'; Software=RD '131.154'; Licenses=RD '7.956'; AR=RD '-57.695'; Prepaids=RD '-16.423'; AP=RD '132.182'; DebtProceeds=RD '588.116'; DebtRepayments=RD '4.500'; Acquisition=RD '16.381'}
$baseCY = [ordered]@{Revenue=RD '4418.374'; NetIncome=RD '-515.260'; DA=RD '229.383'; PPE=RD '55.431'; Software=RD '113.460'; Licenses=RD '2.068'; AR=RD '13.797'; Prepaids=RD '-18.092'; AP=RD '127.675'; DebtProceeds=RD '687.819'; DebtRepayments=RD '304.900'; Acquisition=RD '0'}
$basePY = [ordered]@{Revenue=RD '4065.332'; NetIncome=RD '-132.716'; DA=RD '201.486'; PPE=RD '11.396'; Software=RD '93.432'; Licenses=RD '4.343'; AR=RD '-17.673'; Prepaids=RD '-25.097'; AP=RD '54.988'; DebtProceeds=RD '588.116'; DebtRepayments=RD '3.000'; Acquisition=RD '0'}
$refTTM = [ordered]@{}
foreach ($key in $baseFY.Keys) { $refTTM[$key] = $baseFY[$key] + $baseCY[$key] - $basePY[$key] }
$fyWCI = -($baseFY.AR + $baseFY.Prepaids + $baseFY.AP)
$cyWCI = -($baseCY.AR + $baseCY.Prepaids + $baseCY.AP)
$pyWCI = -($basePY.AR + $basePY.Prepaids + $basePY.AP)
$refTTMWCI = $fyWCI + $cyWCI - $pyWCI
$refNetBorrow = ($baseFY.DebtProceeds-$baseFY.DebtRepayments)+($baseCY.DebtProceeds-$baseCY.DebtRepayments)-($basePY.DebtProceeds-$basePY.DebtRepayments)
$refOCFPreBorrow = $refTTM.NetIncome+$refTTM.DA-$refTTM.PPE-$refTTMWCI-$refTTM.Software-$refTTM.Licenses-$refTTM.Acquisition
$refOCFAfterBorrow = $refOCFPreBorrow+$refNetBorrow

# Positive cash-cost categories excluded from adjusted EBITDA: transaction,
# litigation/settlement, and advocacy/legal. These inputs are from the 2023 and
# 2025 Forms 10-K and the Q3 2026 Form 10-Q.
$excludedHistory = @(
    [pscustomobject]@{Period='2021'; Revenue=RD '1296.025'; Cost=RD '76.123'},
    [pscustomobject]@{Period='2022'; Revenue=RD '2240.461'; Cost=RD '40.883'},
    [pscustomobject]@{Period='2023'; Revenue=RD '3665.393'; Cost=RD '37.560'},
    [pscustomobject]@{Period='2024'; Revenue=RD '4767.699'; Cost=RD '123.681'},
    [pscustomobject]@{Period='2025'; Revenue=RD '6054.525'; Cost=RD '15.213'},
    [pscustomobject]@{Period='TTM'; Revenue=RD '6407.567'; Cost=RD '67.416'}
)

# Period-one reference calculations rebuilt from the company guidance and Q3.
$p1GuideLow=(((RD '6350')-(RD '4418.374'))*(RD '0.5'))+((RD '7350')*(RD '319')/(RD '365'))
$p1GuideMid=(((RD '6450')-(RD '4418.374'))*(RD '0.5'))+((RD '7550')*(RD '319')/(RD '365'))
$p1GuideHigh=(((RD '6550')-(RD '4418.374'))*(RD '0.5'))+((RD '7750')*(RD '319')/(RD '365'))
$p1EbitdaLow=(((RD '175')-(RD '-34.449'))*(RD '0.5'))+((RD '800')*(RD '319')/(RD '365'))
$p1EbitdaMid=(((RD '225')-(RD '-34.449'))*(RD '0.5'))+((RD '900')*(RD '319')/(RD '365'))
$p1EbitdaHigh=(((RD '275')-(RD '-34.449'))*(RD '0.5'))+((RD '1000')*(RD '319')/(RD '365'))
$q3AnnualRevenue=(RD '1329.063')*(RD '4'); $q3AnnualEbitda=(RD '-316.899')*(RD '4')
$q3AnnualDA=(RD '77.380')*(RD '4'); $q3NormalizedPPE=(((RD '55.431')-(RD '11.671'))*(RD '4'))-((RD '25.500')*(RD '4'))

function RefDiscount($rows, [decimal]$terminalCash, [decimal]$g) {
    $factor = RD '1'
    $pv = RD '0'
    foreach ($row in $rows) {
        $factor *= ((RD '1') + $refR)
        $pv += $row.OwnerCash / $factor
    }
    $tv = $terminalCash / ($refR - $g)
    return [pscustomobject]@{PVFlows=$pv; TV=$tv; PVTV=$tv/$factor; Equity=$pv+($tv/$factor)+$refExcessAssets}
}

function RefBuild($spec, [decimal[]]$excludedCostRates, [decimal]$periodOneRevenueOverride = -1, [decimal]$financingShare = -999) {
    $fundingShare = if ($financingShare -eq (RD '-999')) { $refL } else { $financingShare }
    $rows = @()
    $debt = $refDebt
    $ic = $refOpeningIC
    $coreWC = $refCoreWC
    $customerNet = $refCustomerNet
    $productive = $refProductive
    $nol = $refOpeningNol
    $iGaming = $spec.IGamingStart
    $otherRevenue = $spec.OtherStart

    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $iGaming *= ((RD '1') + $spec.IGamingGrowth[$i-1])
            $otherRevenue *= ((RD '1') + $spec.OtherGrowth[$i-1])
        }
        $revenue = if (($i -eq 0) -and ($periodOneRevenueOverride -ge 0)) { $periodOneRevenueOverride } else { $spec.Revenue[$i] }
        $sportsbook = $revenue-$spec.Prediction[$i]-$iGaming-$otherRevenue
        $segmentCheck = $sportsbook+$spec.Prediction[$i]+$iGaming+$otherRevenue
        if ([math]::Abs([double]($segmentCheck-$revenue)) -gt 0.000001) { throw "$($spec.ID) segment sum failed" }

        # Excluded costs are expenses excluded from management's adjusted EBITDA.
        # Zero rates exactly reproduce the model; nonzero rates are the refute correction.
        $excludedCost = $revenue * $excludedCostRates[$i]
        $preSbc = $revenue*$spec.PreSbcMargin[$i]-$excludedCost
        $sbc = $revenue*$spec.Sbc[$i]
        $da = $revenue*$spec.DA[$i]
        $ebit = $preSbc-$sbc-$da
        $interest = $debt*$spec.Interest[$i]
        $pbt = $ebit-$interest
        $tax = RD '0'
        if ($pbt -gt 0) {
            $nolUsed = RMin $nol ($pbt*(RD '0.80'))
            $tax = ($pbt-$nolUsed)*$refTaxRate
            $nol -= $nolUsed
        } else { $nol += -$pbt }
        $ni = $pbt-$tax
        $ppe = $revenue*$spec.PPE[$i]
        $wci = $revenue*$spec.WC[$i]
        $software = $revenue*$spec.Software[$i]
        $other = $revenue*$spec.OtherReinv[$i]
        $netInvestment = $ppe-$da+$wci+$software+$other
        $netBorrow = $fundingShare*$netInvestment
        $ownerCash = $ni+$da-$ppe-$wci-$software-$other+$netBorrow

        $newCustomerNet = $revenue*$refCustomerRatio
        $customerChange = $newCustomerNet-$customerNet
        $coreWC += $wci-$customerChange
        $customerNet = $newCustomerNet
        $productive += $ppe-$da+$software+$other
        $endingIC = $refOperatingCash+$coreWC+$customerNet+$productive
        if ([math]::Abs([double]($endingIC-($ic+$netInvestment))) -gt 0.000001) { throw "$($spec.ID) operating balance sheet failed P$($i+1)" }
        $endingDebt = $debt+$netBorrow
        if ([math]::Abs([double](($endingDebt-$debt)-$netBorrow)) -gt 0.000001) { throw "$($spec.ID) debt roll failed P$($i+1)" }
        $rows += [pscustomobject]@{Period=$i+1; Revenue=$revenue; ExcludedCost=$excludedCost; PreSbc=$preSbc; SBC=$sbc; DA=$da; EBIT=$ebit; Interest=$interest; Tax=$tax; NI=$ni; PPE=$ppe; WCI=$wci; Software=$software; Other=$other; NetInvestment=$netInvestment; NetBorrow=$netBorrow; OwnerCash=$ownerCash; OpeningIC=$ic; EndingIC=$endingIC; OpeningDebt=$debt; EndingDebt=$endingDebt}
        $debt = $endingDebt
        $ic = $endingIC
    }

    $last = $rows[-1]
    $terminalRevenue = $last.Revenue*((RD '1')+$spec.G)
    $terminalExcludedCost = $terminalRevenue*$excludedCostRates[9]
    $terminalPreSbc = $terminalRevenue*$spec.PreSbcMargin[9]-$terminalExcludedCost
    $terminalSbc = $terminalRevenue*$spec.Sbc[9]
    $terminalDA = $terminalRevenue*$spec.DA[9]
    $terminalEBIT = $terminalPreSbc-$terminalSbc-$terminalDA
    $terminalInterest = $last.EndingDebt*$spec.Interest[9]
    $terminalPBT = $terminalEBIT-$terminalInterest
    $terminalTax = if ($terminalPBT -gt 0) { $terminalPBT*$refTaxRate } else { RD '0' }
    $terminalNI = $terminalPBT-$terminalTax
    $terminalPPE = $terminalRevenue*$spec.PPE[9]
    $terminalWCI = $terminalRevenue*$spec.WC[9]
    $terminalSoftware = $terminalRevenue*$spec.Software[9]
    $terminalNetInvestment = $spec.G*$last.EndingIC
    $terminalOther = $terminalNetInvestment-($terminalPPE-$terminalDA+$terminalWCI+$terminalSoftware)
    $terminalBorrow = $fundingShare*$terminalNetInvestment
    $terminalOCF = $terminalNI+$terminalDA-$terminalPPE-$terminalWCI-$terminalSoftware-$terminalOther+$terminalBorrow
    $terminalNOPAT = $terminalEBIT*((RD '1')-$refTaxRate)
    $p10NOPAT = $last.EBIT*((RD '1')-$refTaxRate)
    $incrementalRONIC = if ($terminalNetInvestment -eq 0) { RD '0' } else { ($terminalNOPAT-$p10NOPAT)/$terminalNetInvestment }
    $reportedRONICFormula = if ($last.EndingIC -eq 0) { RD '0' } else { $terminalNOPAT/$last.EndingIC }
    $valuation = RefDiscount $rows $terminalOCF $spec.G

    # Independent repeat of the requested pre-fade sensitivity: hold all P6
    # operating/reinvestment ratios in the terminal year while keeping g fixed.
    $altPreSbc=$terminalRevenue*$spec.PreSbcMargin[5]-($terminalRevenue*$excludedCostRates[5])
    $altSbc=$terminalRevenue*$spec.Sbc[5]; $altDA=$terminalRevenue*$spec.DA[5]
    $altEBIT=$altPreSbc-$altSbc-$altDA; $altPBT=$altEBIT-$terminalInterest
    $altTax=if($altPBT-gt 0){$altPBT*$refTaxRate}else{RD '0'}; $altNI=$altPBT-$altTax
    $altPPE=$terminalRevenue*$spec.PPE[5]; $altWCI=$terminalRevenue*$spec.WC[5]
    $altSoftware=$terminalRevenue*$spec.Software[5]; $altOther=$terminalRevenue*$spec.OtherReinv[5]
    $altNetInvestment=$altPPE-$altDA+$altWCI+$altSoftware+$altOther
    $altBorrow=$fundingShare*$altNetInvestment
    $altOwnerCash=$altNI+$altDA-$altPPE-$altWCI-$altSoftware-$altOther+$altBorrow
    $altValuation=RefDiscount $rows $altOwnerCash $spec.G
    return [pscustomobject]@{Rows=$rows; Terminal=[pscustomobject]@{Revenue=$terminalRevenue; EBIT=$terminalEBIT; NOPAT=$terminalNOPAT; P10NOPAT=$p10NOPAT; NetInvestment=$terminalNetInvestment; OwnerCash=$terminalOCF; IncrementalRONIC=$incrementalRONIC; ReportedRONICFormula=$reportedRONICFormula}; Value=$valuation; PerShare=(RFloor $valuation.Equity)/$refShares; PreFadePerShare=(RFloor $altValuation.Equity)/$refShares}
}

function RefO6() {
    $revenue1=RD '6500'; $preSbc1=RD '0'; $sbc1=$revenue1*(RD '0.060'); $da1=$revenue1*(RD '0.050'); $ebit1=$preSbc1-$sbc1-$da1; $interest1=$refDebt*(RD '0.0325'); $ni1=$ebit1-$interest1
    $ppe1=$revenue1*(RD '0.006'); $wc1=$revenue1*(RD '-0.010'); $software1=$revenue1*(RD '0.025'); $other1=$revenue1*(RD '0.020'); $netInv1=$ppe1-$da1+$wc1+$software1+$other1; $borrow1=$refL*$netInv1; $ocf1=$ni1+$da1-$ppe1-$wc1-$software1-$other1+$borrow1; $debt2=$refDebt+$borrow1
    $stub=RD '0.3333333333333333333333333333'; $revenue2=(RD '5500')*$stub; $preSbc2=$revenue2*(RD '-0.040'); $sbc2=$revenue2*(RD '0.060'); $da2=$revenue2*(RD '0.050'); $ebit2=$preSbc2-$sbc2-$da2; $interest2=$debt2*(RD '0.060')*$stub; $ni2=$ebit2-$interest2
    $ppe2=$revenue2*(RD '0.006'); $wc2=$revenue2*(RD '-0.010'); $software2=$revenue2*(RD '0.025'); $other2=$revenue2*(RD '0.020'); $netInv2=$ppe2-$da2+$wc2+$software2+$other2; $borrow2=$refL*$netInv2; $ocf2=$ni2+$da2-$ppe2-$wc2-$software2-$other2+$borrow2
    $df1=(RD '1')+$refR; $dfEvent=[decimal]([math]::Pow([double]$df1,(16.0/12.0))); $unfloored=$refExcessAssets+$ocf1/$df1+$ocf2/$dfEvent
    return [pscustomobject]@{OCF1=$ocf1; OCF2=$ocf2; Unfloored=$unfloored; PerShare=(RFloor $unfloored)/$refShares}
}

$zeroCosts = [decimal[]]@((RD '0'),(RD '0'),(RD '0'),(RD '0'),(RD '0'),(RD '0'),(RD '0'),(RD '0'),(RD '0'),(RD '0'))
# Evidence-backed normalization estimate: 1.00% of revenue in P1, fading evenly to
# 0.50% in P10/terminal for O1-O4. O5/O6 already encode the legal/regulatory collision.
$normalizedCosts = [decimal[]]@((RD '0.0100'),(RD '0.0094444444444444444444444444'),(RD '0.0088888888888888888888888889'),(RD '0.0083333333333333333333333333'),(RD '0.0077777777777777777777777778'),(RD '0.0072222222222222222222222222'),(RD '0.0066666666666666666666666667'),(RD '0.0061111111111111111111111111'),(RD '0.0055555555555555555555555556'),(RD '0.0050'))

$refGuideMid = (((RD '6450')-(RD '4418.374'))*(RD '0.5'))+((RD '7550')*(RD '319')/(RD '365'))
$checks=@(); $guidanceCorrected=@(); $corrected=@(); $noBorrow=@(); $weightedOriginal=RD '0'; $weightedGuidance=RD '0'; $weightedCorrected=RD '0'; $weightedNoBorrow=RD '0'
foreach ($spec in $scenarioInputs) {
    $check = RefBuild $spec $zeroCosts
    $p1Override = if ($spec.ID -in @('O1','O2')) { $refGuideMid } else { RD '-1' }
    $guideCorrection = RefBuild $spec $zeroCosts $p1Override
    $costPath = if ($spec.ID -in @('O1','O2','O3','O4')) { $normalizedCosts } else { $zeroCosts }
    $correction = RefBuild $spec $costPath $p1Override
    $zeroBorrow = RefBuild $spec $zeroCosts (RD '-1') (RD '0')
    $checks += [pscustomobject]@{ID=$spec.ID; Probability=$spec.Probability; Result=$check}
    $guidanceCorrected += [pscustomobject]@{ID=$spec.ID; Probability=$spec.Probability; Result=$guideCorrection}
    $corrected += [pscustomobject]@{ID=$spec.ID; Probability=$spec.Probability; Result=$correction}
    $noBorrow += [pscustomobject]@{ID=$spec.ID; Probability=$spec.Probability; Result=$zeroBorrow}
    $weightedOriginal += $spec.Probability*$check.PerShare
    $weightedGuidance += $spec.Probability*$guideCorrection.PerShare
    $weightedCorrected += $spec.Probability*$correction.PerShare
    $weightedNoBorrow += $spec.Probability*$zeroBorrow.PerShare
}
$refO6=RefO6
$weightedOriginal += (RD '0.01')*$refO6.PerShare
$weightedGuidance += (RD '0.01')*$refO6.PerShare
$weightedCorrected += (RD '0.01')*$refO6.PerShare
$weightedNoBorrow += (RD '0.01')*(RD '0')

$probabilitySum=(RD '0.01')
foreach($spec in $scenarioInputs){$probabilitySum+=$spec.Probability}
if($probabilitySum-ne(RD '1.00')){throw "Probability total failed: $probabilitySum"}

Write-Output 'ARITHMETIC SELF-TEST: 12.5 * 0.8 = 10.0, passed'
Write-Output ('RATE: Treasury {0} + ERP {1} = r {2}' -f (RPercent $refTreasury),(RPercent $refErp),(RPercent $refR))
Write-Output ('BALANCE: operating assets {0}; non-debt liabilities {1}; opening IC {2}; debt {3}; L {4}' -f (RMoney $refOperatingAssets),(RMoney $refNonDebtLiabilities),(RMoney $refOpeningIC),(RMoney $refDebt),(RPercent $refL))
Write-Output ('TTM: revenue {0}; NI {1}; DA {2}; PPE {3}; software {4}; licenses {5}; WCI {6}; net borrow {7}; OCF pre-borrow {8}; OCF after {9}' -f (RMoney $refTTM.Revenue),(RMoney $refTTM.NetIncome),(RMoney $refTTM.DA),(RMoney $refTTM.PPE),(RMoney $refTTM.Software),(RMoney $refTTM.Licenses),(RMoney $refTTMWCI),(RMoney $refNetBorrow),(RMoney $refOCFPreBorrow),(RMoney $refOCFAfterBorrow))
Write-Output 'EXCLUDED CASH COST HISTORY: period | cost | revenue | ratio'
foreach($x in $excludedHistory){Write-Output ('{0} | {1} | {2} | {3}' -f $x.Period,(RMoney $x.Cost),(RMoney $x.Revenue),(RPercent ($x.Cost/$x.Revenue)))}
Write-Output ('P1 REFERENCES: revenue low/mid/high {0}/{1}/{2}; EBITDA low/mid/high {3}/{4}/{5}; midpoint margin {6}; Q3 annual revenue/EBITDA/DA/normalized PPE {7}/{8}/{9}/{10}' -f (RMoney $p1GuideLow),(RMoney $p1GuideMid),(RMoney $p1GuideHigh),(RMoney $p1EbitdaLow),(RMoney $p1EbitdaMid),(RMoney $p1EbitdaHigh),(RPercent ($p1EbitdaMid/$p1GuideMid)),(RMoney $q3AnnualRevenue),(RMoney $q3AnnualEbitda),(RMoney $q3AnnualDA),(RMoney $q3NormalizedPPE))
Write-Output ('PROBABILITY SUM: {0}' -f (RMoney $probabilitySum))
Write-Output ('GUIDANCE MIDPOINT: exact {0}; modeled O1/O2 {1}; difference {2}' -f (RMoney $refGuideMid),(RMoney $scenarioInputs[0].Revenue[0]),(RMoney ($refGuideMid-$scenarioInputs[0].Revenue[0])))
Write-Output 'OUTCOME | RECOMPUTED ORIGINAL | GUIDANCE-CORRECTED | GUIDANCE EFFECT | FULLY CORRECTED | NORMALIZATION EFFECT AFTER GUIDANCE | REPORTED RONIC FORMULA | CORRECT INCREMENTAL RONIC | P6-RATIO VALUE | P1 BALANCE CHECK | P10 BALANCE CHECK'
for($i=0;$i-lt$checks.Count;$i++){
    $a=$checks[$i];$g=$guidanceCorrected[$i];$b=$corrected[$i];$p1=$a.Result.Rows[0];$p10=$a.Result.Rows[9]
    Write-Output ('{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10}' -f $a.ID,(RMoney $a.Result.PerShare),(RMoney $g.Result.PerShare),(RMoney ($g.Result.PerShare-$a.Result.PerShare)),(RMoney $b.Result.PerShare),(RMoney ($b.Result.PerShare-$g.Result.PerShare)),(RPercent $a.Result.Terminal.ReportedRONICFormula),(RPercent $a.Result.Terminal.IncrementalRONIC),(RMoney $a.Result.PreFadePerShare),(RMoney ($p1.EndingIC-$p1.OpeningIC-$p1.NetInvestment)),(RMoney ($p10.EndingIC-$p10.OpeningIC-$p10.NetInvestment)))
}
Write-Output ('O6 | per share {0}; unfloored equity {1}; OCF1 {2}; OCF2 {3}' -f (RMoney $refO6.PerShare),(RMoney $refO6.Unfloored),(RMoney $refO6.OCF1),(RMoney $refO6.OCF2))
Write-Output ('WEIGHTED | original {0}; guidance-corrected {1}; guidance effect {2}; fully corrected {3}; normalization effect after guidance {4}; total effect {5}' -f (RMoney $weightedOriginal),(RMoney $weightedGuidance),(RMoney ($weightedGuidance-$weightedOriginal)),(RMoney $weightedCorrected),(RMoney ($weightedCorrected-$weightedGuidance)),(RMoney ($weightedCorrected-$weightedOriginal)))
Write-Output 'NO-BORROW SENSITIVITY: outcome | value | effect versus original'
for($i=0;$i-lt$checks.Count;$i++){Write-Output ('{0} | {1} | {2}' -f $checks[$i].ID,(RMoney $noBorrow[$i].Result.PerShare),(RMoney ($noBorrow[$i].Result.PerShare-$checks[$i].Result.PerShare)))}
Write-Output ('NO-BORROW WEIGHTED | {0} | effect {1}' -f (RMoney $weightedNoBorrow),(RMoney ($weightedNoBorrow-$weightedOriginal)))
Write-Output ('INTERIM CASH SENSITIVITY: each +/-100.000 of September 30 to November 15 cash change = +/-{0} per share' -f (RMoney ((RD '100')/$refShares)))
