# Duolingo Stage 3 model. Amounts are USD millions except per-share data and indices.
# Inputs are stated here so later stages can change and rerun them.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function F([decimal]$x, [int]$n = 3) { return $x.ToString("F$n", [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$x, [int]$n = 2) { return ($x * 100).ToString("F$n", [Globalization.CultureInfo]::InvariantCulture) + '%' }
function A([string]$s) { return @($s.Split(',') | ForEach-Object { D $_ }) }

# Required arithmetic smoke test.
$smoke = (D '10') / (D '4')
if ($smoke -ne (D '2.5')) { throw 'Decimal arithmetic smoke test failed.' }

# Common constants.
$valuationDate = [datetime]'2026-11-09'
$treasury10y = D '0.0486'       # 2026-11-06 Daily Treasury Par Yield Curve Rates
$impliedErp = D '0.0441'        # 2026-11-01 Damodaran TTM adjusted-payout implied ERP
$r = $treasury10y + $impliedErp
$shares = D '50.778260'
$excessAssets = D '1331.197'
$debt0 = D '0'

# Research-stage starting financials and September 30, 2026 operating balance sheet.
$ttmRevenue = D '1182.296'
$guide2026Revenue = D '1221'
$guideQ4Revenue = D '322'
$q4DaysRemaining = D '52'
$q4Days = D '92'
$days2027ThroughNov9 = D '313'
$days2027 = D '365'

# Latest-quarter annualized comparison, excluding identified Q3 one-offs.
$q3Revenue = D '309.007'
$q3OperatingIncome = D '24.196'
$q3AdjustedOperatingIncome = $q3OperatingIncome + (D '11.4') + (D '1.6') + (D '5.0') + (D '0.2') - (D '4.1')
$q3AdjustedOperatingMargin = $q3AdjustedOperatingIncome / $q3Revenue
$q3RevenueRunRate = $q3Revenue * (D '4')
$q3CapexRunRate = ((D '3.131') + (D '10.973')) * (D '4')
$q3DARunRate = (D '4.280') * (D '4')
$q3TaxRate = (D '8.402') / (D '35.567')

$operatingCash0 = D '150'
$ar0 = D '142.056'
$deferredCost0 = D '106.188'
$prepaid0 = D '29.582'
$deferredRevenue0 = D '513.567'
$ap0 = D '13.740'
$accrued0 = D '70.536'
$nowc0 = $ar0 + $deferredCost0 + $prepaid0 - $deferredRevenue0 - $ap0 - $accrued0
$netFixed0 = (D '53.020') + (D '26.216') # PP&E plus finite-lived intangible assets
$otherOperatingNet0 = (D '40.341') + (D '4.422') + (D '73.359') - (D '84.216') # goodwill + other assets + ROU asset - long lease liability
$investedCapital0 = $operatingCash0 + $nowc0 + $netFixed0 + $otherOperatingNet0
$L = D '0' # no funded debt; debt / invested capital is therefore 0%, despite negative operating IC

# TTM revenue-stream weights, normalized for allocation of the non-platform remainder.
$sub0 = D '1021.214'
$ads0 = D '82.707'
$det0 = D '41.563'
$iapOther0 = D '36.812'
$coreTotal0 = $sub0 + $ads0 + $det0 + $iapOther0
$wSub = $sub0 / $coreTotal0
$wAds = $ads0 / $coreTotal0
$wDet = $det0 / $coreTotal0
$wIapOther = $iapOther0 / $coreTotal0

