# UnitedHealth Group model-stage DCF
# All monetary values are USD millions; rates are decimals.
# Valuation date: 2026-11-15. Period t ends t years after that date.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$x) { return [math]::Round($x * [decimal]100, 3) }
function R2([decimal]$x) { return [math]::Round($x, 2) }
function DF([decimal]$rate, [int]$period) {
    [decimal]$f = 1
    1..$period | ForEach-Object { $f *= ([decimal]1 + $rate) }
    return [decimal]1 / $f
}
function Lerp([decimal]$a, [decimal]$b, [decimal]$w) { return $a + (($b - $a) * $w) }

# Required known decimal test.
[decimal]$known = [decimal]100 * ([decimal]1 + (D '0.10'))
if ($known -ne [decimal]110) { throw 'Decimal arithmetic test failed.' }

# Common constants.
[datetime]$valuationDate = [datetime]'2026-11-15'
[decimal]$treasury10y = D '0.0515'   # Treasury Daily Par Yield Curve, 2026-11-13
[decimal]$impliedErp = D '0.0441'    # Damodaran monthly TTM adjusted payout, 2026-11-01
[decimal]$r = $treasury10y + $impliedErp
[decimal]$shares = D '901.023'       # millions
[decimal]$excessAssets = D '200'     # Research-stage excess cash judgment
[decimal]$reportedDebt = D '74331'
[decimal]$reportedTotalEquity = D '104129'
[decimal]$reportedInvestedCapital = $reportedDebt + $reportedTotalEquity - $excessAssets
[decimal]$L = $reportedDebt / $reportedInvestedCapital

# September operating working capital: receivables and prepaids less medical costs
# payable, trade/accrued liabilities, unearned revenue and other current liabilities.
[decimal]$reportedOperatingCurrentAssets = (D '20543') + (D '27577') + (D '8926')
[decimal]$reportedOperatingCurrentLiabilities = (D '39352') + (D '39560') + (D '3397') + (D '27909')
[decimal]$reportedOperatingNwc = $reportedOperatingCurrentAssets - $reportedOperatingCurrentLiabilities
[decimal]$reportedLongTermOperatingCapital = $reportedInvestedCapital - $reportedOperatingNwc

# Roll September 30 operating balances to the valuation date. Estimated owner cash
# before November 15 is treated as already realized/distributed; it is not a DCF receipt.
[decimal]$stubDays = 46
[decimal]$daysInYear = 365
[decimal]$q3AnnualRevenue = D '450776'
[decimal]$stubRevenue = $q3AnnualRevenue * $stubDays / $daysInYear
[decimal]$stubCapexRatio = D '0.007622'
[decimal]$stubDaRatio = D '0.009522'
[decimal]$stubWcRatio = D '0.0010'
[decimal]$stubOtherRatio = D '0.0100'
[decimal]$stubNetInvestment = $stubRevenue * ($stubCapexRatio - $stubDaRatio + $stubWcRatio + $stubOtherRatio)
[decimal]$openingDebt = $reportedDebt + ($L * $stubNetInvestment)
[decimal]$openingInvestedCapital = $reportedInvestedCapital + $stubNetInvestment
[decimal]$openingOperatingNwc = $reportedOperatingNwc + ($stubRevenue * $stubWcRatio)
[decimal]$openingLongTermOperatingCapital = $reportedLongTermOperatingCapital + ($stubRevenue * ($stubCapexRatio - $stubDaRatio + $stubOtherRatio))
if ([math]::Abs([double](($openingOperatingNwc + $openingLongTermOperatingCapital) - $openingInvestedCapital)) -gt 0.01) { throw 'Opening operating balance sheet does not reconcile.' }

# Latest adjusted quarterly segment run rates and margins.
$segmentNames = @('UHC','OH','OI','ORx')
$baseSegmentRevenue = @{
    UHC = D '345320'; OH = D '91640'; OI = D '21896'; ORx = D '159708'
}
$baseSegmentMargin = @{
    UHC = D '0.031'; OH = D '0.026'; OI = D '0.232'; ORx = D '0.043'
}
[decimal]$segmentRevenueCalibration = $q3AnnualRevenue / (($segmentNames | ForEach-Object { $baseSegmentRevenue[$_] } | Measure-Object -Sum).Sum)
[decimal]$nciRevenueRatio = D '0.00170'
[decimal]$excessAssetIncome = $excessAssets * $treasury10y
[decimal]$normalizedTaxRate = D '0.21'

