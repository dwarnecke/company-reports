$ErrorActionPreference = 'Stop'
# Prior scenario drivers only. The prior executable functions, outputs and schedules are excluded.
$driverPath = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$priorText = Get-Content -LiteralPath $driverPath -Raw
$driverEnd = $priorText.IndexOf('function Sum(')
if ($driverEnd -lt 0) { throw 'Missing prior input/function boundary.' }
. ([scriptblock]::Create($priorText.Substring(0, $driverEnd)))

# Filed balance sheet and revenue inputs, independently transcribed. Dollars in billions.
$history = @{
    Revenue=26.642; Sales=@(11.89,7.49,6.39); Cash=4.726; ShortAssets=1.221
    Equity=12.161; Debt=@(1.349,4.743); Receivables=2.381; Prepaid=1.657
    AccountsPayable=0.518; Accrued=3.098; Deferred=7.452
    PPandE=1.862; Intangibles=0.954; NetTax=1.839-0.053-0.597
    NetFixed=14.273+0.337-0.451+1.751-0.550-0.579; Interest=0.260
    EbitFY25=8.706; EbitFY26=9.428; PretaxFY25=8.734; PretaxFY26=9.393
    TaxFY25=1.604; TaxFY26=2.100; GrossCapitalFY25=11.238; GrossCapitalFY26=12.306
}
# Principal and contractual due dates from Note 14 and note exhibits. Timing adjustment
# uses the existing effective portfolio rate because hedge pricing by tranche is unavailable.
$tranchePar = @(0.850,0.500,0.800,0.750,0.700,1.300,0.750,0.500)
$trancheDates = @('2027-02-01','2027-04-04','2028-01-17','2029-04-04','2030-01-17','2030-02-01','2034-04-04','2035-01-17') |
    ForEach-Object { [datetime]$_ }
$reportedValues = @{ A=412.59; B=534.45; C=246.25; D=260.37; E=301.89; F=0.00 }
$finalProbabilities = [ordered]@{ A=[decimal]0.45; B=[decimal]0.20; C=[decimal]0.20; D=[decimal]0.10; E=[decimal]0.04; F=[decimal]0.01 }
$growthAnchors = @(2,5,8,10)
$costAnchors = @(1,3,5,10)
$taxAnchors = @(1,5,10)
$taxRates = @(0.205,0.215,0.22)
$discount = [double]($treasury + $erp)
$openingTaxNet = $history.NetTax
$openingCommission = 0.850
$openingCash = 1.100
$excessAssets = $history.Cash + $history.ShortAssets - $openingCash
$openingDebt = $history.Debt[0]+$history.Debt[1]
$openingCapital = $history.Equity+$openingDebt-$excessAssets
$fundingRatio = $openingDebt/$openingCapital
$oldRate = $history.Interest/$openingDebt
$startingSales = @($history.Sales[0],$history.Sales[1],$history.Sales[2],($history.Revenue-$history.Sales[0]-$history.Sales[1]-$history.Sales[2]))

function Add-Up([double[]]$numbers) {
    [double]($numbers | Measure-Object -Sum).Sum
}

function Linear-At([double[]]$inputValues,[int[]]$years,[int]$period) {
    $j = 0
    while ($j -lt $years.Count-2 -and $period -gt $years[$j+1]) { $j++ }
    $width = $years[$j+1]-$years[$j]
    $distance = $period-$years[$j]
    ((($width-$distance)*$inputValues[$j])+($distance*$inputValues[$j+1]))/$width
}

