param([switch]$Compact, [switch]$ExportSchedules)

$ErrorActionPreference = 'Stop'

# USD billions, billion XOM shares. Crude and Brent USD/bbl, gas USD/Mcf.
# Production and fuel sales in millions per day, chemical/specialty tonnes in millions per year.
[decimal]$treasuryYield = 0.0493d
[decimal]$equityPremium = 0.0441d
[decimal]$shares = 4.119876444d
[decimal]$debt = 34.250d
[decimal]$sepCash = 12.153d
[decimal]$minimumCash = 5d
[decimal]$sepEquity = 272.520d
[decimal]$sepAR = 66.533d
[decimal]$sepInventory = 24.802d
[decimal]$sepOtherCurrent = 4.137d
[decimal]$sepPayables = 78.642d
[decimal]$sepTaxesPayable = 7.044d
[decimal]$sepPPE = 296.955d
[decimal]$sepInvestments = 44.293d
[decimal]$sepOtherAssets = 22.044d
[decimal]$sepPension = 9.111d
[decimal]$sepDeferredTax = 39.320d
[decimal]$sepAffiliateLiabs = 0.567d
[decimal]$sepOtherLiabs = 29.463d
[decimal]$sepMinority = 6.731d
[decimal]$affiliateFinanceLease = 0.109d             # FY2025 proxy, reclassified from affiliate obligations
[decimal]$expectedQ4Buybacks = 4.890d               # $20b pace less reported $15.110b cash through Sep
[decimal]$decDividendPerShare = 1.07d
[decimal]$lastBasicShares = 4.079222444d
[decimal]$q4WorkingCapitalUse = 0.600d
[decimal]$q4NetOther = 0.224d
[decimal]$q4ShareElapsed = 2d / 3d
[decimal]$borrowingCost = 0.050d
[decimal]$marginalTax = 0.25d
[decimal]$minorityShare = 0.035d
[decimal]$historicalSGA = 11.128d
[decimal]$historicalSBC = 0.812d
[decimal]$historicalRD = 1.228d
[decimal]$historicalExplorationAndPension = 1.407d
[decimal]$q4LegacyInterest = 0.183d                 # Q3 2026 reported interest proxy for Q4 bridge
[decimal]$historicalGross = 33.538d + 25.993d + $historicalSGA + $historicalRD + $historicalExplorationAndPension
$historicTaxReturn = @'
Year,Pretax,EquityAffiliates,BookTax,CashTax,EBIT,NCI,AverageCapital,FiledROCE
2025,41.268,5.064,11.504,11.563,33.538,0.920,305.775,0.093
2024,48.873,6.194,13.810,13.293,39.531,1.383,278.102,0.127
2023,52.783,6.385,15.429,15.473,43.747,1.344,243.440,0.150
'@ | ConvertFrom-Csv
$history = [ordered]@{
    Sales = @(39.389d,244.451d,22.209d,17.771d)
    Volumes = @(4.736d,5.593d,21.303d,7.791d)
    Crude = 65.18d; Gas = 4.28d; Brent = 69d
    UpstreamOilWeight = 0.78d; EnergyOilWeight = 0.70d
    UpstreamGross = 28d; CrudeCapture = 0.47d; GasCapture = 1.70d
    Inflation = 0.02d
}
# FY2026 row is the standalone Q4 build. Chemical and specialty volumes are annualized in that row.
# Gross U is an increment to the 2025 unit anchor. E gross is USD/bbl, C and S USD/tonne.
# ChemPx and SpecPx are gross selling-price indices with FY2025 = 1.
$fiscalInputs = @'
Year,U,E,C,S,Oil,Gas,Brent,ChemPx,SpecPx,Uplift,EGross,CGross,SGross,SGA,RD,SBC,ExplPension,DDA,Capex,JV,Other,Tax,WC
2026,4.76,5.72,19.8,7.25,98,4.60,110,1.14,1.17,0.6,13.8,185,735,2.70,0.32,0.28,0.32,7.25,7.80,1.18,0.224,0.28,0.026
2027,4.93,5.72,20.9,7.62,79,4.55,86,1.08,1.10,0.7,9.9,171,675,10.9,1.30,1.05,1.28,27.6,30.0,4.70,1.30,0.29,0.026
2028,5.10,5.74,21.5,7.78,73,4.48,78,1.04,1.08,1.1,8.8,182,675,11.0,1.34,1.08,1.30,28.3,30.5,5.00,1.50,0.29,0.027
2029,5.30,5.77,22.1,7.94,71,4.52,76,1.04,1.09,1.5,8.8,190,688,11.2,1.38,1.11,1.32,29.0,31.5,5.20,1.75,0.29,0.028
2030,5.55,5.80,22.8,8.10,72,4.58,77,1.06,1.11,1.8,9.0,197,700,11.4,1.42,1.14,1.34,29.8,32.5,5.45,1.85,0.29,0.028
2031,5.68,5.82,23.3,8.27,73,4.65,78,1.08,1.13,2.0,9.1,202,712,11.6,1.46,1.17,1.36,30.6,33.0,5.60,1.90,0.29,0.028
2032,5.77,5.84,23.7,8.42,74,4.74,79,1.10,1.15,2.1,9.23,206,723,11.8,1.50,1.20,1.39,31.1,33.7,5.72,1.95,0.29,0.028
2033,5.85,5.85,24.0,8.54,75.4,4.83,80.5,1.12,1.17,2.15,9.35,210,735,12.0,1.54,1.23,1.42,31.7,34.4,5.85,2.00,0.29,0.028
2034,5.90,5.85,24.3,8.65,76.8,4.93,82.0,1.14,1.19,2.19,9.48,214,747,12.2,1.58,1.26,1.45,32.3,35.1,5.98,2.04,0.29,0.028
2035,5.94,5.85,24.6,8.76,78.3,5.03,83.5,1.16,1.21,2.22,9.61,218,760,12.4,1.62,1.30,1.48,32.9,35.9,6.11,2.08,0.29,0.028
2036,5.98,5.85,24.9,8.87,79.8,5.13,85.1,1.18,1.23,2.25,9.74,222,773,12.6,1.66,1.34,1.51,33.5,36.7,6.24,2.12,0.29,0.028
'@ | ConvertFrom-Csv

