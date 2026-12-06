# JPM model-stage DCF. All financial statement amounts are USD millions except per-share values.
# Percentages are decimals. Sourced and judgment inputs are declared before calculations.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Common constants and latest balance-sheet inputs.
$valuationDate = [datetime]'2026-11-09'
$treasury10Y = [decimal]0.0488
$impliedErp = [decimal]0.0441
$r = $treasury10Y + $impliedErp
$shares = [decimal]2660.009509
$excessAssets = [decimal]0
$openingAssets = [decimal]5091545
$openingRwa = [decimal]2177516
$openingCommonEquity = [decimal]351360
$openingPreferredEquity = [decimal]21008
$openingTotalEquity = $openingCommonEquity + $openingPreferredEquity
$openingDebt = [decimal]71339 + [decimal]460160 # short-term borrowings plus long-term debt; VIE funding is operating.
$openingInvestedCapital = $openingDebt + $openingTotalEquity
$L = $openingDebt / $openingInvestedCapital
$investedCapitalPerRwa = $openingInvestedCapital / $openingRwa
$assetsPerRwa = $openingAssets / $openingRwa
$operatingFundingShare = [decimal]1 - ($investedCapitalPerRwa / $assetsPerRwa)

# Latest-quarter annualized, significant-item-normalized managed segment run rates.
$openingCcbDeposits = [decimal]1079000
$openingDepositMargin = [decimal]0.0278
$openingCardLoans = [decimal]252697
$openingCardRevenueRate = [decimal]0.1076
$openingCcbRevenue = [decimal]84684
$openingDepositRevenue = $openingCcbDeposits * $openingDepositMargin
$openingCardRevenue = $openingCardLoans * $openingCardRevenueRate
$openingOtherCcbRevenue = $openingCcbRevenue - $openingDepositRevenue - $openingCardRevenue
$openingWholesaleLoans = [decimal]938842
$openingCibRevenue = [decimal]90936
$openingAum = [decimal]5200000
$openingAwmRevenue = [decimal]27636
$openingCorpRevenue = [decimal]3004 # Q3 Corporate revenue plus the $658m securities loss, annualized.
# Q3 managed FTE adjustment was $735m; use its share of normalized managed revenue.
$fteAdjustmentRate = [decimal]0.01425
$openingTotalLoans = [decimal]1584641
$openingOtherLoans = $openingTotalLoans - $openingCardLoans - $openingWholesaleLoans
$openingTce = [decimal]299622.4 # 2,660m diluted shares times Q3 tangible book value per share of $112.64.
$workingCapitalShareOfRevenueChange = [decimal]0.05

function D([string]$x) { return [decimal]$x }
function A([string]$csv) { return @($csv.Split(',') | ForEach-Object { [decimal]$_.Trim() }) }

function New-Config {
    param(
        [string]$Id,[string]$Name,[decimal]$Probability,
        [decimal[]]$DepositGrowth,[decimal[]]$DepositMargin,[decimal[]]$CardGrowth,[decimal[]]$CardRate,
        [decimal[]]$OtherCcbGrowth,[decimal[]]$WholesaleLoanGrowth,[decimal[]]$CibActivityGrowth,
        [decimal[]]$AumGrowth,[decimal[]]$AwmYield,[decimal[]]$CorpGrowth,[decimal[]]$OtherLoanGrowth,
        [decimal[]]$RwaGrowth,[decimal[]]$ExpenseRatio,[decimal[]]$ProvisionRate,[decimal[]]$OtherLossRatio,
        [decimal[]]$TaxRate,[decimal[]]$DaRatio,[decimal[]]$CapexRatio,[decimal[]]$DebtRate,
        [decimal]$TerminalGrowth,[int]$ResolutionYear
    )
    return [pscustomobject]@{
        Id=$Id;Name=$Name;Probability=$Probability;DepositGrowth=$DepositGrowth;DepositMargin=$DepositMargin;
        CardGrowth=$CardGrowth;CardRate=$CardRate;OtherCcbGrowth=$OtherCcbGrowth;
        WholesaleLoanGrowth=$WholesaleLoanGrowth;CibActivityGrowth=$CibActivityGrowth;AumGrowth=$AumGrowth;
        AwmYield=$AwmYield;CorpGrowth=$CorpGrowth;OtherLoanGrowth=$OtherLoanGrowth;RwaGrowth=$RwaGrowth;
        ExpenseRatio=$ExpenseRatio;ProvisionRate=$ProvisionRate;OtherLossRatio=$OtherLossRatio;
        TaxRate=$TaxRate;DaRatio=$DaRatio;CapexRatio=$CapexRatio;DebtRate=$DebtRate;
        TerminalGrowth=$TerminalGrowth;ResolutionYear=$ResolutionYear
    }
}