# Q4 2026 normalized stub: management's adjusted common-income floor of $18.585bn
# less nine-month adjusted EPS of $18.30 on 906m diluted shares. The implied Q4
# segment EBIT is allocated by scaling Q3 adjusted segment margins uniformly.
[decimal]$fy2026AdjustedCommonIncomeFloor = D '18585'
[decimal]$nineMonthAdjustedCommonIncome = (D '18.30') * (D '906')
[decimal]$q4AdjustedCommonIncomeFloor = $fy2026AdjustedCommonIncomeFloor - $nineMonthAdjustedCommonIncome
[decimal]$q4Nci = D '190'
[decimal]$q4Interest = D '963'
[decimal]$q4GuidedEbit = (($q4AdjustedCommonIncomeFloor + $q4Nci) / ([decimal]1 - $normalizedTaxRate)) + $q4Interest
[decimal]$q3AdjustedEbit = 0
foreach ($seg in $segmentNames) { $q3AdjustedEbit += $baseSegmentRevenue[$seg] * $baseSegmentMargin[$seg] / [decimal]4 }
[decimal]$q4MarginScale = $q4GuidedEbit / $q3AdjustedEbit
$q4GuidanceSegmentMargin = @{}
foreach ($seg in $segmentNames) { $q4GuidanceSegmentMargin[$seg] = $baseSegmentMargin[$seg] * $q4MarginScale }