# Each path specifies annual rates/ratios for P1-P10. Growth is applied from P2 onward;
# P1 is built from the unelapsed 52/92 of guided Q4 2026 plus 313/365 of outcome FY2027.
$configs = [ordered]@{}
$configs.O1 = @{
    Name='Learning platform'; Probability=D '0.230'; FY27Growth=D '0.18'; G=D '0.030'
    Growth=A '0.18,0.16,0.14,0.12,0.10,0.08,0.07,0.06,0.05,0.045'
    Gross=A '0.725,0.730,0.735,0.740,0.745,0.748,0.750,0.750,0.750,0.750'
    Op=A '0.140,0.170,0.200,0.220,0.240,0.260,0.275,0.290,0.300,0.310'
    RD=A '0.310,0.300,0.290,0.280,0.270,0.260,0.250,0.240,0.230,0.220'
    SM=A '0.140,0.135,0.130,0.125,0.120,0.115,0.110,0.105,0.100,0.095'
    DA=A '0.014,0.015,0.016,0.017,0.018,0.019,0.020,0.021,0.022,0.024'
    Capex=A '0.038,0.042,0.045,0.047,0.048,0.048,0.047,0.046,0.044,0.043'
    NWC=A '-0.270,-0.268,-0.265,-0.262,-0.258,-0.254,-0.250,-0.247,-0.243,-0.240'
    SBC=A '0.135,0.130,0.122,0.115,0.108,0.101,0.095,0.090,0.085,0.080'
    Platform=A '0.010,0.030,0.050,0.080,0.100,0.120,0.140,0.160,0.180,0.200'
    PaidGrowth=A '0.16,0.15,0.14,0.13,0.12,0.10,0.09,0.08,0.07,0.06'
    BookGrowth=A '0.17,0.16,0.15,0.14,0.13,0.11,0.10,0.09,0.08,0.07'
    EngageGrowth=A '0.18,0.17,0.15,0.13,0.11,0.09,0.08,0.07,0.06,0.05'
    InternalCause=A '0,0,0,0,0,0,0,0,0,0'; ExternalCause=A '0,0,0,0,0,0,0,0,0,0'; Solvency=A '0,0,0,0,0,0,0,0,0,0'
}
$configs.O2 = @{
    Name='Language compounder'; Probability=D '0.390'; FY27Growth=D '0.15'; G=D '0.030'
    Growth=A '0.15,0.13,0.12,0.10,0.09,0.08,0.07,0.06,0.05,0.04'
    Gross=A '0.727,0.732,0.737,0.741,0.744,0.746,0.747,0.747,0.746,0.745'
    Op=A '0.135,0.160,0.180,0.195,0.210,0.220,0.230,0.240,0.250,0.260'
    RD=A '0.300,0.292,0.284,0.276,0.268,0.260,0.252,0.244,0.237,0.230'
    SM=A '0.140,0.135,0.130,0.125,0.120,0.116,0.112,0.108,0.104,0.100'
    DA=A '0.014,0.015,0.016,0.017,0.018,0.019,0.020,0.021,0.022,0.022'
    Capex=A '0.036,0.038,0.040,0.041,0.041,0.041,0.041,0.040,0.040,0.040'
    NWC=A '-0.270,-0.269,-0.268,-0.266,-0.264,-0.261,-0.258,-0.255,-0.252,-0.250'
    SBC=A '0.130,0.124,0.118,0.112,0.106,0.100,0.095,0.090,0.085,0.080'
    Platform=A '0.003,0.005,0.008,0.010,0.012,0.015,0.018,0.020,0.022,0.025'
    PaidGrowth=A '0.14,0.13,0.12,0.11,0.10,0.07,0.07,0.065,0.06,0.06'
    BookGrowth=A '0.15,0.13,0.12,0.11,0.10,0.07,0.068,0.065,0.062,0.06'
    EngageGrowth=A '0.16,0.14,0.13,0.11,0.10,0.08,0.07,0.06,0.05,0.04'
    InternalCause=A '0,0,0,0,0,0,0,0,0,0'; ExternalCause=A '0,0,0,0,0,0,0,0,0,0'; Solvency=A '0,0,0,0,0,0,0,0,0,0'
}
$configs.O3 = @{
    Name='Mature utility'; Probability=D '0.250'; FY27Growth=D '0.10'; G=D '0.025'
    Growth=A '0.10,0.08,0.07,0.06,0.05,0.045,0.040,0.035,0.0325,0.030'
    Gross=A '0.728,0.731,0.734,0.736,0.738,0.739,0.740,0.740,0.740,0.740'
    Op=A '0.125,0.140,0.150,0.160,0.170,0.180,0.185,0.190,0.195,0.200'
    RD=A '0.300,0.295,0.290,0.285,0.280,0.275,0.270,0.265,0.260,0.255'
    SM=A '0.145,0.141,0.137,0.133,0.129,0.125,0.121,0.117,0.113,0.110'
    DA=A '0.014,0.015,0.016,0.017,0.018,0.019,0.020,0.020,0.020,0.020'
    Capex=A '0.034,0.036,0.038,0.040,0.040,0.040,0.040,0.040,0.040,0.040'
    NWC=A '-0.265,-0.260,-0.255,-0.250,-0.245,-0.240,-0.235,-0.230,-0.225,-0.220'
    SBC=A '0.125,0.118,0.111,0.104,0.097,0.090,0.085,0.080,0.075,0.070'
    Platform=A '0.003,0.004,0.005,0.006,0.007,0.009,0.010,0.012,0.014,0.015'
    PaidGrowth=A '0.09,0.08,0.07,0.06,0.05,0.04,0.035,0.03,0.025,0.02'
    BookGrowth=A '0.09,0.08,0.07,0.06,0.05,0.04,0.035,0.03,0.025,0.02'
    EngageGrowth=A '0.10,0.09,0.08,0.07,0.06,0.05,0.04,0.035,0.03,0.025'
    InternalCause=A '0,0,0,0,0,0,0,0,0,0'; ExternalCause=A '0,0,0,0,0,0,0,0,0,0'; Solvency=A '0,0,0,0,0,0,0,0,0,0'
}
$configs.O4 = @{
    Name='AI substitution'; Probability=D '0.075'; FY27Growth=D '0.08'; G=D '0.015'
    Growth=A '0.08,0.03,-0.02,-0.04,-0.04,-0.02,0,0.01,0.02,0.025'
    Gross=A '0.720,0.700,0.680,0.670,0.670,0.675,0.680,0.685,0.690,0.695'
    Op=A '0.135,0.080,0.040,0.020,0.020,0.025,0.030,0.040,0.055,0.070'
    RD=A '0.310,0.320,0.325,0.325,0.320,0.315,0.310,0.305,0.300,0.295'
    SM=A '0.150,0.155,0.160,0.160,0.160,0.155,0.150,0.145,0.140,0.135'
    DA=A '0.014,0.015,0.016,0.017,0.018,0.018,0.018,0.018,0.019,0.019'
    Capex=A '0.035,0.035,0.034,0.033,0.032,0.031,0.030,0.030,0.030,0.030'
    NWC=A '-0.250,-0.235,-0.215,-0.195,-0.180,-0.165,-0.150,-0.135,-0.120,-0.100'
    SBC=A '0.125,0.115,0.105,0.095,0.085,0.075,0.068,0.062,0.056,0.050'
    Platform=A '0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002'
    PaidGrowth=A '0.06,-0.03,-0.06,-0.07,-0.06,-0.03,-0.01,0.01,0.02,0.025'
    BookGrowth=A '0.06,-0.02,-0.05,-0.06,-0.05,-0.03,-0.01,0.01,0.02,0.025'
    EngageGrowth=A '0.05,-0.01,-0.04,-0.05,-0.04,-0.02,0,0.01,0.02,0.025'
    InternalCause=A '0,0,0,0,0,0,0,0,0,0'; ExternalCause=A '0,1,1,1,1,1,1,1,1,1'; Solvency=A '0,0,0,0,0,0,0,0,0,0'
}
$configs.O5 = @{
    Name='Trust fracture'; Probability=D '0.050'; FY27Growth=D '0.05'; G=D '0.020'
    Growth=A '0.05,-0.02,-0.06,-0.06,-0.04,-0.01,0.01,0.02,0.025,0.030'
    Gross=A '0.715,0.690,0.660,0.650,0.655,0.665,0.675,0.685,0.695,0.700'
    Op=A '0.120,0.080,0.050,0.060,0.070,0.080,0.090,0.095,0.100,0.105'
    RD=A '0.310,0.320,0.325,0.320,0.315,0.310,0.300,0.295,0.290,0.285'
    SM=A '0.150,0.160,0.165,0.165,0.160,0.155,0.150,0.145,0.140,0.135'
    DA=A '0.014,0.015,0.016,0.017,0.018,0.018,0.019,0.019,0.020,0.020'
    Capex=A '0.036,0.036,0.035,0.034,0.033,0.033,0.033,0.033,0.033,0.033'
    NWC=A '-0.245,-0.220,-0.185,-0.150,-0.125,-0.110,-0.105,-0.105,-0.108,-0.110'
    SBC=A '0.125,0.116,0.107,0.098,0.089,0.080,0.075,0.070,0.065,0.060'
    Platform=A '0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002'
    PaidGrowth=A '0.03,-0.05,-0.08,-0.07,-0.04,-0.01,0.01,0.02,0.025,0.03'
    BookGrowth=A '0.04,-0.04,-0.07,-0.06,-0.03,-0.01,0.01,0.02,0.025,0.03'
    EngageGrowth=A '0.05,-0.04,-0.07,-0.06,-0.03,-0.01,0.01,0.02,0.025,0.03'
    InternalCause=A '0,1,1,1,1,1,1,1,1,1'; ExternalCause=A '0,0,0,0,0,0,0,0,0,0'; Solvency=A '0,0,0,0,0,0,0,0,0,0'
}