$configs = @(
    (New-Config 'O1' 'Investment flywheel' (D '0.30') `
        (A '0.040,0.040,0.040,0.038,0.035,0.032,0.030,0.030,0.028,0.028') `
        (A '0.0290,0.0295,0.0290,0.0285,0.0280,0.0275,0.0270,0.0265,0.0260,0.0255') `
        (A '0.080,0.100,0.070,0.060,0.050,0.045,0.040,0.035,0.030,0.030') `
        (A '0.1080,0.1070,0.1060,0.1050,0.1040,0.1030,0.1025,0.1020,0.1015,0.1010') `
        (A '0.050,0.050,0.050,0.045,0.040,0.038,0.035,0.032,0.030,0.030') `
        (A '0.080,0.070,0.060,0.055,0.050,0.045,0.040,0.035,0.032,0.030') `
        (A '0.070,0.065,0.060,0.055,0.050,0.045,0.040,0.035,0.032,0.030') `
        (A '0.090,0.085,0.080,0.070,0.065,0.060,0.050,0.045,0.040,0.035') `
        (A '0.00532,0.00532,0.00530,0.00528,0.00525,0.00522,0.00518,0.00515,0.00512,0.00510') `
        (A '0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025') `
        (A '0.040,0.040,0.038,0.035,0.032,0.030,0.030,0.028,0.028,0.028') `
        (A '0.080,0.070,0.060,0.055,0.050,0.045,0.040,0.035,0.032,0.030') `
        (A '0.515,0.515,0.515,0.515,0.520,0.525,0.530,0.530,0.530,0.530') `
        (A '0.0080,0.0080,0.0082,0.0085,0.0087,0.0090,0.0090,0.0090,0.0090,0.0090') `
        (A '0,0,0,0,0,0,0,0,0,0') `
        (A '0.205,0.205,0.205,0.205,0.205,0.205,0.205,0.205,0.205,0.205') `
        (A '0.0490,0.0490,0.0485,0.0480,0.0475,0.0470,0.0465,0.0460,0.0455,0.0450') `
        (A '0.0520,0.0520,0.0515,0.0510,0.0505,0.0500,0.0495,0.0490,0.0485,0.0480') `
        (A '0.0480,0.0490,0.0500,0.0500,0.0490,0.0480,0.0480,0.0475,0.0475,0.0475') `
        (D '0.030') 0),
    (New-Config 'O2' 'Franchise compounding' (D '0.47') `
        (A '0.030,0.028,0.026,0.025,0.025,0.025,0.025,0.025,0.025,0.025') `
        (A '0.0285,0.0280,0.0275,0.0270,0.0265,0.0260,0.0255,0.0250,0.0245,0.0240') `
        (A '0.060,0.070,0.050,0.045,0.040,0.035,0.032,0.030,0.028,0.028') `
        (A '0.1070,0.1060,0.1050,0.1040,0.1030,0.1020,0.1015,0.1010,0.1005,0.1000') `
        (A '0.040,0.040,0.035,0.032,0.030,0.030,0.028,0.028,0.028,0.028') `
        (A '0.050,0.045,0.042,0.040,0.038,0.035,0.032,0.030,0.028,0.028') `
        (A '0.045,0.042,0.040,0.038,0.035,0.032,0.030,0.028,0.028,0.028') `
        (A '0.070,0.065,0.060,0.055,0.050,0.045,0.040,0.035,0.032,0.030') `
        (A '0.00532,0.00530,0.00528,0.00525,0.00522,0.00518,0.00515,0.00512,0.00510,0.00508') `
        (A '0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020') `
        (A '0.030,0.030,0.028,0.028,0.026,0.025,0.025,0.025,0.025,0.025') `
        (A '0.055,0.050,0.045,0.040,0.036,0.033,0.030,0.030,0.028,0.028') `
        (A '0.528,0.535,0.540,0.545,0.550,0.550,0.550,0.550,0.550,0.550') `
        (A '0.0085,0.0087,0.0090,0.0092,0.0095,0.0095,0.0095,0.0095,0.0095,0.0095') `
        (A '0,0,0,0,0,0,0,0,0,0') `
        (A '0.210,0.210,0.210,0.210,0.210,0.210,0.210,0.210,0.210,0.210') `
        (A '0.0490,0.0490,0.0485,0.0480,0.0475,0.0470,0.0465,0.0460,0.0455,0.0450') `
        (A '0.0520,0.0520,0.0515,0.0510,0.0505,0.0500,0.0495,0.0490,0.0485,0.0480') `
        (A '0.0480,0.0490,0.0500,0.0500,0.0490,0.0480,0.0480,0.0475,0.0475,0.0475') `
        (D '0.028') 0),
    (New-Config 'O3' 'Moat erosion' (D '0.12') `
        (A '-0.010,-0.010,-0.012,-0.015,-0.015,-0.015,-0.012,-0.010,-0.010,-0.010') `
        (A '0.0265,0.0255,0.0245,0.0235,0.0225,0.0215,0.0205,0.0195,0.0185,0.0180') `
        (A '0.020,0.020,0,-0.010,-0.010,-0.010,0,0.005,0.010,0.010') `
        (A '0.1040,0.1010,0.0980,0.0950,0.0920,0.0900,0.0880,0.0870,0.0860,0.0850') `
        (A '0,-0.010,-0.010,-0.015,-0.015,-0.012,-0.010,-0.005,0,0.010') `
        (A '0.010,0,-0.010,-0.015,-0.015,-0.012,-0.010,-0.005,0,0.010') `
        (A '0,-0.010,-0.015,-0.020,-0.020,-0.015,-0.010,-0.005,0,0.010') `
        (A '0.030,0.010,0,-0.010,-0.010,-0.005,0,0.005,0.010,0.010') `
        (A '0.00520,0.00510,0.00500,0.00490,0.00480,0.00470,0.00465,0.00460,0.00455,0.00450') `
        (A '0,0,0,0,0,0,0,0,0,0') `
        (A '0.010,0,-0.010,-0.010,-0.010,-0.005,0,0,0.005,0.010') `
        (A '0.020,0.010,0,-0.010,-0.010,-0.005,0,0.005,0.010,0.010') `
        (A '0.570,0.580,0.590,0.600,0.610,0.620,0.625,0.630,0.630,0.630') `
        (A '0.0100,0.0105,0.0110,0.0115,0.0120,0.0125,0.0130,0.0130,0.0130,0.0130') `
        (A '0.005,0.005,0.0075,0.0075,0.010,0.010,0.010,0.010,0.010,0.010') `
        (A '0.210,0.210,0.210,0.210,0.210,0.210,0.210,0.210,0.210,0.210') `
        (A '0.0500,0.0500,0.0500,0.0500,0.0500,0.0500,0.0500,0.0500,0.0500,0.0500') `
        (A '0.0530,0.0530,0.0530,0.0525,0.0525,0.0520,0.0520,0.0515,0.0515,0.0510') `
        (A '0.0530,0.0540,0.0550,0.0560,0.0570,0.0580,0.0580,0.0570,0.0560,0.0550') `
        (D '0.010') 0),
    (New-Config 'O4' 'Capital reset' (D '0.10') `
        (A '0.020,0.040,0.030,0.030,0.030,0.028,0.028,0.026,0.025,0.025') `
        (A '0.0265,0.0250,0.0260,0.0265,0.0265,0.0260,0.0255,0.0250,0.0245,0.0240') `
        (A '-0.030,-0.050,0.020,0.050,0.050,0.040,0.035,0.030,0.025,0.025') `
        (A '0.1000,0.0950,0.1000,0.1030,0.1030,0.1020,0.1015,0.1010,0.1005,0.1000') `
        (A '-0.030,-0.030,0.010,0.030,0.030,0.028,0.028,0.025,0.025,0.025') `
        (A '-0.030,-0.050,0,0.030,0.040,0.035,0.030,0.028,0.025,0.025') `
        (A '-0.080,-0.100,0.020,0.060,0.050,0.040,0.035,0.030,0.025,0.025') `
        (A '-0.050,-0.080,0.040,0.080,0.070,0.055,0.045,0.038,0.032,0.028') `
        (A '0.00510,0.00500,0.00505,0.00512,0.00515,0.00515,0.00512,0.00510,0.00508,0.00505') `
        (A '-0.050,-0.050,0,0.020,0.020,0.020,0.020,0.020,0.020,0.020') `
        (A '-0.020,-0.030,0.010,0.030,0.035,0.030,0.028,0.026,0.025,0.025') `
        (A '0.060,0.040,-0.020,0.060,0.050,0.040,0.035,0.030,0.025,0.020') `
        (A '0.660,0.650,0.600,0.580,0.570,0.560,0.560,0.560,0.560,0.560') `
        (A '0.0320,0.0300,0.0150,0.0110,0.0100,0.0095,0.0095,0.0095,0.0095,0.0095') `
        (A '0.150,0.120,0.025,0.010,0.005,0,0,0,0,0') `
        (A '0.150,0.150,0.180,0.200,0.205,0.210,0.210,0.210,0.210,0.210') `
        (A '0.0480,0.0470,0.0470,0.0480,0.0485,0.0485,0.0480,0.0470,0.0460,0.0450') `
        (A '0.0520,0.0500,0.0500,0.0510,0.0515,0.0515,0.0510,0.0500,0.0490,0.0480') `
        (A '0.0600,0.0650,0.0600,0.0550,0.0520,0.0500,0.0490,0.0480,0.0480,0.0480') `
        (D '0.020') 0),
    (New-Config 'O5' 'Resolution event' (D '0.01') `
        (A '-0.020,-0.080,-0.200,0,0,0,0,0,0,0') `
        (A '0.0260,0.0220,0.0150,0,0,0,0,0,0,0') `
        (A '-0.050,-0.150,-0.300,0,0,0,0,0,0,0') `
        (A '0.0980,0.0850,0.0600,0,0,0,0,0,0,0') `
        (A '-0.050,-0.100,-0.300,0,0,0,0,0,0,0') `
        (A '-0.080,-0.150,-0.400,0,0,0,0,0,0,0') `
        (A '-0.120,-0.200,-0.500,0,0,0,0,0,0,0') `
        (A '-0.100,-0.200,-0.500,0,0,0,0,0,0,0') `
        (A '0.00490,0.00450,0.00350,0,0,0,0,0,0,0') `
        (A '-0.100,-0.200,-0.500,0,0,0,0,0,0,0') `
        (A '-0.050,-0.100,-0.300,0,0,0,0,0,0,0') `
        (A '0.080,0.120,0.300,0,0,0,0,0,0,0') `
        (A '0.680,0.750,0.900,0,0,0,0,0,0,0') `
        (A '0.040,0.080,0.200,0,0,0,0,0,0,0') `
        (A '0.180,0.300,0.700,0,0,0,0,0,0,0') `
        (A '0.100,0.050,0,0,0,0,0,0,0,0') `
        (A '0.0470,0.0450,0.0400,0,0,0,0,0,0,0') `
        (A '0.0500,0.0480,0.0420,0,0,0,0,0,0,0') `
        (A '0.070,0.100,0.150,0,0,0,0,0,0,0') `
        (D '0') 3)
)

