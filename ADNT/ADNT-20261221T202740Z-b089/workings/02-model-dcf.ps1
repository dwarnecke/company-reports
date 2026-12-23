param([switch]$WriteSchedules)

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot

# USD millions except rates, percentages, and $/share. All operating inputs are editable here.
$valuationDate = [datetime]'2026-12-21'
$treasuryDate = [datetime]'2026-12-18'
$treasury = [decimal]0.0498
$premium = [decimal]0.0462
$g = 0.0225
$affiliateG = 0.015
$shares = 78.863047
$latest = @{ Sales=15168; Cash=886; BookDebt=2352; FaceDebt=2383; Receivables=1975; Inventory=690; TradePayables=2654; OtherCurrentAssets=495; AccruedComp=404; OtherCurrentLiab=656; Plant=1401; Intangibles=290; Goodwill=1808; HeldForSale=20; Affiliates=267; OtherNoncurrentAssets=986; OtherNoncurrentLiab=639; PensionLiab=98; NetDTA=90; NonredeemableNCI=293; RedeemableNCI=88; TotalEquity=1927 }
$minimumCash = 350
$unavailableCash = 125
$novemberDebtRepayment = 25
$novemberPremium = 1
$otherStubCashChange = 0
$fy27Sales = @(7200,4540,3260)
$fy27Q1Sales = @(1725,1100,825)
$fy28Q1Sales = @(1805,1110,835)
$elimination = 0.00666666666666667
$fy27Capex = @(145,108,59)
$fy27Q1Capex = @(35,24,16)
$fy28Q1Capex = @(38,25,18)
$quarterLabourSaving = @(3,1,1)
$quarterAdminAdd = @(1,1,1)
$fy27Amortization = 41
$fy28Amortization = 34
$quarterLength = 92
$baseInterestRate = 0.076
$baseCashTaxes = @{ Rates=@(0.23,0.27,0.25); Fixed=@(17,19,12); CorporateAllocation=@(0.45,0.22,0.33); USAProfitShare=0.50; StandardUSRate=0.21; USTaxableIncomeOffset=520; EarlyUSTaxLimit=24; LateUSTaxLimit=9; FBlockedFraction=0.90 }
$unallocatedUSLoss = @(200,180,160,140,115,90,70,50,35,20)
$aftSbc = 34
$corpFY26 = 90
$ongoingPensionCash = 12
$reservePensionCost = 12
$minorityIncome = 82
$minorityIncomeDrivers = @(0.55,0,0.45)
$minorityExposureToShock = 0.60
$costStart = @(
    @{ Name='Americas'; Sales=7369; Material=4795; Labour=1967; Admin=208; DA=125; Dep=123; Capex=139; FixedShare=0.22; CapexNormal=0.0195; DANormal=0.0190; BasePrice=0.006; AsiaMix=0 },
    @{ Name='EMEA'; Sales=4742; Material=2900; Labour=1541; Admin=193; DA=112; Dep=112; Capex=114; FixedShare=0.20; CapexNormal=0.0220; DANormal=0.0215; BasePrice=0.004; AsiaMix=0 },
    @{ Name='Asia'; Sales=3148; Material=2197; Labour=448; Admin=119; DA=96; Dep=51; Capex=58; FixedShare=0.17; CapexNormal=0.0210; DANormal=0.0220; BasePrice=0.009; AsiaMix=0.008 }
)
$growth = @(
    @{ Units=@(0.010,0.013,0.010,0.011,0.010,0.010,0.009,0.009,0.009); NetAwards=@(0.014,0.013,0.010,0.010,0.009,0.009,0.008,0.008,0.007) },
    @{ Units=@(0.007,0.011,0.009,0.009,0.008,0.008,0.008,0.008,0.008); NetAwards=@(0.002,0.005,0.003,0.003,0.003,0.003,0.003,0.003,0.003) },
    @{ Units=@(0.026,0.025,0.024,0.022,0.021,0.020,0.019,0.018,0.017); NetAwards=@(0.021,0.018,0.015,0.013,0.013,0.011,0.010,0.009,0.008) }
)
$industryUnits = @(1.00,0.992,0.84,0.910,0.976,1.00,1.00,1.00,1.00,1.00)
$industryPriceAndMix = @(1.00,0.998,0.95,0.978,0.993,1.00,1.00,1.00,1.00,1.00)
$fixedAndLaunchDisruption = @(0.000,0.001,0.021,0.009,0.003,0.000,0.000,0.000,0.000,0.000)
$capitalCycle = @(1.00,1.03,0.77,0.95,1.03,1.00,1.00,1.00,1.00,1.00)
$cycleMeanWeight = @(0,0,0,0,0,0,0,0.20,0.65,1.00)
$lossYearsForCycleMean = @(2,3,4,5)
$lengthOfCycle = 10
$workingCapitalStress = @(65,15,90,40,10,0,0,0,0,0)
$optimization = @(0.05,0.14,0.24,0.38,0.51,0.65,0.78,0.88,0.96,1.00)
$baseMaterialsSaving = 0.0035
$baseVariableLabourSaving = 0.036
$baseAdminSaving = 0.0012
$baseCashRestructuring = @(84,77,87,82,78,73,74,76,78,80)
$launchStress = @(15,5,30,32,18,4,0,0,0,0)
$CLineExitNetSaving = @(0,0,0,0,0,8,18,28,28,28)
$CLineExitCost = @(0,0,0,0,0,12,10,5,0,0)
$netLaunchStart = @(241,369)

