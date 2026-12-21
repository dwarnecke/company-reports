$ErrorActionPreference='Stop'
# Original disclosed inputs only. Nothing below the first calculation is executed.
$seedText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw -Encoding UTF8
$seedEnd = $seedText.IndexOf('$r = $treasury + $erp')
if ($seedEnd -lt 0) { throw 'Model input section not found.' }
. ([scriptblock]::Create($seedText.Substring(0,$seedEnd)))
$reportedCents = [ordered]@{A=43.87d;B=51.80d;C=30.70d;D=36.51d;E=35.06d;F=34.19d;G=49.23d;H=41.89d;I=0d}
$nearestSundays = @([datetime]'2027-01-03',[datetime]'2028-01-02',[datetime]'2028-12-31')
# Filed revolving support and standalone receivables runoff assumptions.
$runoffProbability = 0.05d
$servicedReceivables = 875.9
$remainingReceivablesFacility = 150
$revolver = 1600
$letters = 27.4
$commercialPaper = 390.6
$retainedReceivables = @(600,350,100,0,0,0,0,0,0,0)
$bankCashInTransit = 78.2
$elapsedRunoff = @(0.50,1,1,0,0,0,0,0,0,0)
$consensusSource = Join-Path $PSScriptRoot '03-refute-consensus-input.csv'