function Invoke-Outcome {
    param($Config)
    $rows = @()
    $dep = $openingCcbDeposits; $card = $openingCardLoans; $otherCcb = $openingOtherCcbRevenue
    $wholesale = $openingWholesaleLoans; $cibRevenue = $openingCibRevenue; $aum = $openingAum
    $corp = $openingCorpRevenue; $otherLoans = $openingOtherLoans; $rwa = $openingRwa
    $debt = $openingDebt; $commonEquity = $openingCommonEquity; $tce = $openingTce
    $previousRevenue = (($openingCcbRevenue + $openingCibRevenue + $openingAwmRevenue + $openingCorpRevenue) * ([decimal]1-$fteAdjustmentRate))
    $previousTotalLoans = $openingTotalLoans
    $discountFactor = [decimal]1
    $pvExplicit = [decimal]0; $pvExplicitNoBorrow = [decimal]0

    for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        $endDate = $valuationDate.AddYears($period)
        if ($Config.ResolutionYear -gt 0 -and $period -gt $Config.ResolutionYear) {
            $row = [pscustomobject]@{Period=$period;EndDate=$endDate;DepositBalance=[decimal]0;DepositMargin=[decimal]0;CardLoans=[decimal]0;CardRate=[decimal]0;CcbRevenue=[decimal]0;WholesaleLoans=[decimal]0;CibRevenue=[decimal]0;Aum=[decimal]0;AwmRevenue=[decimal]0;CorpRevenue=[decimal]0;ReportedRevenue=[decimal]0;DebtOpening=$debt;DebtRate=[decimal]0;DebtInterest=[decimal]0;GrossRevenue=[decimal]0;Expense=[decimal]0;Provision=[decimal]0;OtherLoss=[decimal]0;Pretax=[decimal]0;Tax=[decimal]0;PreferredDividend=[decimal]0;CommonNetIncome=[decimal]0;CommonNIMargin=[decimal]0;DA=[decimal]0;Capex=[decimal]0;WorkingCapital=[decimal]0;OtherReinvestment=[decimal]0;NetInvestment=[decimal]0;NetBorrowing=[decimal]0;OwnerCash=[decimal]0;OwnerCashNoBorrow=[decimal]0;Rwa=[decimal]0;TotalAssets=[decimal]0;OperatingLiabilities=[decimal]0;DebtEnd=[decimal]0;CommonEquityEnd=[decimal]0;InvestedCapitalEnd=[decimal]0;TceEnd=[decimal]0;Rotce=[decimal]0;ProvisionLossRate=[decimal]0;DiscountFactor=[decimal]0;PvOwnerCash=[decimal]0}
            $rows += $row
            continue
        }

        $dep = $dep * ([decimal]1 + $Config.DepositGrowth[$i])
        $depositRevenue = $dep * $Config.DepositMargin[$i]
        $card = $card * ([decimal]1 + $Config.CardGrowth[$i])
        $cardRevenue = $card * $Config.CardRate[$i]
        $otherCcb = $otherCcb * ([decimal]1 + $Config.OtherCcbGrowth[$i])
        $ccbRevenue = $depositRevenue + $cardRevenue + $otherCcb
        $wholesale = $wholesale * ([decimal]1 + $Config.WholesaleLoanGrowth[$i])
        $cibCompositeGrowth = ([decimal]0.35 * $Config.WholesaleLoanGrowth[$i]) + ([decimal]0.65 * $Config.CibActivityGrowth[$i])
        $cibRevenue = $cibRevenue * ([decimal]1 + $cibCompositeGrowth)
        $aum = $aum * ([decimal]1 + $Config.AumGrowth[$i])
        $awmRevenue = $aum * $Config.AwmYield[$i]
        $corp = $corp * ([decimal]1 + $Config.CorpGrowth[$i])
        $managedRevenue = $ccbRevenue + $cibRevenue + $awmRevenue + $corp
        $reportedRevenue = $managedRevenue * ([decimal]1-$fteAdjustmentRate)

        $otherLoans = $otherLoans * ([decimal]1 + $Config.OtherLoanGrowth[$i])
        $totalLoans = $card + $wholesale + $otherLoans
        $averageLoans = ($previousTotalLoans + $totalLoans) / [decimal]2
        $debtInterest = $debt * $Config.DebtRate[$i]
        $grossRevenue = $reportedRevenue + $debtInterest
        $expense = $reportedRevenue * $Config.ExpenseRatio[$i]
        $provision = $averageLoans * $Config.ProvisionRate[$i]
        $otherLoss = $reportedRevenue * $Config.OtherLossRatio[$i]
        $pretax = $grossRevenue - $expense - $provision - $otherLoss - $debtInterest
        $tax = $pretax * $Config.TaxRate[$i]
        $preferredDividend = if ($period -le $Config.ResolutionYear -or $Config.ResolutionYear -eq 0) { [decimal]1452 * [decimal]([math]::Pow(1.02,$period-1)) } else { [decimal]0 }
        $commonNetIncome = $pretax - $tax - $preferredDividend

        $previousRwa = $rwa
        $rwa = $rwa * ([decimal]1 + $Config.RwaGrowth[$i])
        $netInvestment = ($rwa - $previousRwa) * $investedCapitalPerRwa
        $da = $reportedRevenue * $Config.DaRatio[$i]
        $capex = $reportedRevenue * $Config.CapexRatio[$i]
        $workingCapital = ($reportedRevenue - $previousRevenue) * $workingCapitalShareOfRevenueChange
        $otherReinvestment = $netInvestment - ($capex - $da) - $workingCapital
        # O5 loses ordinary market access as non-viability approaches: 25% lender funding in P1, none thereafter.
        # O1-O4 retain the latest balance-sheet lender share because no outcome-specific facility/covenant evidence
        # supports a different share. Owners fund the residual without a modeled share-count change, per policy.
        $borrowingShare = if($Config.Id-eq'O5'){if($period-eq 1){[decimal]0.25}else{[decimal]0}}else{$L}
        $netBorrowing = $borrowingShare * $netInvestment
        $ownerCash = $commonNetIncome + $da - $capex - $workingCapital - $otherReinvestment + $netBorrowing
        $ownerCashNoBorrow = $commonNetIncome + $da - $capex - $workingCapital - $otherReinvestment

        $debtEnd = $debt + $netBorrowing
        $ownerInvestment = $netInvestment - $netBorrowing
        $commonEquityEnd = $commonEquity + $ownerInvestment
        $investedCapitalEnd = $debtEnd + $commonEquityEnd + $openingPreferredEquity
        $tceEnd = $tce + $ownerInvestment
        $totalAssets = $rwa * $assetsPerRwa
        $operatingLiabilities = $totalAssets - $debtEnd - $commonEquityEnd - $openingPreferredEquity
        $rotce = if (($tce+$tceEnd) -ne 0) { $commonNetIncome / (($tce+$tceEnd)/[decimal]2) } else { [decimal]0 }
        $commonMargin = if ($reportedRevenue -ne 0) { $commonNetIncome/$reportedRevenue } else { [decimal]0 }
        $provisionLossRate = if ($averageLoans -ne 0) { ($provision+$otherLoss)/$averageLoans } else { [decimal]0 }
        $discountFactor = $discountFactor * ([decimal]1+$r)
        $pvOwnerCash = $ownerCash / $discountFactor
        $pvExplicit += $pvOwnerCash
        $pvExplicitNoBorrow += $ownerCashNoBorrow / $discountFactor

        $row = [pscustomobject]@{Period=$period;EndDate=$endDate;DepositBalance=$dep;DepositMargin=$Config.DepositMargin[$i];CardLoans=$card;CardRate=$Config.CardRate[$i];CcbRevenue=$ccbRevenue;WholesaleLoans=$wholesale;CibRevenue=$cibRevenue;Aum=$aum;AwmRevenue=$awmRevenue;CorpRevenue=$corp;ReportedRevenue=$reportedRevenue;DebtOpening=$debt;DebtRate=$Config.DebtRate[$i];DebtInterest=$debtInterest;GrossRevenue=$grossRevenue;Expense=$expense;Provision=$provision;OtherLoss=$otherLoss;Pretax=$pretax;Tax=$tax;PreferredDividend=$preferredDividend;CommonNetIncome=$commonNetIncome;CommonNIMargin=$commonMargin;DA=$da;Capex=$capex;WorkingCapital=$workingCapital;OtherReinvestment=$otherReinvestment;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;OwnerCashNoBorrow=$ownerCashNoBorrow;Rwa=$rwa;TotalAssets=$totalAssets;OperatingLiabilities=$operatingLiabilities;DebtEnd=$debtEnd;CommonEquityEnd=$commonEquityEnd;InvestedCapitalEnd=$investedCapitalEnd;TceEnd=$tceEnd;Rotce=$rotce;ProvisionLossRate=$provisionLossRate;DiscountFactor=$discountFactor;PvOwnerCash=$pvOwnerCash}
        $rows += $row
        $previousRevenue=$reportedRevenue; $previousTotalLoans=$totalLoans; $debt=$debtEnd; $commonEquity=$commonEquityEnd; $tce=$tceEnd
    }

    $terminal = $null; $terminalValue=[decimal]0; $terminalPv=[decimal]0; $terminalValueNoBorrow=[decimal]0; $terminalPvNoBorrow=[decimal]0
    if ($Config.ResolutionYear -eq 0) {
        $p10=$rows[9]; $g=$Config.TerminalGrowth
        $terminalRevenue=$p10.ReportedRevenue*([decimal]1+$g)
        $terminalLoans=($p10.CardLoans+$p10.WholesaleLoans+$otherLoans)*([decimal]1+$g)
        $averageTerminalLoans=(($p10.CardLoans+$p10.WholesaleLoans+$otherLoans)+$terminalLoans)/[decimal]2
        $terminalExpense=$terminalRevenue*$Config.ExpenseRatio[9]
        $terminalProvision=$averageTerminalLoans*$Config.ProvisionRate[9]
        $terminalOtherLoss=$terminalRevenue*$Config.OtherLossRatio[9]
        $terminalDebtInterest=$p10.DebtEnd*$Config.DebtRate[9]
        $terminalGrossRevenue=$terminalRevenue+$terminalDebtInterest
        $terminalPretax=$terminalGrossRevenue-$terminalExpense-$terminalProvision-$terminalOtherLoss-$terminalDebtInterest
        $terminalTax=$terminalPretax*$Config.TaxRate[9]
        $terminalPreferredDividend=$p10.PreferredDividend*[decimal]1.02
        $terminalCommonNi=$terminalPretax-$terminalTax-$terminalPreferredDividend
        $terminalRwa=$p10.Rwa*([decimal]1+$g)
        $terminalNetInvestment=($terminalRwa-$p10.Rwa)*$investedCapitalPerRwa
        $terminalDa=$terminalRevenue*$Config.DaRatio[9]
        $terminalCapex=$terminalRevenue*$Config.CapexRatio[9]
        $terminalWc=($terminalRevenue-$p10.ReportedRevenue)*$workingCapitalShareOfRevenueChange
        $terminalOtherReinvestment=$terminalNetInvestment-($terminalCapex-$terminalDa)-$terminalWc
        $terminalNetBorrowing=$L*$terminalNetInvestment
        $terminalOwnerCash=$terminalCommonNi+$terminalDa-$terminalCapex-$terminalWc-$terminalOtherReinvestment+$terminalNetBorrowing
        $terminalOwnerCashNoBorrow=$terminalOwnerCash-$terminalNetBorrowing
        $terminalValue=$terminalOwnerCash/($r-$g)
        $terminalValueNoBorrow=$terminalOwnerCashNoBorrow/($r-$g)
        $terminalPv=$terminalValue/$rows[9].DiscountFactor
        $terminalPvNoBorrow=$terminalValueNoBorrow/$rows[9].DiscountFactor
        $ownerTerminalInvestment=([decimal]1-$L)*$terminalNetInvestment
        $terminalReinvestmentRate=if($terminalCommonNi-ne 0){$ownerTerminalInvestment/$terminalCommonNi}else{[decimal]0}
        $impliedRonic=if($terminalReinvestmentRate-ne 0){$g/$terminalReinvestmentRate}else{[decimal]0}
        $balanceSheetRonic=if($ownerTerminalInvestment-ne 0){($terminalCommonNi-$p10.CommonNetIncome)/$ownerTerminalInvestment}else{[decimal]0}
        $terminal=[pscustomobject]@{Growth=$g;Revenue=$terminalRevenue;Provision=$terminalProvision;OtherLoss=$terminalOtherLoss;CommonNI=$terminalCommonNi;CommonMargin=$terminalCommonNi/$terminalRevenue;DA=$terminalDa;Capex=$terminalCapex;WorkingCapital=$terminalWc;OtherReinvestment=$terminalOtherReinvestment;NetInvestment=$terminalNetInvestment;NetBorrowing=$terminalNetBorrowing;OwnerInvestment=$ownerTerminalInvestment;OwnerCash=$terminalOwnerCash;OwnerCashNoBorrow=$terminalOwnerCashNoBorrow;ReinvestmentRate=$terminalReinvestmentRate;ImpliedRonic=$impliedRonic;BalanceSheetRonic=$balanceSheetRonic;TerminalValue=$terminalValue;TerminalPv=$terminalPv}
    }

    $unflooredEquity=$pvExplicit+$terminalPv+$excessAssets
    $equityValue=if($unflooredEquity-gt 0){$unflooredEquity}else{[decimal]0}
    $perShare=$equityValue/$shares
    $unflooredNoBorrow=$pvExplicitNoBorrow+$terminalPvNoBorrow+$excessAssets
    $flooredNoBorrow=if($unflooredNoBorrow-gt 0){$unflooredNoBorrow}else{[decimal]0}
    $perShareNoBorrow=$flooredNoBorrow/$shares

    # Discount-rate sensitivities revalue the already forecast cash flows without changing assumptions.
    $rateValues=@{}
    foreach($testRate in @(($r-[decimal]0.01),$r,($r+[decimal]0.01))){
        $df=[decimal]1;$pv=[decimal]0
        foreach($row in $rows){if($row.Period-le 10){$df=$df*([decimal]1+$testRate);$pv+=$row.OwnerCash/$df}}
        if($null-ne$terminal){$pv+=($terminal.OwnerCash/($testRate-$terminal.Growth))/$df}
        $rateEquity=$pv+$excessAssets
        if($rateEquity-lt 0){$rateEquity=[decimal]0}
        $rateValues[$testRate.ToString('0.0000')]=($rateEquity/$shares)
    }

    # Hold P6 income-statement/reinvestment ratios through P7-P10 and terminal; segment revenues and RWA remain unchanged.
    $preFadePv=[decimal]0;$df2=[decimal]1;$previousRevenue2=(($openingCcbRevenue+$openingCibRevenue+$openingAwmRevenue+$openingCorpRevenue)*([decimal]1-$fteAdjustmentRate));$previousLoans2=$openingTotalLoans
    foreach($row in $rows){
        $idx=$row.Period-1;$useIdx=if($row.Period-gt 6){5}else{$idx}
        if($row.ReportedRevenue-eq 0){$ocf2=[decimal]0}else{
            $totalLoans2=$row.CardLoans+$row.WholesaleLoans+($openingOtherLoans) # overwritten below only for a sensitivity approximation
            $expense2=$row.ReportedRevenue*$Config.ExpenseRatio[$useIdx]
            $provision2=$row.Provision # keep scheduled loan-credit path; hold operating ratios only
            $loss2=$row.ReportedRevenue*$Config.OtherLossRatio[$useIdx]
            $pretax2=$row.ReportedRevenue-$expense2-$provision2-$loss2
            $ni2=$pretax2-($pretax2*$Config.TaxRate[$useIdx])-$row.PreferredDividend
            $ocf2=$ni2-(([decimal]1-$L)*$row.NetInvestment)
        }
        $df2=$df2*([decimal]1+$r);$preFadePv+=$ocf2/$df2
    }
    if($null-ne$terminal){
        $terminalExpense2=$terminal.Revenue*$Config.ExpenseRatio[5]
        $terminalProvision2=$terminal.Provision
        $terminalLoss2=$terminal.Revenue*$Config.OtherLossRatio[5]
        $terminalPretax2=$terminal.Revenue-$terminalExpense2-$terminalProvision2-$terminalLoss2
        $terminalNi2=$terminalPretax2-($terminalPretax2*$Config.TaxRate[5])-($rows[9].PreferredDividend*[decimal]1.02)
        $terminalOcf2=$terminalNi2-$terminal.OwnerInvestment
        $preFadePv+=($terminalOcf2/($r-$terminal.Growth))/$df2
    }
    if($preFadePv-lt 0){$preFadePv=[decimal]0}
    $preFadePerShare=$preFadePv/$shares

    return [pscustomobject]@{Config=$Config;Rows=$rows;Terminal=$terminal;PvExplicit=$pvExplicit;TerminalPv=$terminalPv;UnflooredEquity=$unflooredEquity;EquityValue=$equityValue;PerShare=$perShare;PerShareNoBorrow=$perShareNoBorrow;RateValues=$rateValues;PreFadePerShare=$preFadePerShare}
}