function Build-Model([string]$id, [hashtable]$c, [decimal]$discountRate, [bool]$holdP5Ratios) {
    $rows = @()
    $p1 = $guideQ4Revenue * $q4DaysRemaining / $q4Days + $guide2026Revenue * ((D '1') + $c.FY27Growth) * $days2027ThroughNov9 / $days2027
    $revenue = $p1
    $openingNwc = $nowc0
    $fixed = $netFixed0
    $paidIndex = D '100'; $bookIndex = D '100'; $engageIndex = D '100'
    $df = D '1'; $pvExplicit = D '0'
    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) { $revenue = $revenue * ((D '1') + $c.Growth[$i]) }
        $j = if ($holdP5Ratios -and $i -ge 5) { 4 } else { $i }
        $grossMargin = $c.Gross[$j]
        $opMargin = $c.Op[$j]
        $rdRatio = $c.RD[$j]
        $smRatio = $c.SM[$j]
        $daRatio = $c.DA[$j]
        $capexRatio = $c.Capex[$j]
        $nwcRatio = $c.NWC[$j]
        $sbcRatio = $c.SBC[$j]
        $platformShare = $c.Platform[$i]
        $coreRevenue = $revenue * ((D '1') - $platformShare)
        $subscription = $coreRevenue * $wSub
        $advertising = $coreRevenue * $wAds
        $det = $coreRevenue * $wDet
        $iapOther = $coreRevenue * $wIapOther
        $platform = $revenue * $platformShare

        $grossProfit = $revenue * $grossMargin
        $costRevenue = $revenue - $grossProfit
        $rd = $revenue * $rdRatio
        $sm = $revenue * $smRatio
        $gaRatio = $grossMargin - $opMargin - $rdRatio - $smRatio
        $ga = $revenue * $gaRatio
        $operatingIncome = $revenue * $opMargin
        $interestExpense = D '0'
        $pretax = $operatingIncome - $interestExpense
        $tax = if ($pretax -gt 0) { $pretax * (D '0.24') } else { D '0' }
        $netIncome = $pretax - $tax
        $da = $revenue * $daRatio
        $capex = $revenue * $capexRatio
        $endingNwc = $revenue * $nwcRatio
        $wcInvestment = $endingNwc - $openingNwc
        $otherReinvestment = D '0'
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $fixed = $fixed + $capex - $da
        $investedCapital = $operatingCash0 + $endingNwc + $fixed + $otherOperatingNet0
        $paidIndex = $paidIndex * ((D '1') + $c.PaidGrowth[$i])
        $bookIndex = $bookIndex * ((D '1') + $c.BookGrowth[$i])
        $engageIndex = $engageIndex * ((D '1') + $c.EngageGrowth[$i])
        $df = $df * ((D '1') + $discountRate)
        $pv = $ownerCash / $df
        $pvExplicit += $pv
        $scheduleGrowth = if ($i -eq 0) { ($revenue / $ttmRevenue) - (D '1') } else { $c.Growth[$i] }
        $subYieldIndex = (($subscription / $sub0) / ($paidIndex / (D '100'))) * (D '100')
        $adYieldIndex = (($advertising / $ads0) / ($engageIndex / (D '100'))) * (D '100')
        $detVolumeIndex = ($det / $det0) * (D '100') # constant DET price index of 100
        $iapYieldIndex = (($iapOther / $iapOther0) / ($engageIndex / (D '100'))) * (D '100')
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd'); Revenue=$revenue; Growth=$scheduleGrowth
            Subscription=$subscription; Advertising=$advertising; DET=$det; IAPOther=$iapOther; Platform=$platform; PlatformShare=$platformShare
            GrossMargin=$grossMargin; CostRevenue=$costRevenue; GrossProfit=$grossProfit; RD=$rd; SM=$sm; GA=$ga; OpMargin=$opMargin; OperatingIncome=$operatingIncome
            InterestExpense=$interestExpense; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; SBC=$revenue*$sbcRatio
            DA=$da; Capex=$capex; EndingNWC=$endingNwc; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OperatingCash=$operatingCash0; NetFixed=$fixed; OtherOperatingNet=$otherOperatingNet0; InvestedCapital=$investedCapital; Debt=$debt0
            PaidIndex=$paidIndex; BookingIndex=$bookIndex; EngageIndex=$engageIndex; SubYieldIndex=$subYieldIndex; AdYieldIndex=$adYieldIndex; DETVolumeIndex=$detVolumeIndex; IAPYieldIndex=$iapYieldIndex
            PaidGrowth=$c.PaidGrowth[$i]; BookGrowth=$c.BookGrowth[$i]; EngageGrowth=$c.EngageGrowth[$i]
            InternalCause=$c.InternalCause[$i]; ExternalCause=$c.ExternalCause[$i]; Solvency=$c.Solvency[$i]
            DiscountFactor=$df; PV=$pv; GARatio=$gaRatio; CapexRatio=$capexRatio; DARatio=$daRatio; NWCRatio=$nwcRatio
        }
        $openingNwc = $endingNwc
    }

    $last = $rows[9]
    $terminalRevenue = $last.Revenue * ((D '1') + $c.G)
    $terminalOpIncome = $terminalRevenue * $last.OpMargin
    $terminalTax = if ($terminalOpIncome -gt 0) { $terminalOpIncome * (D '0.24') } else { D '0' }
    $terminalNetIncome = $terminalOpIncome - $terminalTax
    $terminalDA = $terminalRevenue * $last.DARatio
    $terminalCapex = $terminalRevenue * $last.CapexRatio
    $terminalNwc = $terminalRevenue * $last.NWCRatio
    $terminalWcInvestment = $terminalNwc - $last.EndingNWC
    $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWcInvestment
    $terminalBorrowing = $L * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncome + $terminalDA - $terminalCapex - $terminalWcInvestment + $terminalBorrowing
    $terminalValue = $terminalOwnerCash / ($discountRate - $c.G)
    $pvTerminal = $terminalValue / $last.DiscountFactor
    $operatingValue = $pvExplicit + $pvTerminal
    $unflooredEquity = $operatingValue + $excessAssets - $debt0
    $equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { D '0' }
    $perShare = $equity / $shares
    $terminalNopat = $terminalNetIncome
    $reinvestmentRate = $terminalNetInvestment / $terminalNopat
    $impliedRonic = $c.G / $reinvestmentRate
    $terminalFixed = $last.NetFixed + $terminalCapex - $terminalDA
    $terminalIC = $operatingCash0 + $terminalNwc + $terminalFixed + $otherOperatingNet0
    $lastNopat = $last.NetIncome
    $deltaNopat = $terminalNopat - $lastNopat
    $deltaIC = $terminalIC - $last.InvestedCapital
    $bsRonic = $deltaNopat / $deltaIC
    return [pscustomobject]@{
        ID=$id; Config=$c; Rows=$rows; P1=$p1; PVExplicit=$pvExplicit; TerminalRevenue=$terminalRevenue; TerminalNetIncome=$terminalNetIncome
        TerminalDA=$terminalDA; TerminalCapex=$terminalCapex; TerminalNWC=$terminalNwc; TerminalWCInvestment=$terminalWcInvestment
        TerminalNetInvestment=$terminalNetInvestment; TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        OperatingValue=$operatingValue; UnflooredEquity=$unflooredEquity; Equity=$equity; PerShare=$perShare
        ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$impliedRonic; TerminalIC=$terminalIC; DeltaNOPAT=$deltaNopat; DeltaIC=$deltaIC; BSRONIC=$bsRonic
    }
}

