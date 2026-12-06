# ServiceNow (NOW) outcome DCF, valuation date 2026-11-12.
# USD millions except per-share values and percentages. All material arithmetic uses [decimal].

$ErrorActionPreference = 'Stop'

function Dec([string]$value) { return [decimal]$value }
function Pct([decimal]$value) { return [math]::Round([decimal]100 * $value, 2) }
function R2([decimal]$value) { return [math]::Round($value, 2) }
function R3([decimal]$value) { return [math]::Round($value, 3) }
function DArray([string[]]$values) { return @($values | ForEach-Object { [decimal]$_ }) }

# Known-value decimal test.
$known = ([decimal]100 + [decimal]50 - [decimal]25) / [decimal]5
if ($known -ne [decimal]25) { throw 'Known decimal arithmetic test failed.' }

# Common constants.
$treasury10Y = Dec '0.0510'       # U.S. Treasury, 2026-11-12 nominal 10-year par yield.
$impliedErp = Dec '0.0441'        # Damodaran, 2026-11-01 trailing-12-month adjusted-payout ERP.
$r = $treasury10Y + $impliedErp
$g = Dec '0.0375'                 # Judgment anchored to CBO 2035-36 nominal GDP growth (3.78%).
$shares = Dec '1045.986'

# September 30, 2026 non-operating assets and valuation-date roll-forward.
$excessLiquid = Dec '5461'
$strategicInvestments = Dec '2050'
$q4TotalRevenue = Dec '4368'      # $4,250 subscription guidance midpoint + $118m PS judgment.
$ttmOwnerCashPreAcq = Dec '1700'
$ttmRevenue = Dec '15431'
$daysSep30ToValuation = Dec '43'
$daysInQ4 = Dec '92'
$postBalanceSheetOwnerCash = $q4TotalRevenue * $daysSep30ToValuation / $daysInQ4 * ($ttmOwnerCashPreAcq / $ttmRevenue)
$excessAssets = $excessLiquid + $strategicInvestments + $postBalanceSheetOwnerCash

# Opening operating balance sheet, September 30, 2026.
# NWC = operating current assets (including $1.5bn operating cash) less operating current liabilities.
$openingNwc = Dec '-3196'
$openingNetFixed = Dec '6518'     # PP&E + ROU assets + acquired intangibles.
$openingOtherNet = Dec '9787'     # Goodwill + DTA + other assets - lease and other operating liabilities.
$openingInvestedCapital = $openingNwc + $openingNetFixed + $openingOtherNet
$openingDebt = Dec '7524'         # Sep. 30 balance-sheet carrying amount: $2,086m current + $5,438m long-term.
$L = $openingDebt / $openingInvestedCapital

# Period-one time alignment: 49/92 of Q4 2026 after November 12 plus 316/365 of FY2027.
$futureQ4Days = Dec '49'
$fy27Days = Dec '316'
$daysInYear = Dec '365'
$fy26Subscription = Dec '15785'
$fy26Ps = Dec '445'               # 9M actual $327m + Q4 $118m judgment.
$q4Subscription = Dec '4250'
$q4Ps = Dec '118'

# Opening debt coupon is the principal-weighted disclosed rate; the path refinances CP and maturing notes.
$interestRates = DArray @('0.0416932472089314194577352472','0.0435','0.0475','0.0510','0.0550','0.0550','0.0550','0.0550','0.0550','0.0550') # Y1 gives $313.7m on opening carrying debt.
$taxRates = DArray @('0.25','0.24','0.23','0.23','0.23','0.23','0.23','0.23','0.23','0.23')

$outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Control Layer'; Probability=Dec '0.22'; TerminalNiMargin=Dec '0.23'
        SubGrowth=DArray @('0.20','0.20','0.19','0.18','0.15','0.12','0.09','0.07','0.06','0.055')
        PsGrowth=DArray @('0.25','0.20','0.18','0.16','0.12','0.10','0.08','0.06','0.05','0.04')
        EarlyOwnerCash=DArray @('0.13','0.14','0.16')
        DA=DArray @('0.08','0.07','0.06','0.05','0.045','0.0425','0.041','0.04','0.04','0.04')
        Capex=DArray @('0.03','0.03','0.03','0.0325','0.035','0.0375','0.04','0.04','0.04','0.04')
        WC=DArray @('0.01','0.009','0.008','0.007','0.006','0.005','0.005','0.005','0.005','0.005')
        Other=DArray @('0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02')
        SBC=DArray @('0.14','0.12','0.10','0.09','0.085','0.0825','0.08','0.08','0.08','0.08')
    },
    [pscustomobject]@{
        Id='O2'; Name='Workflow Compounder'; Probability=Dec '0.48'; TerminalNiMargin=Dec '0.19'
        SubGrowth=DArray @('0.174','0.174','0.174','0.174','0.13','0.10','0.08','0.065','0.055','0.05')
        PsGrowth=DArray @('0.18','0.16','0.14','0.12','0.09','0.07','0.06','0.05','0.04','0.04')
        EarlyOwnerCash=DArray @('0.11','0.12','0.13')
        DA=DArray @('0.08','0.07','0.06','0.05','0.045','0.042','0.04','0.038','0.036','0.035')
        Capex=DArray @('0.03','0.03','0.03','0.031','0.032','0.033','0.034','0.035','0.035','0.035')
        WC=DArray @('0.008','0.008','0.007','0.007','0.006','0.005','0.005','0.005','0.005','0.005')
        Other=DArray @('0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015')
        SBC=DArray @('0.14','0.125','0.10','0.095','0.09','0.0875','0.085','0.085','0.085','0.085')
    },
    [pscustomobject]@{
        Id='O3'; Name='Suite Compression'; Probability=Dec '0.19'; TerminalNiMargin=Dec '0.13'
        SubGrowth=DArray @('0.11','0.11','0.10','0.09','0.07','0.055','0.045','0.04','0.0375','0.035')
        PsGrowth=DArray @('0.08','0.08','0.06','0.05','0.04','0.03','0.03','0.03','0.03','0.03')
        EarlyOwnerCash=DArray @('0.09','0.08','0.08')
        DA=DArray @('0.075','0.065','0.055','0.048','0.042','0.038','0.036','0.035','0.035','0.035')
        Capex=DArray @('0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04')
        WC=DArray @('0.015','0.012','0.01','0.008','0.007','0.006','0.005','0.005','0.005','0.005')
        Other=DArray @('0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025')
        SBC=DArray @('0.15','0.14','0.12','0.11','0.105','0.1025','0.10','0.10','0.10','0.10')
    },
    [pscustomobject]@{
        Id='O4'; Name='Acquisition Overreach'; Probability=Dec '0.08'; TerminalNiMargin=Dec '0.16'
        SubGrowth=DArray @('0.12','0.12','0.11','0.10','0.08','0.065','0.055','0.05','0.0475','0.045')
        PsGrowth=DArray @('0.20','0.15','0.12','0.10','0.08','0.06','0.05','0.04','0.04','0.04')
        EarlyOwnerCash=DArray @('0.06','0.07','0.09')
        DA=DArray @('0.09','0.08','0.07','0.063','0.057','0.052','0.049','0.047','0.046','0.045')
        Capex=DArray @('0.035','0.035','0.035','0.0375','0.04','0.0425','0.045','0.045','0.045','0.045')
        WC=DArray @('0.01','0.01','0.009','0.008','0.007','0.006','0.005','0.005','0.005','0.005')
        Other=DArray @('0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03')
        SBC=DArray @('0.15','0.14','0.12','0.115','0.11','0.1075','0.105','0.105','0.105','0.105')
    },
    [pscustomobject]@{
        Id='O5'; Name='Federal Restriction'; Probability=Dec '0.03'; TerminalNiMargin=Dec '0.17'
        SubGrowth=DArray @('-0.05','-0.02','0.07','0.08','0.07','0.06','0.055','0.05','0.0475','0.045')
        PsGrowth=DArray @('-0.10','-0.05','0.05','0.07','0.06','0.05','0.045','0.04','0.04','0.04')
        EarlyOwnerCash=DArray @('0.07','0.08','0.11')
        DA=DArray @('0.08','0.07','0.06','0.05','0.045','0.04','0.038','0.036','0.035','0.035')
        Capex=DArray @('0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035')
        WC=DArray @('-0.01','-0.005','0.005','0.01','0.008','0.007','0.006','0.005','0.005','0.005')
        Other=DArray @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01')
        SBC=DArray @('0.15','0.13','0.11','0.10','0.095','0.0925','0.09','0.09','0.09','0.09')
    }
)