# Changes from A at FY2031 and FY2036. Linear phase-in from FY2027 and between anchors.
# U/E/C are volume deltas. Gross columns are USD per unit. Other dollars are USD billions.
# Capture is third-party tonnes in millions. CCS fee and cash cost are dollars per tonne.
# Settlement is included in other reinvestment and paid against an operating liability.
$outcomes = [ordered]@{
    A = @{Name='Integrated Renewal'; Probability=0.60d; G=0.0225d; R=0.110d; Mid=@{}; End=@{}}
    B = @{Name='Carbon Network'; Probability=0.10d; G=0.0225d; R=0.110d;
          Mid=@{Capture=14d; DDA=0.24d; Capex=0.72d; Other=0.15d; SGA=0.09d; RD=0.10d}
          End=@{Capture=45d; DDA=0.63d; Capex=0.95d; Other=0.30d; SGA=0.20d; RD=0.14d}}
    C = @{Name='Acreage Advantage Erodes'; Probability=0.15d; G=0.0175d; R=0.110d;
          Mid=@{U=-0.35d; Uplift=-2.1d; DDA=-0.75d; Capex=-1.80d; Other=0.25d; SGA=0.12d}
          End=@{U=-0.75d; Uplift=-3.3d; DDA=-1.60d; Capex=-3.70d; Other=0.35d; SGA=0.18d}}
    D = @{Name='Concession Erosion'; Probability=0.06d; G=0.015d; R=$null;
          Mid=@{U=-0.32d; Uplift=-2.1d; DDA=-0.55d; Capex=-1.25d; JV=-0.25d; Other=0.35d; SGA=0.18d}
          End=@{U=-0.58d; Uplift=-3d; DDA=-1.1d; Capex=-2.8d; JV=-0.45d; Other=0.30d; SGA=0.24d}}
    E = @{Name='Integration Advantage Erodes'; Probability=0.08d; G=0.015d; R=0.110d;
          Mid=@{E=-0.46d; C=-1.6d; EGross=-2.10d; CGross=-34d; DDA=-0.18d; Capex=-0.65d; Other=1.10d; Settlement=0.80d; SGA=0.25d}
          End=@{E=-0.85d; C=-2.75d; EGross=-2.9d; CGross=-50d; DDA=-0.85d; Capex=-2.15d; Other=0.35d; Settlement=0.20d; SGA=-0.15d}}
    F = @{Name='Creditor Restructuring'; Probability=0.01d}
}
$distress = @{Year=5; AR=0.75d; Inventory=0.60d; PPE=0.33d; Investments=0.40d; OtherAssets=0.10d
              DeferredTax=0.50d; IncrementalClaims=35d; ProcessCosts=8d}