function Build-Sales($assumptions) {
    $initial = @(
        for ($line=0; $line -lt 4; $line++) {
            $contributions = $assumptions.FYV[$line]+$assumptions.FYP[$line]+$assumptions.FYU[$line]
            $startingSales[$line] * (1.0+$contributions/100.0)
        }
    )
    $initial[2] += $assumptions.Acquired
    $normalizedFiscalTotal = Add-Up $initial
    $priorFiscal = $initial
    $firstForecast = $null
    $remaining = foreach ($p in 2..$forecastYears) {
        $current = @(
            for ($line=0; $line -lt 4; $line++) {
                $lift = 0.0
                foreach ($driver in 'V','P','U') {
                    $lift += Linear-At $assumptions[$driver][$line] $growthAnchors $p
                }
                $priorFiscal[$line]*(1.0+$lift/100.0)
            }
        )
        if ($p -eq 2) {
            $stubBefore = 22.0/91
            $stubAfter = 16.0/91
            $firstForecast = @(
                for ($line=0; $line -lt 4; $line++) {
                    $initial[$line]*(1.0+$extraWeek/$normalizedFiscalTotal-$stubBefore*$q1Share[$line])+
                        $current[$line]*$stubAfter*$q1Share[$line]
                }
            )
            $q1current = $extraWeek+(Add-Up @(0..3 | ForEach-Object { $initial[$_] * $q1Share[$_] }))
        }
        [pscustomobject]@{Period=$p; Amounts=$current}
        $priorFiscal = $current
    }
    [pscustomobject]@{Period=1; Amounts=$firstForecast; Fiscal27=$normalizedFiscalTotal+$extraWeek; Q1=$q1current}
    $remaining
}

