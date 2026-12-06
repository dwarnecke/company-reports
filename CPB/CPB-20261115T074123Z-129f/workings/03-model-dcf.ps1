# CPB Stage 03: ten-period equity DCF by weigh-stage outcome
# Units: USD millions except per-share amounts; rates are decimal fractions.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Get-DecimalPower([decimal]$Base, [int]$Exponent) {
    $result = [decimal]1
    if ($Exponent -gt 0) { 1..$Exponent | ForEach-Object { $result *= $Base } }
    return $result
}

# Required arithmetic smoke test.
$known = [decimal]100 / [decimal]1.10
if ([math]::Abs([double]($known - [decimal]90.90909090909090909090909091)) -gt 0.000000001) {
    throw 'Decimal arithmetic smoke test failed.'
}

# Common constants.
$treasury10Y = [decimal]0.0515          # U.S. Treasury, 2026-11-13
$impliedErp = [decimal]0.0441           # Damodaran, 2026-11-01, TTM adjusted payout
$equityHurdle = $treasury10Y + $impliedErp
$valuationDate = [datetime]'2026-11-15'
$dilutedShares = [decimal]308
$excessAssets = [decimal]177
$openingDebt = [decimal]7137
$openingInvestedCapital = [decimal]10899
$financingShare = $openingDebt / $openingInvestedCapital
$openingOperatingNwc = [decimal]85
$openingMealsRevenue = [decimal]5928
$openingSnacksRevenue = [decimal]3816
$historicalRoic = [decimal]0.0606
$taxRate = [decimal]0.24

function DArray([double[]]$Values) {
    $output = @()
    foreach ($v in $Values) { $output += [decimal]$v }
    return ,$output
}

$outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Brand Renewal'; Probability=[decimal]0.28; TerminalGrowth=[decimal]0.020; TargetRonic=[decimal]0.120
        MealsGrowth=(DArray @(0.005,0.030,0.030,0.028,0.025,0.024,0.023,0.022,0.021,0.020))
        SnacksGrowth=(DArray @(-0.045,0.010,0.020,0.025,0.025,0.022,0.020,0.018,0.016,0.015))
        MealsMargin=(DArray @(0.155,0.165,0.173,0.180,0.183,0.183,0.182,0.181,0.180,0.180))
        SnacksMargin=(DArray @(0.080,0.100,0.120,0.130,0.140,0.140,0.139,0.138,0.136,0.135))
        CorporateRatio=(DArray @(0.015,0.015,0.0148,0.0145,0.014,0.014,0.014,0.014,0.014,0.014))
        RestructuringRatio=(DArray @(0.009,0.006,0.004,0.002,0.001,0.001,0.001,0.001,0.001,0.001))
        DaRatio=(DArray @(0.0425,0.042,0.0418,0.0415,0.041,0.0408,0.0406,0.0404,0.0402,0.040))
        CapexRatio=(DArray @(0.032,0.035,0.040,0.045,0.050,0.0515,0.053,0.0545,0.056,0.0575))
        WcRatioRevenue=(DArray @(0.005,0.004,0.003,0.002,0.001,0.0005,0.0004,0.0003,0.0002,0.0002))
        OtherRatio=(DArray @(0.0015,0.0012,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001))
        InterestRate=(DArray @(0.0487,0.050,0.051,0.052,0.052,0.052,0.052,0.052,0.052,0.052))
        NciClaims=(DArray @(20,21,22,23,24,25,25,26,26,27))
        TerminalNwcRatio=[decimal]0.010; TerminalOtherRatio=[decimal]0.001
    },
    [pscustomobject]@{
        Id='O2'; Name='Portfolio Reset'; Probability=[decimal]0.46; TerminalGrowth=[decimal]0.010; TargetRonic=$equityHurdle
        MealsGrowth=(DArray @(0.000,0.015,0.015,0.015,0.013,0.012,0.011,0.010,0.010,0.010))
        SnacksGrowth=(DArray @(-0.075,-0.030,-0.020,-0.010,0.000,0.000,0.002,0.003,0.004,0.005))
        MealsMargin=(DArray @(0.150,0.155,0.160,0.163,0.165,0.165,0.165,0.165,0.165,0.165))
        SnacksMargin=(DArray @(0.070,0.075,0.080,0.085,0.090,0.090,0.090,0.090,0.090,0.090))
        CorporateRatio=(DArray @(0.015,0.015,0.015,0.0148,0.0145,0.0145,0.0145,0.0145,0.0145,0.0145))
        RestructuringRatio=(DArray @(0.010,0.009,0.007,0.005,0.003,0.003,0.003,0.003,0.003,0.003))
        DaRatio=(DArray @(0.043,0.043,0.043,0.0428,0.0425,0.0425,0.0423,0.0422,0.0421,0.042))
        CapexRatio=(DArray @(0.032,0.032,0.035,0.040,0.043,0.045,0.047,0.048,0.049,0.050))
        WcRatioRevenue=(DArray @(0.000,0.002,0.002,0.0015,0.001,0.0005,0.0004,0.0003,0.0002,0.0001))
        OtherRatio=(DArray @(0.0015,0.0015,0.0012,0.001,0.001,0.001,0.001,0.001,0.001,0.001))
        InterestRate=(DArray @(0.0487,0.050,0.052,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525))
        NciClaims=(DArray @(20,20,20,20,20,20,20,20,20,20))
        TerminalNwcRatio=[decimal]0.010; TerminalOtherRatio=[decimal]0.001
    },
    [pscustomobject]@{
        Id='O3'; Name='Elasticity Trap'; Probability=[decimal]0.23; TerminalGrowth=[decimal]0.000; TargetRonic=[decimal]0.000
        MealsGrowth=(DArray @(-0.020,-0.015,-0.010,-0.005,0.000,0.000,0.002,0.003,0.004,0.005))
        SnacksGrowth=(DArray @(-0.080,-0.050,-0.040,-0.030,-0.020,-0.010,0.000,0.000,0.000,0.000))
        MealsMargin=(DArray @(0.140,0.138,0.138,0.140,0.142,0.143,0.144,0.145,0.145,0.145))
        SnacksMargin=(DArray @(0.050,0.040,0.035,0.035,0.040,0.045,0.050,0.055,0.055,0.055))
        CorporateRatio=(DArray @(0.017,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018))
        RestructuringRatio=(DArray @(0.015,0.018,0.018,0.015,0.012,0.010,0.008,0.006,0.005,0.005))
        DaRatio=(DArray @(0.044,0.044,0.044,0.044,0.044,0.044,0.044,0.044,0.044,0.044))
        CapexRatio=(DArray @(0.029,0.028,0.030,0.032,0.035,0.038,0.040,0.041,0.042,0.043))
        WcRatioRevenue=(DArray @(-0.005,-0.005,-0.003,-0.002,-0.001,0.000,0.000,0.000,0.000,0.000))
        OtherRatio=(DArray @(0.002,0.003,0.003,0.0025,0.002,0.0015,0.001,0.001,0.001,0.001))
        InterestRate=(DArray @(0.0487,0.0525,0.055,0.0575,0.060,0.060,0.060,0.060,0.060,0.060))
        NciClaims=(DArray @(18,17,16,15,14,13,12,11,10,10))
        TerminalNwcRatio=[decimal]0.010; TerminalOtherRatio=[decimal]0.001
    }
)