# Scenario assumptions. Growth and margin arrays correspond to periods 1-10.
# Period 1 blends 46 future days of the Q3/Q4 run rate with 319 days of the
# first outcome-specific 2027 run rate.
$scenarios = @(
    [pscustomobject]@{
        Id='O1'; Name='Integrated compounding'; Probability=D '0.17'; G=D '0.035'; TerminalRonic=D '0.12';
        Growth=@{
            UHC=@('0.060','0.070','0.070','0.065','0.060','0.055','0.050','0.045','0.040','0.035');
            OH =@('0.120','0.130','0.120','0.110','0.100','0.080','0.070','0.060','0.050','0.035');
            OI =@('0.100','0.110','0.100','0.090','0.080','0.070','0.060','0.050','0.040','0.035');
            ORx=@('0.080','0.090','0.090','0.080','0.070','0.060','0.050','0.045','0.040','0.035')
        };
        Margin=@{
            UHC=@('0.045','0.050','0.055','0.058','0.060','0.060','0.060','0.060','0.060','0.060');
            OH =@('0.050','0.065','0.075','0.075','0.073','0.071','0.070','0.070','0.070','0.070');
            OI =@('0.230','0.230','0.225','0.220','0.215','0.210','0.205','0.202','0.200','0.200');
            ORx=@('0.043','0.043','0.042','0.041','0.040','0.039','0.038','0.037','0.036','0.035')
        };
        CapexStart=D '0.0085'; CapexEnd=D '0.0090'; DaStart=D '0.0096'; DaEnd=D '0.0100'; WcStart=D '0.0010'; WcEnd=D '0.0010'; OtherStart=D '0.0110';
        Interest=@('0.052','0.053','0.054','0.055','0.056','0.056','0.056','0.056','0.056','0.056')
    },
    [pscustomobject]@{
        Id='O2'; Name='Selective normalization'; Probability=D '0.44'; G=D '0.035'; TerminalRonic=$r;
        Growth=@{
            UHC=@('0.030','0.050','0.055','0.050','0.047','0.044','0.041','0.039','0.037','0.035');
            OH =@('0.050','0.070','0.070','0.060','0.055','0.050','0.045','0.041','0.038','0.035');
            OI =@('0.060','0.070','0.070','0.060','0.055','0.050','0.045','0.041','0.038','0.035');
            ORx=@('0.045','0.055','0.055','0.050','0.047','0.044','0.041','0.039','0.037','0.035')
        };
        Margin=@{
            UHC=@('0.040','0.046','0.050','0.052','0.053','0.053','0.053','0.053','0.053','0.053');
            OH =@('0.040','0.050','0.057','0.058','0.057','0.056','0.055','0.055','0.055','0.055');
            OI =@('0.220','0.210','0.200','0.195','0.190','0.185','0.182','0.180','0.180','0.180');
            ORx=@('0.040','0.038','0.036','0.035','0.034','0.033','0.032','0.032','0.032','0.032')
        };
        CapexStart=D '0.0082'; CapexEnd=D '0.0085'; DaStart=D '0.0096'; DaEnd=D '0.0100'; WcStart=D '0.0010'; WcEnd=D '0.0010'; OtherStart=D '0.0090';
        Interest=@('0.052','0.053','0.054','0.055','0.056','0.056','0.056','0.056','0.056','0.056')
    },
    [pscustomobject]@{
        Id='O3'; Name='Public-program squeeze'; Probability=D '0.22'; G=D '0.030'; TerminalRonic=D '0.08';
        Growth=@{
            UHC=@('-0.020','0.000','0.010','0.020','0.025','0.025','0.027','0.028','0.029','0.030');
            OH =@('-0.050','-0.020','0.000','0.010','0.020','0.025','0.027','0.028','0.029','0.030');
            OI =@('0.020','0.020','0.025','0.025','0.027','0.028','0.029','0.030','0.030','0.030');
            ORx=@('0.000','-0.020','-0.010','0.010','0.020','0.025','0.027','0.028','0.029','0.030')
        };
        Margin=@{
            UHC=@('0.030','0.030','0.032','0.034','0.035','0.036','0.037','0.038','0.038','0.038');
            OH =@('0.015','0.010','0.012','0.018','0.022','0.025','0.027','0.029','0.030','0.030');
            OI =@('0.200','0.185','0.170','0.160','0.155','0.152','0.150','0.150','0.150','0.150');
            ORx=@('0.035','0.030','0.025','0.024','0.024','0.024','0.025','0.025','0.025','0.025')
        };
        CapexStart=D '0.0075'; CapexEnd=D '0.0075'; DaStart=D '0.0095'; DaEnd=D '0.0090'; WcStart=D '0.0010'; WcEnd=D '0.0010'; OtherStart=D '0.0050';
        Interest=@('0.053','0.055','0.058','0.060','0.062','0.062','0.062','0.062','0.062','0.062')
    },
    [pscustomobject]@{
        Id='O4'; Name='Forced separation'; Probability=D '0.10'; G=D '0.030'; TerminalRonic=D '0.085';
        Growth=@{
            UHC=@('0.030','0.040','-0.030','0.020','0.035','0.040','0.038','0.035','0.032','0.030');
            OH =@('0.050','0.060','-0.180','-0.020','0.050','0.060','0.050','0.040','0.035','0.030');
            OI =@('0.060','0.060','-0.150','0.000','0.050','0.050','0.045','0.040','0.035','0.030');
            ORx=@('0.045','0.050','-0.150','-0.020','0.040','0.050','0.045','0.040','0.035','0.030')
        };
        Margin=@{
            UHC=@('0.040','0.045','0.025','0.030','0.036','0.040','0.041','0.042','0.042','0.042');
            OH =@('0.040','0.050','-0.020','0.000','0.020','0.030','0.033','0.035','0.035','0.035');
            OI =@('0.220','0.210','0.080','0.100','0.130','0.150','0.158','0.160','0.160','0.160');
            ORx=@('0.040','0.038','0.005','0.010','0.018','0.022','0.024','0.025','0.025','0.025')
        };
        CapexStart=D '0.0082'; CapexEnd=D '0.0065'; DaStart=D '0.0096'; DaEnd=D '0.0070'; WcStart=D '0.0010'; WcEnd=D '0.0010'; OtherStart=D '0.0040';
        Interest=@('0.053','0.055','0.065','0.065','0.064','0.063','0.062','0.061','0.060','0.060')
    },
    [pscustomobject]@{
        Id='O5'; Name='Trust-led erosion'; Probability=D '0.065'; G=D '0.015'; TerminalRonic=D '0.06';
        Growth=@{
            UHC=@('-0.040','-0.050','-0.030','-0.020','-0.010','0.000','0.005','0.010','0.012','0.015');
            OH =@('-0.080','-0.100','-0.050','-0.020','0.000','0.010','0.012','0.014','0.015','0.015');
            OI =@('-0.050','-0.070','-0.030','-0.010','0.000','0.010','0.012','0.014','0.015','0.015');
            ORx=@('-0.050','-0.070','-0.030','-0.010','0.000','0.010','0.012','0.014','0.015','0.015')
        };
        Margin=@{
            UHC=@('0.020','0.010','0.008','0.010','0.013','0.016','0.018','0.020','0.020','0.020');
            OH =@('0.000','-0.030','-0.020','-0.010','-0.005','0.000','0.000','0.000','0.000','0.000');
            OI =@('0.150','0.120','0.100','0.095','0.095','0.098','0.100','0.100','0.100','0.100');
            ORx=@('0.025','0.015','0.010','0.010','0.012','0.014','0.015','0.015','0.015','0.015')
        };
        CapexStart=D '0.0060'; CapexEnd=D '0.0060'; DaStart=D '0.0095'; DaEnd=D '0.0090'; WcStart=D '0.0020'; WcEnd=D '0.0020'; OtherStart=D '0.0020';
        Interest=@('0.060','0.065','0.070','0.072','0.072','0.070','0.070','0.070','0.070','0.070')
    }
)