function Write-Row([object[]]$vals) { Write-Output ('| ' + ($vals -join ' | ') + ' |') }
function Print-Model([object]$m) {
    $id=$m.ID; $c=$m.Config; $rows=$m.Rows
    Write-Output "## $id $($c.Name)"
    Write-Output '### Segment revenue and drivers'
    Write-Row @('P/end','Revenue','Growth','Subscriptions','Advertising','DET','IAP/other','Platform','Platform share','Paid idx','Bookings idx','Engagement idx')
    Write-Row @('---','---:','---:','---:','---:','---:','---:','---:','---:','---:','---:','---:')
    foreach($x in $rows){ Write-Row @($x.Period.ToString()+'/'+$x.EndDate,(F $x.Revenue),(Pct $x.Growth),(F $x.Subscription),(F $x.Advertising),(F $x.DET),(F $x.IAPOther),(F $x.Platform),(Pct $x.PlatformShare),(F $x.PaidIndex 1),(F $x.BookingIndex 1),(F $x.EngageIndex 1)) }
    Write-Output 'Driver identities: subscription = paid-volume index x subscription-yield index; advertising = engagement index x ad-yield index; DET = test-volume index x constant price index 100; IAP/other = engagement index x IAP-yield index.'
    Write-Row @('P','Subscription yield idx','Ad yield idx','DET volume idx','IAP/other yield idx')
    Write-Row @('---','---:','---:','---:','---:')
    foreach($x in $rows){ Write-Row @($x.Period,(F $x.SubYieldIndex 1),(F $x.AdYieldIndex 1),(F $x.DETVolumeIndex 1),(F $x.IAPYieldIndex 1)) }
    Write-Output '### Income statement'
    Write-Row (@('Line') + @(1..10 | ForEach-Object { "P$_" }))
    Write-Row (@('---') + @(1..10 | ForEach-Object { '---:' }))
    $lineMap=[ordered]@{
        'Revenue'='Revenue'; 'Cost of revenue'='CostRevenue'; 'Gross profit'='GrossProfit'; 'R&D'='RD'; 'Sales & marketing'='SM'; 'G&A'='GA';
        'Operating income'='OperatingIncome'; 'Interest expense'='InterestExpense'; 'Pretax income'='Pretax'; 'Cash tax'='Tax'; 'Net income to common'='NetIncome'; 'SBC (memo; expensed)'='SBC'
    }
    foreach($label in $lineMap.Keys){ $prop=$lineMap[$label]; Write-Row (@($label)+@($rows|ForEach-Object{F $_.$prop})) }
    Write-Output '### Owner-cash bridge'
    Write-Row (@('Line') + @(1..10 | ForEach-Object { "P$_" }))
    Write-Row (@('---') + @(1..10 | ForEach-Object { '---:' }))
    $bridge=[ordered]@{'Net income to common'='NetIncome';'Plus D&A'='DA';'Less capex'='Capex';'Less WC investment (negative = release)'='WCInvestment';'Less other reinvestment'='OtherReinvestment';'Plus net borrowing'='NetBorrowing';'Owner cash flow'='OwnerCash'}
    foreach($label in $bridge.Keys){$prop=$bridge[$label];Write-Row (@($label)+@($rows|ForEach-Object{F $_.$prop}))}
    Write-Output '### Operating balance sheet'
    Write-Row (@('Line') + @(1..10 | ForEach-Object { "P$_" }))
    Write-Row (@('---') + @(1..10 | ForEach-Object { '---:' }))
    $bs=[ordered]@{'Operating cash'='OperatingCash';'Net operating working capital'='EndingNWC';'Net PP&E/intangibles'='NetFixed';'Goodwill/other/lease net'='OtherOperatingNet';'Invested capital'='InvestedCapital';'Funded debt'='Debt'}
    foreach($label in $bs.Keys){$prop=$bs[$label];Write-Row (@($label)+@($rows|ForEach-Object{F $_.$prop}))}
    Write-Output '### Partition tests'
    Write-Row @('P','Paid growth','Booking growth','Engagement growth','Platform %','O5 cause','O4 cause','Solvency','O5 pair','O4 pair','O1 two-period','O2 P1-5 block','O2 P6-10 block')
    Write-Row @('---','---:','---:','---:','---:','---:','---:','---:','---:','---:','---:','---:','---:')
    for($i=0;$i -lt 10;$i++){
        $x=$rows[$i]
        $bothDown=if($i -ge 1 -and $rows[$i-1].PaidGrowth -lt 0 -and $x.PaidGrowth -lt 0 -and $rows[$i-1].BookGrowth -lt 0 -and $x.BookGrowth -lt 0 -and $rows[$i-1].EngageGrowth -lt 0 -and $x.EngageGrowth -lt 0){1}else{0}
        $o5=if($bothDown -eq 1 -and $x.InternalCause -eq 1){1}else{0};$o4=if($bothDown -eq 1 -and $x.ExternalCause -eq 1){1}else{0}
        $o1=if($i -ge 1 -and $rows[$i-1].PlatformShare -ge (D '0.10') -and $x.PlatformShare -ge (D '0.10')){1}else{0}
        $p15=if($i -eq 4 -and (($x.BookingIndex/(D '100')) -ge (D '1.61051'))){1}else{0}
        $p610=if($i -eq 9 -and (($x.BookingIndex/$rows[4].BookingIndex) -ge (D '1.3382255776'))){1}else{0}
        Write-Row @($x.Period,(Pct $x.PaidGrowth),(Pct $x.BookGrowth),(Pct $x.EngageGrowth),(Pct $x.PlatformShare),[int]$x.InternalCause,[int]$x.ExternalCause,[int]$x.Solvency,$o5,$o4,$o1,$p15,$p610)
    }
    Write-Output '### Discounted cash flow'
    Write-Row @('P','Owner cash','Discount factor','PV')
    Write-Row @('---','---:','---:','---:')
    foreach($x in $rows){Write-Row @($x.Period,(F $x.OwnerCash),(F $x.DiscountFactor 6),(F $x.PV))}
    Write-Row @('Explicit PV',(F $m.PVExplicit),'','')
    Write-Row @('Terminal revenue',(F $m.TerminalRevenue),'','')
    Write-Row @('Terminal NI / D&A / capex / WC investment',((F $m.TerminalNetIncome)+' / '+(F $m.TerminalDA)+' / '+(F $m.TerminalCapex)+' / '+(F $m.TerminalWCInvestment)),'','')
    Write-Row @('Terminal owner cash',(F $m.TerminalOwnerCash),'','')
    Write-Row @('Terminal value / PV',((F $m.TerminalValue)+' / '+(F $m.PVTerminal)),'','')
    Write-Row @('Operating value',(F $m.OperatingValue),'','')
    Write-Row @('Plus excess assets',(F $excessAssets),'','')
    Write-Row @('Unfloored / floored equity value',((F $m.UnflooredEquity)+' / '+(F $m.Equity)),'','')
    Write-Row @('Per share',(F $m.PerShare 2),'','')
    Write-Output "Terminal reinvestment = $(F $m.TerminalNetInvestment); reinvestment rate = $(Pct $m.ReinvestmentRate); g / reinvestment rate RONIC = $(Pct $m.ImpliedRONIC); balance-sheet incremental RONIC = $(Pct $m.BSRONIC)."
}

