$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD millions, except rates, dates, and USD per share. Original sources in 02-model-assumptions.md.
$valuationDate = [datetime]'2026-12-21'
$balanceDate = [datetime]'2026-10-31'
$fiscalClose = [datetime]'2027-01-31'
$treasury = [decimal]0.0498
$erp = [decimal]0.0462
$shares = 87.064297
$cashFiled = 262.553
$foreignCashFiled = 95.8
$buybackReserve = 23.8
$cashMinimum = 45.0
$cashTaxesFY26 = 57.248
$pretaxFY26 = 217.09
$cashTaxesNineMonths = 52.058
$pretaxNineMonths = 201.940
$taxBeforeLegacyRelief = 0.266
$legacyTaxRelief = @(2.0, 2.0, 1.5, 1.0, 0.5, 0, 0, 0, 0, 0)
$fundedDebt = 0.0
$annualDebtRate = 0.0675
$annualFacilityFee = 1.0
$fiscalQ4 = 225.0
$q3RunRevenue = 218.345
$nineMonthRevenue = 613.074
$fiscalQ4Prior = 192.757
$proFormaNineRevenue = 654.699
$fy28InternalGrowth = 0.075
$revenueQ4Q1Mix = @(0.932, 0.061, 0.007) # service / professional and other / perpetual
$usageShareOfServices = 0.22
$firstQuarterOpCash = 83.0  # FY27 Q4 Estimate
$firstQuarterCapex = 3.0
$firstQuarterDep = 1.8
$oldBookAmortFiscal = @(23.2, 85.1, 76.5, 64.2, 50.4, 36, 28, 21, 13, 8, 5.199)
$oldEarnoutPaid = @(10.0, 7.687, 0, 0, 0, 0, 0, 0, 0, 0)
$amortizableDealShare = 0.50
$yearsToAmortize = 7
$cycleVolume = @(0, 0, -0.08, -0.03, 0, 0, 0, 0, 0, 0)
$cycleCost = @(0, 0, 0.020, 0.0075, 0, 0, 0, 0, 0, 0)
$reinvestmentConvergence = @(0,0,0,0,0,0,0,(1/3),(2/3),1)
$operatingFiled = @{
    Trade = 70.732; OtherReceivable = 28.128; Prepaid = 42.255; Payable = 20.645
    Accrual = 121.974; DeferredRevenue = 130.698; PPE = 15.869; Intangibles = 410.599
    Goodwill = 1175.782; ROU = 8.658; OtherAssets = 28.054; DeferredTaxAsset = 6.393
    Lease = 8.812; TaxLiabilities = 65.341; Earnout = 17.687
}
$spsOperatingIncome = 118.303
$spsCapitalCurrent = 973.893 - 151.355
$spsCapitalPrior = 854.690 - 241.017