function Discount-Factor([decimal]$rate, [int]$period) {
    $factor = [decimal]1
    1..$period | ForEach-Object { $factor = $factor * ([decimal]1 + $rate) }
    return $factor
}

function Build-Case($outcome, [bool]$useBorrowing, [bool]$holdPreFade, $opMarginsOverride) {
    $rows = @()
    $sub = ($q4Subscription * $futureQ4Days / $daysInQ4) + ($fy26Subscription * ([decimal]1 + $outcome.SubGrowth[0]) * $fy27Days / $daysInYear)
    $ps = ($q4Ps * $futureQ4Days / $daysInQ4) + ($fy26Ps * ([decimal]1 + $outcome.PsGrowth[0]) * $fy27Days / $daysInYear)
    $debt = $openingDebt
    $nwc = $openingNwc
    $netFixed = $openingNetFixed
    $otherNet = $openingOtherNet
    $y3NiMargin = [decimal]0

    for ($i = 0; $i -lt 10; $i++) {
        $year = $i + 1
        if ($i -gt 0) {
            $growthIndex = if ($holdPreFade -and $i -ge 4) { 3 } else { $i }
            $sub = $sub * ([decimal]1 + $outcome.SubGrowth[$growthIndex])
            $ps = $ps * ([decimal]1 + $outcome.PsGrowth[$growthIndex])
        }
        $revenue = $sub + $ps
        $ratioIndex = if ($holdPreFade -and $i -ge 4) { 3 } else { $i }
        $daMargin = $outcome.DA[$ratioIndex]
        $capexMargin = $outcome.Capex[$ratioIndex]
        $wcMargin = $outcome.WC[$ratioIndex]
        $otherMargin = $outcome.Other[$ratioIndex]
        $sbcMargin = $outcome.SBC[$ratioIndex]
        $taxRate = if ($holdPreFade -and $i -ge 4) { $taxRates[3] } else { $taxRates[$i] }
        $interestRate = $interestRates[$i]
        $interest = $debt * $interestRate
        $netInvestmentMargin = $capexMargin - $daMargin + $wcMargin + $otherMargin

        if ($null -ne $opMarginsOverride) {
            $opMargin = $opMarginsOverride[$i]
        } elseif ($i -lt 3) {
            $financedShare = if ($useBorrowing) { $L } else { [decimal]0 }
            $niMargin = $outcome.EarlyOwnerCash[$i] + ([decimal]1 - $financedShare) * $netInvestmentMargin
            if ($i -eq 2) { $y3NiMargin = $niMargin }
            $opMargin = ($niMargin / ([decimal]1 - $taxRate)) + ($interest / $revenue)
        } elseif ($holdPreFade -and $i -ge 4) {
            $opMargin = $rows[3].OperatingMargin
        } else {
            $progress = [decimal]($year - 3) / [decimal]7
            $niMargin = $y3NiMargin + ($outcome.TerminalNiMargin - $y3NiMargin) * $progress
            $opMargin = ($niMargin / ([decimal]1 - $taxRate)) + ($interest / $revenue)
        }

        $operatingIncome = $revenue * $opMargin
        $pretaxIncome = $operatingIncome - $interest
        $tax = $pretaxIncome * $taxRate
        $netIncome = $pretaxIncome - $tax
        $da = $revenue * $daMargin
        $capex = $revenue * $capexMargin
        $wcInvestment = $revenue * $wcMargin
        $otherReinvestment = $revenue * $otherMargin
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = if ($useBorrowing) { $L * $netInvestment } else { [decimal]0 }
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        $nwc += $wcInvestment
        $netFixed += ($capex - $da)
        $otherNet += $otherReinvestment
        $investedCapital = $nwc + $netFixed + $otherNet
        $debt += $netBorrowing
        $commonOperatingCapital = $investedCapital - $debt
        $discountFactor = Discount-Factor $r $year
        $pvOwnerCash = $ownerCash / $discountFactor

        $rows += [pscustomobject]@{
            Year=$year; EndDate=([datetime]'2026-11-12').AddYears($year).ToString('yyyy-MM-dd')
            Subscription=$sub; ProfessionalServices=$ps; Revenue=$revenue
            OperatingMargin=$opMargin; OperatingIncome=$operatingIncome; Interest=$interest
            TaxRate=$taxRate; Tax=$tax; NetIncome=$netIncome; SBC=($revenue*$sbcMargin); SBCMargin=$sbcMargin
            DA=$da; DAMargin=$daMargin; Capex=$capex; CapexMargin=$capexMargin
            WCInvestment=$wcInvestment; WCMargin=$wcMargin; OtherReinvestment=$otherReinvestment; OtherMargin=$otherMargin
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            NWC=$nwc; NetFixed=$netFixed; OtherNet=$otherNet; InvestedCapital=$investedCapital
            Debt=$debt; CommonOperatingCapital=$commonOperatingCapital
            DiscountFactor=$discountFactor; PVOwnerCash=$pvOwnerCash
        }
    }
    return $rows
}