function Get-Cents([double]$amount) {
    [math]::Round([decimal]$amount,2,[MidpointRounding]::AwayFromZero)
}
function Get-Basis([int]$revision) {
    $oldCalendar = $revision -eq 0
    $close = if ($oldCalendar) {$fiscalEnd} else {$nearestSundays[0]}
    $next = $nearestSundays[1]
    $stub = ($close-$valuationDate).Days/($close-$quarterStart).Days
    $nextWeight = if ($oldCalendar) {1-($close-$valuationDate).Days/365} else {
        ($valuationDate.AddYears(1)-$close).Days/($next-$close).Days
    }
    $q4Sales = $fy26Revenue-$ytdWholesale-$ytdRetail
    $extraWeek = if ($revision -ge 2) {7/($close-$quarterStart).Days} else {0}
    $hedgedDebt = $filed.Borrowings + $filed.FinanceLeases - $filed.Hedge
    $otherNet = $filed.OtherLongAssets-$filed.OtherLongLiabs-$filed.Hedge
    $working = $minimumCash+$filed.Receivables+$filed.Inventory+$filed.OtherCurrent-$filed.TradePayables+
        (1-$stub)*$q4WorkingCapitalIncrease
    $fixed = $filed.Property+$filed.RightOfUse+$filed.Intangibles+$filed.Goodwill+$otherNet+
        (1-$stub)*($q4CashCapex+$q4RouAdditions-$q4AccountingDa)
    $asOfCash = $filed.Cash + (1-$stub)*($fy26Fcf-$ytdFcf-$q4DiscontinuedCash-$remainingRefund-$q4LeasePrincipal)+
        $australiaActualUsd-$termLoanRepaid-$exDividendPayable
    [pscustomobject]@{
        Stub=$stub; NextWeight=$nextWeight; Q4Sales=$q4Sales
        CleanQ4=$fy26Revenue*$fy26AdjustedMargin-$ytdAdjustedEbit-$remainingRefund
        WSeed=$ytdWholesale+$q4Wholesale*(1-$extraWeek)
        RSeed=$ytdRetail+($q4Sales-$q4Wholesale)*(1-$extraWeek)
        Debt=$hedgedDebt-$termLoanRepaid+(1-$stub)*($q4RouAdditions-$q4LeasePrincipal)
        WC=$working; Fixed=$fixed; Cash=$asOfCash
        Excess=$filed.OtherHeldSale*$heldSaleRecoveryFraction+[math]::Min($verifiedDistributableCash,[math]::Max(0.0,($asOfCash-$minimumCash)))
        L=$hedgedDebt/($hedgedDebt+$filed.Equity-($filed.AustraliaAssets-$filed.AustraliaLiabs)-($filed.Cash-$minimumCash)-$filed.OtherHeldSale)
    }
}
function Get-Drivers($case,$basis) {
    $w = $basis.WSeed
    $retail = $basis.RSeed
    for ($i=0; $i -lt 10; $i++) {
        $w = $w*(1+$case.W[$i]/100)*(1+$wholesalePrice[$i]+$case.WP[$i]/100)
        $retail = $retail*(1+$case.R[$i]/100)*(1+$retailPrice[$i]+$case.RP[$i]/100)
        $currentW = $w
        $currentR = $retail
        if ($i -eq 0) {
            $currentW = $w*$basis.NextWeight+$q4Wholesale*$basis.Stub
            $currentR = $retail*$basis.NextWeight+($basis.Q4Sales-$q4Wholesale)*$basis.Stub
        }
        $turnover = $currentW+$currentR
        $annualInflator = [math]::Pow(1+$fixedInflation,$i)
        $productionCost = $currentW*$wholesaleCost+$currentR*$retailCost+
            $turnover*($longRunPriceCompetition[$i]+$case.CostBp[$i]/10000)+
            $annualInflator*$fixedProduction-$productionSupport[$i]
        $special = $case.Transition[$i]-$case.Savings[$i]
        if ($i+1 -eq $normalCyclePeriod) { $special += $normalCycleUnderabsorption }
        $licenseBeforeLoss = $case.Id -eq 'H' -and $i -eq 0
        $sellRate = if ($licenseBeforeLoss) {0} else {$case.SellBp/10000}
        $spread = if ($licenseBeforeLoss) {0} else {$case.Spread}
        $sbc = $turnover*$sbcRatio
        $sga = $currentW*($wholesaleSell+$sellRate/2)+$currentR*($retailSell+$sellRate)+
            $fixedGAndA*$annualInflator-$jobsAndOtherSupport[$i]+$turnover*$factoringCostRatio+$sbc
        if ($case.Id -eq 'J') {
            $sga -= $turnover*$factoringCostRatio*($retainedReceivables[$i]/$servicedReceivables)*$elapsedRunoff[$i]
        }
        $da = $turnover*$tangibleSoftwareDaRatio+$purchaseIntangibleAmortization[$i]
        $operatingProfit = $turnover-$productionCost-$sga-$special-$da
        if ($i -eq 0) {
            $productionCost += $basis.Stub*($basis.Q4Sales*$operatingProfit/$turnover-$basis.CleanQ4)
            $operatingProfit = $turnover-$productionCost-$sga-$special-$da
        }
        $endingCash = $minimumCash*$turnover/$fy26Revenue
        $receivables = $turnover*$receivableRatio[$i]+$case.Ar[$i]
        $inventory = $turnover*$inventoryRatio[$i]+$case.Inv[$i]
        $prepaid = $turnover*$prepaidRatio
        $payable = $turnover*$payableRatio
        $cashPendingRemittance = $bankCashInTransit*$turnover/$fy26Revenue
        if ($case.Id -eq 'J') {
            $cashPendingRemittance *= 1-$retainedReceivables[$i]/$servicedReceivables
        }
        # Both the restricted collections and the paired bank remittance are removed.
        $endingCash -= $cashPendingRemittance
        $payable -= $cashPendingRemittance
        $wc = $endingCash+$receivables+$inventory+$prepaid-$payable
        $taxRate = $cashTaxes[$i]+$case.Tax
        $capexOrganic = $turnover*($reportedCapexRates[$i]+$case.CapBp[$i]/10000)
        $required = $da+$terminalGrowth/([double]($treasury+$erp))*$operatingProfit*(1-$taxRate)-
            $wc*$terminalGrowth/(1+$terminalGrowth)
        [pscustomobject]@{
            P=$i+1; Wholesale=$currentW; Retail=$currentR; Revenue=$turnover; COGS=$productionCost; SGandA=$sga
            SBC=$sbc; DA=$da; Adjustments=$special; EBIT=$operatingProfit; Margin=$operatingProfit/$turnover
            WC=$wc; Cash=$endingCash; AR=$receivables; Inventory=$inventory; Prepaids=$prepaid; Payables=$payable
            Capex=$capexOrganic+$capitalTransition[$i]*($required-$capexOrganic)
            TaxRate=$taxRate; Credit=$taxAttributes[$i]; Rate=$ratePath[$i]+$spread
        }
    }
}
function Get-EquityValue($drivers,$basis,[double]$discount,[double]$funding,[bool]$holdPeak) {
    $peak = $drivers | Sort-Object @{Expression='Margin';Descending=$true},P | Select-Object -First 1
    $debt = $basis.Debt
    $wc = $basis.WC
    $fixed = $basis.Fixed
    $equity = $fixed+$wc-$debt
    $pv=0.0
    $rows = foreach ($entry in $drivers) {
        $row = $entry.PSObject.Copy()
        if ($holdPeak -and $row.P -gt $peak.P) {
            foreach ($line in @('EBIT','DA','Capex','WC','Cash','AR','Inventory','Prepaids','Payables')) {
                $row.$line = $peak.$line*$row.Revenue/$peak.Revenue
            }
        }
        $interest = $debt*$row.Rate
        $tax = [math]::Max(0.0,(($row.EBIT-$interest)*$row.TaxRate-$row.Credit))
        $income = $row.EBIT-$interest-$tax
        $changeWC = $row.WC-$wc
        $investment = $row.Capex-$row.DA+$changeWC
        $financing = $funding*$investment
        $cashFlow = $income-$investment+$financing
        $pv += $cashFlow/[math]::Pow(1+$discount,$row.P)
        $wc = $row.WC
        $fixed += $row.Capex-$row.DA
        $debt += $financing
        $equity += $income-$cashFlow
        $residual = $row.Cash+$row.AR+$row.Inventory+$row.Prepaids-$row.Payables+$fixed-$debt-$equity
        if ([math]::Abs($residual) -gt 0.000001) { throw "Unbalanced period $($row.P)" }
        $row | Add-Member -NotePropertyMembers @{
            Interest=$interest; Tax=$tax; Income=$income; ChangeWC=$changeWC; NetInvestment=$investment
            NetBorrowing=$financing; OwnerCF=$cashFlow; Fixed=$fixed; Debt=$debt; Equity=$equity; Residual=$residual
        }
        $row
    }
    $last = $rows[-1]
    $terminalEBIT = $last.EBIT*(1+$terminalGrowth)
    $terminalNOPAT = $terminalEBIT*(1-$last.TaxRate)
    $terminalInterest = $last.Debt*$last.Rate
    $terminalNet = ($terminalEBIT-$terminalInterest)*(1-$last.TaxRate)
    $terminalInvestment = $terminalNOPAT*$terminalGrowth/$discount
    $terminalBorrowing = $terminalInvestment*$funding
    $terminalCash = $terminalNet-$terminalInvestment+$terminalBorrowing
    $terminalPV = $terminalCash/($discount-$terminalGrowth)/[math]::Pow(1+$discount,$last.P)
    [pscustomobject]@{
        Raw=[math]::Max(0.0,(($pv+$terminalPV+$basis.Excess)/$shares)); Rows=$rows; PV=$pv; TerminalPV=$terminalPV
        TerminalSales=$last.Revenue*(1+$terminalGrowth); TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT
        TerminalInterest=$terminalInterest; TerminalNet=$terminalNet; TerminalInvestment=$terminalInvestment
        TerminalBorrowing=$terminalBorrowing; TerminalCF=$terminalCash
    }
}