$cases = [ordered]@{
    A=@{ Name='Program Renewal'; Probability=0.45; Size5=16500; Size10=19500; Adoption=@(0,0,0,0,0,0,0,0,0,0); Wedge=@(0,0,0); LossPenalty=0; ExtraCapex=@(0,0,0,0,0,0,0,0,0,0); ExtraRestructure=@(0,0,0,0,0,0,0,0,0,0); Disposal=@(0,0,0,0,0,0,0,0,0,0); RefiRate=0.074; Affiliate=@(64,73,50,65,74,79,80,81,82,83) }
    B=@{ Name='Modular Adoption'; Probability=0.20; Size5=18000; Size10=24000; Adoption=@(0,0.08,0.17,0.28,0.46,0.63,0.78,0.90,0.98,1.00); Wedge=@(0.24,0.15,0.27); LossPenalty=0; ExtraCapex=@(0,30,42,50,60,51,39,28,16,6); ExtraRestructure=@(0,0,0,0,0,0,0,0,0,0); Disposal=@(0,0,0,0,0,0,0,0,0,0); RefiRate=0.071; Affiliate=@(64,74,51,66,76,81,83,85,87,88) }
    C=@{ Name='Captivity Breaks'; Probability=0.15; Size5=13500; Size10=14500; Adoption=@(0,0.12,0.32,0.53,0.72,0.85,0.94,1.00,1.00,1.00); Wedge=@(-0.24,-0.15,-0.28); LossPenalty=0.006; ExtraCapex=@(0,9,4,-7,-12,-12,-7,-4,0,0); ExtraRestructure=@(0,12,24,45,40,22,9,0,0,0); Disposal=@(0,0,0,14,20,12,0,0,0,0); RefiRate=0.082; Affiliate=@(64,69,44,53,58,61,62,63,64,65) }
    D=@{ Name='European Exit'; Probability=0.10; Size5=14000; Size10=16500; Adoption=@(0,0.07,0.25,0.55,0.93,1.00,1.00,1.00,1.00,1.00); Wedge=@(0,-0.52,0); LossPenalty=0; ExtraCapex=@(0,10,16,9,-15,-18,-8,0,0,0); ExtraRestructure=@(0,14,45,108,88,35,14,0,0,0); Disposal=@(0,0,0,45,65,24,0,0,0,0); RefiRate=0.080; Affiliate=@(64,72,49,62,69,73,74,75,76,77) }
    F=@{ Name='Tax Shield Lost'; Probability=0.05; Size5=16500; Size10=19500; Adoption=@(0,0,0,0,0,0,0,0,0,0); Wedge=@(0,0,0); LossPenalty=0; ExtraCapex=@(0,0,0,0,0,0,0,0,0,0); ExtraRestructure=@(0,0,0,0,0,0,0,0,0,0); Disposal=@(0,0,0,0,0,0,0,0,0,0); RefiRate=0.074; Affiliate=@(64,73,50,65,74,79,80,81,82,83) }
}
$default = @{ Name='Creditor Restructuring'; Probability=0.05; Period=4; Revenue=11600; ReorganizedEBITDA=490; RecoveryMultiple=4.5; JVRealization=220; PostRepaymentTerm=1100; ABLDraw=420; UnsecuredDebt=1235; OtherFinancialDebt=5; PriorityExitAndAdministration=145; MinoritySettlement=175; DrawableBeforeRunoff=450; FY29CashBurn=420; FY30CashBurn=440; OtherPrepetitionCashUse=90 }