function Build-GoingConcernOutcome($Outcome, [decimal]$DiscountRate, [bool]$ZeroNetBorrowing=$false, [bool]$HoldPreFade=$false) {
    $mealsRevenue = $openingMealsRevenue
    $snacksRevenue = $openingSnacksRevenue
    $debt = $openingDebt
    $investedCapital = $openingInvestedCapital
    $operatingNwc = $openingOperatingNwc
    $rows = @()
    $pvFlows = [decimal]0
    $discountAccumulator = [decimal]1
    $preFadeIndex = 4

    for ($t=1; $t -le 10; $t++) {
        $i = $t - 1
        $j = if ($HoldPreFade -and $t -ge 6) { $preFadeIndex } else { $i }
        $mealsRevenue *= ([decimal]1 + $Outcome.MealsGrowth[$j])
        $snacksRevenue *= ([decimal]1 + $Outcome.SnacksGrowth[$j])
        $revenue = $mealsRevenue + $snacksRevenue
        $segmentProfitMeals = $mealsRevenue * $Outcome.MealsMargin[$j]
        $segmentProfitSnacks = $snacksRevenue * $Outcome.SnacksMargin[$j]
        $corporate = $revenue * $Outcome.CorporateRatio[$j]
        $restructuring = $revenue * $Outcome.RestructuringRatio[$j]
        $ebit = $segmentProfitMeals + $segmentProfitSnacks - $corporate - $restructuring
        $interest = $debt * $Outcome.InterestRate[$j]
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { [decimal]0 }
        $nci = if ($pretax -gt 0) { $Outcome.NciClaims[$j] } else { [decimal]0 }
        $commonNetIncome = $pretax - $tax - $nci
        $da = $revenue * $Outcome.DaRatio[$j]
        $capex = $revenue * $Outcome.CapexRatio[$j]
        $workingCapitalInvestment = $revenue * $Outcome.WcRatioRevenue[$j]
        $otherReinvestment = $revenue * $Outcome.OtherRatio[$j]
        $netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        $lenderShare = if ($ZeroNetBorrowing) { [decimal]0 } else { $financingShare }
        $netBorrowing = $lenderShare * $netInvestment
        $ownerCash = $commonNetIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        $debtEnd = $debt + $netBorrowing
        $investedCapitalEnd = $investedCapital + $netInvestment
        $operatingNwcEnd = $operatingNwc + $workingCapitalInvestment
        $equityFunding = $investedCapitalEnd - $debtEnd
        $sbc = $revenue * [decimal]0.006
        $discountAccumulator *= ([decimal]1 + $DiscountRate)
        $discountFactor = [decimal]1 / $discountAccumulator
        $pvOwnerCash = $ownerCash * $discountFactor
        $pvFlows += $pvOwnerCash
        $rows += [pscustomobject]@{
            Period=$t; EndDate=$valuationDate.AddYears($t).ToString('yyyy-MM-dd'); MealsRevenue=$mealsRevenue; SnacksRevenue=$snacksRevenue; Revenue=$revenue
            MealsProfit=$segmentProfitMeals; SnacksProfit=$segmentProfitSnacks; EBIT=$ebit; Interest=$interest; Tax=$tax; NCI=$nci; CommonNI=$commonNetIncome
            DA=$da; Capex=$capex; WCInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            DebtEnd=$debtEnd; InvestedCapitalEnd=$investedCapitalEnd; OperatingNwcEnd=$operatingNwcEnd; EquityFundingEnd=$equityFunding; SBCMemo=$sbc
            DiscountFactor=$discountFactor; PVOwnerCash=$pvOwnerCash; NOPAT=$ebit*([decimal]1-$taxRate)
        }
        $debt = $debtEnd
        $investedCapital = $investedCapitalEnd
        $operatingNwc = $operatingNwcEnd
    }

    $last = $rows[-1]
    $jTerm = if ($HoldPreFade) { $preFadeIndex } else { 9 }
    $terminalMealsRevenue = $last.MealsRevenue * ([decimal]1 + $Outcome.TerminalGrowth)
    $terminalSnacksRevenue = $last.SnacksRevenue * ([decimal]1 + $Outcome.TerminalGrowth)
    $terminalRevenue = $terminalMealsRevenue + $terminalSnacksRevenue
    $terminalEbit = $terminalMealsRevenue*$Outcome.MealsMargin[$jTerm] + $terminalSnacksRevenue*$Outcome.SnacksMargin[$jTerm] - $terminalRevenue*$Outcome.CorporateRatio[$jTerm] - $terminalRevenue*$Outcome.RestructuringRatio[$jTerm]
    $terminalInterest = $last.DebtEnd * $Outcome.InterestRate[$jTerm]
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax*$taxRate } else { [decimal]0 }
    $terminalNci = if ($terminalPretax -gt 0) { $Outcome.NciClaims[$jTerm] } else { [decimal]0 }
    $terminalCommonNI = $terminalPretax - $terminalTax - $terminalNci
    $terminalDa = $terminalRevenue * $Outcome.DaRatio[$jTerm]
    $terminalNopat = $terminalEbit * ([decimal]1-$taxRate)
    $terminalWc = ($terminalRevenue - $last.Revenue) * $Outcome.TerminalNwcRatio
    $terminalOther = $terminalRevenue * $Outcome.TerminalOtherRatio

    if ($HoldPreFade) {
        $terminalCapex = $terminalRevenue * $Outcome.CapexRatio[$preFadeIndex]
        $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc + $terminalOther
    } elseif ($Outcome.TerminalGrowth -gt 0) {
        $terminalReinvestmentRate = $Outcome.TerminalGrowth / $Outcome.TargetRonic
        $terminalNetInvestment = $terminalNopat * $terminalReinvestmentRate
        $terminalCapex = $terminalDa + $terminalNetInvestment - $terminalWc - $terminalOther
    } else {
        $terminalNetInvestment = [decimal]0
        $terminalCapex = $terminalDa - $terminalWc - $terminalOther
    }
    $terminalLenderShare = if ($ZeroNetBorrowing) { [decimal]0 } else { $financingShare }
    $terminalNetBorrowing = $terminalLenderShare * $terminalNetInvestment
    $terminalOwnerCash = $terminalCommonNI + $terminalDa - $terminalCapex - $terminalWc - $terminalOther + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($DiscountRate - $Outcome.TerminalGrowth)
    $pvTerminal = $terminalValue * $last.DiscountFactor
    $unflooredEquityValue = $pvFlows + $pvTerminal + $excessAssets
    $equityValue = if ($unflooredEquityValue -gt 0) { $unflooredEquityValue } else { [decimal]0 }
    $perShare = $equityValue / $dilutedShares
    $terminalReinvestmentRateFinal = if ($terminalNopat -ne 0) { $terminalNetInvestment/$terminalNopat } else { [decimal]0 }
    $impliedRonic = if ($terminalReinvestmentRateFinal -gt 0) { $Outcome.TerminalGrowth/$terminalReinvestmentRateFinal } else { [decimal]0 }
    $balanceSheetRonic = if ($terminalNetInvestment -ne 0) { ($terminalNopat-$last.NOPAT)/$terminalNetInvestment } else { [decimal]0 }

    return [pscustomobject]@{
        Outcome=$Outcome; Rows=$rows; Terminal=[pscustomobject]@{
            Revenue=$terminalRevenue; EBIT=$terminalEbit; CommonNI=$terminalCommonNI; DA=$terminalDa; Capex=$terminalCapex; WCInvestment=$terminalWc; OtherReinvestment=$terminalOther
            NetInvestment=$terminalNetInvestment; NetBorrowing=$terminalNetBorrowing; OwnerCash=$terminalOwnerCash; NOPAT=$terminalNopat; ReinvestmentRate=$terminalReinvestmentRateFinal
            ImpliedRonic=$impliedRonic; BalanceSheetRonic=$balanceSheetRonic; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        }; PVExplicit=$pvFlows; UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue; PerShare=$perShare
    }
}