# Scenario paths are independent operating assumptions, in P2-P10 order for revenue drivers.
# An annual deal budget is a fully paid equivalent. Midyear closes recognize half-year revenue.
# Ratios with four anchors interpolate P1, P3, P6 and P10.
$scenarios = [ordered]@{
    DG1 = @{
        Name='Connected Expansion'; P=.45; Size=@(1350,2000); G=.030; R=.130
        Churn=@(3,3,3,3,3,3,3,3,3); New=@(5,4.7,4.5,4.2,4,3.8,3.5,3.2,2.7)
        Price=@(2,2,2,2,1.8,1.7,1.5,1.4,1.1); Module=@(4,3.8,3.7,3.6,3.3,3,2.7,2.4,1.7)
        Volume=@(5,4.8,4.8,4.7,4.6,4.4,4.2,3.8,3.5); Yield=@(1.5,1.5,1.4,1.4,1.3,1.2,1,1,1)
        Deal=@(85,115,100,125,135,140,145,145,135,118); Multiple=3.8
        Paid=@(0,0,0,0,0,0,0,0,0,0); PaidPrice=0; PaidUnitCost=0
        Staff=@(.332,.322,.309,.305); Vendor=@(.040,.041,.040,.040); Other=@(.081,.080,.077,.076)
        SBC=@(.035,.035,.034,.033); Capex=@(.014,.014,.013,.013); AR=@(.083,.084,.083,.083); Advance=@(.153,.156,.158,.158)
        Remediation=@(0,0,0,0,0,0,0,0,0,0); Maintenance=@(0,0,0,0,0,0,0,0,0,0); RD=@(.143,.143,.134,.128)
    }
    DG2 = @{
        Name='Paid Automation'; P=.20; Size=@(1600,2800); G=.034; R=.140
        Churn=@(3,3,3,2.8,2.8,2.8,2.8,2.8,2.8); New=@(5.3,5.2,5,4.8,4.5,4.2,3.9,3.6,3.3)
        Price=@(2,2,2,2,1.8,1.7,1.5,1.4,1.2); Module=@(4.5,4.5,4.1,3.8,3.5,3.2,3,2.6,2.4)
        Volume=@(5.5,5.3,5.2,5,4.9,4.8,4.6,4.1,3.7); Yield=@(1.5,1.6,1.7,1.7,1.6,1.5,1.4,1.3,1.2)
        Deal=@(85,110,105,120,135,145,150,150,140,125); Multiple=3.8
        Paid=@(0,12,48,100,180,270,360,450,520,531); PaidPrice=.75; PaidUnitCost=.19
        Staff=@(.332,.342,.302,.278); Vendor=@(.040,.042,.040,.039); Other=@(.081,.085,.079,.075)
        SBC=@(.035,.039,.039,.036); Capex=@(.014,.019,.018,.015); AR=@(.083,.086,.085,.084); Advance=@(.153,.157,.168,.168)
        Remediation=@(0,0,0,0,0,0,0,0,0,0); Maintenance=@(0,0,0,0,0,0,0,0,0,30); RD=@(.143,.167,.153,.139)
    }
    DG3 = @{
        Name='Acquisition Retreat'; P=.15; Size=@(1020,1360); G=.028; R=.120
        Churn=@(4.2,4.2,4.1,4,3.9,3.8,3.7,3.7,3.7); New=@(3.6,3.1,3.6,4.1,4.4,4,3.7,3.4,3.3)
        Price=@(1.5,1.5,1.5,1.5,1.7,1.7,1.6,1.5,1.5); Module=@(2.8,2.4,3.1,3.4,3.5,3.4,3,2.8,2.6)
        Volume=@(3.3,3.3,3.7,4,4.2,4.2,4.1,3.6,3.4); Yield=@(.8,.8,1,1.2,1.2,1.2,1,.8,.8)
        Deal=@(45,20,5,5,10,10,15,15,18,16); Multiple=3.1
        Paid=@(0,0,0,0,0,0,0,0,0,0); PaidPrice=0; PaidUnitCost=0
        Staff=@(.332,.337,.327,.325); Vendor=@(.040,.043,.043,.041); Other=@(.081,.084,.081,.078)
        SBC=@(.035,.035,.033,.032); Capex=@(.014,.014,.013,.013); AR=@(.083,.087,.085,.084); Advance=@(.153,.153,.154,.154)
        Remediation=@(0,0,0,0,0,0,0,0,0,0); Maintenance=@(0,0,0,0,5,12,22,32,52,78); RD=@(.143,.145,.139,.136)
    }
    DG4 = @{
        Name='Interoperable Platforms'; P=.15; Size=@(990,1180); G=.0225; R=0
        Churn=@(4.5,5.5,6.0,5.7,5.3,4.8,4.5,4.3,4.2); New=@(3.8,3.5,3.3,3.3,3.6,4,4,3.8,3.7)
        Price=@(1,.3,-.4,-.3,.2,.6,.8,.8,.8); Module=@(3,2.8,2.7,2.7,2.8,2.9,2.8,2.8,2.7)
        Volume=@(4.5,3.8,3.6,3.5,3.7,3.7,3.7,3.5,3.4); Yield=@(0,-2,-2.5,-1.5,-1,-.6,0,.3,.4)
        Deal=@(55,25,10,15,15,16,18,18,18,15); Multiple=3.4
        Paid=@(0,0,0,0,0,0,0,0,0,0); PaidPrice=0; PaidUnitCost=0
        Staff=@(.332,.374,.362,.350); Vendor=@(.040,.052,.052,.048); Other=@(.081,.092,.089,.082)
        SBC=@(.035,.035,.033,.031); Capex=@(.014,.017,.015,.014); AR=@(.083,.093,.093,.090); Advance=@(.153,.143,.129,.128)
        Remediation=@(0,0,8,10,7,4,0,0,0,0); Maintenance=@(0,0,0,0,7,18,28,39,49,62); RD=@(.143,.156,.146,.133)
    }
    DG5 = @{
        Name='Service Trust Break'; P=.04; Size=@(850,1200); G=.026; R=0
        Churn=@(20,10,6.5,5.8,4.5,4.3,4.0,3.9,3.9); New=@(1.8,2,3,4,5.5,5.4,4.9,4.4,4)
        Price=@(0,-1,0,1,1.5,1.7,1.7,1.5,1.4); Module=@(1,1,2.2,3.2,4.0,3.9,3.5,3,2.6)
        Volume=@(-16,-2,4,6,6.5,6,5.3,4.8,3.8); Yield=@(-3,-2,0,1,1.5,1.5,1.4,1.2,1)
        Deal=@(40,0,0,0,0,8,10,12,13,12); Multiple=3.1
        Paid=@(0,0,0,0,0,0,0,0,0,0); PaidPrice=0; PaidUnitCost=0
        Staff=@(.332,.392,.359,.339); Vendor=@(.040,.060,.049,.045); Other=@(.081,.106,.091,.082)
        SBC=@(.035,.037,.033,.032); Capex=@(.014,.020,.017,.014); AR=@(.083,.105,.096,.090); Advance=@(.153,.126,.137,.146)
        Remediation=@(0,36,25,14,6,2,0,0,0,0); Maintenance=@(0,0,0,0,0,10,20,30,49,68); RD=@(.143,.168,.151,.137)
    }
}