$r = [double]($treasury + $premium)
$elapsed = ($valuationDate - [datetime]'2026-09-30').Days / $quarterLength
$workingStart = $latest.Receivables+$latest.Inventory-$latest.TradePayables+$latest.OtherCurrentAssets-$latest.AccruedComp-$latest.OtherCurrentLiab-$netLaunchStart[0]+$minimumCash
$capitalStart = $latest.Plant+$latest.Intangibles
$otherAssets = $latest.Goodwill+$latest.HeldForSale+$latest.OtherNoncurrentAssets-$netLaunchStart[1]-$latest.NetDTA+$unavailableCash
$otherLiabilities = $latest.OtherNoncurrentLiab+$latest.PensionLiab
$openingCapital = $capitalStart+$workingStart+$netLaunchStart[0]+$netLaunchStart[1]+$otherAssets-$otherLiabilities
$L = $latest.BookDebt / $openingCapital
$openingDebt = $latest.FaceDebt-$novemberDebtRepayment
$excessCash = $latest.Cash-$novemberDebtRepayment-$novemberPremium+$otherStubCashChange-$minimumCash-$unavailableCash
$operatingEquity = $openingCapital-$openingDebt-$latest.NonredeemableNCI-$latest.RedeemableNCI
$historicCosts = ($costStart | ForEach-Object { $_.Material+$_.Labour } | Measure-Object -Sum).Sum
$initialRevenue = @(for ($j=0; $j -lt 3; $j++) { $fy27Sales[$j]+$elapsed*($fy28Q1Sales[$j]-$fy27Q1Sales[$j]) })

function Get-RegionalRows($case, [string]$id, [bool]$withoutCycle) {
    $baselineSales = $initialRevenue.Clone()
    for ($i=0; $i -lt 10; $i++) {
        for ($j=0; $j -lt 3; $j++) {
            $h = $costStart[$j]
            $adoption = $case.Adoption[$i]
            if ($i -gt 0) {
                $baselineSales[$j] *= (1+$growth[$j].Units[$i-1])*(1+$h.BasePrice)*(1+$growth[$j].NetAwards[$i-1])
            }
            $scale = 1+$case.Wedge[$j]*$adoption
            $prevProgress = $case.Adoption[[math]::Max(0,$i-1)]
            $priorScale = 1+$case.Wedge[$j]*$prevProgress
            $capacity = [math]::Min(1.20, 0.65*$priorScale+0.35*$scale)
            if ($id -eq 'D' -and $j -eq 1) { $capacity = 0.50*$priorScale+0.50*$scale }
            $normalSales = $baselineSales[$j]*$scale
            $units = $industryUnits[$i]
            $priceMix = $industryPriceAndMix[$i]
            $disruption = $fixedAndLaunchDisruption[$i]
            if ($withoutCycle) { $units = 1; $priceMix = 1; $disruption = 0 }
            $revenue = $normalSales*$units*$priceMix
            $progress = $optimization[$i]
            $materialsRate = $h.Material/$h.Sales - $baseMaterialsSaving*$progress + $h.AsiaMix*$progress
            $materialsRate += $case.LossPenalty*$adoption
            $labourSaving = $baseVariableLabourSaving*$progress
            $adminRate = $h.Admin/$h.Sales-$baseAdminSaving*$progress
            if ($id -eq 'B') {
                $materialsRate -= 0.0020*$adoption
                $labourSaving += 0.048*$adoption
                $adminRate += 0.0015*$adoption
            }
            if ($id -eq 'D' -and $j -eq 1) {
                $labourSaving += 0.060*$adoption
                $materialsRate -= 0.0050*$adoption
                $adminRate -= 0.0030*$adoption
            }
            $materials = $revenue*$materialsRate
            $labour = $revenue*$h.Labour/$h.Sales*(1-$h.FixedShare)*(1-$labourSaving)
            $labour += $h.Labour*$h.FixedShare*[math]::Pow($baselineSales[$j]/$h.Sales,0.78)*$capacity*(1-0.025*$progress)
            $labour += $normalSales*$disruption
            if ($id -eq 'C') { $labour -= $CLineExitNetSaving[$i]*(0.45,0.15,0.40)[$j] }
            $admin = $revenue*$adminRate
            $daRatio = ($h.DA/$h.Sales)*(1-$progress)+$h.DANormal*$progress
            $da = $normalSales*$daRatio*(1-0.25*(1-$units))
            $capex = $normalSales*$h.CapexNormal*$capitalCycle[$i]
            if ($i -eq 0) {
                $capex = $fy27Capex[$j]+$elapsed*($fy28Q1Capex[$j]-$fy27Q1Capex[$j])
                $labour -= $elapsed*$quarterLabourSaving[$j]
                $admin += $elapsed*$quarterAdminAdd[$j]
                $amortizationShare = ($h.DA-$h.Dep)/47
                $da += ($fy27Amortization-47+$elapsed*($fy28Amortization-$fy27Amortization)/4)*$amortizationShare
            }
            $capex += $case.ExtraCapex[$i]*(0.40,0.25,0.35)[$j]
            [pscustomobject]@{ Period=$i+1; Region=$h.Name; Sales=$revenue; NormalSales=$normalSales; Materials=$materials; Labour=$labour; Admin=$admin; DA=$da; Capex=$capex; EBIT=$revenue-$materials-$labour-$admin-$da; VariableLabourSaving=$labourSaving }
        }
    }
}