function Roll-Operating($case,[double]$requiredReturn,[bool]$dateMatched,[string]$mode,$base) {
    $ppe = $history.PPandE
    $intangible = $history.Intangibles
    $comm = $openingCommission
    $growthBook = 0.0
    $taxBook = $openingTaxNet
    $startingNWC = $openingCash+$history.Receivables+$history.Prepaid-$statements.CurrentCommission-$history.AccountsPayable-$history.Accrued-$history.Deferred
    $capital = $openingCapital
    $debt = $openingDebt
    $oldNotes = $openingDebt
    $discountedCash = 0.0
    $deferredBase = Add-Up @(0..3 | ForEach-Object { $startingSales[$_]*$billingWeights[$_] })
    $arBase = Add-Up @(0..3 | ForEach-Object { $startingSales[$_]*$receivableWeights[$_] })
    $commissionBase = Add-Up @(0..3 | ForEach-Object { $startingSales[$_]*$commissionWeights[$_] })
    $peakRow = $null
    if ($mode -eq 'Peak') { $peakRow = $base.Rows | Sort-Object @{Expression='Margin';Descending=$true},'Period' | Select-Object -First 1 }
    $rows = foreach ($line in (Build-Sales $case)) {
        $p = $line.Period
        $sales = $line.Amounts
        $total = Add-Up $sales
        $scale = $total/$history.Revenue
        $ratios = @(foreach ($cost in $case.Cost) { (Linear-At $cost $costAnchors $p)/100 })
        $direct = Add-Up @(0..3 | ForEach-Object { $sales[$_] * $ratios[$_] })
        $researchCost = $total*$ratios[4]
        $salesCost = $total*$ratios[5]
        $generalCost = $total*$ratios[6]
        $equityPay = $total*$ratios[7]
        $special = $case.Shock[$p-1]
        $ebit = $total-($direct+$researchCost+$salesCost+$generalCost+$equityPay+$special)
        $capex = $total*$ratios[8]
        $endAR = $history.Receivables*$ratios[10]*(Add-Up @(0..3 | ForEach-Object { $sales[$_]*$receivableWeights[$_] }))/$arBase
        $endDeferred = $history.Deferred*$ratios[9]*(Add-Up @(0..3 | ForEach-Object { $sales[$_]*$billingWeights[$_] }))/$deferredBase
        $endNWC = $scale*($openingCash+$history.Prepaid-$statements.CurrentCommission-$history.AccountsPayable-$history.Accrued)+$endAR-$endDeferred
        $newCommission = $contractSpendRate*$history.Revenue*(Add-Up @(0..3 | ForEach-Object { $sales[$_]*$commissionWeights[$_] }))/$commissionBase
        $ppeDA = $ppe*$openingPpeDepRate
        $acquiredDA = $intangible*$openingIntangAmortRate
        $commissionDA = $comm*$openingCommissionAmortRate
        $growthDA = $growthBook*$growthAssetAmortRate
        if ($null -ne $peakRow -and $p -gt $peakRow.Period) {
            $peakScale = $total/$peakRow.Revenue
            $ebit = $peakRow.EBIT*$peakScale
            $capex = $peakRow.Capex*$peakScale
            $endNWC = $peakRow.NetWorking*$peakScale
            $ppeDA = $peakRow.PpeDA*$peakScale
            $acquiredDA = [math]::Min($intangible,$peakRow.AcquiredDA*$peakScale)
            $commissionDA = $peakRow.CommissionDA*$peakScale
            $growthDA = $peakRow.DA*$peakScale-$ppeDA-$acquiredDA-$commissionDA
        }
        $totalDA = $ppeDA+$acquiredDA+$commissionDA+$growthDA
        $taxRate = Linear-At $taxRates $taxAnchors $p
        $credit = $creditUse[$p-1]
        $newTaxBook = $taxBook-$credit
        $investmentInWC = $endNWC-$startingNWC-$credit
        $regularInvestment = ($capex-$totalDA)+$investmentInWC+$newCommission
        $currentNopat = $ebit*(1-$taxRate)
        $growthPurchase = [math]::Max(0.0,($g*$currentNopat/$case.R-$regularInvestment)*$growthCapitalRamp[$p-1])
        if ($null -ne $base) { $growthPurchase = $base.Rows[$p-1].GrowthPurchase }
        $ppe += $capex-$ppeDA
        $intangible -= $acquiredDA
        $comm += $newCommission-$commissionDA
        $growthBook += $growthPurchase-$growthDA
        $newCapital = $ppe+$intangible+$comm+$growthBook+$endNWC+$newTaxBook+$history.NetFixed
        $invested = $newCapital-$capital
        if ([math]::Abs($invested-$regularInvestment-$growthPurchase) -gt 1e-8) { throw 'Operating balance does not reconcile to investment.' }
        $netFunding = [math]::Max(-$debt,$invested*$fundingRatio)
        if ($mode -eq 'Unfunded') { $netFunding = [math]::Min(0.0,$netFunding) }
        $annualInterest = $debt*$case.Rate-$oldNotes*($case.Rate-$oldRate)
        if ($dateMatched) {
            $start = $valuationDate.AddYears($p-1)
            $finish = $valuationDate.AddYears($p)
            $remainingFractionAfterMaturity = 0.0
            for ($i=0; $i -lt $trancheDates.Count; $i++) {
                if ($trancheDates[$i] -le $start -or $trancheDates[$i] -gt $finish) { continue }
                $remainingFractionAfterMaturity += $tranchePar[$i]/$notePar*($finish-$trancheDates[$i]).Days/($finish-$start).Days
            }
            $annualInterest += $openingDebt*$remainingFractionAfterMaturity*($case.Rate-$oldRate)
        }
        $pretax = $ebit-$annualInterest
        $bookTax = $pretax*$taxRate
        $earnings = $pretax-$bookTax
        $cashToCommon = $earnings-$invested+$netFunding
        $pv = $cashToCommon/[math]::Pow(1+$requiredReturn,$p)
        $discountedCash += $pv
        $debt += $netFunding
        $oldNotes = [math]::Max(0.0,[math]::Min($debt,$oldNotes-$openingDebt*$noteMaturities[$p]/$notePar))
        $capital = $newCapital
        $startingNWC = $endNWC
        $taxBook = $newTaxBook
        [pscustomobject]@{
            Period=$p; Creative=$sales[0]; Productivity=$sales[1]; CXO=$sales[2]; OtherRevenue=$sales[3]; Revenue=$total
            Direct=$direct; RD=$researchCost; SalesCost=$salesCost; GA=$generalCost; SBC=$equityPay; Special=$special; EBIT=$ebit; Margin=$ebit/$total
            Interest=$annualInterest; BookTax=$bookTax; Earnings=$earnings; Capex=$capex; DA=$totalDA; InvestmentWC=$investmentInWC
            OtherInvestment=$newCommission+$growthPurchase; NetInvestment=$invested; NetFunding=$netFunding; OwnerCash=$cashToCommon; PV=$pv
            NetWorking=$endNWC; PPE=$ppe; IntangibleAndCommission=$intangible+$comm; GrowthAssets=$growthBook; TaxNet=$taxBook
            Capital=$capital; Debt=$debt; Equity=$capital-$debt; GrowthPurchase=$growthPurchase; PpeDA=$ppeDA; AcquiredDA=$acquiredDA
            CommissionDA=$commissionDA; Fiscal27=$line.Fiscal27; Q1=$line.Q1
        }
    }
    $last = $rows[-1]
    $terminalEBIT = $last.EBIT*(1+$g)
    $terminalNopat = $terminalEBIT*(1-$taxRates[-1])
    $terminalCap = ($g/$case.R)*$terminalNopat
    $terminalInterest = $oldNotes*$oldRate+($debt-$oldNotes)*$case.Rate
    $terminalEarn = ($terminalEBIT-$terminalInterest)*(1-$taxRates[-1])
    $terminalBorrow = $terminalCap*$fundingRatio
    if ($mode -eq 'Unfunded') { $terminalBorrow = 0.0 }
    $firstOwner = $terminalEarn-$terminalCap+$terminalBorrow
    $pvFactor = [math]::Pow(1+$requiredReturn,-$forecastYears)
    $discountedTerminal = $firstOwner/($requiredReturn-$g)*$pvFactor
    $equityValue = $discountedCash+$discountedTerminal+$excessAssets
    # Diagnostic only: debt follows the stated borrowing recurrence after the first terminal year.
    $steadyDebt = $terminalBorrow/$g
    $financingDifference = ($case.Rate*(1-$taxRates[-1]))*($steadyDebt-$debt)*(1/($requiredReturn-$g)-1/$requiredReturn)*$pvFactor
    [pscustomobject]@{
        Rows=$rows; TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNopat; TerminalInterest=$terminalInterest
        TerminalInvestment=$terminalCap; TerminalBorrow=$terminalBorrow; TerminalOwner=$firstOwner
        CashPV=$discountedCash; TerminalPV=$discountedTerminal; EquityValue=$equityValue; PerShare=1000*$equityValue/$shares
        RecurrencePenaltyPerShare=1000*$financingDifference/$shares
    }
}