$preFadePeriod = 5
$ccs = @{MidFee=59d; EndFee=68d; MidCost=28d; EndCost=30d}

if ((0.10d + 0.20d) -ne 0.30d -or (1d + 0.10d) * (1d + 0.10d) -ne 1.21d) {
    throw 'Decimal arithmetic check failed.'
}

$r = $treasuryYield + $equityPremium
$debt += $affiliateFinanceLease
$sepNWC = $sepAR + $sepInventory + $sepOtherCurrent - $sepPayables - $sepTaxesPayable
$sepNCA = $sepInvestments + $sepOtherAssets
$sepNCL = $sepPension + $sepDeferredTax + $sepAffiliateLiabs + $sepOtherLiabs - $affiliateFinanceLease
$investedCapital = $debt + $sepEquity - ($sepCash - $minimumCash)
$L = $debt / $investedCapital
if ($minimumCash + $sepNWC + $sepPPE + $sepNCA - $sepNCL -ne $investedCapital) {
    throw 'September capital failed to reconcile.'
}

function Get-CalendarIncome($source, $outcome) {
    $x = @{}
    foreach ($property in $source.PSObject.Properties) { $x[$property.Name] = [decimal]$property.Value }
    $year = [int]$x.Year
    $x.Capture = 0d
    $x.Settlement = 0d
    if ($year -gt 2027) {
        foreach ($driver in $outcome.Mid.Keys) {
            if ($year -le 2031) {
                $delta = $outcome.Mid[$driver] * ([decimal]($year - 2027) / 4d)
            } else {
                $delta = $outcome.Mid[$driver] + ($outcome.End[$driver] - $outcome.Mid[$driver]) * ([decimal]($year - 2031) / 5d)
            }
            $x[$driver] += $delta
        }
    }
    $captureFee = $ccs.MidFee
    $captureCost = $ccs.MidCost
    if ($year -gt 2031) {
        $shareToEnd = [decimal]($year - 2031) / 5d
        $captureFee += ($ccs.EndFee - $ccs.MidFee) * $shareToEnd
        $captureCost += ($ccs.EndCost - $ccs.MidCost) * $shareToEnd
    }
    $captureRevenue = $x.Capture * $captureFee / 1000d
    $captureExpense = $x.Capture * $captureCost / 1000d
    $inflationFactor = 1d
    for ($offset = 2025; $offset -lt $year; $offset++) { $inflationFactor *= 1d + $history.Inflation }
    $days = 365d
    if ([datetime]::IsLeapYear($year)) { $days = 366d }
    $portion = 1d
    if ($year -eq 2026) { $days = 92d; $portion = 0.25d }
    $priceU = $history.UpstreamOilWeight * ($x.Oil / $history.Crude) + (1d - $history.UpstreamOilWeight) * ($x.Gas / $history.Gas)
    $priceE = (1d - $history.EnergyOilWeight) + $history.EnergyOilWeight * ($x.Brent / $history.Brent)
    $salesU = $history.Sales[0] * ($x.U * $days / ($history.Volumes[0] * 365d)) * $priceU
    $salesE = $history.Sales[1] * ($x.E * $days / ($history.Volumes[1] * 365d)) * $priceE
    $salesC = $history.Sales[2] * ($x.C / $history.Volumes[2]) * $x.ChemPx * $portion
    $salesS = $history.Sales[3] * ($x.S / $history.Volumes[3]) * $x.SpecPx * $portion
    $cashGrossU = $history.UpstreamGross * $inflationFactor +
        $history.CrudeCapture * ($x.Oil - $history.Crude * $inflationFactor) +
        $history.GasCapture * ($x.Gas - $history.Gas * $inflationFactor) + $x.Uplift
    $baseCorp = 0.085d * $portion
    $sales = $salesU + $salesE + $salesC + $salesS + $baseCorp + $captureRevenue
    $gross = ($cashGrossU * $x.U * $days + $x.EGross * $x.E * $days +
        $portion * ($x.CGross * $x.C + $x.SGross * $x.S)) / 1000d + $captureRevenue - $captureExpense
    # The SG&A input excludes separately expensed SBC. R&D is also separate.
    $overhead = $x.SGA + $x.RD + $x.SBC + $x.ExplPension
    [ordered]@{
        U=$salesU; E=$salesE; C=$salesC; S=$salesS; Corp=($baseCorp+$captureRevenue)
        Revenue=$sales; Gross=$gross; Overhead=$overhead; SGA=$x.SGA; RD=$x.RD
        SBC=$x.SBC; ExplPension=$x.ExplPension; DDA=$x.DDA; Capex=$x.Capex
        JV=$x.JV; Other=$x.Other; Settlement=$x.Settlement; Tax=$x.Tax; WC=$x.WC
    }
}