function Get-OperatingYears($case, [string]$id) {
    $regional = @(Get-RegionalRows $case $id $false)
    $throughCycleReference = @(Get-RegionalRows $case $id $true)
    $cycleMargins = @{}
    foreach ($h in $costStart) {
        $observed = @($regional | Where-Object { $_.Region -eq $h.Name -and $_.Period -in $lossYearsForCycleMean })
        $normal = @($throughCycleReference | Where-Object { $_.Region -eq $h.Name -and $_.Period -in $lossYearsForCycleMean })
        $lossSum = 0.0
        for ($k=0; $k -lt $normal.Count; $k++) { $lossSum += $normal[$k].EBIT/$normal[$k].Sales-$observed[$k].EBIT/$observed[$k].Sales }
        $cycleMargins[$h.Name] = $lossSum/$lengthOfCycle
    }
    for ($i=0; $i -lt 10; $i++) {
        $rows = @($regional | Where-Object Period -eq ($i+1))
        $cycleCost = 0.0
        foreach ($row in $rows) {
            $reserve = $row.Sales*$cycleMargins[$row.Region]*$cycleMeanWeight[$i]
            $row.Labour += $reserve
            $row.EBIT -= $reserve
            $cycleCost += $reserve
        }
        $grossSales = ($rows | Measure-Object Sales -Sum).Sum
        $normalRevenue = ($rows | Measure-Object NormalSales -Sum).Sum*(1-$elimination)
        $sales = $grossSales*(1-$elimination)
        $materials = ($rows | Measure-Object Materials -Sum).Sum-$grossSales*$elimination
        $labour = ($rows | Measure-Object Labour -Sum).Sum
        $admin = ($rows | Measure-Object Admin -Sum).Sum
        $da = ($rows | Measure-Object DA -Sum).Sum
        $capex = ($rows | Measure-Object Capex -Sum).Sum
        $corp = $corpFY26*[math]::Pow($normalRevenue/$latest.Sales,0.62)
        $sbc = $aftSbc*$normalRevenue/$latest.Sales
        $restructuring = $baseCashRestructuring[$i]+$case.ExtraRestructure[$i]
        if ($id -eq 'C') { $restructuring += $CLineExitCost[$i] }
        $pension = ($ongoingPensionCash-$reservePensionCost)*$sales/$latest.Sales
        $ebit = $sales-$materials-$labour-$admin-$corp-$sbc-$restructuring-$pension-$da
        $minority = $minorityIncome*((($rows[0].Sales/$costStart[0].Sales)*$minorityIncomeDrivers[0])+(($rows[2].Sales/$costStart[2].Sales)*$minorityIncomeDrivers[2]))*(1-$minorityExposureToShock*(1-$industryUnits[$i]))
        $receivables = $latest.Receivables*$sales/$latest.Sales + $workingCapitalStress[$i]*0.55
        $inventory = $latest.Inventory*($materials+$labour)/$historicCosts + $workingCapitalStress[$i]*0.45
        $payables = $latest.TradePayables*($materials+$labour)/$historicCosts
        $otherCurrent = ($latest.OtherCurrentAssets-$latest.AccruedComp-$latest.OtherCurrentLiab-$netLaunchStart[0])*$normalRevenue/$latest.Sales
        $requiredCash = $minimumCash*$normalRevenue/$latest.Sales
        $wcEnding = $receivables+$inventory-$payables+$otherCurrent+$requiredCash
        $customerEnding = ($netLaunchStart[0]+$netLaunchStart[1])*$normalRevenue/$latest.Sales + $launchStress[$i] + $case.ExtraCapex[$i]*0.45
        [pscustomobject]@{ Period=$i+1; Date=$valuationDate.AddYears($i+1); Regions=$rows; Sales=$sales; NormalRevenue=$normalRevenue; Materials=$materials; Labour=$labour; CycleCost=$cycleCost; Admin=$admin; Corp=$corp; SBC=$sbc; Restructuring=$restructuring; EBIT=$ebit; Margin=$ebit/$sales; Minority=$minority; DA=$da; Capex=$capex; WC=$wcEnding; Receivables=$receivables; Inventory=$inventory; Payables=$payables; OtherCurrent=$otherCurrent; CashRequired=$requiredCash; CustomerCapital=$customerEnding; Disposal=$case.Disposal[$i] }
    }
}