function Build-Scenario($s, [bool]$zeroBorrowing, [bool]$holdPreFade) {
    $rows = [System.Collections.Generic.List[object]]::new()
    $segmentRevenue = @{}
    foreach ($seg in $segmentNames) { $segmentRevenue[$seg] = $baseSegmentRevenue[$seg] }

    # First pass: operating statements, before investment/funding roll.
    for ($i = 0; $i -lt 10; $i++) {
        [int]$p = $i + 1
        $segRevenueThis = @{}
        $segMarginThis = @{}
        foreach ($seg in $segmentNames) {
            [decimal]$growth = D $s.Growth[$seg][$i]
            [decimal]$marginTarget = D $s.Margin[$seg][$i]
            if ($holdPreFade -and $p -gt 5) {
                $growth = D $s.Growth[$seg][4]
                $marginTarget = D $s.Margin[$seg][4]
            }
            if ($p -eq 1) {
                [decimal]$future2026Days = 46
                [decimal]$future2027Days = 319
                [decimal]$calendar2027Revenue = $baseSegmentRevenue[$seg] * ([decimal]1 + $growth)
                [decimal]$rPart1 = $baseSegmentRevenue[$seg] * $future2026Days / $daysInYear
                [decimal]$rPart2 = $calendar2027Revenue * $future2027Days / $daysInYear
                $segRevenueThis[$seg] = $rPart1 + $rPart2
                [decimal]$op1 = $rPart1 * $q4GuidanceSegmentMargin[$seg]
                [decimal]$op2 = $rPart2 * $marginTarget
                $segMarginThis[$seg] = ($op1 + $op2) / $segRevenueThis[$seg]
            } else {
                $segRevenueThis[$seg] = $segmentRevenue[$seg] * ([decimal]1 + $growth)
                $segMarginThis[$seg] = $marginTarget
            }
            $segmentRevenue[$seg] = $segRevenueThis[$seg]
        }
        [decimal]$grossSegmentRevenue = 0
        [decimal]$ebit = 0
        foreach ($seg in $segmentNames) {
            $grossSegmentRevenue += $segRevenueThis[$seg]
            $ebit += $segRevenueThis[$seg] * $segMarginThis[$seg]
        }
        [decimal]$revenue = $grossSegmentRevenue * $segmentRevenueCalibration
        $ebit -= $excessAssetIncome
        [decimal]$tax = $normalizedTaxRate
        [decimal]$nopat = $ebit * ([decimal]1 - $tax)
        $rows.Add([pscustomobject]@{
            P=$p; EndDate=$valuationDate.AddYears($p); SegmentRevenue=$segRevenueThis.Clone(); SegmentMargin=$segMarginThis.Clone();
            Revenue=$revenue; EBIT=$ebit; TaxRate=$tax; NOPAT=$nopat
        })
    }

    # Terminal net investment is set by the outcome's terminal return on new capital.
    $last = $rows[9]
    [decimal]$terminalNetInvestmentRequired = ($s.G / $s.TerminalRonic) * $last.NOPAT
    [decimal]$terminalRevenue = $last.Revenue * ([decimal]1 + $s.G)
    [decimal]$terminalDaRatio = $s.DaEnd
    [decimal]$terminalCapexRatio = if ($holdPreFade) { Lerp $s.CapexStart $s.CapexEnd (D '0.444444444444444444') } else { $s.CapexEnd }
    [decimal]$terminalWcRatio = $s.WcEnd
    [decimal]$terminalOther = $terminalNetInvestmentRequired - ($terminalRevenue * ($terminalCapexRatio - $terminalDaRatio + $terminalWcRatio))
    [decimal]$terminalOtherRatio = $terminalOther / $terminalRevenue

    # Second pass: owner cash and operating balance sheet.
    [decimal]$debt = $openingDebt
    [decimal]$ic = $openingInvestedCapital
    [decimal]$nwcBalance = $openingOperatingNwc
    [decimal]$longTermOperatingCapital = $openingLongTermOperatingCapital
    [decimal]$pvCash = 0
    foreach ($row in $rows) {
        [int]$i = $row.P - 1
        [decimal]$w = [decimal]$i / [decimal]9
        [decimal]$capexRatio = Lerp $s.CapexStart $s.CapexEnd $w
        if ($holdPreFade -and $row.P -gt 5) { $capexRatio = Lerp $s.CapexStart $s.CapexEnd (D '0.444444444444444444') }
        [decimal]$daRatio = Lerp $s.DaStart $s.DaEnd $w
        [decimal]$wcRatio = Lerp $s.WcStart $s.WcEnd $w
        [decimal]$otherRatio = Lerp $s.OtherStart $terminalOtherRatio $w
        if ($s.Id -eq 'O4' -and $row.P -eq 3) { $otherRatio += D '0.020' }
        if ($s.Id -eq 'O4' -and $row.P -eq 4) { $otherRatio += D '0.010' }
        if ($s.Id -eq 'O5' -and $row.P -le 3) { $otherRatio += D '0.006' }
        [decimal]$interestRate = D $s.Interest[$i]
        [decimal]$interest = $debt * $interestRate
        [decimal]$ebt = $row.EBIT - $interest
        [decimal]$nci = $row.Revenue * $nciRevenueRatio
        [decimal]$commonNi = ($ebt * ([decimal]1 - $row.TaxRate)) - $nci
        [decimal]$da = $row.Revenue * $daRatio
        [decimal]$capex = $row.Revenue * $capexRatio
        [decimal]$wc = $row.Revenue * $wcRatio
        [decimal]$other = $row.Revenue * $otherRatio
        [decimal]$netInvestment = $capex - $da + $wc + $other
        [decimal]$netBorrowing = if ($zeroBorrowing) { 0 } else { $L * $netInvestment }
        [decimal]$ownerCash = $commonNi + $da - $capex - $wc - $other + $netBorrowing
        $debt += $netBorrowing
        $nwcBalance += $wc
        $longTermOperatingCapital += ($capex - $da + $other)
        $ic += $netInvestment
        if ([math]::Abs([double](($nwcBalance + $longTermOperatingCapital) - $ic)) -gt 0.02) { throw "Operating balance sheet failed in $($s.Id) period $($row.P)." }
        [decimal]$df = DF $r $row.P
        [decimal]$pv = $ownerCash * $df
        $pvCash += $pv
        Add-Member -InputObject $row -NotePropertyName InterestRate -NotePropertyValue $interestRate
        Add-Member -InputObject $row -NotePropertyName Interest -NotePropertyValue $interest
        Add-Member -InputObject $row -NotePropertyName NCI -NotePropertyValue $nci
        Add-Member -InputObject $row -NotePropertyName CommonNI -NotePropertyValue $commonNi
        Add-Member -InputObject $row -NotePropertyName DA -NotePropertyValue $da
        Add-Member -InputObject $row -NotePropertyName Capex -NotePropertyValue $capex
        Add-Member -InputObject $row -NotePropertyName WC -NotePropertyValue $wc
        Add-Member -InputObject $row -NotePropertyName Other -NotePropertyValue $other
        Add-Member -InputObject $row -NotePropertyName NetInvestment -NotePropertyValue $netInvestment
        Add-Member -InputObject $row -NotePropertyName NetBorrowing -NotePropertyValue $netBorrowing
        Add-Member -InputObject $row -NotePropertyName OwnerCash -NotePropertyValue $ownerCash
        Add-Member -InputObject $row -NotePropertyName Debt -NotePropertyValue $debt
        Add-Member -InputObject $row -NotePropertyName NWCBalance -NotePropertyValue $nwcBalance
        Add-Member -InputObject $row -NotePropertyName LongTermOperatingCapital -NotePropertyValue $longTermOperatingCapital
        Add-Member -InputObject $row -NotePropertyName IC -NotePropertyValue $ic
        Add-Member -InputObject $row -NotePropertyName DF -NotePropertyValue $df
        Add-Member -InputObject $row -NotePropertyName PV -NotePropertyValue $pv
        Add-Member -InputObject $row -NotePropertyName CapexRatio -NotePropertyValue $capexRatio
        Add-Member -InputObject $row -NotePropertyName DARatio -NotePropertyValue $daRatio
        Add-Member -InputObject $row -NotePropertyName WCRatio -NotePropertyValue $wcRatio
        Add-Member -InputObject $row -NotePropertyName OtherRatio -NotePropertyValue $otherRatio
    }

    # Terminal year (period 11 receipt used to capitalize value at the end of period 10).
    [decimal]$terminalEbit = ($last.EBIT + $excessAssetIncome) * ([decimal]1 + $s.G) - $excessAssetIncome
    [decimal]$terminalNopat = $terminalEbit * ([decimal]1 - $normalizedTaxRate)
    [decimal]$terminalInterestRate = D $s.Interest[9]
    [decimal]$terminalInterest = $debt * $terminalInterestRate
    [decimal]$terminalNci = $terminalRevenue * $nciRevenueRatio
    [decimal]$terminalCommonNi = (($terminalEbit - $terminalInterest) * ([decimal]1 - $normalizedTaxRate)) - $terminalNci
    [decimal]$terminalDa = $terminalRevenue * $terminalDaRatio
    [decimal]$terminalCapex = $terminalRevenue * $terminalCapexRatio
    [decimal]$terminalWc = $terminalRevenue * $terminalWcRatio
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc + $terminalOther
    [decimal]$terminalNetBorrowing = if ($zeroBorrowing) { 0 } else { $L * $terminalNetInvestment }
    [decimal]$terminalOwnerCash = $terminalCommonNi + $terminalDa - $terminalCapex - $terminalWc - $terminalOther + $terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($r - $s.G)
    [decimal]$pvTerminal = $terminalValue * (DF $r 10)
    [decimal]$equityValue = $pvCash + $pvTerminal + $excessAssets
    [decimal]$perShare = $equityValue / $shares
    [decimal]$reinvestmentRate = $terminalNetInvestment / $last.NOPAT
    [decimal]$growthOverReinvestment = $s.G / $reinvestmentRate
    [decimal]$bsRonic = ($terminalNopat - $last.NOPAT) / $terminalNetInvestment

    return [pscustomobject]@{
        Scenario=$s; Rows=$rows; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEbit; TerminalNOPAT=$terminalNopat;
        TerminalCommonNI=$terminalCommonNi; TerminalDA=$terminalDa; TerminalCapex=$terminalCapex; TerminalWC=$terminalWc;
        TerminalOther=$terminalOther; TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing;
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PVTerminal=$pvTerminal; PVCash=$pvCash;
        EquityValue=$equityValue; PerShare=$perShare; ReinvestmentRate=$reinvestmentRate; GrowthOverReinvestment=$growthOverReinvestment;
        BSRonic=$bsRonic; TerminalOtherRatio=$terminalOtherRatio; ZeroBorrowing=$zeroBorrowing; HoldPreFade=$holdPreFade
    }
}

