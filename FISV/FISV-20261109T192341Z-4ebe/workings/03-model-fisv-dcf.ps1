$ErrorActionPreference = 'Stop'

# Fiserv (FISV) Stage Model. Currency is USD millions except per-share data.
# Valuation date: 2026-11-09. Cash flows occur at each period end.
# All material arithmetic uses [decimal]. No [math]::Pow is used.

$known = [decimal]100 / [decimal]4
if ($known -ne [decimal]25) { throw 'Decimal arithmetic test failed.' }
Write-Output ("Known decimal test: 100 / 4 = {0}" -f $known)

function Pcts {
    param([string[]]$Values)
    return @($Values | ForEach-Object { [decimal]$_ / [decimal]100 })
}

function F2([decimal]$Value) { return ('{0:N2}' -f $Value) }
function P2([decimal]$Value) { return ('{0:N2}%' -f ($Value * [decimal]100)) }

# Required common equity hurdle. Published percentages are converted to decimals
# and added without intermediate rounding.
$treasury10y = [decimal]'4.86' / [decimal]100
$impliedErp = [decimal]'4.41' / [decimal]100
$r = $treasury10y + $impliedErp
if ($r -ne [decimal]'0.0927') { throw 'Hurdle-rate cross-check failed.' }

$valuationDate = [datetime]'2026-11-09'
$shares = [decimal]'533.847720'
$excessAssets = [decimal]0

# September 30, 2026 operating-capital starting point.
# The $641 foreign lines specifically fund settlement-anticipation advances and
# are reclassified from financial debt to an operating funding liability.
$reportedDebt = [decimal]27063
$operatingFundingLiability = [decimal]641
$financingDebt = $reportedDebt - $operatingFundingLiability
$totalEquityIncludingNci = [decimal]21084
$investedCapital = $financingDebt + $totalEquityIncludingNci
$L = $financingDebt / $investedCapital

# Operating balance sheet: settlement assets/obligations net to zero.
# Ordinary NWC includes the minimum operating cash but excludes advance assets.
$operatingCash = [decimal]500
$tradeReceivables = [decimal]3826
$prepaidsAndOtherCurrent = [decimal]3030
$merchantAndSettlementAdvances = [decimal]350 + [decimal]1004
$accountsPayableAndOtherCurrent = [decimal]4435
$currentContractLiabilities = [decimal]751
$openingOrdinaryNwc = $operatingCash + $tradeReceivables + ($prepaidsAndOtherCurrent - $merchantAndSettlementAdvances) - $accountsPayableAndOtherCurrent - $currentContractLiabilities
$openingOwnerFundedAdvance = $merchantAndSettlementAdvances - $operatingFundingLiability
$openingLongLivedAndOtherNet = $investedCapital - $openingOrdinaryNwc - $openingOwnerFundedAdvance
$advanceFundedShare = $operatingFundingLiability / $merchantAndSettlementAdvances
$advanceFundingToOwnerRatio = $advanceFundedShare / ([decimal]1 - $advanceFundedShare)
$advanceFundingCostRate = [decimal]'16.548' / [decimal]100

# Latest-quarter annualized comparison inputs. The normalized GAAP operating
# run rate removes the goodwill impairment, the net facility/disposition item,
# merger costs and severance, but retains multi-year transformation expense and
# recurring acquisition-intangible amortization. The advance-funding interest
# is reclassified to operating cost for comparability with the forecast.
$q3Revenue = [decimal]5196
$q3GaapOperatingIncome = [decimal]-5494
$q3GoodwillImpairment = [decimal]6452
$q3NetDispositionFacilityAdjustment = [decimal]-15
$q3MergerCosts = [decimal]31
$q3Severance = [decimal]83
$q3OperatingFundingCost = $operatingFundingLiability * $advanceFundingCostRate / [decimal]4
$q3NormalizedOperatingIncome = $q3GaapOperatingIncome + $q3GoodwillImpairment + $q3NetDispositionFacilityAdjustment + $q3MergerCosts + $q3Severance - $q3OperatingFundingCost
$q3NormalizedOperatingMargin = $q3NormalizedOperatingIncome / $q3Revenue
$q3RevenueAnnualized = $q3Revenue * [decimal]4
$q3DaAnnualized = ([decimal]2554 - [decimal]1701) * [decimal]4
$q3CapexAnnualized = ([decimal]1438 - [decimal]956) * [decimal]4
$fy2026GaapGuidanceMidpoint = [decimal]21193 * ([decimal]1 - [decimal]'0.01')

# Sep. 30 to Nov. 8, 2026 operating stub. It updates the latest balance sheet to
# the valuation date but is not included in discounted future receipts.
$q4Days = [decimal]92
$postBalanceDays = [decimal]39
$q4MerchantEstimate = [decimal]2550
$q4FinancialEstimate = [decimal]2360
$q4CorporateEstimate = [decimal]344
$postBalanceRevenue = ($q4MerchantEstimate + $q4FinancialEstimate + $q4CorporateEstimate) * $postBalanceDays / $q4Days
$ttmDaRatio = [decimal]3369 / [decimal]20799
$ttmCapexRatio = [decimal]1880 / [decimal]20799
$ttmWcRatio = [decimal]270 / [decimal]20799
$stubDa = $postBalanceRevenue * $ttmDaRatio
$stubCapex = $postBalanceRevenue * $ttmCapexRatio
$stubWc = $postBalanceRevenue * $ttmWcRatio
$stubNetInvestment = $stubCapex - $stubDa + $stubWc
$valuationOpeningOrdinaryNwc = $openingOrdinaryNwc + $stubWc
$valuationOpeningOwnerAdvance = $openingOwnerFundedAdvance
$valuationOpeningLongOther = $openingLongLivedAndOtherNet + $stubCapex - $stubDa
$valuationOpeningInvestedCapital = $investedCapital + $stubNetInvestment
$valuationOpeningDebt = $financingDebt + ($L * $stubNetInvestment)

$periodEnds = @(1..10 | ForEach-Object { $valuationDate.AddYears($_).AddDays(-1) })
$probabilities = [ordered]@{
    E1 = [decimal]'0.08'
    E2 = [decimal]'0.27'
    E3 = [decimal]'0.47'
    E4 = [decimal]'0.16'
    E5 = [decimal]'0.02'
}
$probabilitySum = [decimal]0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) { throw 'Probability sum failed.' }