function Value-Case($rows, [decimal]$discountRate, [bool]$useBorrowing) {
    $pvExplicit = [decimal]0
    foreach ($row in $rows) {
        $pvExplicit += $row.OwnerCash / (Discount-Factor $discountRate $row.Year)
    }
    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * ([decimal]1 + $g)
    $terminalOpIncome = $terminalRevenue * $last.OperatingMargin
    $terminalInterest = $last.Debt * $interestRates[-1]
    $terminalPretax = $terminalOpIncome - $terminalInterest
    $terminalTax = $terminalPretax * $last.TaxRate
    $terminalNi = $terminalPretax - $terminalTax
    $terminalDA = $terminalRevenue * $last.DAMargin
    $terminalCapex = $terminalRevenue * $last.CapexMargin
    $terminalWC = $terminalRevenue * $last.WCMargin
    $terminalOther = $terminalRevenue * $last.OtherMargin
    $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
    $terminalNetBorrowing = if ($useBorrowing) { $L * $terminalNetInvestment } else { [decimal]0 }
    $terminalOwnerCash = $terminalNi + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($discountRate - $g)
    $pvTerminal = $terminalValue / (Discount-Factor $discountRate 10)
    $equityValue = $pvExplicit + $pvTerminal + $excessAssets
    $perShare = $equityValue / $shares

    $terminalIc = $last.InvestedCapital + $terminalNetInvestment
    $terminalNopat = $terminalOpIncome * ([decimal]1 - $last.TaxRate)
    $ownerReinvestment = $terminalNetInvestment - $terminalNetBorrowing
    $equityReinvestmentRate = $ownerReinvestment / $terminalNi
    $impliedNewEquityReturn = $g / $equityReinvestmentRate
    $businessReinvestmentRate = $terminalNetInvestment / $terminalNopat
    $impliedRonic = $g / $businessReinvestmentRate
    $priorNopat = $last.OperatingIncome * ([decimal]1 - $last.TaxRate)
    $balanceSheetIncrementalRonic = ($terminalNopat - $priorNopat) / $terminalNetInvestment
    $balanceSheetRoic = $terminalNopat / (($last.InvestedCapital + $terminalIc) / [decimal]2)

    return [pscustomobject]@{
        PVExplicit=$pvExplicit; TerminalRevenue=$terminalRevenue; TerminalOperatingMargin=$last.OperatingMargin
        TerminalNI=$terminalNi; TerminalDA=$terminalDA; TerminalCapex=$terminalCapex; TerminalWC=$terminalWC
        TerminalOther=$terminalOther; TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        EquityValue=$equityValue; PerShare=$perShare
        TerminalInvestedCapital=$terminalIc; TerminalNopat=$terminalNopat
        EquityReinvestmentRate=$equityReinvestmentRate; ImpliedNewEquityReturn=$impliedNewEquityReturn
        BusinessReinvestmentRate=$businessReinvestmentRate; ImpliedRonic=$impliedRonic
        BalanceSheetIncrementalRonic=$balanceSheetIncrementalRonic; BalanceSheetRoic=$balanceSheetRoic
    }
}