function Weighted-Row($forecast,[int]$p) {
    $rev = [decimal]0
    $ni = [decimal]0
    foreach ($id in $cases.Keys) {
        $rev += $finalProbabilities[$id]*[decimal]$forecast[$id].Rows[$p-1].Revenue
        $ni += $finalProbabilities[$id]*[decimal]$forecast[$id].Rows[$p-1].Earnings
    }
    [pscustomobject]@{P=$p; Series='Weighted GAAP';Revenue=$rev;NetIncome=$ni; EPS=$ni*1000/$shares}
    $mostLikely = $forecast.A.Rows[$p-1]
    [pscustomobject]@{P=$p; Series='A GAAP';Revenue=$mostLikely.Revenue;NetIncome=$mostLikely.Earnings;EPS=$mostLikely.Earnings*1000/$shares}
}

$recomputed = [ordered]@{}
$adjusted = [ordered]@{}
$numbers = foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $control = Roll-Operating $case $discount $false 'Base' $null
    if ([math]::Round($control.PerShare,2) -ne $reportedValues[$id]) { throw "Independent rebuild diverges in $id." }
    $recomputed[$id] = $control
    $current = Roll-Operating $case $discount $true 'Base' $null
    $adjusted[$id] = $current
    $unfunded = Roll-Operating $case $discount $true 'Unfunded' $current
    $peak = Roll-Operating $case $discount $true 'Peak' $current
    $low = Roll-Operating $case ($discount-0.01) $true 'Base' $null
    $high = Roll-Operating $case ($discount+0.01) $true 'Base' $null
    if ([math]::Abs($current.Rows[4].Revenue/$case.Size[0]-1) -gt 0.25 -or [math]::Abs($current.Rows[9].Revenue/$case.Size[1]-1) -gt 0.25) { throw "Research size check failed in $id." }
    [pscustomobject]@{
        ID=$id; Name=$case.Name; Probability=$finalProbabilities[$id]; Previous=$reportedValues[$id]; Independent=$control.PerShare
        Final=[math]::Round($current.PerShare,2); LowerR=[math]::Round($low.PerShare,2); HigherR=[math]::Round($high.PerShare,2)
        NoNewDebt=[math]::Round($unfunded.PerShare,2); Peak=[math]::Round($peak.PerShare,2); DebtRecurrenceDiagnostic=[math]::Round($current.RecurrencePenaltyPerShare,2)
    }
}
$unfloored = ($recovery.TransferableCash+$recovery.EBITDA*$recovery.Multiple-$recovery.Debt-$recovery.ContractAndOtherClaims-$recovery.ProcessCosts)*
    1000/($shares*[math]::Pow(1+$discount,$recovery.Period))