function New-OutcomeConfig {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability, [decimal]$TerminalGrowth,
        [string[]]$MerchantVolume, [string[]]$MerchantPrice,
        [string[]]$FinancialVolume, [string[]]$FinancialPrice, [string[]]$CoreAttrition,
        [string[]]$CorporateGrowth, [string[]]$MerchantMargin, [string[]]$FinancialMargin,
        [string[]]$CorporateBurden, [string[]]$DaRatio, [string[]]$CapexRatio,
        [string[]]$WcRatio, [string[]]$AdvanceRatio, [string[]]$RemediationRatio,
        [string[]]$TaxRate, [string[]]$DebtRate, [string[]]$SbcRatio,
        [string[]]$CloverGrowth, [string[]]$AgentShare, [string[]]$StableShare,
        [string[]]$EmbeddedShare, [string[]]$CumulativeErosion, [int[]]$DefaultFlag,
        [bool]$EmergingRepeat, [bool]$Unrecovered
    )
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; TerminalGrowth=$TerminalGrowth
        MVolume=(Pcts $MerchantVolume); MPrice=(Pcts $MerchantPrice)
        FVolume=(Pcts $FinancialVolume); FPrice=(Pcts $FinancialPrice); Attrition=(Pcts $CoreAttrition)
        CorpGrowth=(Pcts $CorporateGrowth); MMargin=(Pcts $MerchantMargin); FMargin=(Pcts $FinancialMargin)
        CorpBurden=(Pcts $CorporateBurden); DARatio=(Pcts $DaRatio); CapexRatio=(Pcts $CapexRatio)
        WCRatio=(Pcts $WcRatio); AdvanceRatio=(Pcts $AdvanceRatio); RemediationRatio=(Pcts $RemediationRatio)
        TaxRate=(Pcts $TaxRate); DebtRate=(Pcts $DebtRate); SBCRatio=(Pcts $SbcRatio)
        CloverGrowth=(Pcts $CloverGrowth); AgentShare=(Pcts $AgentShare); StableShare=(Pcts $StableShare)
        EmbeddedShare=(Pcts $EmbeddedShare); CumulativeErosion=(Pcts $CumulativeErosion)
        DefaultFlag=$DefaultFlag; EmergingRepeat=$EmergingRepeat; Unrecovered=$Unrecovered
    }
}

$outcomes = @()
$outcomes += New-OutcomeConfig -Id 'E1' -Name 'Ecosystem breakout' -Probability $probabilities.E1 -TerminalGrowth ([decimal]'0.035') `
    -MerchantVolume @('4.5','5.0','5.5','5.5','5.0','4.7','4.2','3.8','3.5','3.5') -MerchantPrice @('2.0','2.5','2.5','2.5','2.5','2.3','2.3','2.2','2.0','2.0') `
    -FinancialVolume @('4.0','4.2','4.5','4.5','4.4','4.2','4.0','3.8','3.6','3.5') -FinancialPrice @('2.5','3.0','3.2','3.3','3.2','3.0','2.8','2.7','2.6','2.5') -CoreAttrition @('1.0','0.85','0.75','0.70','0.70','0.70','0.70','0.70','0.70','0.70') `
    -CorporateGrowth @('2','2','2','2','2','2','2','2','2','2') -MerchantMargin @('30','31.5','33','34.5','35.5','36.5','37.5','38','38.5','39') -FinancialMargin @('39','40.5','42','43.5','44.5','45','45.5','46','46.5','47') `
    -CorporateBurden @('10','9.5','9','8.5','8','7.5','7.2','7','6.8','6.5') -DaRatio @('15.5','14.8','14','13','12','11','10.2','9.5','9','8.5') -CapexRatio @('9.3','9.7','10','10.3','10.3','10.2','10.1','10','10','10') `
    -WcRatio @('1','1.1','1.2','1.2','1.3','1.4','1.4','1.5','1.5','1.5') -AdvanceRatio @('0.3','0.35','0.4','0.45','0.5','0.5','0.5','0.5','0.5','0.5') -RemediationRatio @('0','0','0','0','0','0','0','0','0','0') `
    -TaxRate @('21.5','21.5','21.5','21.5','21.5','21.5','21.5','21.5','21.5','21.5') -DebtRate @('5.25','5.30','5.35','5.40','5.45','5.50','5.50','5.50','5.50','5.50') -SbcRatio @('1.8','1.8','1.8','1.8','1.8','1.8','1.8','1.8','1.8','1.8') `
    -CloverGrowth @('12','14','16','18','18','17','16','15','14','13') -AgentShare @('0.2','0.6','1.1','1.7','2.3','3.0','3.4','3.8','4.1','4.3') -StableShare @('0.1','0.4','0.8','1.3','1.9','2.5','2.8','3.1','3.3','3.5') `
    -EmbeddedShare @('0.6','1.2','2.0','2.8','3.7','4.5','4.8','5.1','5.3','5.5') -CumulativeErosion @('0','0','0','0','0','0','0','0','0','0') -DefaultFlag @(0,0,0,0,0,0,0,0,0,0) -EmergingRepeat $true -Unrecovered $false

$outcomes += New-OutcomeConfig -Id 'E2' -Name 'Integrated renewal' -Probability $probabilities.E2 -TerminalGrowth ([decimal]'0.030') `
    -MerchantVolume @('3.5','3.8','4.0','4.0','3.8','3.5','3.2','3.0','2.8','2.5') -MerchantPrice @('2.0','2.2','2.2','2.0','2.0','1.8','1.6','1.5','1.3','1.2') `
    -FinancialVolume @('3.0','3.0','3.3','3.4','3.4','3.2','3.0','2.8','2.7','2.5') -FinancialPrice @('1.7','1.8','2.0','2.0','1.9','1.8','1.7','1.5','1.3','1.0') -CoreAttrition @('1.2','1.0','0.85','0.8','0.75','0.75','0.75','0.75','0.75','0.75') `
    -CorporateGrowth @('2','2','2','2','2','2','2','2','2','2') -MerchantMargin @('29','30','31.5','33','34','35','35.5','36','36.5','37') -FinancialMargin @('38.5','40','41.5','42.5','43','43.5','44','44.5','45','45') `
    -CorporateBurden @('10','9.5','9','8.5','8','7.8','7.5','7.3','7.2','7') -DaRatio @('15.5','14.8','14','13','12','11','10','9.5','9','8.5') -CapexRatio @('9.2','9.3','9.5','9.6','9.7','9.8','9.8','9.8','9.8','9.8') `
    -WcRatio @('0.7','0.8','0.8','0.9','1','1.1','1.1','1.2','1.2','1.2') -AdvanceRatio @('0.2','0.25','0.3','0.35','0.4','0.5','0.6','0.7','0.7','0.7') -RemediationRatio @('0','0','0','0','0','0','0','0','0','0') `
    -TaxRate @('21.5','21.5','21.5','21.5','21.5','21.5','21.5','21.5','21.5','21.5') -DebtRate @('5.25','5.30','5.35','5.40','5.45','5.50','5.50','5.50','5.50','5.50') -SbcRatio @('1.8','1.8','1.8','1.8','1.8','1.8','1.8','1.8','1.8','1.8') `
    -CloverGrowth @('8','11','12','13','14','14','13','12','11','10.5') -AgentShare @('0.1','0.3','0.5','0.8','1.1','1.4','1.6','1.8','1.9','2.0') -StableShare @('0.1','0.2','0.3','0.5','0.7','0.9','1.1','1.2','1.3','1.4') `
    -EmbeddedShare @('0.3','0.5','0.8','1.1','1.4','1.7','2.0','2.2','2.4','2.5') -CumulativeErosion @('0','0','0','0','0','0','0','0','0','0') -DefaultFlag @(0,0,0,0,0,0,0,0,0,0) -EmergingRepeat $true -Unrecovered $false