"Known decimal test: (100 + 50 - 25) / 5 = $known (PASS)"
"Rate: $treasury10Y + $impliedErp = $r"
"Post-balance-sheet owner cash estimate: $(R2 $postBalanceSheetOwnerCash)"
"Excess assets: $excessLiquid + $strategicInvestments + $(R2 $postBalanceSheetOwnerCash) = $(R2 $excessAssets)"
"Opening IC: $openingNwc + $openingNetFixed + $openingOtherNet = $openingInvestedCapital; L=$openingDebt/$openingInvestedCapital=$(Pct $L)%"
""

$results = @()
foreach ($outcome in $outcomes) {
    $centralRows = Build-Case $outcome $true $false $null
    $centralValue = Value-Case $centralRows $r $true
    $centralOpMargins = @($centralRows | ForEach-Object { $_.OperatingMargin })
    $zeroBorrowRows = Build-Case $outcome $false $false $centralOpMargins
    $zeroBorrowValue = Value-Case $zeroBorrowRows $r $false
    $noFadeRows = Build-Case $outcome $true $true $null
    $noFadeValue = Value-Case $noFadeRows $r $true
    $lowRateValue = Value-Case $centralRows ($r - (Dec '0.01')) $true
    $highRateValue = Value-Case $centralRows ($r + (Dec '0.01')) $true

    $results += [pscustomobject]@{
        Outcome=$outcome; Rows=$centralRows; Value=$centralValue
        ZeroBorrowValue=$zeroBorrowValue; NoFadeValue=$noFadeValue
        LowRateValue=$lowRateValue; HighRateValue=$highRateValue
    }

    "OUTCOME|$($outcome.Id)|$($outcome.Name)|Probability=$($outcome.Probability)"
    "INCOME_AND_OWNER_CASH"
    "Year|End|Subscription|PS|Revenue|Op margin|Op income|Interest|Tax rate|Tax|Net income|SBC incl expense|D&A|Capex|WC investment|Other reinvestment|Net borrowing|Owner cash|PV owner cash"
    foreach ($row in $centralRows) {
        "$($row.Year)|$($row.EndDate)|$(R2 $row.Subscription)|$(R2 $row.ProfessionalServices)|$(R2 $row.Revenue)|$(Pct $row.OperatingMargin)%|$(R2 $row.OperatingIncome)|$(R2 $row.Interest)|$(Pct $row.TaxRate)%|$(R2 $row.Tax)|$(R2 $row.NetIncome)|$(R2 $row.SBC)|$(R2 $row.DA)|$(R2 $row.Capex)|$(R2 $row.WCInvestment)|$(R2 $row.OtherReinvestment)|$(R2 $row.NetBorrowing)|$(R2 $row.OwnerCash)|$(R2 $row.PVOwnerCash)"
    }
    "OPERATING_BALANCE_SHEET"
    "Year|NWC|Net fixed/intangibles|Other net operating assets|Invested capital|Debt|Common operating capital"
    foreach ($row in $centralRows) {
        "$($row.Year)|$(R2 $row.NWC)|$(R2 $row.NetFixed)|$(R2 $row.OtherNet)|$(R2 $row.InvestedCapital)|$(R2 $row.Debt)|$(R2 $row.CommonOperatingCapital)"
    }
    "TERMINAL|Revenue=$(R2 $centralValue.TerminalRevenue)|OpMargin=$(Pct $centralValue.TerminalOperatingMargin)%|NI=$(R2 $centralValue.TerminalNI)|DA=$(R2 $centralValue.TerminalDA)|Capex=$(R2 $centralValue.TerminalCapex)|WC=$(R2 $centralValue.TerminalWC)|Other=$(R2 $centralValue.TerminalOther)|NetInvestment=$(R2 $centralValue.TerminalNetInvestment)|NetBorrowing=$(R2 $centralValue.TerminalNetBorrowing)|OwnerCash=$(R2 $centralValue.TerminalOwnerCash)"
    "RETURNS|EquityReinvestmentRate=$(Pct $centralValue.EquityReinvestmentRate)%|ImpliedNewEquityReturn=$(Pct $centralValue.ImpliedNewEquityReturn)%|BusinessReinvestmentRate=$(Pct $centralValue.BusinessReinvestmentRate)%|ImpliedRONIC=$(Pct $centralValue.ImpliedRonic)%|DeltaNOPAToverDeltaIC=$(Pct $centralValue.BalanceSheetIncrementalRonic)%|BalanceSheetROIC=$(Pct $centralValue.BalanceSheetRoic)%"
    "VALUE|PVExplicit=$(R2 $centralValue.PVExplicit)|PVTerminal=$(R2 $centralValue.PVTerminal)|ExcessAssets=$(R2 $excessAssets)|Equity=$(R2 $centralValue.EquityValue)|PerShare=$(R2 $centralValue.PerShare)|ZeroBorrowPerShare=$(R2 $zeroBorrowValue.PerShare)|NoFadePerShare=$(R2 $noFadeValue.PerShare)|RateMinus100bp=$(R2 $lowRateValue.PerShare)|RatePlus100bp=$(R2 $highRateValue.PerShare)"
    ""
}