function Build-FundingBreak([decimal]$DiscountRate) {
    $mealsGrowth = DArray @(-0.03,-0.05,-0.08)
    $snacksGrowth = DArray @(-0.10,-0.12,-0.15)
    $mealsMargin = DArray @(0.12,0.09,0.05)
    $snacksMargin = DArray @(0.00,-0.03,-0.08)
    $corpRatio = DArray @(0.02,0.025,0.03)
    $restructRatio = DArray @(0.03,0.04,0.05)
    $daRatio = DArray @(0.045,0.045,0.040)
    $capexRatio = DArray @(0.025,0.020,0.015)
    $wcRatio = DArray @(-0.010,-0.010,-0.005)
    $otherRatio = DArray @(0.010,0.020,0.030)
    $interestRate = DArray @(0.0487,0.065,0.085)
    $mealsRevenue=$openingMealsRevenue; $snacksRevenue=$openingSnacksRevenue; $debt=$openingDebt; $ic=$openingInvestedCapital; $nwc=$openingOperatingNwc
    $rows=@(); $pvFlows=[decimal]0; $discountAccumulator=[decimal]1
    for ($t=1; $t -le 3; $t++) {
        $i=$t-1
        $mealsRevenue *= ([decimal]1+$mealsGrowth[$i]); $snacksRevenue *= ([decimal]1+$snacksGrowth[$i]); $revenue=$mealsRevenue+$snacksRevenue
        $ebit=$mealsRevenue*$mealsMargin[$i]+$snacksRevenue*$snacksMargin[$i]-$revenue*$corpRatio[$i]-$revenue*$restructRatio[$i]
        $interest=$debt*$interestRate[$i]; $pretax=$ebit-$interest; $tax=if($pretax -gt 0){$pretax*$taxRate}else{[decimal]0}; $commonNI=$pretax-$tax
        $da=$revenue*$daRatio[$i]; $capex=$revenue*$capexRatio[$i]; $wc=$revenue*$wcRatio[$i]; $other=$revenue*$otherRatio[$i]
        $netInvestment=$capex-$da+$wc+$other; $netBorrowing=[decimal]0; $ownerCash=$commonNI+$da-$capex-$wc-$other
        $ic += $netInvestment; $nwc += $wc
        $discountAccumulator *= ([decimal]1+$DiscountRate); $df=[decimal]1/$discountAccumulator; $pv=$ownerCash*$df; $pvFlows += $pv
        $rows += [pscustomobject]@{Period=$t;EndDate=$valuationDate.AddYears($t).ToString('yyyy-MM-dd');MealsRevenue=$mealsRevenue;SnacksRevenue=$snacksRevenue;Revenue=$revenue;EBIT=$ebit;Interest=$interest;Tax=$tax;NCI=[decimal]0;CommonNI=$commonNI;DA=$da;Capex=$capex;WCInvestment=$wc;OtherReinvestment=$other;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;DebtEnd=$debt;InvestedCapitalEnd=$ic;OperatingNwcEnd=$nwc;EquityFundingEnd=$ic-$debt;SBCMemo=$revenue*[decimal]0.006;DiscountFactor=$df;PVOwnerCash=$pv;NOPAT=$ebit*([decimal]1-$taxRate)}
    }
    $commonRecovery=[decimal]0
    $pvRecovery=[decimal]0
    $unfloored=$pvFlows+$pvRecovery+$excessAssets
    $equity=if($unfloored -gt 0){$unfloored}else{[decimal]0}
    return [pscustomobject]@{Rows=$rows;CommonRecovery=$commonRecovery;PVExplicit=$pvFlows;UnflooredEquityValue=$unfloored;EquityValue=$equity;PerShare=$equity/$dilutedShares}
}