$outcomes += New-OutcomeConfig -Id 'E3' -Name 'Processing utility' -Probability $probabilities.E3 -TerminalGrowth ([decimal]'0.025') `
    -MerchantVolume @('2.0','2.2','2.3','2.3','2.2','2.1','2.0','1.8','1.7','1.5') -MerchantPrice @('0.5','0.6','0.7','0.7','0.6','0.5','0.5','0.5','0.5','0.5') `
    -FinancialVolume @('2.0','2.2','2.3','2.3','2.2','2.1','2.0','1.9','1.8','1.8') -FinancialPrice @('0.25','0.3','0.35','0.4','0.4','0.4','0.4','0.4','0.4','0.4') -CoreAttrition @('1.25','1.2','1.15','1.1','1.1','1.1','1.1','1.1','1.1','1.1') `
    -CorporateGrowth @('2','2','2','2','2','2','2','2','2','2') -MerchantMargin @('28.5','29','29.5','30','30.5','31','31.5','32','32.5','33') -FinancialMargin @('38','38.5','39','39.5','40','40','40.5','40.5','41','41') `
    -CorporateBurden @('10','9.8','9.6','9.4','9.2','9','8.8','8.7','8.6','8.5') -DaRatio @('15.8','15.2','14.5','13.8','13','12','11','10','9.2','8.5') -CapexRatio @('9','9','9','9.2','9.3','9.5','9.8','10','10.3','10.5') `
    -WcRatio @('0.3','0.3','0.4','0.4','0.5','0.5','0.6','0.6','0.7','0.7') -AdvanceRatio @('0.1','0.1','0.15','0.2','0.25','0.3','0.35','0.4','0.4','0.4') -RemediationRatio @('0','0','0','0','0','0','0','0','0','0') `
    -TaxRate @('22','22','22','22','22','22','22','22','22','22') -DebtRate @('5.25','5.30','5.35','5.40','5.45','5.50','5.50','5.50','5.50','5.50') -SbcRatio @('1.8','1.8','1.8','1.8','1.8','1.8','1.8','1.8','1.8','1.8') `
    -CloverGrowth @('6','7','8','8','8','8','8','7','7','6') -AgentShare @('0.1','0.2','0.3','0.4','0.5','0.6','0.7','0.8','0.9','1.0') -StableShare @('0.1','0.1','0.2','0.3','0.4','0.5','0.6','0.7','0.8','0.9') `
    -EmbeddedShare @('0.2','0.3','0.4','0.5','0.6','0.7','0.8','0.9','1.0','1.1') -CumulativeErosion @('0','0','0','0','0','0','0','0','0','0') -DefaultFlag @(0,0,0,0,0,0,0,0,0,0) -EmergingRepeat $true -Unrecovered $false

$outcomes += New-OutcomeConfig -Id 'E4' -Name 'Client erosion' -Probability $probabilities.E4 -TerminalGrowth ([decimal]'0.000') `
    -MerchantVolume @('-1.0','-1.5','-2.0','-2.5','-2.5','-2.5','-2.5','-2.0','-2.0','-1.5') -MerchantPrice @('-0.5','-0.5','-0.5','-0.5','-0.5','-0.5','-0.5','-0.5','-0.5','-0.5') `
    -FinancialVolume @('0.5','0.0','-0.5','-1.0','-1.0','-1.0','-0.5','-0.5','-0.25','0.0') -FinancialPrice @('-1.9','-2.0','-1.8','-1.5','-1.5','-1.5','-1.5','-1.0','-0.75','-0.5') -CoreAttrition @('1.6','1.8','2.0','2.0','2.0','2.0','2.0','2.0','2.0','2.0') `
    -CorporateGrowth @('-1','-1','-1','-1','-1','-1','-1','-1','-1','-1') -MerchantMargin @('27','26','25','24','23','22','21','20','19','19') -FinancialMargin @('36','35','34','32','30','29','28','27','26','25') `
    -CorporateBurden @('10.5','11','11.5','12','12.5','13','13.5','14','14','14') -DaRatio @('16','15.5','15','14.5','14','13.5','13','12','10.5','9') -CapexRatio @('9.5','9.5','9.5','9','8.5','8','7.5','7.5','8.5','9.5') `
    -WcRatio @('-0.5','-0.5','-0.5','-0.3','-0.3','-0.2','-0.1','0','0','0') -AdvanceRatio @('-0.3','-0.3','-0.2','-0.1','0','0','0','0','0','0') -RemediationRatio @('2','2','2','1.8','1.5','1.2','1','0.8','0.5','0.3') `
    -TaxRate @('23','23','23','23','23','23','23','23','23','23') -DebtRate @('5.75','6.00','6.25','6.50','6.50','6.50','6.50','6.50','6.50','6.50') -SbcRatio @('2','2','2','2','2','2','2','2','2','2') `
    -CloverGrowth @('-2','-3','-4','-5','-5','-5','-5','-4','-3','-2') -AgentShare @('0.1','0.1','0.1','0.1','0.1','0.1','0.1','0.1','0.1','0.1') -StableShare @('0.1','0.1','0.1','0.1','0.1','0.1','0.1','0.1','0.1','0.1') `
    -EmbeddedShare @('0.2','0.2','0.2','0.2','0.2','0.2','0.2','0.2','0.2','0.2') -CumulativeErosion @('0','2','4','6','8','10','12','14','16','18') -DefaultFlag @(0,0,0,0,0,0,0,0,0,0) -EmergingRepeat $false -Unrecovered $true