$weighted = [decimal]0
"PERIOD1_CHECKS"
$annualizedGuidanceProxy = ($q4Subscription + $q4Ps) * [decimal]4
$latestQuarterAnnualizedRevenue = (Dec '4106') * [decimal]4
$latestQuarterNormalizedOpMargin = ((Dec '385') + (Dec '87') + (Dec '35')) / (Dec '4106')
$latestQuarterCapexMargin = (Dec '91') / (Dec '4106')
$latestQuarterDAMargin = ((Dec '1055') - (Dec '665')) / (Dec '4106')
$latestQuarterTaxRate = (Dec '93') / (Dec '370')
"GuidanceProxyAnnualized=$(R2 $annualizedGuidanceProxy)|LatestQuarterAnnualizedRevenue=$latestQuarterAnnualizedRevenue|NormalizedOpMargin=$(Pct $latestQuarterNormalizedOpMargin)%|CapexMargin=$(Pct $latestQuarterCapexMargin)%|DAMargin=$(Pct $latestQuarterDAMargin)%|TaxRate=$(Pct $latestQuarterTaxRate)%"
"ID|Revenue|Vs guidance proxy|Vs Q3 run rate|Op margin|Vs 12% Q4 GAAP guide|Vs normalized Q3|Capex margin|Vs 3% FY26 guide|Vs Q3|D&A margin|Vs Q3|Tax rate|Vs Q3"
foreach ($result in $results) {
    $row = $result.Rows[0]
    "$($result.Outcome.Id)|$(R2 $row.Revenue)|$(Pct ($row.Revenue/$annualizedGuidanceProxy-[decimal]1))%|$(Pct ($row.Revenue/$latestQuarterAnnualizedRevenue-[decimal]1))%|$(Pct $row.OperatingMargin)%|$(Pct ($row.OperatingMargin/(Dec '0.12')-[decimal]1))%|$(Pct ($row.OperatingMargin/$latestQuarterNormalizedOpMargin-[decimal]1))%|$(Pct $row.CapexMargin)%|$(Pct ($row.CapexMargin/(Dec '0.03')-[decimal]1))%|$(Pct ($row.CapexMargin/$latestQuarterCapexMargin-[decimal]1))%|$(Pct $row.DAMargin)%|$(Pct ($row.DAMargin/$latestQuarterDAMargin-[decimal]1))%|$(Pct $row.TaxRate)%|$(Pct ($row.TaxRate/$latestQuarterTaxRate-[decimal]1))%"
}
""
"OUTCOME_VALUES"
"ID|Name|Probability|PerShare|WeightedContribution"
foreach ($result in $results) {
    $contribution = $result.Outcome.Probability * $result.Value.PerShare
    $weighted += $contribution
    "$($result.Outcome.Id)|$($result.Outcome.Name)|$($result.Outcome.Probability)|$(R2 $result.Value.PerShare)|$(R2 $contribution)"
}
"Weighted scenario value per share=$(R2 $weighted)"
"Probability sum=$(($outcomes | ForEach-Object Probability | Measure-Object -Sum).Sum)"