# Distressed asset sales and senior claims in P5 of the insolvency state.
$distress = [ordered]@{
    P=.01; Year=5; CoreRevenue=400; SaleMultiple=1.0; Cash=55; ReceivablesNet=44; TangibleRecovery=8
    SecuredDebt=385; Claims=90; LeaseAndWindDown=33; Earnouts=11; DebtFundedCarveoutRecovery=100
}

$r = [double]($treasury + $erp)
$daysQuarter = ($fiscalClose - $balanceDate).Days
$preValWeight = ($valuationDate - $balanceDate).Days / $daysQuarter
$q4StubWeight = 1 - $preValWeight
$fy28Weight = ($valuationDate.AddYears(1) - $fiscalClose).Days / ($fiscalClose.AddYears(1) - $fiscalClose).Days
$proFormaFull = $proFormaNineRevenue + $fiscalQ4
$fy28Revenue = $proFormaFull * (1 + $fy28InternalGrowth)
$p1Core = $fiscalQ4 * $q4StubWeight + $fy28Revenue * $fy28Weight
$priorComp = $nineMonthRevenue + $fiscalQ4 * $preValWeight + $fiscalQ4Prior * $q4StubWeight
$cashStub = ($firstQuarterOpCash - $firstQuarterCapex) * $preValWeight
$foreignStub = $cashStub * $foreignCashFiled / $cashFiled
$excess = $cashFiled + $cashStub - $foreignCashFiled - $foreignStub - $cashMinimum - $buybackReserve
$cashRatio = $cashMinimum / $proFormaFull
$latestCapital = 1701.553 - $cashFiled
$L = $fundedDebt / $latestCapital
$spsRoic = $spsOperatingIncome * (1 - .25) / (($spsCapitalCurrent + $spsCapitalPrior) / 2)

function Get-Interpolated($anchors, $period) {
    if ($period -le 3) { return $anchors[0] + ($anchors[1] - $anchors[0]) * ($period - 1) / 2 }
    if ($period -le 6) { return $anchors[1] + ($anchors[2] - $anchors[1]) * ($period - 3) / 3 }
    return $anchors[2] + ($anchors[3] - $anchors[2]) * ($period - 6) / 4
}