function Get-Tax($case, $op, [string]$id, [double]$interest, [int]$period, [double]$shieldRemaining) {
    $tax = 0.0
    $usProfit = 0.0
    for ($j=0; $j -lt 3; $j++) {
        $pretax = $op.Regions[$j].EBIT-($interest+$op.Corp+$op.SBC+$op.Restructuring)*$baseCashTaxes.CorporateAllocation[$j]
        $tax += [math]::Max(0,$pretax)*$baseCashTaxes.Rates[$j]+$baseCashTaxes.Fixed[$j]*$op.Regions[$j].Sales/$costStart[$j].Sales
        if ($j -eq 0) {
            $domesticAdjustment = $unallocatedUSLoss[[math]::Min(9,$period-1)]
            $usProfit = [math]::Max(0,$pretax*$baseCashTaxes.USAProfitShare-$domesticAdjustment)
        }
    }
    $allowance = $baseCashTaxes.EarlyUSTaxLimit
    if ($period -gt 7) { $allowance = $baseCashTaxes.LateUSTaxLimit }
    if ($id -eq 'F' -and $period -ge 3) { $allowance *= (1-$baseCashTaxes.FBlockedFraction) }
    if ($period -gt 10) { $allowance = 0 }
    $benefit = [math]::Min([math]::Min($allowance,$usProfit*$baseCashTaxes.StandardUSRate),$shieldRemaining*$baseCashTaxes.StandardUSRate)
    [pscustomobject]@{ Paid=$tax-$benefit; Benefit=$benefit; Used=$benefit/$baseCashTaxes.StandardUSRate }
}

function Get-TerminalOperating($lastOperating) {
    $terminal = $lastOperating.PSObject.Copy()
    $terminal.Regions = @($lastOperating.Regions | ForEach-Object {
        $region = $_.PSObject.Copy()
        $region.Sales *= (1+$g)
        $region.EBIT *= (1+$g)
        $region
    })
    foreach ($key in @('Sales','EBIT','Corp','SBC','Restructuring','Minority','DA','Capex','WC','CustomerCapital')) { $terminal.$key *= (1+$g) }
    $terminal
}