"CONSTANTS"
"Treasury={0:P2}; ERP={1:P2}; r={2:P2}; shares={3:N0}m; excess assets={4:N0}; L={5:P4} ({6:N0}/{7:N0})" -f $treasury10Y,$impliedErp,$equityHurdle,$dilutedShares,$excessAssets,$financingShare,$openingDebt,$openingInvestedCapital
"Smoke test: 100 / 1.10 = {0:N9}" -f $known

$results=@{}
foreach($outcome in $outcomes){
    $base=Build-GoingConcernOutcome $outcome $equityHurdle $false $false
    $zero=Build-GoingConcernOutcome $outcome $equityHurdle $true $false
    $lowRate=Build-GoingConcernOutcome $outcome ($equityHurdle-[decimal]0.01) $false $false
    $highRate=Build-GoingConcernOutcome $outcome ($equityHurdle+[decimal]0.01) $false $false
    $preFade=Build-GoingConcernOutcome $outcome $equityHurdle $false $true
    $results[$outcome.Id]=[pscustomobject]@{Base=$base;Zero=$zero;LowRate=$lowRate;HighRate=$highRate;PreFade=$preFade}
    ""
    "{0} {1}: probability {2:P0}" -f $outcome.Id,$outcome.Name,$outcome.Probability
    "P&L: Period|End|MealsRev|SnacksRev|Revenue|EBIT|Interest|Tax|NCI|CommonNI"
    foreach($row in $base.Rows){"{0}|{1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}" -f $row.Period,$row.EndDate,$row.MealsRevenue,$row.SnacksRevenue,$row.Revenue,$row.EBIT,$row.Interest,$row.Tax,$row.NCI,$row.CommonNI}
    "CASH/BS: Period|DA|Capex|WCInv|OtherReinv|NetInv|NetBorrow|OwnerCash|DebtEnd|ICEnd|PVOwnerCash"
    foreach($row in $base.Rows){"{0}|{1:N1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}|{10:N1}" -f $row.Period,$row.DA,$row.Capex,$row.WCInvestment,$row.OtherReinvestment,$row.NetInvestment,$row.NetBorrowing,$row.OwnerCash,$row.DebtEnd,$row.InvestedCapitalEnd,$row.PVOwnerCash}
    $tr=$base.Terminal
    "Terminal: Revenue {0:N1}; EBIT {1:N1}; CommonNI {2:N1}; DA {3:N1}; Capex {4:N1}; WC {5:N1}; Other {6:N1}; NetInv {7:N1}; NetBorrow {8:N1}; OwnerCash {9:N1}; reinvestment rate {10:P2}; implied RONIC {11:P2}; BS RONIC {12:P2}" -f $tr.Revenue,$tr.EBIT,$tr.CommonNI,$tr.DA,$tr.Capex,$tr.WCInvestment,$tr.OtherReinvestment,$tr.NetInvestment,$tr.NetBorrowing,$tr.OwnerCash,$tr.ReinvestmentRate,$tr.ImpliedRonic,$tr.BalanceSheetRonic
    "Valuation: PV explicit {0:N1}; PV terminal {1:N1}; excess {2:N1}; equity {3:N1}; per share {4:C2}; zero-net-borrowing {5:C2}; r-100bp {6:C2}; r+100bp {7:C2}; hold-period-5-ratios {8:C2}" -f $base.PVExplicit,$tr.PVTerminal,$excessAssets,$base.EquityValue,$base.PerShare,$zero.PerShare,$lowRate.PerShare,$highRate.PerShare,$preFade.PerShare
}