$q4 = Get-CalendarIncome $fiscalInputs[0] $outcomes.A
$q4EBIT = $q4.Gross - $q4.Overhead - $q4.DDA
$q4Tax = $q4EBIT * $q4.Tax - $q4LegacyInterest * $marginalTax
$q4NCI = $q4EBIT * (1d - $q4.Tax) * $minorityShare
$q4NI = $q4EBIT + $q4.JV - $q4NCI - $q4Tax - $q4LegacyInterest
$elapsedOwnerCash = $q4ShareElapsed * ($q4NI + $q4.DDA - $q4.Capex - $q4WorkingCapitalUse - $q4NetOther)
$elapsedBuybacks = $expectedQ4Buybacks * $q4ShareElapsed
$exDividend = $decDividendPerShare * $lastBasicShares
$novCash = $sepCash + $elapsedOwnerCash - $elapsedBuybacks
$excess = $novCash - $minimumCash - $exDividend
$novNWC = $sepNWC + $q4ShareElapsed * $q4WorkingCapitalUse
$novPPE = $sepPPE + $q4ShareElapsed * ($q4.Capex - $q4.DDA)
$novNCA = $sepNCA + $q4ShareElapsed * $q4NetOther
$novOperatingEquity = $minimumCash + $novNWC + $novPPE + $novNCA - $sepNCL - $debt