function Set-SteadyCapital($case, [string]$id, $operations) {
    $terminal = Get-TerminalOperating $operations[-1]
    $nopat = $terminal.EBIT-(Get-Tax $case $terminal $id 0 11 0).Paid
    $requiredTerminalInvestment = ($g/$r)*$nopat
    $steadyCapex = $requiredTerminalInvestment+$terminal.DA-$g*($operations[-1].WC+$operations[-1].CustomerCapital)
    $steadyRatio = $steadyCapex/$terminal.Sales
    $blend = @(0.20,0.60,1.00)
    for ($i=7; $i -lt 10; $i++) {
        $op = $operations[$i]
        $newCapex = $op.Capex*(1-$blend[$i-7])+$steadyRatio*$op.Sales*$blend[$i-7]
        $factor = $newCapex/$op.Capex
        foreach ($region in $op.Regions) { $region.Capex *= $factor }
        $op.Capex = $newCapex
    }
}

function Value-Case([string]$id, $case, $ops, [double]$rate, [double]$debtShare, [bool]$peak) {
    $debt = $openingDebt
    $equity = $operatingEquity
    $wc = $workingStart
    $customer = $netLaunchStart[0]+$netLaunchStart[1]
    $plant = $capitalStart
    $shield = $baseCashTaxes.USTaxableIncomeOffset
    $pv = 0.0
    $pvAffiliate = 0.0
    $years = @()
    $peakOp = $ops | Sort-Object @{Expression='Margin';Descending=$true},Period | Select-Object -First 1
    foreach ($opOriginal in $ops) {
        $op = $opOriginal.PSObject.Copy()
        $p = $op.Period
        if ($peak -and $p -ge $peakOp.Period) {
            $op.EBIT = $peakOp.Margin*$op.Sales
            $op.DA = $peakOp.DA/$peakOp.Sales*$op.Sales
            $op.Capex = $peakOp.Capex/$peakOp.Sales*$op.Sales
            $op.WC = $peakOp.WC/$peakOp.Sales*$op.Sales
            $op.Regions = @($opOriginal.Regions | ForEach-Object { $_.PSObject.Copy() })
            foreach ($region in $op.Regions) { $region.EBIT += ($op.EBIT-$opOriginal.EBIT)*$region.Sales/($op.Sales/(1-$elimination)) }
        }
        $interestRate = $baseInterestRate
        if ($p -ge 5) { $interestRate = $case.RefiRate }
        $interest = $debt*$interestRate
        $taxData = Get-Tax $case $op $id $interest $p $shield
        $shield -= $taxData.Used
        $net = $op.EBIT-$interest-$taxData.Paid-$op.Minority
        $deltaWC = $op.WC-$wc
        $other = $op.CustomerCapital-$customer-$op.Disposal
        $netInvestment = $op.Capex-$op.DA+$deltaWC+$other
        $borrowing = $debtShare*$netInvestment
        $flow = $net-$netInvestment+$borrowing
        $plant += $op.Capex-$op.DA-$op.Disposal
        $wc = $op.WC
        $customer = $op.CustomerCapital
        $debt += $borrowing
        $equity += $net-$flow
        $invested = $plant+$wc+$customer+$otherAssets-$otherLiabilities
        $balanceCheck = $invested-($debt+$equity+$latest.NonredeemableNCI+$latest.RedeemableNCI)
        if ([math]::Abs($balanceCheck) -gt 0.00001) { throw "$id operating balance sheet fails in period $p by $balanceCheck" }
        $discount = [math]::Pow(1+$rate,$p)
        $pv += $flow/$discount
        $pvAffiliate += $case.Affiliate[$p-1]/$discount
        $years += [pscustomobject]@{ ID=$id; Period=$p; Date=$op.Date; Sales=$op.Sales; NormalRevenue=$op.NormalRevenue; Americas=$op.Regions[0].Sales; EMEA=$op.Regions[1].Sales; Asia=$op.Regions[2].Sales; AmericasEBIT=$op.Regions[0].EBIT; EMEAEBIT=$op.Regions[1].EBIT; AsiaEBIT=$op.Regions[2].EBIT; Materials=$op.Materials; Labour=$op.Labour; CycleCost=$op.CycleCost; Admin=$op.Admin; Corp=$op.Corp; SBC=$op.SBC; Restructuring=$op.Restructuring; EBIT=$op.EBIT; Margin=$op.EBIT/$op.Sales; Interest=$interest; Tax=$taxData.Paid; USShield=$taxData.Benefit; Minority=$op.Minority; Net=$net; Capex=$op.Capex; DA=$op.DA; deltaWC=$deltaWC; Other=$other; Investment=$netInvestment; Borrowing=$borrowing; Flow=$flow; PV=$flow/$discount; Plant=$plant; WC=$wc; LaunchCapital=$customer; OtherNetAssets=$otherAssets-$otherLiabilities; Invested=$invested; Debt=$debt; NCI=$latest.NonredeemableNCI+$latest.RedeemableNCI; Equity=$equity; Check=$balanceCheck; AffiliateCash=$case.Affiliate[$p-1]; Receivables=$op.Receivables; Inventory=$op.Inventory; Payables=$op.Payables; CashRequired=$op.CashRequired }
        $lastOperating = $op
    }

    $terminal = Get-TerminalOperating $lastOperating
    $terminalInterest = $debt*$case.RefiRate
    $terminalTax = (Get-Tax $case $terminal $id $terminalInterest 11 $shield).Paid
    $nopat = $terminal.EBIT-(Get-Tax $case $terminal $id 0 11 0).Paid
    $terminalNet = $terminal.EBIT-$terminalInterest-$terminalTax-$terminal.Minority
    $returnOnNew = $rate
    $terminalInvestment = ($g/$returnOnNew)*$nopat
    $terminalCapex = $terminalInvestment+$terminal.DA-$g*($lastOperating.WC+$lastOperating.CustomerCapital)
    $terminalFlow = $terminalNet-$terminalInvestment+$debtShare*$terminalInvestment
    $terminalValue = $terminalFlow/($rate-$g)
    $terminalPV = $terminalValue/[math]::Pow(1+$rate,10)
    $pvAffiliate += ($case.Affiliate[-1]*(1+$affiliateG)/($rate-$affiliateG))/[math]::Pow(1+$rate,10)
    $value = ($pv+$terminalPV+$pvAffiliate+$excessCash)/$shares
    [pscustomobject]@{ ID=$id; Years=$years; PV=$pv; PVTerminal=$terminalPV; PVAffiliate=$pvAffiliate; ExcessCash=$excessCash; Value=$value; TerminalSales=$terminal.Sales; TerminalEBIT=$terminal.EBIT; TerminalInterest=$terminalInterest; TerminalTax=$terminalTax; TerminalNet=$terminalNet; TerminalNOPAT=$nopat; TerminalCapex=$terminalCapex; TerminalInvestment=$terminalInvestment; TerminalBorrowing=$debtShare*$terminalInvestment; TerminalFlow=$terminalFlow; TerminalFullValue=$terminalValue; PeakPeriod=$peakOp.Period; ReturnOnNew=$returnOnNew; ShieldRemaining=$shield }
}