$fundingBreak=Build-FundingBreak $equityHurdle
$fundingBreakLowRate=Build-FundingBreak ($equityHurdle-[decimal]0.01)
$fundingBreakHighRate=Build-FundingBreak ($equityHurdle+[decimal]0.01)
""
"O4 Funding Break: probability 3%"
"P&L/CASH: Period|End|MealsRev|SnacksRev|Revenue|EBIT|Interest|Tax|CommonNI|DA|Capex|WCInv|OtherReinv|OwnerCash|PVOwnerCash"
foreach($row in $fundingBreak.Rows){"{0}|{1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}|{10:N1}|{11:N1}|{12:N1}|{13:N1}|{14:N1}" -f $row.Period,$row.EndDate,$row.MealsRevenue,$row.SnacksRevenue,$row.Revenue,$row.EBIT,$row.Interest,$row.Tax,$row.CommonNI,$row.DA,$row.Capex,$row.WCInvestment,$row.OtherReinvestment,$row.OwnerCash,$row.PVOwnerCash}
"Common recovery at restructuring: {0:N1}; PV explicit {1:N1}; excess {2:N1}; unfloored equity {3:N1}; floored equity {4:N1}; per share {5:C2}" -f $fundingBreak.CommonRecovery,$fundingBreak.PVExplicit,$excessAssets,$fundingBreak.UnflooredEquityValue,$fundingBreak.EquityValue,$fundingBreak.PerShare
"O4 rate sensitivity: r-100bp unfloored {0:N1}, floored {1:C2}; r+100bp unfloored {2:N1}, floored {3:C2}" -f $fundingBreakLowRate.UnflooredEquityValue,$fundingBreakLowRate.PerShare,$fundingBreakHighRate.UnflooredEquityValue,$fundingBreakHighRate.PerShare

$weighted=[decimal]0
foreach($outcome in $outcomes){$weighted += $outcome.Probability*$results[$outcome.Id].Base.PerShare}
$weighted += [decimal]0.03*$fundingBreak.PerShare
""
"Probability-weighted scenario value per share = {0:C2}" -f $weighted

# Period-1 cross-checks against the FY2027 guide and Q4 FY2026 annualized run rate.
$fy26Revenue = [decimal]9744
$fy26AdjustedEbit = [decimal]1181
$guideRevenueLow = $fy26Revenue * ([decimal]1-[decimal]0.04)
$guideRevenueHigh = $fy26Revenue * ([decimal]1-[decimal]0.02)
$guideRevenueMid = ($guideRevenueLow+$guideRevenueHigh)/[decimal]2
$guideAdjustedEbitLow = $fy26AdjustedEbit * ([decimal]1-[decimal]0.12)
$guideAdjustedEbitHigh = $fy26AdjustedEbit * ([decimal]1-[decimal]0.07)
$guideAdjustedEbitMid = ($guideAdjustedEbitLow+$guideAdjustedEbitHigh)/[decimal]2
$guideMarginMid = $guideAdjustedEbitMid/$guideRevenueMid
$q4RevenueAnnualized = [decimal]2137*[decimal]4
$q4AdjustedEbitMargin = [decimal]242/[decimal]2137
$q4CapexAnnualized = ([decimal]361-[decimal]297)*[decimal]4
$q4DaAnnualized = ([decimal]413-[decimal]306)*[decimal]4
""
"PERIOD-1 CHECKS"
"FY2027 guide revenue {0:N1}-{1:N1} (mid {2:N1}); adjusted EBIT {3:N1}-{4:N1}; midpoint adjusted margin {5:P2}; capex 300; tax 24%" -f $guideRevenueLow,$guideRevenueHigh,$guideRevenueMid,$guideAdjustedEbitLow,$guideAdjustedEbitHigh,$guideMarginMid
"Q4 FY2026 annualized: revenue {0:N1}; adjusted EBIT margin {1:P2}; capex {2:N1}; D&A {3:N1}; adjusted tax 23.6%" -f $q4RevenueAnnualized,$q4AdjustedEbitMargin,$q4CapexAnnualized,$q4DaAnnualized
"Outcome|Revenue|EBIT margin|Capex|D&A|tax rate"
foreach($outcome in $outcomes){
    $row=$results[$outcome.Id].Base.Rows[0]
    $modeledTaxRate=if(($row.EBIT-$row.Interest)-gt 0){$row.Tax/($row.EBIT-$row.Interest)}else{[decimal]0}
    "{0}|{1:N1}|{2:P2}|{3:N1}|{4:N1}|{5:P2}" -f $outcome.Id,$row.Revenue,($row.EBIT/$row.Revenue),$row.Capex,$row.DA,$modeledTaxRate
}
$o4p1=$fundingBreak.Rows[0]
$o4TaxRate=if(($o4p1.EBIT-$o4p1.Interest)-gt 0){$o4p1.Tax/($o4p1.EBIT-$o4p1.Interest)}else{[decimal]0}
"O4|{0:N1}|{1:P2}|{2:N1}|{3:N1}|{4:P2}" -f $o4p1.Revenue,($o4p1.EBIT/$o4p1.Revenue),$o4p1.Capex,$o4p1.DA,$o4TaxRate