function Get-PeriodSchedule($outcome, [decimal]$rate, [decimal]$debtShare, [bool]$freeze) {
    $calendar = foreach ($source in $fiscalInputs) { Get-CalendarIncome $source $outcome }
    $return = $outcome.R
    if ($null -eq $return) { $return = $rate }
    $fadeReturn = $outcome.R
    if ($null -eq $fadeReturn) { $fadeReturn = $r }
    [decimal]$growth = $outcome.G
    $nwc = $novNWC
    $ppe = $novPPE
    $nca = $novNCA
    $ncl = $sepNCL
    $openingDebt = $debt
    $equity = $novOperatingEquity
    $discount = 1d
    $priorSales = $null
    $preFade = $null

    $rows = for ($period = 1; $period -le 10; $period++) {
        $y = @{}
        $prevFraction = 1d / 12d
        if ($period -eq 1) { $prevFraction = 1d / 3d } # December is one third of the Q4-only row
        foreach ($line in $calendar[$period].Keys) {
            if ($line -in @('Tax','WC')) { continue }
            $y[$line] = $calendar[$period-1][$line] * $prevFraction + $calendar[$period][$line] * (11d / 12d)
        }
        $y.Tax = $calendar[$period].Tax
        $y.WC = $calendar[$period].WC
        $ebit = $y.Gross - $y.Overhead - $y.DDA
        if ($period -eq $preFadePeriod) {
            $preFade = @{
                Margin=$ebit/$y.Revenue; DDA=$y.DDA/$y.Revenue; Capex=$y.Capex/$y.Revenue; WC=$y.WC
            }
        }
        if ($freeze -and $period -gt $preFadePeriod) {
            $ebit = $preFade.Margin * $y.Revenue
            $y.DDA = $preFade.DDA * $y.Revenue
            $y.Capex = $preFade.Capex * $y.Revenue
            $y.WC = $preFade.WC
            $y.Gross = $ebit + $y.DDA + $y.Overhead
        }
        $wcClose = $y.WC * $y.Revenue
        $wcMove = $wcClose - $nwc
        $newNCI = $ebit * (1d - $y.Tax) * $minorityShare
        $nopat = $ebit * (1d - $y.Tax) + $y.JV - $newNCI
        $interest = $openingDebt * $borrowingCost
        $incomeTax = $ebit * $y.Tax - $interest * $marginalTax
        $ni = $nopat - $interest * (1d - $marginalTax)
        if ($period -gt $preFadePeriod -and -not $freeze) {
            # Fade gross capex to the level that supports terminal growth and the return on new capital.
            $terminalCapex = $y.DDA - $wcMove - $y.Other + ($growth / $fadeReturn) * $nopat
            $fade = [decimal]($period - $preFadePeriod) / [decimal](10 - $preFadePeriod)
            $y.Capex += $fade * ($terminalCapex - $y.Capex)
        }
        $netInvestment = $y.Capex - $y.DDA + $wcMove + $y.Other
        $netBorrowing = $netInvestment * $debtShare
        $owner = $ni - $netInvestment + $netBorrowing
        $discount *= 1d + $rate
        $ppe += $y.Capex - $y.DDA
        $nca += $y.Other - $y.Settlement
        $ncl -= $y.Settlement
        $openingDebt += $netBorrowing
        $nwc = $wcClose
        $equity += $ni - $owner
        $capital = $minimumCash + $nwc + $ppe + $nca - $ncl
        $currentAssets = $y.Revenue * 0.23d
        $currentLiabilities = $currentAssets - $nwc
        if ([math]::Abs([decimal]($capital - $openingDebt - $equity)) -gt 0.00000001d) {
            throw "Balance sheet failed at period $period."
        }
        $salesGrowth = $null
        if ($null -ne $priorSales) { $salesGrowth = $y.Revenue / $priorSales - 1d }
        $priorSales = $y.Revenue

        [pscustomobject]@{
            Period=$period; U=$y.U; E=$y.E; C=$y.C; S=$y.S; Corp=$y.Corp; Sales=$y.Revenue
            Gross=$y.Gross; SGA=$y.SGA; RD=$y.RD; SBC=$y.SBC; OtherOpCost=$y.ExplPension; DDA=$y.DDA
            EBIT=$ebit; Margin=$ebit/$y.Revenue; JV=$y.JV; NCI=$newNCI; Int=$interest; Tax=$incomeTax
            NOPAT=$nopat; NI=$ni; Capex=$y.Capex; WCMove=$wcMove; Other=$y.Other; NetInv=$netInvestment
            Borrow=$netBorrowing; Owner=$owner; PV=$owner/$discount; Discount=$discount
            Cash=$minimumCash; OpCA=$currentAssets; OpCL=$currentLiabilities; WC=$nwc; PPE=$ppe
            OtherAssets=$nca; OtherLiabs=$ncl; OtherNet=$nca-$ncl; Debt=$openingDebt; Equity=$equity
            Capital=$capital; SalesGrowth=$salesGrowth
        }
    }

    $last = $rows[-1]
    $nextRevenue = $last.Sales * (1d + $growth)
    $nextNopat = $last.NOPAT * (1d + $growth)
    $nextInterest = $last.Debt * $borrowingCost
    $nextNI = $nextNopat - $nextInterest * (1d - $marginalTax)
    $nextNetInvestment = ($growth / $return) * $nextNopat
    if ($freeze) {
        $nextNetInvestment = ($preFade.Capex - $preFade.DDA) * $nextRevenue +
            $last.WC * $growth + $last.Other * (1d + $growth)
    }
    $nextBorrowing = $nextNetInvestment * $debtShare
    $nextOwner = $nextNI - $nextNetInvestment + $nextBorrowing
    $nextDA = $last.DDA * (1d + $growth)
    $nextWCMove = $last.WC * $growth
    $nextOther = $last.Other * (1d + $growth)
    $nextCapex = $nextNetInvestment + $nextDA - $nextWCMove - $nextOther
    $tv = $nextOwner / ($rate - $growth)
    [decimal]$pvYears = 0d
    foreach ($row in $rows) { $pvYears += $row.PV }
    $pvTV = $tv / $last.Discount
    $raw = ($pvYears + $pvTV + $excess) / $shares
    [pscustomobject]@{
        Rows=$rows; Rate=$rate; G=$growth; R=$return; ReinvestPct=$nextNetInvestment/$nextNopat
        EndMargin=$last.Margin; EndGrowth=$last.SalesGrowth; P10CapexPct=$last.Capex/$last.Sales
        P10DAPct=$last.DDA/$last.Sales; P10WCPct=$last.WC/$last.Sales; PreFade=$preFade
        P11Sales=$nextRevenue; P11NOPAT=$nextNopat; P11NI=$nextNI; P11Interest=$nextInterest
        P11Capex=$nextCapex; P11NetInvestment=$nextNetInvestment; P11Borrow=$nextBorrowing
        P11Owner=$nextOwner; TV=$tv; PVYears=$pvYears; PVTerminal=$pvTV; Raw=$raw; Floored=[math]::Max(0d,[decimal]$raw)
    }
}