function Get-DefaultValue([double]$rate) {
    $business = $default.ReorganizedEBITDA*$default.RecoveryMultiple
    $cashAtSale = $latest.Cash-$novemberDebtRepayment-$novemberPremium+$otherStubCashChange+$default.ABLDraw-$default.FY29CashBurn-$default.FY30CashBurn-$default.OtherPrepetitionCashUse
    $pool = $business+$cashAtSale+$default.JVRealization
    $secured = $default.PostRepaymentTerm+$default.ABLDraw
    $unsecured = $default.UnsecuredDebt+$default.OtherFinancialDebt
    $senior = $secured+$unsecured+$default.PriorityExitAndAdministration+$default.MinoritySettlement
    $unfloored = $pool-$senior
    [pscustomobject]@{ Business=$business; CashAtSale=$cashAtSale; ABLHeadroom=$default.DrawableBeforeRunoff-$default.ABLDraw; Pool=$pool; Secured=$secured; Unsecured=$unsecured; Claims=$senior; Unfloored=$unfloored; PresentUnfloored=$unfloored/[math]::Pow(1+$rate,$default.Period); Value=[math]::Max(0,$unfloored)/$shares/[math]::Pow(1+$rate,$default.Period) }
}

$valuation = [ordered]@{}
$sensitivity = @()
$fullSchedule = @()
$regionalSchedule = @()
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $operations = @(Get-OperatingYears $case $id)
    Set-SteadyCapital $case $id $operations
    $base = Value-Case $id $case $operations $r $L $false
    $valuation[$id] = $base
    $fullSchedule += $base.Years
    $regionalSchedule += @(foreach ($year in $operations) { foreach ($region in $year.Regions) { $region | Select-Object @{n='ID';e={$id}},* } })
    $lowRate = (Value-Case $id $case $operations ($r-0.01) $L $false).Value
    $highRate = (Value-Case $id $case $operations ($r+0.01) $L $false).Value
    $noBorrow = (Value-Case $id $case $operations $r 0 $false).Value
    $peak = (Value-Case $id $case $operations $r $L $true).Value
    $sensitivity += [pscustomobject]@{ ID=$id; RateMinus100=$lowRate; RatePlus100=$highRate; NoBorrowing=$noBorrow; PeakRatios=$peak; FirstPeak=$base.PeakPeriod }
    if ([math]::Abs($base.Years[4].Sales/$case.Size5-1) -gt 0.25 -or [math]::Abs($base.Years[9].Sales/$case.Size10-1) -gt 0.25) { throw "$id exceeds the research size tolerance." }
}
$recovery = Get-DefaultValue $r
$sensitivity += [pscustomobject]@{ ID='E'; RateMinus100=(Get-DefaultValue ($r-0.01)).Value; RatePlus100=(Get-DefaultValue ($r+0.01)).Value; NoBorrowing=$recovery.Value; PeakRatios=$recovery.Value; FirstPeak=$null }
$outcomeTable = foreach ($id in @('A','B','C','D','E','F')) {
    if ($id -eq 'E') { [pscustomobject]@{ ID='E'; Name=$default.Name; Probability=$default.Probability; Value=$recovery.Value }; continue }
    [pscustomobject]@{ ID=$id; Name=$cases[$id].Name; Probability=$cases[$id].Probability; Value=$valuation[$id].Value }
}
$totalProbability = ($outcomeTable | Measure-Object Probability -Sum).Sum
if ([math]::Abs($totalProbability-1) -gt 0.000001) { throw 'Probability must total 1.' }
$weighted = ($outcomeTable | ForEach-Object { $_.Value*$_.Probability } | Measure-Object -Sum).Sum