function Get-InitialBalance {
    $b = $operatingFiled.Clone()
    $b.Accrual -= $buybackReserve + $b.Earnout
    $b.PPE += ($firstQuarterCapex - $firstQuarterDep) * $preValWeight
    $b.Intangibles -= $oldBookAmortFiscal[0] * $preValWeight
    $b.Opcash = $cashMinimum
    $b.Debt = $fundedDebt
    return $b
}

function Measure-Balance($b) {
    $asset = $b.Opcash + $b.Trade + $b.OtherReceivable + $b.Prepaid + $b.PPE +
        $b.Intangibles + $b.Goodwill + $b.ROU + $b.OtherAssets + $b.DeferredTaxAsset
    $liability = $b.Payable + $b.Accrual + $b.DeferredRevenue + $b.Lease + $b.TaxLiabilities + $b.Earnout
    [pscustomobject]@{ Asset=$asset; Liability=$liability; Invested=($asset - $liability) }
}

function Get-WorkingCapital($b) {
    $b.Opcash + $b.Trade + $b.OtherReceivable + $b.Prepaid - $b.Payable - $b.Accrual - $b.DeferredRevenue
}

function New-ScenarioForecast($scenario, $discountRate, [switch]$WithoutBorrowing, [switch]$HoldPeak, $peakRow, $baseRows) {
    $b = Get-InitialBalance
    $openingEquity = (Measure-Balance $b).Invested - $b.Debt
    $equity = $openingEquity
    $sub = ($p1Core * $revenueQ4Q1Mix[0]) * (1 - $usageShareOfServices)
    $usageBeforeCycle = $p1Core * $revenueQ4Q1Mix[0] * $usageShareOfServices
    $implementAndLicenseRatio = $revenueQ4Q1Mix[1] + $revenueQ4Q1Mix[2]
    $deals = @()
    $intangibleCapital = @()
    $rows = @()
    $priorRevenue = $priorComp
    for ($p = 1; $p -le 10; $p++) {
        $j = $p - 1
        $beginningDebt = $b.Debt
        $priorCapital = (Measure-Balance $b).Invested
        $oldWC = Get-WorkingCapital $b
        $dealSpend = $scenario.Deal[$j]
        $deals += $dealSpend
        if ($p -gt 1) {
            $d = $p - 2
            $sub = $sub * ((1 - $scenario.Churn[$d] / 100) *
                (1 + ($scenario.Price[$d] + $scenario.Module[$d]) / 100) + $scenario.New[$d] / 100)
            $sub += .80 * ($deals[$j - 1] + $dealSpend) / (2 * $scenario.Multiple)
            $usageBeforeCycle *= (1 + $scenario.Volume[$d] / 100) * (1 + $scenario.Yield[$d] / 100)
            $usageBeforeCycle += .15 * ($deals[$j - 1] + $dealSpend) / (2 * $scenario.Multiple)
        } else {
            $sub += .8 * $dealSpend / (2 * $scenario.Multiple)
            $usageBeforeCycle += .15 * $dealSpend / (2 * $scenario.Multiple)
        }
        $usage = $usageBeforeCycle * (1 + $cycleVolume[$j])
        $automation = $scenario.Paid[$j] * $scenario.PaidPrice
        $implementationAndLicense = ($sub + $usage) * $implementAndLicenseRatio / $revenueQ4Q1Mix[0]
        $licenses = $implementationAndLicense * $revenueQ4Q1Mix[2] / $implementAndLicenseRatio
        $implementation = $implementationAndLicense - $licenses
        $revenue = $sub + $usage + $implementationAndLicense + $automation
        $otherCapital = if ($HoldPeak) { $baseRows[$j].Maintenance } else { $scenario.Maintenance[$j] }
        $intangibleCapital += $otherCapital
        $headcount = $revenue * (Get-Interpolated $scenario.Staff $p)
        $sbc = $revenue * (Get-Interpolated $scenario.SBC $p)
        $network = .091 * $sub + .135 * $usage + .070 * $implementation + .04 * $licenses +
            $scenario.Paid[$j] * $scenario.PaidUnitCost
        $vendor = $revenue * (Get-Interpolated $scenario.Vendor $p)
        $other = $revenue * ((Get-Interpolated $scenario.Other $p) + $cycleCost[$j]) +
            $scenario.Remediation[$j] + .025 * $dealSpend
        $capex = $revenue * (Get-Interpolated $scenario.Capex $p)
        $depreciation = .0088 * $revenue
        $startFiscalWeight = if ($p -eq 1) { $q4StubWeight } else { 1 - $fy28Weight }
        $amort = $oldBookAmortFiscal[$j] * $startFiscalWeight + $oldBookAmortFiscal[$p] * $fy28Weight
        # Later first stubs are a fraction of a full fiscal year. Include half-year amortization on new cohorts.
        for ($cohort = [Math]::Max(0, $j - $yearsToAmortize); $cohort -le $j; $cohort++) {
            $age = $j - $cohort
            $weight = if ($age -eq 0 -or $age -eq $yearsToAmortize) { .5 } else { 1 }
            $amort += $deals[$cohort] * $amortizableDealShare / $yearsToAmortize * $weight
        }
        # Own development already runs through payroll. This capital buys licenses, data rights or small technology assets.
        $maintExisting = 0.0
        for ($cohort = [Math]::Max(0, $j - $yearsToAmortize); $cohort -le $j; $cohort++) {
            $age = $j - $cohort
            $weight = if ($age -eq 0 -or $age -eq $yearsToAmortize) { .5 } else { 1 }
            $maintExisting += $intangibleCapital[$cohort] / $yearsToAmortize * $weight
        }
        $amort += $maintExisting
        $ebit = $revenue - $headcount - $sbc - $network - $vendor - $other - $depreciation - $amort

        $b.Opcash = $revenue * $cashRatio
        $b.Trade = $revenue * (Get-Interpolated $scenario.AR $p)
        $b.OtherReceivable = $revenue * .032
        $b.Prepaid = $revenue * .031 + 15.062 # include the operating compensation hedge as filed
        $b.Payable = ($headcount + $network + $vendor + $other) * .038
        $b.Accrual = $headcount * .26 + $other * .11
        $b.DeferredRevenue = $revenue * (Get-Interpolated $scenario.Advance $p)
        if ($HoldPeak -and $p -ge $peakRow.P) {
            $ratio = $revenue / $peakRow.Revenue
            $ebit = $peakRow.EBIT * $ratio
            $capex = $peakRow.Capex * $ratio
            $depreciation = $peakRow.Dep * $ratio
            $amort = $peakRow.Amort * $ratio
            foreach ($line in @('Opcash','Trade','OtherReceivable','Prepaid','Payable','Accrual','DeferredRevenue')) {
                $b[$line] = $peakRow.BS[$line] * $ratio
            }
        }
        $dWC = (Get-WorkingCapital $b) - $oldWC
        $earnout = $oldEarnoutPaid[$j]
        if (-not $HoldPeak) {
            $operatingReturn = if ($scenario.R -eq 0) { $r } else { $scenario.R }
            $convergedInvestmentPerEbit = $scenario.G / $operatingReturn * (1 - $taxBeforeLegacyRelief)
            $beforeTopup = $capex - $depreciation - $amort + $dWC + $dealSpend + $otherCapital + $earnout
            $currentAmortizationRate = .5 / $yearsToAmortize
            $topup = $reinvestmentConvergence[$j] * [Math]::Max(0, ($convergedInvestmentPerEbit * $ebit - $beforeTopup) /
                (1 - $currentAmortizationRate + $convergedInvestmentPerEbit * $currentAmortizationRate))
            $otherCapital += $topup
            $intangibleCapital[$j] = $otherCapital
            $amort += $topup * $currentAmortizationRate
            $ebit -= $topup * $currentAmortizationRate
        }
        $b.Earnout -= $earnout
        $b.PPE += $capex - $depreciation
        $b.Intangibles += $dealSpend * $amortizableDealShare + $otherCapital - $amort
        $b.Goodwill += $dealSpend * (1 - $amortizableDealShare)
        $netInvestment = $capex - $depreciation - $amort + $dWC + $dealSpend + $otherCapital + $earnout
        $netBorrowing = if ($WithoutBorrowing) { 0 } else { $L * $netInvestment }
        $interest = $annualFacilityFee + $beginningDebt * $annualDebtRate
        $pretax = $ebit - $interest
        $tax = [Math]::Max(0, $pretax * $taxBeforeLegacyRelief - $legacyTaxRelief[$j])
        $netIncome = $pretax - $tax
        $owner = $netIncome - $netInvestment + $netBorrowing
        $b.Debt += $netBorrowing
        $equity += $netIncome - $owner
        $check = Measure-Balance $b
        if ([Math]::Abs($check.Asset - $check.Liability - $b.Debt - $equity) -gt 1e-7 -or
            [Math]::Abs($check.Invested - $priorCapital - $netInvestment) -gt 1e-7) {
            throw "Operating balance or cash-flow roll-forward failed in period $p."
        }
        if (-not $HoldPeak -and ($b.Intangibles -lt 0 -or $b.PPE -lt 0)) { throw "Invalid asset roll-forward in period $p." }
        $rows += [pscustomobject]@{
            P=$p; Subscription=$sub; Usage=$usage; Automation=$automation; Implementation=$implementation; License=$licenses
            Revenue=$revenue; Growth=($revenue / $priorRevenue - 1); Staff=$headcount; SBC=$sbc
            Network=$network; Vendor=$vendor; Other=$other; RDMemo=($revenue * (Get-Interpolated $scenario.RD $p))
            EBIT=$ebit; Margin=($ebit/$revenue); Interest=$interest
            NetIncome=$netIncome; Tax=$tax; Capex=$capex; Dep=$depreciation; Amort=$amort
            WC=$dWC; Deal=$dealSpend; Earnout=$earnout; Maintenance=$otherCapital; Reinvest=$netInvestment
            Borrow=$netBorrowing; Owner=$owner; PV=($owner / [Math]::Pow(1 + $discountRate, $p))
            BS=$b.Clone(); OpAssets=$check.Asset; OpLiabilities=$check.Liability; OpEquity=$equity
        }
        $priorRevenue = $revenue
    }
    $last = $rows[-1]
    $growth = $scenario.G
    $return = if ($scenario.R -eq 0) { $discountRate } else { $scenario.R }
    $tebit = $last.EBIT * (1 + $growth)
    $tnopat = $tebit * (1 - $taxBeforeLegacyRelief)
    $tNI = ($tebit - $annualFacilityFee - $last.BS.Debt * $annualDebtRate) * (1 - $taxBeforeLegacyRelief)
    $tInvestment = ($growth / $return) * $tnopat
    $tCapex = $last.Capex * (1 + $growth)
    $tDA = ($last.Dep + $last.Amort) * (1 + $growth)
    $tWorkingCapital = (Get-WorkingCapital $last.BS) * $growth
    $tOtherInvestment = $tInvestment - ($tCapex - $tDA + $tWorkingCapital)
    $tBorrow = if ($WithoutBorrowing) { 0 } else { $L * $tInvestment }
    $tOwner = $tNI - $tInvestment + $tBorrow
    $terminal = $tOwner / ($discountRate - $growth)
    $tPV = $terminal / [Math]::Pow(1 + $discountRate, 10)
    $explicitPV = ($rows.PV | Measure-Object -Sum).Sum
    return [pscustomobject]@{
        Rows=$rows; R=$return; G=$growth; TerminalRevenue=($last.Revenue * (1 + $growth))
        TNOPAT=$tnopat; TNI=$tNI; TInvestment=$tInvestment; TOwner=$tOwner
        TCapex=$tCapex; TDA=$tDA; TWC=$tWorkingCapital; TOther=$tOtherInvestment
        Terminal=$terminal; PVTerminal=$tPV; PVExplicit=$explicitPV
        Value=(($tPV + $explicitPV + $excess) / $shares)
    }
}