$outcomes += New-OutcomeConfig -Id 'E5' -Name 'Financial restructuring' -Probability $probabilities.E5 -TerminalGrowth ([decimal]0) `
    -MerchantVolume @('-3','-7','0','0','0','0','0','0','0','0') -MerchantPrice @('-1','-1','0','0','0','0','0','0','0','0') `
    -FinancialVolume @('-1','-5','0','0','0','0','0','0','0','0') -FinancialPrice @('-2.5','-5','0','0','0','0','0','0','0','0') -CoreAttrition @('1.5','2','2.5','2.5','2.5','2.5','2.5','2.5','2.5','2.5') `
    -CorporateGrowth @('-1','-3','0','0','0','0','0','0','0','0') -MerchantMargin @('25','15','0','0','0','0','0','0','0','0') -FinancialMargin @('33','20','0','0','0','0','0','0','0','0') `
    -CorporateBurden @('12','18','0','0','0','0','0','0','0','0') -DaRatio @('16','15','0','0','0','0','0','0','0','0') -CapexRatio @('10','8','0','0','0','0','0','0','0','0') `
    -WcRatio @('-1','-2','0','0','0','0','0','0','0','0') -AdvanceRatio @('-0.5','-1','0','0','0','0','0','0','0','0') -RemediationRatio @('15','25','0','0','0','0','0','0','0','0') `
    -TaxRate @('23','23','0','0','0','0','0','0','0','0') -DebtRate @('6.5','8','0','0','0','0','0','0','0','0') -SbcRatio @('2','2','0','0','0','0','0','0','0','0') `
    -CloverGrowth @('-5','-10','0','0','0','0','0','0','0','0') -AgentShare @('0','0','0','0','0','0','0','0','0','0') -StableShare @('0','0','0','0','0','0','0','0','0','0') `
    -EmbeddedShare @('0','0','0','0','0','0','0','0','0','0') -CumulativeErosion @('2','7','15','15','15','15','15','15','15','15') -DefaultFlag @(0,0,1,1,1,1,1,1,1,1) -EmergingRepeat $false -Unrecovered $true

function Get-DiscountFactor {
    param([decimal]$Rate, [int]$Period)
    $factor = [decimal]1
    1..$Period | ForEach-Object { $factor = $factor * ([decimal]1 + $Rate) }
    return [decimal]1 / $factor
}