function Get-RestructuringValue([decimal]$rate) {
    # Apply going-in haircuts to verified balance sheet amounts. No separate excess-cash addback.
    $assets = $novCash + $distress.AR * $sepAR + $distress.Inventory * $sepInventory +
        $distress.PPE * $novPPE + $distress.Investments * $sepInvestments +
        $distress.OtherAssets * ($sepOtherCurrent + $sepOtherAssets)
    $recognizedClaims = $debt + $sepPayables + $sepTaxesPayable + $sepPension +
        $distress.DeferredTax * $sepDeferredTax + ($sepAffiliateLiabs - $affiliateFinanceLease) + $sepOtherLiabs +
        $sepMinority + $exDividend
    $claims = $recognizedClaims + $distress.IncrementalClaims + $distress.ProcessCosts
    $discount = 1d
    for ($period = 1; $period -le $distress.Year; $period++) { $discount *= 1d + $rate }
    $raw = ($assets - $claims) / $discount / $shares
    [pscustomobject]@{
        Assets=$assets; Claims=$claims; RecognizedClaims=$recognizedClaims
        UndiscountedResidual=$assets-$claims; Raw=$raw; Floored=[math]::Max(0d,[decimal]$raw)
    }
}

function Write-ScheduleTable($Rows, [string[]]$Columns) {
    $display = foreach ($row in $Rows) {
        $rounded = [ordered]@{}
        foreach ($column in $Columns) {
            $value = $row.$column
            if ($value -is [decimal]) { $value = '{0:F2}' -f $value }
            $rounded[$column] = $value
        }
        [pscustomobject]$rounded
    }
    $display | Format-Table -AutoSize | Out-String -Width 330 | Write-Host
}