# The valuation-date period begins about halfway through FY2027 Q2.  The revenue
# bridge uses 2.5 months of Q2, Q3 and Q4 (8.5 months total), then FY2028 Q1 and
# 0.5 month of Q2 (3.5 months total).  Outcome FY2028 run rates are solved so the
# component sum reconciles exactly to each modeled period-1 revenue.
$periodOneComponents=@(
    [pscustomobject]@{Id='O1';Fy27=[decimal]9549.12;PeriodOne=$results['O1'].Base.Rows[0].Revenue},
    [pscustomobject]@{Id='O2';Fy27=$guideRevenueMid;PeriodOne=$results['O2'].Base.Rows[0].Revenue},
    [pscustomobject]@{Id='O3';Fy27=$guideRevenueLow;PeriodOne=$results['O3'].Base.Rows[0].Revenue},
    [pscustomobject]@{Id='O4';Fy27=[decimal]9200;PeriodOne=$fundingBreak.Rows[0].Revenue}
)
"Period-1 revenue components: Outcome|FY27 annual estimate|rest FY27 Q2 (2.5m)|FY27 Q3|FY27 Q4|FY28 annual run|FY28 Q1|FY28 Q2 first 0.5m|total"
foreach($c in $periodOneComponents){
    $fy28=([decimal]12*$c.PeriodOne-[decimal]8.5*$c.Fy27)/[decimal]3.5
    $restQ2=$c.Fy27*[decimal]2.5/[decimal]12
    $q3=$c.Fy27*[decimal]3/[decimal]12
    $q4=$c.Fy27*[decimal]3/[decimal]12
    $q1Next=$fy28*[decimal]3/[decimal]12
    $partQ2Next=$fy28*[decimal]0.5/[decimal]12
    $total=$restQ2+$q3+$q4+$q1Next+$partQ2Next
    "{0}|{1:N1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}" -f $c.Id,$c.Fy27,$restQ2,$q3,$q4,$fy28,$q1Next,$partQ2Next,$total
}

$weightedZero=[decimal]0; $weightedLow=[decimal]0; $weightedHigh=[decimal]0; $weightedPreFade=[decimal]0
foreach($outcome in $outcomes){
    $weightedZero += $outcome.Probability*$results[$outcome.Id].Zero.PerShare
    $weightedLow += $outcome.Probability*$results[$outcome.Id].LowRate.PerShare
    $weightedHigh += $outcome.Probability*$results[$outcome.Id].HighRate.PerShare
    $weightedPreFade += $outcome.Probability*$results[$outcome.Id].PreFade.PerShare
}
# O4 is already a zero-net-borrowing path and its value remains floored at zero in these sensitivities.
"Weighted sensitivities: zero net borrowing {0:C2}; r-100bp {1:C2}; r+100bp {2:C2}; period-5 ratios held {3:C2}" -f $weightedZero,$weightedLow,$weightedHigh,$weightedPreFade

# Export values into the current session output only; the final report carries the schedules.