function Value-At-Rate($result, [decimal]$rate) {
    [decimal]$pv = 0
    foreach ($row in $result.Rows) { $pv += $row.OwnerCash * (DF $rate $row.P) }
    [decimal]$tv = $result.TerminalOwnerCash / ($rate - $result.Scenario.G)
    $pv += $tv * (DF $rate 10)
    $pv += $excessAssets
    return $pv / $shares
}

$results = [System.Collections.Generic.List[object]]::new()
foreach ($s in $scenarios) {
    $base = Build-Scenario $s $false $false
    $zero = Build-Scenario $s $true $false
    $preFade = Build-Scenario $s $false $true
    Add-Member -InputObject $base -NotePropertyName ZeroBorrowPerShare -NotePropertyValue $zero.PerShare
    Add-Member -InputObject $base -NotePropertyName PreFadePerShare -NotePropertyValue $preFade.PerShare
    Add-Member -InputObject $base -NotePropertyName LowRatePerShare -NotePropertyValue (Value-At-Rate $base ($r - (D '0.01')))
    Add-Member -InputObject $base -NotePropertyName HighRatePerShare -NotePropertyValue (Value-At-Rate $base ($r + (D '0.01')))
    $results.Add($base)
}

# O6: representative parent restructuring at the November 2028 refinancing wall.
# Common funds operating/legal shortfalls; recovery is zero because parent debt ranks
# ahead of common and regulated subsidiary capital is not freely distributable.
[decimal]$o6Shortfall1 = D '-5000'
[decimal]$o6Shortfall2 = D '-10000'
[decimal]$o6Pv1 = $o6Shortfall1 * (DF $r 1)
[decimal]$o6Pv2 = $o6Shortfall2 * (DF $r 2)
[decimal]$o6Recovery = 0
[decimal]$o6UnflooredEquity = $o6Pv1 + $o6Pv2 + $o6Recovery + $excessAssets
[decimal]$o6UnflooredPerShare = $o6UnflooredEquity / $shares
[decimal]$o6PerShare = [decimal]0