$results=@($configs|ForEach-Object{Invoke-Outcome $_})

# P1 calendar bridge: 52 days remaining in 4Q26 at the normalized Q3 run rate,
# then 273 days in 1Q-3Q27 and 40 days of 4Q27 at each outcome's implied 2027 run rate.
$normalizedQ3AnnualRevenue=[decimal]203320
$remainingQ4Days=[decimal]52;$nineMonths2027Days=[decimal]273;$stubQ4Days2027=[decimal]40;$daysInYear=[decimal]365
$period1Components=@()
foreach($result in $results){
    $stub2026=$normalizedQ3AnnualRevenue*$remainingQ4Days/$daysInYear
    $implied2027RunRate=($result.Rows[0].ReportedRevenue-$stub2026)*$daysInYear/($nineMonths2027Days+$stubQ4Days2027)
    $period1Components+=[pscustomobject]@{Id=$result.Config.Id;Stub2026=$stub2026;NineMonths2027=$implied2027RunRate*$nineMonths2027Days/$daysInYear;Stub2027=$implied2027RunRate*$stubQ4Days2027/$daysInYear;Implied2027RunRate=$implied2027RunRate;Period1Revenue=$result.Rows[0].ReportedRevenue}
}

# Observable partition-rule variables. These are explicit outcome assumptions, not sourced current facts.
$partition = @{
    O1=[pscustomobject]@{DepositShare=(A '11.30,11.55,11.80,12.00,12.15,12.30,12.45,12.55,12.65,12.75');CheckingGrowth=(A '0.035,0.035,0.032,0.030,0.028,0.025,0.025,0.023,0.022,0.022');CaptivityLosses=(A '0,0,0,0,0,0,0,0,0,0');ScaleFail=(A '0,0,0,0,0,0,0,0,0,0');Cet1=(A '0.140,0.138,0.137,0.137,0.136,0.136,0.135,0.135,0.135,0.135');DistributionRestricted=(A '0,0,0,0,0,0,0,0,0,0');Branch=(A '0,0,0,0,0,1,1,1,1,1');Apple=(A '0,0,0,0,0,1,1,1,1,1');Advisor=(A '0,0,1,1,1,1,1,1,1,1');Tech=(A '0,0,0,0,0,1,1,1,1,1');Resolution=(A '0,0,0,0,0,0,0,0,0,0')}
    O2=[pscustomobject]@{DepositShare=(A '11.20,11.30,11.35,11.40,11.45,11.45,11.50,11.50,11.50,11.50');CheckingGrowth=(A '0.025,0.025,0.022,0.020,0.020,0.018,0.018,0.018,0.018,0.018');CaptivityLosses=(A '0,0,0,0,0,0,0,0,0,0');ScaleFail=(A '0,0,0,0,0,0,0,0,0,0');Cet1=(A '0.140,0.139,0.138,0.138,0.137,0.137,0.136,0.136,0.135,0.135');DistributionRestricted=(A '0,0,0,0,0,0,0,0,0,0');Branch=(A '0,0,0,0,0,0,0,0,0,0');Apple=(A '0,0,0,0,0,0,0,0,0,0');Advisor=(A '0,0,1,1,1,1,1,1,1,1');Tech=(A '0,0,0,0,0,0,0,1,1,1');Resolution=(A '0,0,0,0,0,0,0,0,0,0')}
    O3=[pscustomobject]@{DepositShare=(A '11.00,10.70,10.30,9.90,9.60,9.40,9.30,9.20,9.10,9.00');CheckingGrowth=(A '0.010,0.005,0,-0.005,-0.010,-0.010,-0.010,-0.010,-0.010,-0.010');CaptivityLosses=(A '0,1,1,2,2,2,2,2,2,2');ScaleFail=(A '0,0,0,0,0,0,1,1,1,1');Cet1=(A '0.138,0.137,0.135,0.133,0.132,0.131,0.130,0.130,0.130,0.130');DistributionRestricted=(A '0,0,0,0,0,0,0,0,0,0');Branch=(A '0,0,0,0,0,0,0,0,0,0');Apple=(A '0,0,0,0,0,0,0,0,0,0');Advisor=(A '0,0,0,0,0,0,0,0,0,0');Tech=(A '0,0,0,0,0,0,0,0,0,0');Resolution=(A '0,0,0,0,0,0,0,0,0,0')}
    O4=[pscustomobject]@{DepositShare=(A '11.10,11.20,11.20,11.30,11.35,11.40,11.40,11.45,11.45,11.45');CheckingGrowth=(A '0.010,0.010,0.010,0.015,0.018,0.018,0.018,0.018,0.018,0.018');CaptivityLosses=(A '0,0,0,0,0,0,0,0,0,0');ScaleFail=(A '0,0,0,0,0,0,0,0,0,0');Cet1=(A '0.119,0.117,0.120,0.125,0.130,0.132,0.133,0.134,0.135,0.135');DistributionRestricted=(A '1,1,0,0,0,0,0,0,0,0');Branch=(A '0,0,0,0,0,0,0,0,0,0');Apple=(A '0,0,0,0,0,0,0,0,0,0');Advisor=(A '0,0,0,0,1,1,1,1,1,1');Tech=(A '0,0,0,0,0,0,1,1,1,1');Resolution=(A '0,0,0,0,0,0,0,0,0,0')}
    O5=[pscustomobject]@{DepositShare=(A '10.70,9.50,0,0,0,0,0,0,0,0');CheckingGrowth=(A '-0.020,-0.100,-1,0,0,0,0,0,0,0');CaptivityLosses=(A '1,2,3,0,0,0,0,0,0,0');ScaleFail=(A '0,1,1,0,0,0,0,0,0,0');Cet1=(A '0.110,0.080,0,0,0,0,0,0,0,0');DistributionRestricted=(A '1,1,1,0,0,0,0,0,0,0');Branch=(A '0,0,0,0,0,0,0,0,0,0');Apple=(A '0,0,0,0,0,0,0,0,0,0');Advisor=(A '0,0,0,0,0,0,0,0,0,0');Tech=(A '0,0,0,0,0,0,0,0,0,0');Resolution=(A '0,0,1,1,1,1,1,1,1,1')}
}