$summary = @()
$allRows = @()
foreach ($entry in $scenarios.GetEnumerator()) {
    $s = $entry.Value
    $base = New-ScenarioForecast $s $r
    if ([Math]::Abs($base.Rows[4].Revenue / $s.Size[0] - 1) -gt .25 -or
        [Math]::Abs($base.Rows[-1].Revenue / $s.Size[1] - 1) -gt .25) {
        throw "Research revenue size tolerance failed for $($entry.Key)."
    }
    if ($base.Rows[-1].Growth - $s.G -gt .02) {
        throw "Mature growth exceeds the ten-year forecast tolerance for $($entry.Key)."
    }
    $peak = $base.Rows | Sort-Object -Property @{Expression='Margin';Descending=$true}, @{Expression='P';Descending=$false} | Select-Object -First 1
    $summary += [pscustomobject]@{
        ID=$entry.Key; Name=$s.Name; Probability=$s.P; P5=$base.Rows[4].Revenue; P10=$base.Rows[-1].Revenue
        Size5=$s.Size[0]; Size10=$s.Size[1]; G=$s.G; R=$base.R; M10=$base.Rows[-1].Margin
        G10=$base.Rows[-1].Growth; Reinv10=$base.Rows[-1].Reinvest; TRevenue=$base.TerminalRevenue
        TNOPAT=$base.TNOPAT; TNI=$base.TNI; TInvestment=$base.TInvestment; TOwner=$base.TOwner
        TCapex=$base.TCapex; TDA=$base.TDA; TWC=$base.TWC; TOther=$base.TOther
        PVExplicit=$base.PVExplicit; PVTerminal=$base.PVTerminal; Terminal=$base.Terminal; Peak=$peak.P
        Value=$base.Value; Minus100=(New-ScenarioForecast $s ($r - .01)).Value
        Plus100=(New-ScenarioForecast $s ($r + .01)).Value
        NoBorrow=(New-ScenarioForecast $s $r -WithoutBorrowing).Value
        PeakRatios=(New-ScenarioForecast $s $r -HoldPeak -PeakRow $peak -BaseRows $base.Rows).Value
    }
    $allRows += $base.Rows | Select-Object @{n='ID';e={$entry.Key}}, *,
        @{n='OpCash';e={$_.BS.Opcash}}, @{n='TradeAR';e={$_.BS.Trade}},
        @{n='OtherARPrepaid';e={$_.BS.OtherReceivable + $_.BS.Prepaid}}, @{n='APAccrual';e={$_.BS.Payable + $_.BS.Accrual}},
        @{n='DeferredRev';e={$_.BS.DeferredRevenue}}, @{n='NetPPE';e={$_.BS.PPE}},
        @{n='NetIntangible';e={$_.BS.Intangibles}}, @{n='Goodwill';e={$_.BS.Goodwill}},
        @{n='ExistingEarnout';e={$_.BS.Earnout}}, @{n='Debt';e={$_.BS.Debt}} -ExcludeProperty BS
}
$unfloored = $distress.CoreRevenue * $distress.SaleMultiple + $distress.Cash + $distress.ReceivablesNet +
    $distress.TangibleRecovery - $distress.SecuredDebt - $distress.Claims - $distress.LeaseAndWindDown - $distress.Earnouts