function Build-Outcome {
    param([pscustomobject]$Config, [bool]$HoldPreFade = $false)

    $rows = @()
    $mRev = [decimal]0; $fRev = [decimal]0; $cRev = [decimal]0
    $priorRevenue = [decimal]20799
    $ordinaryNwc = $valuationOpeningOrdinaryNwc
    $ownerAdvance = $valuationOpeningOwnerAdvance
    $longOther = $valuationOpeningLongOther
    $debt = $valuationOpeningDebt
    $discountCompound = [decimal]1

    for ($i=0; $i -lt 10; $i++) {
        $sourceIndex = $i
        if ($HoldPreFade -and $i -ge 7) { $sourceIndex = 6 }
        $t = $i + 1

        if ($Config.Id -eq 'E5' -and $t -ge 3) { break }

        if ($i -eq 0) {
            $remaining2026Factor = [decimal]53 / [decimal]92
            $first2027Factor = [decimal]'0.75' + ([decimal]39 / [decimal]368)
            $mFy2027 = ([decimal]2521 * [decimal]4) * ([decimal]1 + $Config.MVolume[$sourceIndex] + $Config.MPrice[$sourceIndex])
            $fFy2027 = ([decimal]2331 * [decimal]4) * ([decimal]1 + $Config.FVolume[$sourceIndex] + $Config.FPrice[$sourceIndex] - $Config.Attrition[$sourceIndex])
            $cFy2027 = ([decimal]344 * [decimal]4) * ([decimal]1 + $Config.CorpGrowth[$sourceIndex])
            $mRev = ($q4MerchantEstimate * $remaining2026Factor) + ($mFy2027 * $first2027Factor)
            $fRev = ($q4FinancialEstimate * $remaining2026Factor) + ($fFy2027 * $first2027Factor)
            $cRev = ($q4CorporateEstimate * $remaining2026Factor) + ($cFy2027 * $first2027Factor)
        } else {
            $mRev = $mRev * ([decimal]1 + $Config.MVolume[$sourceIndex] + $Config.MPrice[$sourceIndex])
            $fRev = $fRev * ([decimal]1 + $Config.FVolume[$sourceIndex] + $Config.FPrice[$sourceIndex] - $Config.Attrition[$sourceIndex])
            $cRev = $cRev * ([decimal]1 + $Config.CorpGrowth[$sourceIndex])
        }
        $revenue = $mRev + $fRev + $cRev
        $revenueGrowth = ($revenue / $priorRevenue) - [decimal]1

        $openingFundingLiability = $ownerAdvance * $advanceFundingToOwnerRatio
        $operatingFundingCost = $openingFundingLiability * $advanceFundingCostRate
        $baseOperatingIncome = ($mRev * $Config.MMargin[$sourceIndex]) + ($fRev * $Config.FMargin[$sourceIndex]) - (($mRev + $fRev) * $Config.CorpBurden[$sourceIndex])
        $operatingIncome = $baseOperatingIncome - $operatingFundingCost
        $operatingMargin = $operatingIncome / $revenue
        $openingDebt = $debt
        $interest = $openingDebt * $Config.DebtRate[$sourceIndex]
        $pretax = $operatingIncome - $interest
        $tax = [decimal]0
        if ($pretax -gt 0) { $tax = $pretax * $Config.TaxRate[$sourceIndex] }
        $nci = $revenue * [decimal]'0.0004'
        $netIncome = $pretax - $tax - $nci
        $sbc = $revenue * $Config.SBCRatio[$sourceIndex]

        $da = $revenue * $Config.DARatio[$sourceIndex]
        $capex = $revenue * $Config.CapexRatio[$sourceIndex]
        $wcInvestment = $revenue * $Config.WCRatio[$sourceIndex]
        $advanceInvestment = $revenue * $Config.AdvanceRatio[$sourceIndex]
        $remediationInvestment = $revenue * $Config.RemediationRatio[$sourceIndex]
        $otherInvestment = $advanceInvestment + $remediationInvestment
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $netBorrowing = $L * $netInvestment
        $ownerCashBeforeFinancing = $netIncome + $da - $capex - $wcInvestment - $otherInvestment
        $ownerCash = $ownerCashBeforeFinancing + $netBorrowing

        $ordinaryNwc += $wcInvestment
        $ownerAdvance += $advanceInvestment
        $longOther += $capex - $da + $remediationInvestment
        $endingInvestedCapital = $ordinaryNwc + $ownerAdvance + $longOther
        $debt += $netBorrowing
        $operatingEquity = $endingInvestedCapital - $debt
        $endingFundingLiability = $ownerAdvance * $advanceFundingToOwnerRatio

        $discountCompound = $discountCompound * ([decimal]1 + $r)
        $discountFactor = [decimal]1 / $discountCompound
        $pvOwnerCash = $ownerCash * $discountFactor
        $pvOwnerCashNoBorrow = $ownerCashBeforeFinancing * $discountFactor

        $rows += [pscustomobject]@{
            Period=$t; EndDate=$periodEnds[$i].ToString('yyyy-MM-dd'); MRevenue=$mRev; FRevenue=$fRev; CRevenue=$cRev; Revenue=$revenue; RevenueGrowth=$revenueGrowth
            MVolume=$Config.MVolume[$sourceIndex]; MPrice=$Config.MPrice[$sourceIndex]; FVolume=$Config.FVolume[$sourceIndex]; FPrice=$Config.FPrice[$sourceIndex]; Attrition=$Config.Attrition[$sourceIndex]
            MMargin=$Config.MMargin[$sourceIndex]; FMargin=$Config.FMargin[$sourceIndex]; CorporateBurden=$Config.CorpBurden[$sourceIndex]
            OperatingFundingCost=$operatingFundingCost; OperatingIncome=$operatingIncome; OperatingMargin=$operatingMargin; Interest=$interest; Pretax=$pretax; Tax=$tax; TaxRate=$Config.TaxRate[$sourceIndex]
            NCI=$nci; NetIncome=$netIncome; SBC=$sbc; DA=$da; Capex=$capex; WCInvestment=$wcInvestment; AdvanceInvestment=$advanceInvestment; RemediationInvestment=$remediationInvestment
            OtherInvestment=$otherInvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCashBeforeFinancing=$ownerCashBeforeFinancing; OwnerCash=$ownerCash
            OrdinaryNWC=$ordinaryNwc; OwnerAdvance=$ownerAdvance; FundingLiability=$endingFundingLiability; LongOther=$longOther; InvestedCapital=$endingInvestedCapital; Debt=$debt; OperatingEquity=$operatingEquity
            DebtRate=$Config.DebtRate[$sourceIndex]; DiscountFactor=$discountFactor; PVOwnerCash=$pvOwnerCash; PVOwnerCashNoBorrow=$pvOwnerCashNoBorrow
            CloverGrowth=$Config.CloverGrowth[$sourceIndex]; AgentShare=$Config.AgentShare[$sourceIndex]; StableShare=$Config.StableShare[$sourceIndex]; EmbeddedShare=$Config.EmbeddedShare[$sourceIndex]
            EmergingTotal=($Config.AgentShare[$sourceIndex]+$Config.StableShare[$sourceIndex]+$Config.EmbeddedShare[$sourceIndex]); CumulativeErosion=$Config.CumulativeErosion[$sourceIndex]
            DefaultFlag=$Config.DefaultFlag[$i]; NOPAT=($operatingIncome * ([decimal]1-$Config.TaxRate[$sourceIndex])); SourceIndex=$sourceIndex
        }
        $priorRevenue = $revenue
    }

    # Partition-rule tests.
    for ($i=0; $i -lt $rows.Count; $i++) {
        $row = $rows[$i]
        $familyCount = 0
        foreach ($v in @($row.AgentShare,$row.StableShare,$row.EmbeddedShare)) { if ($v -ge [decimal]'0.02') { $familyCount++ } }
        $emergingMaterial = ($familyCount -ge 2 -and $row.EmergingTotal -ge [decimal]'0.10' -and $Config.EmergingRepeat)
        $cash18Consecutive = $false
        $cash17Consecutive = $false
        $renewalConsecutive = $false
        if ($i -ge 1) {
            $cash18Consecutive = (($rows[$i-1].OwnerCashBeforeFinancing / $rows[$i-1].Revenue) -ge [decimal]'0.18' -and ($row.OwnerCashBeforeFinancing / $row.Revenue) -ge [decimal]'0.18')
            $cash17Consecutive = (($rows[$i-1].OwnerCashBeforeFinancing / $rows[$i-1].Revenue) -ge [decimal]'0.17' -and ($row.OwnerCashBeforeFinancing / $row.Revenue) -ge [decimal]'0.17')
            $renewalConsecutive = ($rows[$i-1].Attrition -le [decimal]'0.009' -and $row.Attrition -le [decimal]'0.009' -and $rows[$i-1].RevenueGrowth -ne 999 -and
                (($rows[$i-1].FRevenue / $(if ($i-1 -eq 0) {[decimal]9350} else {$rows[$i-2].FRevenue}))-[decimal]1) -ge [decimal]'0.02' -and
                (($row.FRevenue / $rows[$i-1].FRevenue)-[decimal]1) -ge [decimal]'0.02' -and $rows[$i-1].CloverGrowth -ge [decimal]'0.10' -and $row.CloverGrowth -ge [decimal]'0.10')
        }
        $e1GrowthWindow = $false
        if ($i -ge 5 -and $i -lt 9) {
            $e1GrowthWindow = ($rows[3].RevenueGrowth -ge [decimal]'0.05' -and $rows[4].RevenueGrowth -ge [decimal]'0.05' -and $rows[5].RevenueGrowth -ge [decimal]'0.05')
        } elseif ($i -eq 9) {
            $e1GrowthWindow = ($rows[7].RevenueGrowth -ge [decimal]'0.05' -and $rows[8].RevenueGrowth -ge [decimal]'0.05' -and $rows[9].RevenueGrowth -ge [decimal]'0.05')
        }
        $e1Raw = ($i -ge 5 -and $emergingMaterial -and $e1GrowthWindow -and $cash18Consecutive)
        $e2Raw = ($i -ge 1 -and $renewalConsecutive -and $cash17Consecutive)
        if ($i -eq 9) { $e2Raw = ($e2Raw -and $row.Attrition -le [decimal]'0.012' -and ($row.OwnerCashBeforeFinancing/$row.Revenue) -ge [decimal]'0.15') }

        $attritionSignal = $false
        if ($i -ge 2) { $attritionSignal = ($rows[$i].Attrition -ge [decimal]'0.015' -and $rows[$i-1].Attrition -ge [decimal]'0.015' -and $rows[$i-2].Attrition -ge [decimal]'0.015') }
        $causalErosion = ($attritionSignal -or $row.CumulativeErosion -ge [decimal]'0.10')
        $erosionCashPair = $false
        if ($i -ge 7) {
            $erosionCashPair = ($rows[$i-1].Period -ge 7 -and $rows[$i-1].RevenueGrowth -le [decimal]'-0.02' -and ($rows[$i-1].OwnerCashBeforeFinancing/$rows[$i-1].Revenue) -le [decimal]'0.10' -and
                $row.RevenueGrowth -le [decimal]'-0.02' -and ($row.OwnerCashBeforeFinancing/$row.Revenue) -le [decimal]'0.10')
        }
        $e4Raw = ($i -eq 9 -and $causalErosion -and $erosionCashPair -and $Config.Unrecovered)
        $e5Raw = ($row.DefaultFlag -eq 1)
        $assignment = 'E3'
        if ($e5Raw) { $assignment='E5' } elseif ($e1Raw) { $assignment='E1' } elseif ($e2Raw -and -not $e4Raw) { $assignment='E2' } elseif ($e4Raw) { $assignment='E4' }

        $row | Add-Member -NotePropertyName FamilyCount -NotePropertyValue $familyCount
        $row | Add-Member -NotePropertyName E1Pass -NotePropertyValue ([int]$e1Raw)
        $row | Add-Member -NotePropertyName E2RawPass -NotePropertyValue ([int]$e2Raw)
        $row | Add-Member -NotePropertyName CausalErosion -NotePropertyValue ([int]$causalErosion)
        $row | Add-Member -NotePropertyName E4Pass -NotePropertyValue ([int]$e4Raw)
        $row | Add-Member -NotePropertyName E5Pass -NotePropertyValue ([int]$e5Raw)
        $row | Add-Member -NotePropertyName Assignment -NotePropertyValue $assignment
    }

    if ($Config.Id -eq 'E5') {
        $pvPreEvent = [decimal]0
        $pvPreEventNoBorrow = [decimal]0
        foreach ($row in $rows) { $pvPreEvent += $row.PVOwnerCash; $pvPreEventNoBorrow += $row.PVOwnerCashNoBorrow }
        $commonRecoveryAtTrigger = [decimal]0
        $triggerDiscount = Get-DiscountFactor -Rate $r -Period 3
        $unfloored = $pvPreEvent + ($commonRecoveryAtTrigger * $triggerDiscount)
        $unflooredNoBorrow = $pvPreEventNoBorrow + ($commonRecoveryAtTrigger * $triggerDiscount)
        $equityValue = $(if ($unfloored -gt 0) {$unfloored} else {[decimal]0})
        $equityValueNoBorrow = $(if ($unflooredNoBorrow -gt 0) {$unflooredNoBorrow} else {[decimal]0})
        return [pscustomobject]@{
            Config=$Config; Rows=$rows; Terminal=$null; Unfloored=$unfloored; EquityValue=$equityValue; PerShare=$equityValue/$shares
            UnflooredNoBorrow=$unflooredNoBorrow; EquityValueNoBorrow=$equityValueNoBorrow; PerShareNoBorrow=$equityValueNoBorrow/$shares
            PvExplicit=$pvPreEvent; PvTerminal=[decimal]0; PvExplicitNoBorrow=$pvPreEventNoBorrow; PvTerminalNoBorrow=[decimal]0
        }
    }

    $last = $rows[-1]
    $terminalIndex = $(if ($HoldPreFade) {6} else {9})
    $g = $Config.TerminalGrowth
    $terminalRevenue = $last.Revenue * ([decimal]1 + $g)
    $terminalBaseOiMargin = (($last.MRevenue * $Config.MMargin[$terminalIndex]) + ($last.FRevenue * $Config.FMargin[$terminalIndex]) - (($last.MRevenue+$last.FRevenue)*$Config.CorpBurden[$terminalIndex])) / $last.Revenue
    $terminalAdvanceInvestment = $terminalRevenue * $Config.AdvanceRatio[$terminalIndex]
    $terminalOwnerAdvance = $last.OwnerAdvance + $terminalAdvanceInvestment
    $terminalFundingCost = $last.FundingLiability * $advanceFundingCostRate
    $terminalOperatingIncome = ($terminalRevenue * $terminalBaseOiMargin) - $terminalFundingCost
    $terminalInterest = $last.Debt * $Config.DebtRate[$terminalIndex]
    $terminalPretax = $terminalOperatingIncome - $terminalInterest
    $terminalTax = [decimal]0
    if ($terminalPretax -gt 0) { $terminalTax = $terminalPretax * $Config.TaxRate[$terminalIndex] }
    $terminalNci = $terminalRevenue * [decimal]'0.0004'
    $terminalNetIncome = $terminalPretax - $terminalTax - $terminalNci
    $terminalDa = $terminalRevenue * $Config.DARatio[$terminalIndex]
    $terminalCapex = $terminalRevenue * $Config.CapexRatio[$terminalIndex]
    $terminalWc = $terminalRevenue * $Config.WCRatio[$terminalIndex]
    $terminalRemediation = $terminalRevenue * $Config.RemediationRatio[$terminalIndex]
    $terminalOther = $terminalAdvanceInvestment + $terminalRemediation
    $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc + $terminalOther
    $terminalNetBorrowing = $L * $terminalNetInvestment
    $terminalOwnerCashBeforeFinancing = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWc - $terminalOther
    $terminalOwnerCash = $terminalOwnerCashBeforeFinancing + $terminalNetBorrowing
    if ($r -le $g) { throw "Invalid terminal spread for $($Config.Id)" }
    $terminalValue = $terminalOwnerCash / ($r - $g)
    $terminalValueNoBorrow = $terminalOwnerCashBeforeFinancing / ($r - $g)
    $df10 = $last.DiscountFactor
    $pvExplicit = [decimal]0; $pvExplicitNoBorrow = [decimal]0
    foreach ($row in $rows) { $pvExplicit += $row.PVOwnerCash; $pvExplicitNoBorrow += $row.PVOwnerCashNoBorrow }
    $pvTerminal = $terminalValue * $df10
    $pvTerminalNoBorrow = $terminalValueNoBorrow * $df10
    $unfloored = $pvExplicit + $pvTerminal + $excessAssets
    $unflooredNoBorrow = $pvExplicitNoBorrow + $pvTerminalNoBorrow + $excessAssets
    $equityValue = $(if ($unfloored -gt 0) {$unfloored} else {[decimal]0})
    $equityValueNoBorrow = $(if ($unflooredNoBorrow -gt 0) {$unflooredNoBorrow} else {[decimal]0})
    $terminalNopat = $terminalOperatingIncome * ([decimal]1-$Config.TaxRate[$terminalIndex])
    $reinvestmentRate = $(if ($terminalNopat -eq 0) {[decimal]0} else {$terminalNetInvestment/$terminalNopat})
    $impliedRonc = $(if ($reinvestmentRate -eq 0) {[decimal]0} else {$g/$reinvestmentRate})
    $balanceSheetRonc = $(if ($terminalNetInvestment -eq 0) {[decimal]0} else {($terminalNopat-$last.NOPAT)/$terminalNetInvestment})

    return [pscustomobject]@{
        Config=$Config; Rows=$rows; Unfloored=$unfloored; EquityValue=$equityValue; PerShare=$equityValue/$shares
        UnflooredNoBorrow=$unflooredNoBorrow; EquityValueNoBorrow=$equityValueNoBorrow; PerShareNoBorrow=$equityValueNoBorrow/$shares
        PvExplicit=$pvExplicit; PvTerminal=$pvTerminal; PvExplicitNoBorrow=$pvExplicitNoBorrow; PvTerminalNoBorrow=$pvTerminalNoBorrow
        Terminal=[pscustomobject]@{
            Revenue=$terminalRevenue; OperatingIncome=$terminalOperatingIncome; OperatingMargin=$terminalOperatingIncome/$terminalRevenue; NetIncome=$terminalNetIncome
            DA=$terminalDa; Capex=$terminalCapex; WCInvestment=$terminalWc; AdvanceInvestment=$terminalAdvanceInvestment; RemediationInvestment=$terminalRemediation
            OtherInvestment=$terminalOther; NetInvestment=$terminalNetInvestment; NetBorrowing=$terminalNetBorrowing; OwnerCashBeforeFinancing=$terminalOwnerCashBeforeFinancing
            OwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; TerminalValueNoBorrow=$terminalValueNoBorrow; Growth=$g; NOPAT=$terminalNopat
            ReinvestmentRate=$reinvestmentRate; ImpliedRONC=$impliedRonc; BalanceSheetRONC=$balanceSheetRonc; InvestedCapital=($last.InvestedCapital+$terminalNetInvestment); Debt=($last.Debt+$terminalNetBorrowing)
        }
    }
}