$constants = [pscustomobject]@{
    R=$r; L=$L; SepInvestedCapital=$investedCapital; Debt=$debt; Shares=$shares; SepNWC=$sepNWC
    NovCash=$novCash; DividendPayable=$exDividend; Excess=$excess; ElapsedOwnerCash=$elapsedOwnerCash
    ElapsedBuybacks=$elapsedBuybacks; NovNWC=$novNWC; NovPPE=$novPPE; NovOtherNet=$novNCA-$sepNCL
    NovOpEquity=$novOperatingEquity; FY25GrossAnchor=$historicalGross
    Q4Revenue=$q4.Revenue; Q4U=$q4.U; Q4E=$q4.E; Q4C=$q4.C; Q4S=$q4.S; Q4Gross=$q4.Gross
    Q4Overhead=$q4.Overhead; Q4EBIT=$q4EBIT; Q4Tax=$q4Tax; Q4NI=$q4NI; Q4CashCapex=$q4.Capex+$q4NetOther
}
$constants | Format-List
$historicTaxReturn | ForEach-Object {
    $statementsTax = [decimal]$_.BookTax / [decimal]$_.Pretax
    $cashTax = [decimal]$_.CashTax / [decimal]$_.Pretax
    $taxExcludingAffiliates = [decimal]$_.BookTax / ([decimal]$_.Pretax - [decimal]$_.EquityAffiliates)
    $operatingReturn = ([decimal]$_.EBIT * (1d - $taxExcludingAffiliates) + [decimal]$_.EquityAffiliates - [decimal]$_.NCI) / [decimal]$_.AverageCapital
    [pscustomobject]@{
        FY=$_.Year; GAAPTax=('{0:P2}' -f $statementsTax); CashTax=('{0:P2}' -f $cashTax)
        TaxExcludingAffiliates=('{0:P2}' -f $taxExcludingAffiliates); ProxyROIC=('{0:P2}' -f $operatingReturn)
        FiledROCE=('{0:P2}' -f [decimal]$_.FiledROCE)
    }
} | Format-Table -AutoSize
[decimal]$expected = 0d
[decimal]$totalProbability = 0d
$summary = foreach ($id in $outcomes.Keys) {
    $outcome = $outcomes[$id]
    if ($id -eq 'F') {
        $base = Get-RestructuringValue $r
        $minus = Get-RestructuringValue ($r - 0.01d)
        $plus = Get-RestructuringValue ($r + 0.01d)
        $noBorrow = $base
        $frozen = $base
        Write-Output ('Distress ' + ($base | ConvertTo-Json -Compress))
    } else {
        $base = Get-PeriodSchedule $outcome $r $L $false
        $minus = Get-PeriodSchedule $outcome ($r - 0.01d) $L $false
        $plus = Get-PeriodSchedule $outcome ($r + 0.01d) $L $false
        $noBorrow = Get-PeriodSchedule $outcome $r 0d $false
        $frozen = Get-PeriodSchedule $outcome $r $L $true
        if ($ExportSchedules) {
            $csvPath = Join-Path $PSScriptRoot ("03-model-{0}-annual.csv" -f $id)
            $base.Rows | Export-Csv -NoTypeInformation -LiteralPath $csvPath
        }
        if (-not $Compact) {
            Write-Host "Annual operating and cash-flow schedule for $id"
            Write-ScheduleTable $base.Rows @('Period','U','E','C','S','Corp','Sales','Gross','SGA','RD','SBC','OtherOpCost','DDA','EBIT','JV','NCI','Int','Tax','NI','Capex','WCMove','Other','Borrow','Owner')
            Write-Host "Annual operating balance sheet for $id"
            Write-ScheduleTable $base.Rows @('Period','Cash','OpCA','OpCL','WC','PPE','OtherAssets','OtherLiabs','OtherNet','Debt','Equity','Capital')
        }
        Write-Output ($id + ' ' + ($base | Select-Object -Property * -ExcludeProperty Rows | ConvertTo-Json -Compress))
    }
    $totalProbability += $outcome.Probability
    $expected += $outcome.Probability * $base.Floored
    Write-Output ([pscustomobject]@{
        ID=$id; Probability=$outcome.Probability; Base=$base.Floored; Raw=$base.Raw
        Minus=$minus.Floored; Plus=$plus.Floored; NoNewBorrowing=$noBorrow.Floored; NoFade=$frozen.Floored
    })
}
$summary | ForEach-Object {
    if ($_ -is [string]) { Write-Output $_ }
}
$summary | Where-Object { $_ -isnot [string] } | ConvertTo-Json -Compress
if ($totalProbability -ne 1d) { throw 'Scenario probabilities must sum to one.' }
Write-Output ('Probability-weighted fair value per share: {0:F6}' -f $expected)