$rate = [double]($treasury+$erp)
$waterfall = ($distressAssets.Values | ForEach-Object {$_[0]*$_[1]} | Measure-Object -Sum).Sum
$claims = ($distressClaims.Values | Measure-Object -Sum).Sum
$unflooredRecovery = ($waterfall-$claims)/[math]::Pow(1+$rate,$defaultPeriod)/$shares
$baseCase = $outcomes | Where-Object { $_.Id -eq 'A' }
$runoffCase = $baseCase.Clone()
$runoffCase.Id = 'J'
$runoffCase.Name = 'Receivables Funding Exit'
$runoffCase.P = $runoffProbability
$runoffCase.Ar = $retainedReceivables
$totals=@(0d,0d,0d)
$printedOutcomes = [System.Collections.Generic.List[object]]::new()
$rawPrior=0.0
$probability=0d
$results=[ordered]@{}
$log=[System.Collections.Generic.List[string]]::new()
$schedule=[System.Collections.Generic.List[string]]::new()
$terminal=[System.Collections.Generic.List[string]]::new()
$mt=[System.Collections.Generic.List[string]]::new()
$tables=[System.Collections.Generic.List[string]]::new()
foreach ($case in (@($outcomes)+@($runoffCase))) {
    $probability += $case.P
    $id = $case.Id
    $values = @(0d,0d,0d)
    $sens = @(0d,0d,0d,0d)
    if ($id -ne 'I') {
        $firstRevision = if ($id -eq 'J') {2} else {0}
        for ($revision=$firstRevision; $revision -le 2; $revision++) {
            $basis = Get-Basis $revision
            $drivers = @(Get-Drivers $case $basis)
            $v = Get-EquityValue $drivers $basis $rate $basis.L $false
            $values[$revision] = Get-Cents $v.Raw
            if ($revision -eq 0) {
                if ($values[0] -ne $reportedCents[$id]) {throw "Prior value mismatch in $id [$($values[0])]."}
                $rawPrior += $case.P*$v.Raw
            }
        }
        $base = $v
        $base.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "03-refute-outcome-$id.csv")
        $sens = @(
            (Get-Cents (Get-EquityValue $drivers $basis ($rate-.01) $basis.L $false).Raw)
            (Get-Cents (Get-EquityValue $drivers $basis ($rate+.01) $basis.L $false).Raw)
            (Get-Cents (Get-EquityValue $drivers $basis $rate 0 $false).Raw)
            (Get-Cents (Get-EquityValue $drivers $basis $rate $basis.L $true).Raw)
        )
        $results[$id]=$base
        $last=$base.Rows[-1]
        $y5=$base.Rows[4]
        $gap5 = $y5.Revenue/$case.Targets[0]-1
        $gap10 = $last.Revenue/$case.Targets[1]-1
        if ([math]::Abs($gap5) -gt .25 -or [math]::Abs($gap10) -gt .25) { throw "Research size test found a breach for $id" }
        $mt.Add(('| {0} | {1:0}/{2:0} ({3:P1}/{4:P1}) | {5:0}/{6:0}/{7:0.00} | {8:0}/{9:0}/{10:0.00} | {11:0}/{12:0.0}% |' -f $id,$y5.Revenue,$last.Revenue,$gap5,$gap10,$base.Rows[0].Revenue,$base.Rows[0].Income,($base.Rows[0].Income/$shares),$base.Rows[1].Revenue,$base.Rows[1].Income,($base.Rows[1].Income/$shares),$base.Rows[2].Revenue,($base.Rows[2].Margin*100)))
        foreach ($item in $base.Rows) {
            $schedule.Add(('| {0}{1} | {2:0}/{3:0} | {4:0}/{5:0}/{6:0}/{7:0} | {8:0} | {9:0}/{10:0}/{11:0} | {12:0}/{13:0}/{14:0} | {15:0} | {16:0}/{17:0} | {18:0}/{19:0} |' -f $id,$item.P,$item.Wholesale,$item.Retail,$item.COGS,$item.SGandA,$item.DA,$item.Adjustments,$item.EBIT,$item.Interest,$item.Tax,$item.Income,$item.Capex,$item.ChangeWC,$item.NetBorrowing,$item.OwnerCF,$item.WC,$item.Fixed,$item.Debt,$item.Equity))
        }
        $terminal.Add(('| {0} | {1:0}/{2:0}/{3:0} | {4:0}/{5:0} | {6:0}/{7:0}/{8:0} | {9:0}/{10:0} |' -f $id,$base.TerminalSales,$base.TerminalEBIT,$base.TerminalNOPAT,$base.TerminalInterest,$base.TerminalNet,$base.TerminalInvestment,$base.TerminalBorrowing,$base.TerminalCF,$base.PV,$base.TerminalPV))
    }
    for ($i=0;$i -lt $totals.Count -and $id -ne 'J';$i++) {
        $totals[$i] += $case.P*$values[$i]
        if ($i -gt 0 -and $values[$i] -ne $values[$i-1]) {
            $log.Add(('| F{0} | {1} | {2:0.00} -> {2:0.00} | {3:0.00} -> {4:0.00} |' -f ($i+1),$id,$case.P,$values[$i-1],$values[$i]))
        }
    }
    $finalProbability = if ($id -eq 'A') {$case.P-$runoffProbability} else {$case.P}
    $printedOutcomes.Add([pscustomobject][ordered]@{name=$case.Name;probability=$finalProbability;fair_value=$values[2]})
    $tables.Add(('| {0} | {1} | {2:0.00} | {3:0.00} | {4:0.00} | {5:0.00} | {6:0.00} | {7:0.00} | {8:0.00} | {9:0.00} |' -f $id,$case.Name,$finalProbability,$values[0],$values[1],$values[2],$sens[0],$sens[1],$sens[2],$sens[3]))
}
$probability -= $runoffProbability
if ($probability -ne 1d) { throw "Probability sum $probability." }
$finalWeighted = 0d
foreach ($printed in $printedOutcomes) { $finalWeighted += $printed.probability*$printed.fair_value }
$printedProbability = ($printedOutcomes | Measure-Object -Property probability -Sum).Sum
if ([decimal]$printedProbability -ne 1d) { throw 'Printed probabilities do not sum to one.' }
$peakBankUse = ($results.J.Rows | ForEach-Object { $_.Debt-$results.A.Rows[$_.P-1].Debt } | Measure-Object -Maximum).Maximum
if ($peakBankUse -gt $revolver-$letters-$commercialPaper) { throw 'Modeled incremental borrowing exceeds observed bank headroom.' }
$log.Add(('| F4 | A | 0.35 -> {0:0.00} | {1:0.00} -> {1:0.00} |' -f $printedOutcomes[0].probability,$printedOutcomes[0].fair_value))
$log.Add(('| F4 | J | 0.00 -> {0:0.00} | n/a -> {1:0.00} |' -f $runoffProbability,$printedOutcomes[-1].fair_value))
'F4 unrounded cents-weighted effect {0:0.0000}; final {1:0.00}; gross AR exposed {2:0.0}; peak incremental unsecured borrowing {3:0.0}' -f ($finalWeighted-$totals[2]),(Get-Cents $finalWeighted),($servicedReceivables-$remainingReceivablesFacility),$peakBankUse
$nl = [Environment]::NewLine
$finalJson = '[' + $nl + (($printedOutcomes | ForEach-Object { '  {{"name": "{0}", "probability": {1:0.00}, "fair_value": {2:0.00}}}' -f $_.name,$_.probability,$_.fair_value }) -join (','+$nl)) + $nl + ']'
$jsonCheck = $finalJson | ConvertFrom-Json
$jsonTotal = 0d
foreach ($printed in $jsonCheck) { $jsonTotal += [decimal]$printed.probability*[decimal]$printed.fair_value }
if ($jsonTotal -ne $finalWeighted) { throw 'Printed JSON value mismatch.' }
$finalJson | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
$weights = ($totals | ForEach-Object { (Get-Cents $_).ToString('0.00') }) -join ', '
'Prior raw weighted={0:F8}; printed-cent weighted by revision={1}; unrounded={2}' -f $rawPrior,$weights,($totals -join ', ')
'Asset waterfall {0:0.0}; claims {1:0.0}; unfloored/share {2:0.00}' -f $waterfall,$claims,$unflooredRecovery
'Opening basis revised'
Get-Basis 2 | Format-List | Out-String
'| ID | Name | P | Prior | Calendar | Corrected | r - 100 bp | r + 100 bp | No borrowing | Peak |'
$tables
'| ID | P5/P10 sales and gap | P1 sales/NI/EPS | P2 sales/NI/EPS | P3 sales and margin |'
$mt
'| ID | Terminal sales/EBIT/NOPAT | Interest/NI | Net investment/borrowing/owner cash | PV explicit/terminal |'
$terminal
'Change log'
$log
foreach ($p in 1..2) {
    $mixR=0.0
    $mixN=0.0
    foreach ($case in (@($outcomes)+@($runoffCase))) {
        # A distressed business still operates in P1 and P2. The distributor reset is the precursor proxy.
        $opId = if ($case.Id -eq 'I') {'C'} else {$case.Id}
        $mixP = if ($case.Id -eq 'A') {$case.P-$runoffProbability} else {$case.P}
        $mixR += $mixP*$results[$opId].Rows[$p-1].Revenue
        $mixN += $mixP*$results[$opId].Rows[$p-1].Income
    }
    'P{0} weighted sales/NI/EPS {1:0.0}/{2:0.0}/{3:0.00}' -f $p,$mixR,$mixN,($mixN/$shares)
}
if (Test-Path -LiteralPath $consensusSource) {
    $street = @(Import-Csv -LiteralPath $consensusSource)
    foreach ($p in 1..2) {
        $windowStart = $valuationDate.AddYears($p-1)
        $windowEnd = $valuationDate.AddYears($p)
        $sales = 0.0
        $income = 0.0
        foreach ($period in $street) {
            $start = [datetime]$period.Start
            $end = [datetime]$period.End
            $lower = if ($start -gt $windowStart) {$start} else {$windowStart}
            $upper = if ($end -lt $windowEnd) {$end} else {$windowEnd}
            if ($upper -gt $lower) {
                $weight = ($upper-$lower).Days/($end-$start).Days
                $sales += $weight*[double]$period.Revenue
                $income += $weight*[double]$period.NetIncome
            }
        }
        'P{0} consensus rebased sales/NI/EPS {1:0.0}/{2:0.0}/{3:0.00}' -f $p,$sales,$income,($income/$shares)
    }
}
$marchDays = 91*(1009.678+667.3)/1165.944
$septemberDays = 91*(1004.899+875.9)/1466.649
$adjustedQ3 = 396.2-176.9-6.2
$q3Comparable = ($adjustedQ3-9.857)/1466.649
'A P1 margin {0:P3}; run-rate Q3 {1:P3} as adjusted for named items and fee presentation.' -f $results.A.Rows[0].Margin,$q3Comparable
'Opening cash including/excluding remittance {0:0.0}/{1:0.0}; quarterly DSO inclusive of sold AR March/September {2:0.0}/{3:0.0}.' -f $basis.Cash,($basis.Cash-$bankCashInTransit),$marchDays,$septemberDays
$bullMargin = 0.24
$bullRamp = @(0,.25,.50,.75,1,1,1,1,1,1)
$bullDrivers = @(Get-Drivers $baseCase $basis)
foreach ($line in $bullDrivers) {
    $increment = ($bullMargin*$line.Revenue-$line.EBIT)*$bullRamp[$line.P-1]
    $line.EBIT += $increment
    $line.Margin = $line.EBIT/$line.Revenue
    $line.Capex += $capitalTransition[$line.P-1]*($terminalGrowth/$rate)*$increment*(1-$line.TaxRate)
}
'Outside 24 percent margin diagnostic at our equity discount rate and 10-year horizon {0:0.00}' -f (Get-EquityValue $bullDrivers $basis $rate $basis.L $false).Raw
'| ID/P | Wholesale/Retail | Cash COGS/SG&A/D&A/net program cost | EBIT | Interest/tax/NI | Capex/change in WC/net borrowing | Owner CF | WC/fixed capital | Debt/equity |'
$schedule