# Weighted value.
[decimal]$weighted = 0
foreach ($result in $results) { $weighted += $result.Scenario.Probability * $result.PerShare }
$weighted += (D '0.005') * $o6PerShare

# Historical comparison: normalized TTM operating return on opening invested capital.
[decimal]$ttmReportedOperatingIncome = D '23924'
[decimal]$ttmPretaxNormalization = D '1901'
[decimal]$ttmNormalizedNopat = ($ttmReportedOperatingIncome + $ttmPretaxNormalization) * ([decimal]1 - $normalizedTaxRate)
[decimal]$ttmNormalizedOperatingReturn = $ttmNormalizedNopat / $reportedInvestedCapital

Write-Output ("Known decimal test: 100 * 1.10 = {0}" -f $known)
Write-Output ("r: {0} + {1} = {2} ({3}%)" -f $treasury10y,$impliedErp,$r,(Pct $r))
Write-Output ("Invested capital: debt {0} + equity {1} - excess assets {2} = {3}; L = {4}" -f $reportedDebt,$reportedTotalEquity,$excessAssets,$reportedInvestedCapital,$L)
Write-Output ("September operating balance sheet: NWC {0:N0}; long-lived/other operating capital {1:N0}; invested capital {2:N0}" -f $reportedOperatingNwc,$reportedLongTermOperatingCapital,$reportedInvestedCapital)
Write-Output ("Valuation-date opening balances after 46-day stub: debt {0:N2}; NWC {1:N2}; long-lived/other capital {2:N2}; invested capital {3:N2}; stub net investment {4:N2}" -f $openingDebt,$openingOperatingNwc,$openingLongTermOperatingCapital,$openingInvestedCapital,$stubNetInvestment)
Write-Output ("Normalized TTM operating return: {0}%" -f (Pct $ttmNormalizedOperatingReturn))
Write-Output ("Q4 adjusted common-income floor: {0:N2}; implied Q4 EBIT {1:N2}; Q3 adjusted segment-margin scale {2}%" -f $q4AdjustedCommonIncomeFloor,$q4GuidedEbit,(Pct $q4MarginScale))
Write-Output ''