Write-Output "SMOKE_TEST=$smoke"
Write-Output "r=$(F $r 6); Treasury=$(F $treasury10y 6); ERP=$(F $impliedErp 6); shares=$(F $shares 6); excessAssets=$(F $excessAssets); NOWC0=$(F $nowc0); IC0=$(F $investedCapital0); L=$(F $L 6)"
Write-Output "Q3_RUN_RATE: revenue=$(F $q3RevenueRunRate); adjusted_op_income=$(F ($q3AdjustedOperatingIncome*(D '4'))); adjusted_op_margin=$(Pct $q3AdjustedOperatingMargin); capex=$(F $q3CapexRunRate); DA=$(F $q3DARunRate); tax_rate=$(Pct $q3TaxRate)"

$models=[ordered]@{}
foreach($id in $configs.Keys){$models[$id]=Build-Model $id $configs[$id] $r $false}

# Valuation sensitivities use the same schedules and change only r, or hold P5 ratios in P6-P10 and terminal.
$summary=@()
foreach($id in $configs.Keys){
    $base=$models[$id]
    $low=Build-Model $id $configs[$id] ($r-(D '0.01')) $false
    $high=Build-Model $id $configs[$id] ($r+(D '0.01')) $false
    $prefade=Build-Model $id $configs[$id] $r $true
    $summary += [pscustomobject]@{ID=$id;Name=$configs[$id].Name;Probability=$configs[$id].Probability;PerShare=$base.PerShare;LowRate=$low.PerShare;HighRate=$high.PerShare;PreFade=$prefade.PerShare;OperatingValue=$base.OperatingValue}
    Print-Model $base
}