'r {0:P4} = {1:P4} ({2:yyyy-MM-dd}) + {3:P4}; g {4:P2}; L = {5} / {6} = {7:P5}; excess cash {8}; shares {9}; opening debt {10}; WC {11}; other fixed assets net {12}' -f $r,$treasury,$treasuryDate,$premium,$g,$latest.BookDebt,$openingCapital,$L,$excessCash,$shares,$openingDebt,$workingStart,($otherAssets-$otherLiabilities)
$outcomeTable | Format-Table -AutoSize
'Probability-weighted per share: {0:F4}' -f $weighted
$valuation.Values | Select-Object ID,Value,PV,PVTerminal,PVAffiliate,TerminalSales,TerminalEBIT,TerminalNOPAT,TerminalNet,TerminalInvestment,TerminalBorrowing,TerminalFlow,TerminalFullValue,PeakPeriod | Format-Table -AutoSize
$sensitivity | Sort-Object ID | Format-Table -AutoSize
$recovery | Format-List

if ($WriteSchedules) {
    $fullSchedule | Export-Csv -LiteralPath (Join-Path $root '02-model-01-annual.csv') -NoTypeInformation -Encoding UTF8
    $regionalSchedule | Export-Csv -LiteralPath (Join-Path $root '02-model-02-regions.csv') -NoTypeInformation -Encoding UTF8
    $valuation.Values | Select-Object * -ExcludeProperty Years | Export-Csv -LiteralPath (Join-Path $root '02-model-03-terminal.csv') -NoTypeInformation -Encoding UTF8
    $outcomeTable | Export-Csv -LiteralPath (Join-Path $root '02-model-04-values.csv') -NoTypeInformation -Encoding UTF8
    $sensitivity | Sort-Object ID | Export-Csv -LiteralPath (Join-Path $root '02-model-05-sensitivities.csv') -NoTypeInformation -Encoding UTF8
    $recovery | Export-Csv -LiteralPath (Join-Path $root '02-model-06-recovery.csv') -NoTypeInformation -Encoding UTF8
}