[decimal]$q3AdjustedCommonNI = (D '4.69') * (D '902')
[decimal]$q3AdjustedRevenue = D '112715'
[decimal]$q3AdjustedNetMargin = $q3AdjustedCommonNI / $q3AdjustedRevenue
[decimal]$q3Capex = D '859'
[decimal]$q3ReportedRevenue = D '112694'
[decimal]$q3Da = D '1073'
[decimal]$q3CapexRatio = $q3Capex / $q3ReportedRevenue
[decimal]$q3DaRatio = $q3Da / $q3ReportedRevenue
Write-Output 'Period-1 comparison:'
Write-Output ("Q3 annualized revenue {0:N0}; adjusted net margin {1}%; capex/revenue {2}%; D&A/revenue {3}%; reported tax {4}%" -f $q3AnnualRevenue,(Pct $q3AdjustedNetMargin),(Pct $q3CapexRatio),(Pct $q3DaRatio),(Pct (D '0.222')))
foreach ($result in $results) {
    $p1 = $result.Rows[0]
    Write-Output ("{0}: revenue {1:N0}; common net margin {2}%; capex/revenue {3}%; D&A/revenue {4}%; tax {5}%" -f $result.Scenario.Id,$p1.Revenue,(Pct ($p1.CommonNI/$p1.Revenue)),(Pct $p1.CapexRatio),(Pct $p1.DARatio),(Pct $p1.TaxRate))
}
Write-Output ''