# O6 is an event valuation: no distribution before the P2 tail event and zero common recovery.
$o6Prob=D '0.005';$o6Unfloored=D '0';$o6Value=D '0'
Write-Output '## O6 Solvency loss'
Write-Output '| P/end | Pre-event common receipt | Qualifying solvency event | Common recovery | PV |'
Write-Output '|---|---:|---:|---:|---:|'
Write-Output '| P1 / 2027-11-09 | 0.000 | 0 | 0.000 | 0.000 |'
Write-Output '| P2 / 2028-11-09 | 0.000 | 1 | 0.000 | 0.000 |'
Write-Output '| P3-P10 | n/a | event already occurred | n/a | 0.000 |'
Write-Output "Unfloored equity value=$(F $o6Unfloored); floored equity value=$(F $o6Value); per share=0.00."

Write-Output '## Valuation summary'
Write-Row @('ID','Probability','Per share','r - 100bp','r + 100bp','P5 ratios held','Net borrowing = 0')
Write-Row @('---','---:','---:','---:','---:','---:','---:')
$weighted=D '0'
foreach($x in $summary){$weighted += $x.Probability*$x.PerShare;Write-Row @($x.ID,(Pct $x.Probability),(F $x.PerShare 2),(F $x.LowRate 2),(F $x.HighRate 2),(F $x.PreFade 2),(F $x.PerShare 2))}
Write-Row @('O6',(Pct $o6Prob),'0.00','0.00','0.00','0.00','0.00')
Write-Row @('Probability-weighted', '100.00%',(F $weighted 2),'','','','')

# Exact checks required by policy.
$probSum=($configs.Values|ForEach-Object{$_.Probability}|Measure-Object -Sum).Sum+$o6Prob
if([decimal]$probSum -ne (D '1')){throw "Probability sum is $probSum"}
Write-Output "PROBABILITY_SUM=$(F ([decimal]$probSum) 9); WEIGHTED_VALUE=$(F $weighted 6)"