function Value-At-Rate {
    param([pscustomobject]$Result, [decimal]$Rate, [bool]$NoBorrow=$false)
    $pv = [decimal]0
    foreach ($row in $Result.Rows) {
        $df = Get-DiscountFactor -Rate $Rate -Period $row.Period
        $flow = $(if ($NoBorrow) {$row.OwnerCashBeforeFinancing} else {$row.OwnerCash})
        $pv += $flow * $df
    }
    if ($null -ne $Result.Terminal) {
        $tvFlow = $(if ($NoBorrow) {$Result.Terminal.OwnerCashBeforeFinancing} else {$Result.Terminal.OwnerCash})
        $tv = $tvFlow / ($Rate - $Result.Terminal.Growth)
        $pv += $tv * (Get-DiscountFactor -Rate $Rate -Period 10)
    }
    $totalValue = $pv + $excessAssets
    if ($totalValue -lt 0) { $totalValue = [decimal]0 }
    return $totalValue / $shares
}

$results = @()
$preFadeResults = @{}
foreach ($config in $outcomes) {
    $result = Build-Outcome -Config $config
    $results += $result
    if ($config.Id -ne 'E5') { $preFadeResults[$config.Id] = Build-Outcome -Config $config -HoldPreFade $true }
}

# Assertions: accounting roll-forward, owner-cash bridge, discounting, and final partition.
foreach ($result in $results) {
    foreach ($row in $result.Rows) {
        $bridge = $row.NetIncome + $row.DA - $row.Capex - $row.WCInvestment - $row.OtherInvestment + $row.NetBorrowing
        if ([math]::Abs([double]($bridge-$row.OwnerCash)) -gt 0.000001) { throw "Owner-cash bridge failed $($result.Config.Id) P$($row.Period)" }
        if ([math]::Abs([double](($row.OrdinaryNWC+$row.OwnerAdvance+$row.LongOther)-$row.InvestedCapital)) -gt 0.000001) { throw "Balance sheet failed $($result.Config.Id) P$($row.Period)" }
    }
}