foreach ($result in $results) {
    $s = $result.Scenario
    Write-Output ("### {0} {1}" -f $s.Id,$s.Name)
    Write-Output '|P|End|UHC rev|OH rev|Insight rev|Rx rev|Consol. rev|EBIT|Interest|Tax|Common NI|'
    Write-Output '|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $result.Rows) {
        Write-Output ("|{0}|{1:yyyy-MM-dd}|{2:N0}|{3:N0}|{4:N0}|{5:N0}|{6:N0}|{7:N0}|{8:N0}|{9}%|{10:N0}|" -f $row.P,$row.EndDate,$row.SegmentRevenue.UHC,$row.SegmentRevenue.OH,$row.SegmentRevenue.OI,$row.SegmentRevenue.ORx,$row.Revenue,$row.EBIT,$row.Interest,(Pct $row.TaxRate),$row.CommonNI)
    }
    Write-Output ''
    Write-Output '|P|Common NI|D&A|Capex|WC inv.|Other reinv.|Net inv.|Net borrowing|Owner cash|NWC balance|Long-lived/other capital|Debt|Invested capital|PV owner cash|'
    Write-Output '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $result.Rows) {
        Write-Output ("|{0}|{1:N0}|{2:N0}|{3:N0}|{4:N0}|{5:N0}|{6:N0}|{7:N0}|{8:N0}|{9:N0}|{10:N0}|{11:N0}|{12:N0}|{13:N0}|" -f $row.P,$row.CommonNI,$row.DA,$row.Capex,$row.WC,$row.Other,$row.NetInvestment,$row.NetBorrowing,$row.OwnerCash,$row.NWCBalance,$row.LongTermOperatingCapital,$row.Debt,$row.IC,$row.PV)
    }
    Write-Output ("Terminal: revenue {0:N0}; common NI {1:N0}; D&A {2:N0}; capex {3:N0}; WC {4:N0}; other reinvestment {5:N0}; net investment {6:N0}; net borrowing {7:N0}; owner cash {8:N0}" -f $result.TerminalRevenue,$result.TerminalCommonNI,$result.TerminalDA,$result.TerminalCapex,$result.TerminalWC,$result.TerminalOther,$result.TerminalNetInvestment,$result.TerminalNetBorrowing,$result.TerminalOwnerCash)
    Write-Output ("Terminal reinvestment rate {0}%; g/reinvestment {1}%; balance-sheet incremental return {2}%; r {3}%" -f (Pct $result.ReinvestmentRate),(Pct $result.GrowthOverReinvestment),(Pct $result.BSRonic),(Pct $r))
    Write-Output ('PV years 1-10 {0:N0}; PV terminal {1:N0}; excess assets {2:N0}; equity {3:N0}; per share ${4:N2}' -f $result.PVCash,$result.PVTerminal,$excessAssets,$result.EquityValue,$result.PerShare)
    Write-Output ('Sensitivities: zero net borrowing ${0:N2}; pre-fade ratios held after P5 ${1:N2}; r-100bp ${2:N2}; r+100bp ${3:N2}' -f $result.ZeroBorrowPerShare,$result.PreFadePerShare,$result.LowRatePerShare,$result.HighRatePerShare)
    Write-Output ''
}

Write-Output '### O6 Parent restructuring'
Write-Output ('P1 owner funding {0:N0}; P2 owner funding {1:N0}; common recovery {2:N0}; excess assets {3:N0}; unfloored equity {4:N0}; unfloored per share ${5:N2}; reported per share ${6:N2}' -f $o6Shortfall1,$o6Shortfall2,$o6Recovery,$excessAssets,$o6UnflooredEquity,$o6UnflooredPerShare,$o6PerShare)
Write-Output ''
Write-Output ('Probability-weighted scenario value per share: ${0:N2}' -f $weighted)