"KNOWN CALCULATION TEST: 100 / (1 + 10%) = {0:N6}; expected 90.909091" -f ([decimal]100/([decimal]1+[decimal]0.10))
"CONSTANTS"
"Treasury={0:P2}; ERP={1:P2}; r={2:P2}; shares={3:N6}; assets={4:N0}; debt={5:N0}; equity={6:N0}; IC={7:N0}; L={8:P6}; IC/RWA={9:P4}; operating-funding-share={10:P4}" -f $treasury10Y,$impliedErp,$r,$shares,$openingAssets,$openingDebt,$openingTotalEquity,$openingInvestedCapital,$L,$investedCapitalPerRwa,$operatingFundingShare
"PERIOD 1 COMPONENTS"
"ID|remaining 4Q26|1Q-3Q27|40 days 4Q27|implied 2027 run rate|P1 revenue"
foreach($x in $period1Components){"{0}|{1:N1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}"-f$x.Id,$x.Stub2026,$x.NineMonths2027,$x.Stub2027,$x.Implied2027RunRate,$x.Period1Revenue}

foreach($result in $results){
    ""
    "OUTCOME {0} {1} probability={2:P2}" -f $result.Config.Id,$result.Config.Name,$result.Config.Probability
    "P|End|Revenue|CCB|CIB|AWM|Corp|CommonNI|NI margin|D&A|Capex|WC|Other reinvest|Net borrow|Owner cash|OC no borrow|RWA|Debt|Common eq|ROTCE|Loss rate"
    foreach($x in $result.Rows){
        "{0}|{1:yyyy-MM-dd}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:P3}|{9:N1}|{10:N1}|{11:N1}|{12:N1}|{13:N1}|{14:N1}|{15:N1}|{16:N1}|{17:N1}|{18:N1}|{19:P2}|{20:P2}" -f $x.Period,$x.EndDate,$x.ReportedRevenue,$x.CcbRevenue,$x.CibRevenue,$x.AwmRevenue,$x.CorpRevenue,$x.CommonNetIncome,$x.CommonNIMargin,$x.DA,$x.Capex,$x.WorkingCapital,$x.OtherReinvestment,$x.NetBorrowing,$x.OwnerCash,$x.OwnerCashNoBorrow,$x.Rwa,$x.DebtEnd,$x.CommonEquityEnd,$x.Rotce,$x.ProvisionLossRate
    }
    if($null-ne$result.Terminal){
        $t=$result.Terminal
        "TERMINAL: g={0:P2}; revenue={1:N1}; commonNI={2:N1}; margin={3:P3}; DA={4:N1}; capex={5:N1}; WC={6:N1}; other reinvest={7:N1}; net investment={8:N1}; net borrowing={9:N1}; owner cash={10:N1}; reinvest rate={11:P2}; implied RONIC={12:P2}; BS RONIC={13:P2}; TV={14:N1}; PVTV={15:N1}" -f $t.Growth,$t.Revenue,$t.CommonNI,$t.CommonMargin,$t.DA,$t.Capex,$t.WorkingCapital,$t.OtherReinvestment,$t.NetInvestment,$t.NetBorrowing,$t.OwnerCash,$t.ReinvestmentRate,$t.ImpliedRonic,$t.BalanceSheetRonic,$t.TerminalValue,$t.TerminalPv
    }
    $lowRateKey=($r-[decimal]0.01).ToString('0.0000');$baseRateKey=$r.ToString('0.0000');$highRateKey=($r+[decimal]0.01).ToString('0.0000')
    "VALUE: PV explicit={0:N1}; PV terminal={1:N1}; unfloored equity={2:N1}; per share={3:C2}; no-borrow per share={4:C2}; pre-fade-ratio sensitivity={5:C2}; r-1%={6:C2}; r={7:C2}; r+1%={8:C2}" -f $result.PvExplicit,$result.TerminalPv,$result.UnflooredEquity,$result.PerShare,$result.PerShareNoBorrow,$result.PreFadePerShare,$result.RateValues[$lowRateKey],$result.RateValues[$baseRateKey],$result.RateValues[$highRateKey]
    "PARTITION TESTS"
    "P|Resolution|Deposit share|Checking growth|Funding fail|Captivity losses|Captivity fail|Scale fail|Erosion fail count|Loss rate|ROTCE|CET1|Distribution restricted|Capital pass|Branch|Apple|Advisor|Tech|Investment count"
    $p=$partition[$result.Config.Id]
    for($i=0;$i-lt 10;$i++){
        $row=$result.Rows[$i]
        $fundingFail=if(($p.DepositShare[$i]-le [decimal]9.60)-and($p.CheckingGrowth[$i]-le 0)){1}else{0}
        $captivityFail=if($p.CaptivityLosses[$i]-ge 2){1}else{0}
        $scaleFail=[int]$p.ScaleFail[$i]
        $erosionCount=$fundingFail+$captivityFail+$scaleFail
        $capitalPass=if(($row.ProvisionLossRate-gt [decimal]0.025)-and($row.Rotce-lt [decimal]0.10)-and(($p.Cet1[$i]-le [decimal]0.120)-or($p.DistributionRestricted[$i]-eq 1))){1}else{0}
        $investmentCount=[int]$p.Branch[$i]+[int]$p.Apple[$i]+[int]$p.Advisor[$i]+[int]$p.Tech[$i]
        "{0}|{1}|{2:N2}%|{3:P1}|{4}|{5}|{6}|{7}|{8}|{9:P2}|{10:P2}|{11:P2}|{12}|{13}|{14}|{15}|{16}|{17}|{18}"-f($i+1),[int]$p.Resolution[$i],$p.DepositShare[$i],$p.CheckingGrowth[$i],$fundingFail,[int]$p.CaptivityLosses[$i],$captivityFail,$scaleFail,$erosionCount,$row.ProvisionLossRate,$row.Rotce,$p.Cet1[$i],[int]$p.DistributionRestricted[$i],$capitalPass,[int]$p.Branch[$i],[int]$p.Apple[$i],[int]$p.Advisor[$i],[int]$p.Tech[$i],$investmentCount
    }
    $avgRotce=($result.Rows[2..9]|ForEach-Object{$_.Rotce}|Measure-Object -Average).Average
    "P3-P10 average ROTCE={0:P2}"-f$avgRotce
}

""
"WEIGHTED VALUE"
$weighted=[decimal]0
foreach($result in $results){$weighted+=$result.Config.Probability*$result.PerShare;"{0}|{1:P2}|{2:C2}|{3:C2}"-f$result.Config.Id,$result.Config.Probability,$result.PerShare,($result.Config.Probability*$result.PerShare)}
$probabilityTotal=(($configs|ForEach-Object{$_.Probability}|Measure-Object -Sum).Sum)
"TOTAL={0:C2}; probability={1:N10}"-f$weighted,$probabilityTotal