$distress = [math]::Max(0.0,$unfloored)
$numbers += [pscustomobject]@{ID='F';Name=$recovery.Name;Probability=$finalProbabilities.F;Previous=0.00;Independent=$distress;Final=$distress;LowerR=$distress;HigherR=$distress;NoNewDebt=$distress;Peak=$distress;DebtRecurrenceDiagnostic=0}
$numbers | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-values.csv')
$allRows = foreach ($id in $cases.Keys) {
    foreach ($year in $adjusted[$id].Rows) {
        $year | Select-Object @{Name='ID';Expression={$id}},*
    }
}
$allRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-schedules.csv')

$weighted = [decimal]0
$originalWeighted = [decimal]0
$sumProbabilities = [decimal]0
foreach ($row in $numbers) {
    $sumProbabilities += [decimal]$row.Probability
    $weighted += [decimal]$row.Probability*[decimal]$row.Final
    $originalWeighted += [decimal]$row.Probability*[decimal]$row.Previous
}
if ($sumProbabilities -ne [decimal]1) { throw 'Probability sum failed.' }
$jsonText = "[`n" + (($numbers | ForEach-Object {
    '  {"name": "' + $_.Name + '", "probability": ' + $_.Probability.ToString('F2',[cultureinfo]::InvariantCulture) + ', "fair_value": ' + $_.Final.ToString('F2',[cultureinfo]::InvariantCulture) + '}'
}) -join ",`n") + "`n]"
$jsonText | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
$jsonWeighted = [decimal]0
foreach ($row in (ConvertFrom-Json $jsonText)) { $jsonWeighted += [decimal]$row.probability*[decimal]$row.fair_value }
if ($jsonWeighted -ne $weighted) { throw 'JSON does not tie to values.' }

$summary = foreach ($id in $cases.Keys) {
    $result = $adjusted[$id]
    $prior = $recomputed[$id]
    '{0} FY27 {1:F3} Q1FY27 {2:F3} P1 revenue {3:F3} P1 orig/new interest {4:F4}/{5:F4} P5 {6:F3} P10 {7:F3} P11 owner cash {8:F3} PV explicit {9:F3} PV terminal {10:F3}' -f $id,$result.Rows[0].Fiscal27,$result.Rows[0].Q1,$result.Rows[0].Revenue,$prior.Rows[0].Interest,$result.Rows[0].Interest,$result.Rows[4].Revenue,$result.Rows[9].Revenue,$result.TerminalOwner,$result.CashPV,$result.TerminalPV
}
$metrics = @(Weighted-Row $adjusted 1) + @(Weighted-Row $adjusted 2)
$metrics | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-model-comparison.csv')
$numbers | Format-Table -Property * -AutoSize | Out-String -Width 225 | Write-Output
$summary
$metrics | Format-Table -Property * | Out-String -Width 150 | Write-Output
$nopat25 = $history.EbitFY25*(1-$history.TaxFY25/$history.PretaxFY25)
$nopat26 = $history.EbitFY26*(1-$history.TaxFY26/$history.PretaxFY26)
'Unfloored F {0:F4}; weighted recomputes from the printed outcomes at {1:F4} -> {2:F4}, exact print effect {3:F4}; probabilities {4:F2}' -f $unfloored,$originalWeighted,$weighted,($weighted-$originalWeighted),$sumProbabilities
'Adobe FY25/FY26 NOPAT {0:F3}/{1:F3}; reported incremental ROIC {2:P3}' -f $nopat25,$nopat26,(($nopat26-$nopat25)/($history.GrossCapitalFY26-$history.GrossCapitalFY25))