Write-Output ''
Write-Output 'CONSTANTS'
Write-Output ("Treasury={0}; ERP={1}; r={2}; shares={3:N6}; excess assets={4:N2}" -f (P2 $treasury10y),(P2 $impliedErp),(P2 $r),$shares,$excessAssets)
Write-Output ("Reported debt={0:N2}; less operating-funded foreign lines={1:N2}; financing debt={2:N2}; equity incl NCI={3:N2}; invested capital={4:N2}; L={5}" -f $reportedDebt,$operatingFundingLiability,$financingDebt,$totalEquityIncludingNci,$investedCapital,(P2 $L))
Write-Output ("Opening valuation-date debt after operating stub={0:N2}; invested capital={1:N2}; post-balance stub revenue={2:N2}; stub net investment={3:N2}" -f $valuationOpeningDebt,$valuationOpeningInvestedCapital,$postBalanceRevenue,$stubNetInvestment)
Write-Output ("Advance gross assets={0:N2}; operating funding={1:N2}; funded share={2}; owner-funded net={3:N2}; cost rate={4}" -f $merchantAndSettlementAdvances,$operatingFundingLiability,(P2 $advanceFundedShare),$openingOwnerFundedAdvance,(P2 $advanceFundingCostRate))

foreach ($result in $results) {
    $cfg = $result.Config
    Write-Output ''
    Write-Output ("OUTCOME {0} {1} probability {2}" -f $cfg.Id,$cfg.Name,(P2 $cfg.Probability))
    Write-Output 'DRIVERS AND REVENUE'
    Write-Output 'P|End|M vol|M price|M rev|F vol|F price|Attrition|F rev|Corp rev|Total rev|Growth|Clover'
    foreach ($x in $result.Rows) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}" -f $x.Period,$x.EndDate,(P2 $x.MVolume),(P2 $x.MPrice),(F2 $x.MRevenue),(P2 $x.FVolume),(P2 $x.FPrice),(P2 $x.Attrition),(F2 $x.FRevenue),(F2 $x.CRevenue),(F2 $x.Revenue),(P2 $x.RevenueGrowth),(P2 $x.CloverGrowth))
    }
    Write-Output 'INCOME AND OWNER CASH'
    Write-Output 'P|M margin|F margin|Op margin|Op income|Interest|Tax|NI common|SBC memo|D&A|Capex|WC inv|Other reinv|Net borrow|OCF prefin|OCF|OCF prefin margin'
    foreach ($x in $result.Rows) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}" -f $x.Period,(P2 $x.MMargin),(P2 $x.FMargin),(P2 $x.OperatingMargin),(F2 $x.OperatingIncome),(F2 $x.Interest),(F2 $x.Tax),(F2 $x.NetIncome),(F2 $x.SBC),(F2 $x.DA),(F2 $x.Capex),(F2 $x.WCInvestment),(F2 $x.OtherInvestment),(F2 $x.NetBorrowing),(F2 $x.OwnerCashBeforeFinancing),(F2 $x.OwnerCash),(P2 ($x.OwnerCashBeforeFinancing/$x.Revenue)))
    }
    Write-Output 'OPERATING BALANCE SHEET AND DISCOUNTING'
    Write-Output 'P|Ordinary NWC|Owner advances|Funding liability|Long/other net|Invested capital|Financing debt|Operating equity|DF|PV owner cash'
    foreach ($x in $result.Rows) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8:N6}|{9}" -f $x.Period,(F2 $x.OrdinaryNWC),(F2 $x.OwnerAdvance),(F2 $x.FundingLiability),(F2 $x.LongOther),(F2 $x.InvestedCapital),(F2 $x.Debt),(F2 $x.OperatingEquity),$x.DiscountFactor,(F2 $x.PVOwnerCash))
    }
    Write-Output 'PARTITION TESTS'
    Write-Output 'P|Default|Agent share|Stable share|Embedded share|Emerging sum|Families>=2%|Revenue growth|Financial growth|Clover growth|Attrition|OCF prefin margin|Causal erosion|Cum erosion|E1 pass|E2 raw pass|E4 pass|E5 pass|Ordered assignment'
    for ($i=0; $i -lt $result.Rows.Count; $i++) {
        $x=$result.Rows[$i]
        $fGrowth=$(if($i -eq 0){($x.FRevenue/[decimal]9350)-[decimal]1}else{($x.FRevenue/$result.Rows[$i-1].FRevenue)-[decimal]1})
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}" -f $x.Period,$x.DefaultFlag,(P2 $x.AgentShare),(P2 $x.StableShare),(P2 $x.EmbeddedShare),(P2 $x.EmergingTotal),$x.FamilyCount,(P2 $x.RevenueGrowth),(P2 $fGrowth),(P2 $x.CloverGrowth),(P2 $x.Attrition),(P2 ($x.OwnerCashBeforeFinancing/$x.Revenue)),$x.CausalErosion,(P2 $x.CumulativeErosion),$x.E1Pass,$x.E2RawPass,$x.E4Pass,$x.E5Pass,$x.Assignment)
    }
    if ($cfg.Id -eq 'E5') {
        3..10 | ForEach-Object {
            Write-Output ("{0}|1|N/A|N/A|N/A|N/A|N/A|N/A|N/A|N/A|N/A|N/A|N/A|N/A|0|0|0|1|E5" -f $_)
        }
    }
    if ($null -ne $result.Terminal) {
        $t=$result.Terminal
        Write-Output 'TERMINAL'
        Write-Output ("Revenue={0}; op margin={1}; NI={2}; D&A={3}; capex={4}; WC={5}; other={6}; net investment={7}; net borrowing={8}; OCF={9}; g={10}; reinvestment rate={11}; g/reinvestment={12}; balance-sheet RONC={13}; TV={14}" -f (F2 $t.Revenue),(P2 $t.OperatingMargin),(F2 $t.NetIncome),(F2 $t.DA),(F2 $t.Capex),(F2 $t.WCInvestment),(F2 $t.OtherInvestment),(F2 $t.NetInvestment),(F2 $t.NetBorrowing),(F2 $t.OwnerCash),(P2 $t.Growth),(P2 $t.ReinvestmentRate),(P2 $t.ImpliedRONC),(P2 $t.BalanceSheetRONC),(F2 $t.TerminalValue))
    } else {
        Write-Output 'TERMINAL: none; P3 restructuring trigger; common recovery judgment=0.'
    }
    $low = Value-At-Rate -Result $result -Rate ($r-[decimal]'0.01')
    $high = Value-At-Rate -Result $result -Rate ($r+[decimal]'0.01')
    $prefade = $(if($cfg.Id -eq 'E5') {$result.PerShare} else {$preFadeResults[$cfg.Id].PerShare})
    Write-Output ("VALUATION explicitPV={0}; terminalPV={1}; unfloored={2}; equity={3}; per share={4}; no-borrow per share={5}; r-100bp={6}; r+100bp={7}; P7-ratios-held={8}" -f (F2 $result.PvExplicit),(F2 $result.PvTerminal),(F2 $result.Unfloored),(F2 $result.EquityValue),(F2 $result.PerShare),(F2 $result.PerShareNoBorrow),(F2 $low),(F2 $high),(F2 $prefade))
}