$distressedFloor = [Math]::Max($unfloored, 0)
$recoveryValue = $distressedFloor / [Math]::Pow(1 + $r, $distress.Year) / $shares
$unleveredUnfloored = $unfloored + $distress.SecuredDebt + $distress.Earnouts - $distress.DebtFundedCarveoutRecovery
$recoveryNoBorrow = [Math]::Max($unleveredUnfloored, 0) / [Math]::Pow(1 + $r, $distress.Year) / $shares
$prob = ($summary.Probability | Measure-Object -Sum).Sum + $distress.P
if ([Math]::Abs($prob - 1) -gt 1e-12) { throw 'Research probabilities must sum to one.' }
$weighted = ($summary | ForEach-Object { $_.Probability * $_.Value } | Measure-Object -Sum).Sum + $distress.P * $recoveryValue
$summary | Export-Csv (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation -Encoding UTF8
$allRows | Export-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv') -NoTypeInformation -Encoding UTF8

function Show-Numbers($numbers) {
    ($numbers | ForEach-Object { ([double]$_).ToString('0.0', [Globalization.CultureInfo]::InvariantCulture) }) -join '/'
}

$markdown = @()
foreach ($outcome in $summary) {
    $markdown += ('### {0} {1} - USD {2:0.00} per share' -f $outcome.ID, $outcome.Name, $outcome.Value)
    $markdown += ''
    $markdown += '| P | Sales | Revenue mix | Cash costs + SBC | EBIT (%) | Tax / NI | Capex / D&A | Change WC / other | Owner CF / PV | Op. A / L / E |'
    $markdown += '|---:|---:|---|---|---:|---|---|---|---|---|'
    foreach ($row in ($allRows | Where-Object ID -eq $outcome.ID)) {
        $markdown += '| ' + (@(
            $row.P
            (Show-Numbers @($row.Revenue))
            (Show-Numbers @($row.Subscription, $row.Usage, ($row.Implementation + $row.License), $row.Automation))
            (Show-Numbers @($row.Staff, $row.SBC, $row.Network, $row.Vendor, $row.Other))
            ('{0:0.0} ({1:0.0}%)' -f $row.EBIT, ($row.Margin*100))
            (Show-Numbers @($row.Tax, $row.NetIncome))
            (Show-Numbers @($row.Capex, ($row.Dep + $row.Amort)))
            (Show-Numbers @($row.WC, ($row.Deal + $row.Earnout + $row.Maintenance)))
            (Show-Numbers @($row.Owner, $row.PV))
            (Show-Numbers @($row.OpAssets, $row.OpLiabilities, $row.OpEquity))
        ) -join ' | ') + ' |'
    }
    $markdown += ''
}
$markdown | Set-Content (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
$valuationTable = @(
    '| ID | P10 growth | g | R | Reinvest/NOPAT | Terminal NOPAT | Terminal NI | Terminal invest. | Terminal owner CF | PV explicit | PV terminal | P/share | -100 bp | +100 bp | No borrowing | Peak ratios |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
)
foreach ($line in $summary) {
    $valuationTable += ('| {0} | {1:P2} | {2:P2} | {3:P2} | {4:P2} | {5:0.0} | {6:0.0} | {7:0.0} | {8:0.0} | {9:0.0} | {10:0.0} | {11:0.00} | {12:0.00} | {13:0.00} | {14:0.00} | {15:0.00} |' -f
        $line.ID,$line.G10,$line.G,$line.R,($line.G/$line.R),$line.TNOPAT,$line.TNI,$line.TInvestment,
        $line.TOwner,$line.PVExplicit,$line.PVTerminal,$line.Value,$line.Minus100,$line.Plus100,$line.NoBorrow,$line.PeakRatios)
}
$valuationTable += ('| DG6 | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a | n/a | {0:0.00} | {0:0.00} | {0:0.00} | {1:0.00} | {0:0.00} |' -f $recoveryValue,$recoveryNoBorrow)
$valuationTable | Set-Content (Join-Path $PSScriptRoot '02-model-valuation.md') -Encoding UTF8
$outcomeTable = @('| ID | Name | Probability | Value per share |', '|---|---|---:|---:|')
foreach ($line in $summary) {
    $outcomeTable += ('| {0} | {1} | {2:0.00} | {3:0.00} |' -f $line.ID,$line.Name,$line.Probability,$line.Value)
}
$outcomeTable += ('| DG6 | Financial Restructuring | {0:0.00} | {1:0.00} |' -f $distress.P,$recoveryValue)
$outcomeTable += ('| Total | Probability-weighted model value | {0:0.00} | {1:0.00} |' -f $prob,$weighted)
$outcomeTable | Set-Content (Join-Path $PSScriptRoot '02-model-outcomes.md') -Encoding UTF8

"r = $r | Excess = $excess | L = $L | Shares = $shares"
"P1 core = $p1Core | FY28 = $fy28Revenue | stub cash = $cashStub | foreign stub = $foreignStub | SPS return = $spsRoic"
"Cash tax rates: FY26 $($cashTaxesFY26/$pretaxFY26) | Nine months $($cashTaxesNineMonths/$pretaxNineMonths)"
$summary | Format-Table ID,P5,P10,G10,M10,Reinv10,TInvestment,Value,Minus100,Plus100,NoBorrow,PeakRatios -AutoSize
"DG6: unfloored $unfloored | equity floor $distressedFloor | per-share present value $recoveryValue | no-borrow recovery $recoveryNoBorrow"
"Probability-weighted value: $weighted"