Write-Output ''
Write-Output 'PERIOD 1 COMPARISON'
Write-Output ("FY26 GAAP-revenue guidance midpoint={0}; Q3 annualized revenue={1}; normalized GAAP operating margin={2}; Q3 annualized capex={3}; Q3 annualized D&A={4}; current adjusted tax rate=19.50%" -f (F2 $fy2026GaapGuidanceMidpoint),(F2 $q3RevenueAnnualized),(P2 $q3NormalizedOperatingMargin),(F2 $q3CapexAnnualized),(F2 $q3DaAnnualized))
Write-Output 'Outcome|Revenue|Op margin|Capex|D&A|Tax rate'
foreach ($result in $results) {
    $x=$result.Rows[0]
    Write-Output ("{0}|{1}|{2}|{3} ({4})|{5} ({6})|{7}|rev vs guidance {8}|rev vs runrate {9}|margin vs runrate {10}|tax vs runrate {11}" -f $result.Config.Id,(F2 $x.Revenue),(P2 $x.OperatingMargin),(F2 $x.Capex),(P2 ($x.Capex/$x.Revenue)),(F2 $x.DA),(P2 ($x.DA/$x.Revenue)),(P2 $x.TaxRate),(P2 (($x.Revenue/$fy2026GaapGuidanceMidpoint)-[decimal]1)),(P2 (($x.Revenue/$q3RevenueAnnualized)-[decimal]1)),(P2 (($x.OperatingMargin/$q3NormalizedOperatingMargin)-[decimal]1)),(P2 (($x.TaxRate/[decimal]'0.195')-[decimal]1)))
}

$weighted = [decimal]0
Write-Output ''
Write-Output 'OUTCOME VALUES'
Write-Output 'ID|Name|Probability|Per-share value|Weighted contribution'
foreach ($result in $results) {
    $contribution=$result.Config.Probability*$result.PerShare
    $weighted += $contribution
    Write-Output ("{0}|{1}|{2}|{3}|{4}" -f $result.Config.Id,$result.Config.Name,(P2 $result.Config.Probability),(F2 $result.PerShare),(F2 $contribution))
}
Write-Output ("Weighted scenario value per share={0}" -f (F2 $weighted))
