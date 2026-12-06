param([switch]$WriteSchedules, [decimal]$TreasuryOverride = 0)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

if (([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'0.3') { throw 'Decimal check failed' }

$shares = [decimal]$assumptions.Shares
$growth = [decimal]$assumptions.Growth
$taxRate = [decimal]$assumptions.Tax
$nciRate = [decimal]$narrow.Nci
$minimumCash = [decimal]$assumptions.OperatingCash
$minorityCapital = [decimal]$august.Minority
$homeCash = [decimal]$august.HomeCash - [decimal]$august.VIECash
$augustDebt = [decimal]$august.Debt - [decimal]$august.NonrecourseNotes
$securities = [decimal]$assumptions.PublicTech + [decimal]$assumptions.PrivateTech + [decimal]$assumptions.OtherSecurities
$augustCapital = [decimal]$august.Common + $minorityCapital + $augustDebt + $minimumCash - $homeCash - $securities
$targetLeverage = $augustDebt / $augustCapital
$issuance = [decimal]$assumptions.OctoberNotes - [decimal]$assumptions.RevolverRepaid + [decimal]$assumptions.TermDraw
$ppChange = [decimal]$assumptions.Q4Capex - [decimal]$assumptions.Q4DA
$wcChange = [decimal]$assumptions.Q4DepositIncrease - [decimal]$assumptions.Q4WipRelease
$openingCapital = $augustCapital + $wcChange + $ppChange
$openingDebt = $augustDebt + $issuance
$openingPPE = [decimal]$august.PPE + $ppChange
$openingWC = ([decimal]$august.Wip + [decimal]$august.Land + [decimal]$august.Deposits + [decimal]$august.Receivables) +
    ([decimal]$august.ControlInventory - [decimal]$august.ControlLiability) -
    ([decimal]$august.PayablesOther + [decimal]$august.NonrecourseNotes) +
    ([decimal]$august.FinanceAssets - [decimal]$august.FinanceLiab) +
    ([decimal]$august.MultifamilyAssets - [decimal]$august.MultifamilyLiab) +
    ([decimal]$august.OtherAssets - [decimal]$august.OtherLiab - $securities) + $wcChange
$openingOther = $openingCapital - $minimumCash - $openingWC - $openingPPE
$openingCash = $homeCash + $issuance + [decimal]$assumptions.Q4NetIncome - $ppChange - $wcChange -
    ([decimal]$assumptions.NoteIssueCosts + [decimal]$assumptions.Q4Dividends + [decimal]$assumptions.Q4Buybacks)
$saleSecurities = ($securities - [decimal]$assumptions.PrivateTech * (1 - [decimal]$assumptions.PrivateRecovery)) *
    (1 - [decimal]$assumptions.SecurityTaxReserve)
$excess = $openingCash - $minimumCash + $saleSecurities
$reportedRate = [decimal]$assumptions.Treasury + [decimal]$assumptions.ERP
$auditRate = $reportedRate
if ($TreasuryOverride -gt 0) { $auditRate = $TreasuryOverride + [decimal]$assumptions.ERP }

function Measure-FiscalOperations($plan, [string]$id) {
    $startBacklog = [decimal]($season.AugustBacklog + $season.Q4Orders - $season.Q4Deliveries)
    for ($i = 0; $i -lt 10; $i++) {
        $step = [decimal]$i / 9
        $fixedScale = 1 + [decimal]'0.023' * $i
        $community = [decimal]$plan.Community[$i]
        $pace = [decimal]$plan.Pace[$i]
        $asp = [decimal]$plan.ListPrice[$i] - [decimal]$plan.Incentive[$i]
        $squareFootCost = [decimal]$plan.BuildRate[$i]
        $optionFee = [decimal]$plan.Fee[$i]
        $lotCost = [decimal]$plan.Site[$i] + $optionFee
        $days = [decimal]$plan.Days[$i]
        $depositPerSite = [decimal]$plan.DepositPerSite[$i]
        $sellingMultiplier = [decimal]1
        if ($i -ge 2) {
            $pace *= [decimal]$assumptions.Absorption
            $asp *= [decimal]$assumptions.Pricing
            $squareFootCost *= [decimal]$assumptions.BuildCost
            $lotCost *= [decimal]$assumptions.LotCost
            $days *= [decimal]$assumptions.WipDays
            $depositPerSite *= [decimal]$assumptions.DepositDays
            $sellingMultiplier = [decimal]$assumptions.Selling
            if ($id -eq 'B') { $sellingMultiplier *= [decimal]$assumptions.SellingErosion }
        }
        $orders = 12 * $community * $pace
        $endBacklog = $community * $pace * [decimal]$plan.BacklogMonths[$i]
        $units = ($orders + $startBacklog - $endBacklog) * (1 - [decimal]$season.JVShare)
        $startBacklog = $endBacklog
        $migration = [decimal]$plan.SouthShift * $step
        $area = 2040 - 35 * $step - 500 * $migration
        $build = $area * $squareFootCost / 1000
        $regionalStream = [ordered]@{}
        $houseRevenue = [decimal]0
        $unitCost = [decimal]0
        foreach ($region in $regions) {
            $weight = [decimal]$region.Mix
            if ($region.Name -eq 'South Central') { $weight += $migration }
            if ($region.Name -eq 'West') { $weight -= $migration }
            $regionalStream[$region.Name] = $units * $weight * $asp * [decimal]$region.Price / 1000
            $houseRevenue += $regionalStream[$region.Name]
            $unitCost += $weight * (($build + $lotCost) * [decimal]$region.Cost + [decimal]$plan.OtherUnit[$i])
        }
        $selling = $sellingMultiplier * ($houseRevenue * [decimal]$narrow.SellingVariable + [decimal]$plan.SellingFixed[$i])
        $lotSales = [decimal]$plan.LandRevenue[$i]
        $lotMargin = [decimal]'0.08'
        $projectMargin = [decimal]'0.085'
        if ($i -eq 4) {
            $lotMargin = [decimal]'-0.10'
            $projectMargin = [decimal]'-0.045'
            if ($id -eq 'B') { $lotMargin = [decimal]'-0.15' }
        }
        $urban = 28 * $fixedScale
        $hbEBIT = $houseRevenue - $units * $unitCost / 1000 - $selling + $lotSales * $lotMargin +
            $urban * [decimal]'0.08' + [decimal]$plan.JVCash[$i]

        $originations = $houseRevenue * ([decimal]$narrow.Eligible * [decimal]$assumptions.Capture + [decimal]$narrow.ExternalOriginations) *
            [decimal]$narrow.LoanToPrice
        $loans = $originations * [decimal]$narrow.MortgageHoldDays / 365
        $warehouse = $loans * [decimal]$narrow.WarehouseAdvance
        $titles = $units * [decimal]$narrow.TitlePerClose / 1000
        $commercial = $fixedScale * [decimal]$narrow.CommercialProduction * [decimal]$narrow.CommercialYield
        $fs = $originations * [decimal]$assumptions.GainOnSale + $titles * [decimal]$narrow.TitlePrice +
            $commercial + $loans * [decimal]$narrow.LoanCarry
        $fsEBIT = $originations * ([decimal]$assumptions.GainOnSale - [decimal]$narrow.MortgageCost) +
            $titles * ([decimal]$narrow.TitlePrice - [decimal]$narrow.TitleCost) +
            $commercial * (1 - [decimal]$narrow.CommercialCost) + $loans * [decimal]$narrow.LoanCarry -
            $warehouse * [decimal]$narrow.WarehouseCost - [decimal]$narrow.FinanceFixedCost * $fixedScale
        $fsWC = $loans - $warehouse + [decimal]$narrow.MortgageOtherCapitalFixed * $fixedScale +
            $originations * [decimal]$narrow.MortgageOtherCapitalRate

        $projectSales = [decimal]$plan.MFSales[$i] * [decimal]$narrow.MFUnitPrice * $fixedScale / 1000
        $projectWC = [decimal]$narrow.MFOperatingBase * $fixedScale + $projectSales * [decimal]$narrow.MFCapitalRate
        $rent = 32 * $fixedScale
        $management = $projectWC * [decimal]$narrow.MFManageFeeRate
        $mfEBIT = $projectSales * $projectMargin + $rent * (1 - [decimal]$narrow.MFRentExpense) +
            $management * (1 - [decimal]$narrow.MFManagementExpense) - [decimal]$narrow.MFFixed * $fixedScale
        $other = (78 - 36 * $step) * $fixedScale
        $otherEBIT = -[decimal]$narrow.OtherBaseLoss * (1 - [decimal]'0.73' * $step) * $fixedScale
        $revenue = $houseRevenue + $lotSales + $urban + $fs + $projectSales + $rent + $management + $other
        $deals = [decimal]$plan.Deals[$i] * [decimal]$assumptions.DealSpend
        $sbc = $revenue * [decimal]$narrow.SBC
        $corporate = [decimal]$narrow.CorporateFixed * $fixedScale + [decimal]$narrow.CorporateVariable * $revenue +
            [decimal]$narrow.FoundationPerHome * $units / 1000 + $sbc + $deals * [decimal]$assumptions.DealCostRate
        [pscustomobject]@{
            Units=$units; HomeSales=$houseRevenue; East=$regionalStream.East; Central=$regionalStream.Central
            South=$regionalStream['South Central']; West=$regionalStream.West; LotsAndUrban=$lotSales+$urban
            FS=$fs; MF=$projectSales+$rent+$management; Other=$other; Revenue=$revenue
            HBEBIT=$hbEBIT; FSEBIT=$fsEBIT; MFEBIT=$mfEBIT; OtherEBIT=$otherEBIT; Corporate=$corporate
            Selling=$selling; SBC=$sbc; EBIT=$hbEBIT+$fsEBIT+$mfEBIT+$otherEBIT-$corporate
            Capex=$revenue*[decimal]$assumptions.Capex; DA=$revenue*[decimal]$assumptions.DA; Deals=$deals
            WIP=$orders*$unitCost*[decimal]$narrow.WipExpenseFraction*$days/365000
            Lots=$orders*($lotCost-$optionFee)*[decimal]$plan.LandMonths[$i]/12000+$houseRevenue*[decimal]$narrow.ControlNetRatio
            Deposits=$community*[decimal]$plan.SitesPerCommunity[$i]*$depositPerSite/1000
            FSWC=$fsWC; OtherWC=$houseRevenue*([decimal]$narrow.HBReceivables-[decimal]$narrow.HBPayables)+$projectWC+[decimal]$narrow.OtherNet*$fixedScale
            Credit=[decimal]($incomeTaxCredit[$i]+$taxLossUse[$i])
        }
    }
}

function Measure-Equity($plan, [string]$id, [decimal]$rate, [bool]$calendar, [bool]$refinanceOnly, [bool]$hold) {
    $years = @(Measure-FiscalOperations $plan $id)
    $stocks = 'WIP','Lots','Deposits','FSWC','OtherWC'
    $freeze = $null
    $debt = $openingDebt
    $leverage = $targetLeverage
    if ($refinanceOnly) { $leverage = [decimal]0 }
    $working = $openingWC
    $ppe = $openingPPE
    $otherCapital = $openingOther
    $equity = $openingCapital - $debt - $minorityCapital
    $divisor = [decimal]1
    $forecast = for ($i = 0; $i -lt 10; $i++) {
        $endingYear = 2027 + $i
        $thisDays = 365 + [int][datetime]::IsLeapYear($endingYear)
        $nextDays = 365 + [int][datetime]::IsLeapYear($endingYear+1)
        $cur = $years[$i]
        $row = [ordered]@{P=$i+1}
        foreach ($column in $cur.PSObject.Properties) {
            $name = $column.Name
            $amount = [decimal]$column.Value
            if ($calendar -or $i -eq 0) {
                $nextAmount = $amount * (1 + $growth)
                if ($i -lt 9) { $nextAmount = [decimal]$years[$i+1].$name }
                if ($name -in $stocks) {
                    $amount = $amount + ($nextAmount - $amount) * 4 / $nextDays
                } else {
                    $amount = $amount * ($thisDays - 4) / $thisDays + $nextAmount * 4 / $nextDays
                }
            }
            $row[$name] = $amount
        }
        if ($hold -and $i -eq ($narrow.DiscountFadeYear - 1)) { $freeze = $row }
        if ($hold -and $i -ge $narrow.DiscountFadeYear) {
            foreach ($line in (@('EBIT','Capex','DA') + $stocks)) {
                $row[$line] = $freeze[$line] * $row.Revenue / $freeze.Revenue
            }
        }
        $salesTie = $row.Revenue - ($row.East + $row.Central + $row.South + $row.West +
            $row.LotsAndUrban + $row.FS + $row.MF + $row.Other)
        $profitTie = $row.EBIT - ($row.HBEBIT + $row.FSEBIT + $row.MFEBIT + $row.OtherEBIT - $row.Corporate)
        if ([Math]::Abs($salesTie) -gt [decimal]'0.000001' -or
            (!$hold -and [Math]::Abs($profitTie) -gt [decimal]'0.000001')) { throw "Segment totals do not add for $id P$($i+1)" }
        $endingWC = $row.WIP + $row.Lots + $row.Deposits + $row.FSWC + $row.OtherWC
        $wcInvestment = $endingWC - $working
        $investment = $row.Capex - $row.DA + $wcInvestment + $row.Deals
        $borrowing = [Math]::Max(-$debt, $investment * $leverage)
        $coupon = [decimal]$assumptions.DebtRate
        if ($i -eq 0) { $coupon -= [decimal]'0.003' }
        if ($i -ge 2 -and $id -eq 'B') { $coupon += [decimal]'0.006' }
        if ($i -ge 2 -and $id -eq 'C') { $coupon += [decimal]'0.002' }
        $interest = $debt * $coupon
        $preTax = $row.EBIT - $interest
        $tax = [Math]::Max([decimal]0, $preTax * $taxRate - $row.Credit)
        $income = $preTax - $tax
        $nciIncome = [Math]::Max([decimal]0, $income) * $nciRate
        $net = $income - $nciIncome
        $cashFlow = $net + $row.DA - $row.Capex - $wcInvestment - $row.Deals + $borrowing
        $divisor *= (1 + $rate)
        $equity += $net - $cashFlow
        $debt += $borrowing
        $working = $endingWC
        $ppe += $row.Capex - $row.DA
        $otherCapital += $row.Deals
        $capital = $minimumCash + $working + $ppe + $otherCapital
        $tie = $capital - $equity - $debt - $minorityCapital
        if ([Math]::Abs($tie) -gt [decimal]'0.000001') { throw "Unbalanced $id P$($i+1): $tie" }
        $row.Margin = $row.EBIT / $row.Revenue
        $row.ASP = 1000 * $row.HomeSales / $row.Units
        $row.Interest = $interest; $row.Coupon = $coupon; $row.Tax = $tax; $row.NCI = $nciIncome; $row.Net = $net
        $row.WC = $working; $row.WCUse = $wcInvestment; $row.PPE = $ppe; $row.OtherCapital = $otherCapital
        $row.Capital = $capital; $row.Debt = $debt; $row.Equity = $equity; $row.Borrowing = $borrowing
        $row.NetInvestment = $investment; $row.Cash = $cashFlow; $row.PV = $cashFlow / $divisor; $row.Tie = $tie
        [pscustomobject]$row
    }
    $last = $forecast[9]
    $earnedReturn = $rate
    if ($plan.Moat) { $earnedReturn = [decimal]$assumptions.MoatReturn }
    $termRevenue = $last.Revenue * (1 + $growth)
    $termEBIT = $last.EBIT * (1 + $growth)
    $termCredit = $last.Credit * (1 + $growth)
    $termInterest = $last.Debt * $last.Coupon
    $termNOPAT = $termEBIT - [Math]::Max([decimal]0, $taxRate * $termEBIT - $termCredit)
    $termInvestment = $growth * $termNOPAT / $earnedReturn
    $termPreTax = $termEBIT - $termInterest
    $termNet = ($termPreTax - [Math]::Max([decimal]0, $termPreTax * $taxRate - $termCredit)) * (1 - $nciRate)
    $termBorrow = $termInvestment * $leverage
    $termCash = $termNet - $termInvestment + $termBorrow
    $termPV = $termCash / (($rate - $growth) * $divisor)
    $yearPV = [decimal]0
    foreach ($year in $forecast) { $yearPV += $year.PV }
    $raw = ($yearPV + $termPV + $excess) / $shares
    [pscustomobject]@{
        ID=$id; Name=$plan.Name; P=[decimal]$plan.Probability; Value=[Math]::Max([decimal]0,$raw); Raw=$raw; Rows=$forecast
        TermRevenue=$termRevenue; TermEBIT=$termEBIT; TermInterest=$termInterest; TermNOPAT=$termNOPAT; TermNet=$termNet
        R=$earnedReturn; TermInvestment=$termInvestment; TermDA=$last.DA*(1+$growth); TermCapex=$last.Capex*(1+$growth)
        TermWC=$last.WC*$growth; TermBorrow=$termBorrow; TermCash=$termCash; YearPV=$yearPV; TermPV=$termPV
    }
}

function Measure-Distress([decimal]$rate) {
    $otherHB = [decimal]'29096.334' - ([decimal]$august.HomeCash + [decimal]$august.RestrictedHomeCash +
        [decimal]$august.Receivables + [decimal]$august.Wip + [decimal]$august.Land + [decimal]$august.ControlInventory +
        [decimal]$august.Deposits + [decimal]$august.Goodwill)
    $assets = $homeCash + [decimal]$august.Receivables * [decimal]'0.75' +
        ([decimal]$august.Wip - [decimal]$august.VIEWip) * [decimal]$assumptions.RecoveryWip +
        ([decimal]$august.Land - [decimal]$august.VIELand) * [decimal]'0.45' +
        ([decimal]$august.ControlInventory - [decimal]$august.VIEControl) * [decimal]'0.50' +
        ([decimal]$august.Deposits - [decimal]$august.VIEDeposits) * [decimal]$assumptions.RecoveryDeposits +
        [decimal]$august.FinanceAssets * [decimal]'0.70' + $otherHB * [decimal]'0.28' +
        ([decimal]$august.MultifamilyAssets + [decimal]$august.OtherAssets - [decimal]$august.VIEMultifamily) * [decimal]'0.48'
    $senior = [decimal]$august.Liabilities - [decimal]$august.NonrecourseVIELiabilities +
        [decimal]$assumptions.TermDraw + [decimal]$assumptions.DistressDrawUsed + $minorityCapital
    $cost = $assets * [decimal]'0.075'
    $divisor = [decimal]1
    for ($i = 0; $i -lt 5; $i++) { $divisor *= 1 + $rate }
    $raw = ($assets - $cost - $senior) / ($shares * $divisor)
    [pscustomobject]@{
        ID='D'; Name='Liquidity-Driven Restructuring'; P=[decimal]'0.05'; Value=[Math]::Max([decimal]0,$raw)
        Raw=$raw; Gross=$assets; Costs=$cost; Claims=$senior; Residual=$assets-$cost-$senior
    }
}

function Measure-Portfolio([decimal]$rate, [bool]$calendar, [bool]$refinanceOnly=$false, [bool]$hold=$false) {
    foreach ($id in $plans.Keys) { Measure-Equity $plans[$id] $id $rate $calendar $refinanceOnly $hold }
    Measure-Distress $rate
}

function Get-Weighted($results) {
    $sum = [decimal]0
    foreach ($result in $results) { $sum += $result.P * [Math]::Round($result.Value, 2) }
    [Math]::Round($sum, 2)
}

$original = @(Measure-Portfolio $reportedRate $false)
$calendar = @(Measure-Portfolio $reportedRate $true)
$revised = @(Measure-Portfolio $auditRate $true)
$lower = @(Measure-Portfolio ($auditRate - [decimal]'0.01') $true)
$higher = @(Measure-Portfolio ($auditRate + [decimal]'0.01') $true)
$unlevered = @(Measure-Portfolio $auditRate $true $true)
$flat = @(Measure-Portfolio $auditRate $true $false $true)
$oldFlat = @(Measure-Portfolio $reportedRate $false $false $true)
$originalPrinted = '150.00','83.44','177.07','0.00'
$probability = [decimal]0
$summary = for ($i=0; $i -lt 4; $i++) {
    if ([Math]::Round($original[$i].Value,2) -ne [decimal]$originalPrinted[$i]) { throw "Original valuation mismatch $i" }
    $piece = $revised[$i]
    $probability += $piece.P
    if (!$piece.ID -or !$piece.Name -or $piece.P -le 0 -or $piece.P -gt 1) { throw 'Incomplete outcome' }
    if ($piece.P % [decimal]'0.01' -ne 0 -or
        ($piece.P -ge [decimal]'0.10' -and $piece.P % [decimal]'0.05' -ne 0)) { throw 'Probability step failure' }
    [pscustomobject]@{ID=$piece.ID; P=$piece.P; Original=$original[$i].Value; Calendar=$calendar[$i].Value; Revised=$piece.Value
        Lower=$lower[$i].Value; Higher=$higher[$i].Value; NoBorrow=$unlevered[$i].Value; Flat=$flat[$i].Value; OldFlat=$oldFlat[$i].Value}
}
if ([Math]::Abs($probability-1) -gt [decimal]'0.000000001') { throw 'Probability sum failure' }

$researchRevenue = @{A=31100,50800; B=24100,36600; C=35100,62200}
foreach ($piece in $revised[0..2]) {
    $target = $researchRevenue[$piece.ID]
    $terminalTie = $piece.TermInvestment - $growth / $piece.R * $piece.TermNOPAT
    if ([Math]::Abs($terminalTie) -gt [decimal]'0.000001') { throw "Terminal investment mismatch for $($piece.ID)" }
    if ([Math]::Abs($piece.Rows[4].Revenue / $target[0] - 1) -gt [decimal]'0.25' -or
        [Math]::Abs($piece.Rows[9].Revenue / $target[1] - 1) -gt [decimal]'0.25') { throw "Research size mismatch for $($piece.ID)" }
}

$json = '[{0}]' -f (($revised | ForEach-Object {
    '{' + ('"name":"{0}","probability":{1:F2},"fair_value":{2:F2}' -f $_.Name,$_.P,$_.Value) + '}'
}) -join ', ')
[array]$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $revised.Count) { throw 'JSON outcome count differs from the table' }
for ($i = 0; $i -lt $revised.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $parsed[$i].name -cne $revised[$i].Name -or [decimal]$parsed[$i].probability -ne $revised[$i].P -or
        [decimal]$parsed[$i].fair_value -ne [Math]::Round($revised[$i].Value,2)) { throw 'JSON check failed' }
}
'Opening WC {0:F3} PPE {1:F3} other LT {2:F3} capital {3:F3} capital basis for L {4:F3} debt {5:F3} cash {6:F3} excess {7:F3} L {8:P8}' -f
    $openingWC,$openingPPE,$openingOther,$openingCapital,$augustCapital,$openingDebt,$openingCash,$excess,$targetLeverage
'Original weighted {0:F2}, calendar {1:F2}, final {2:F2}, r {3:P4}' -f (Get-Weighted $original),(Get-Weighted $calendar),(Get-Weighted $revised),$auditRate
$summary | ForEach-Object {
    '{0} original {1:F2} revised {2:F2} minus 100bp {3:F2} plus 100bp {4:F2} refinance only {5:F2} pre-fade {6:F2} (was {7:F2})' -f
        $_.ID,$_.Original,$_.Revised,$_.Lower,$_.Higher,$_.NoBorrow,$_.Flat,$_.OldFlat
}
$json

if ($WriteSchedules) {
    $lines = [System.Collections.Generic.List[string]]::new()
    foreach ($piece in $revised[0..2]) {
        $lines.Add(('# {0} {1}' -f $piece.ID,$piece.Name))
        $lines.Add('')
        $keys = 'P','Units','ASP','East','Central','South','West','LotsAndUrban','FS','MF','Other','Revenue','HBEBIT','FSEBIT','MFEBIT','OtherEBIT','Corporate','SBC','EBIT','Margin','Interest','Tax','NCI','Net','WIP','Lots','Deposits','FSWC','OtherWC','WC','WCUse','PPE','OtherCapital','Capital','Debt','Equity','DA','Capex','Deals','Borrowing','Cash','PV'
        $lines.Add('| '+($keys -join ' | ')+' |')
        $lines.Add('| '+((@('---') * $keys.Count) -join ' | ')+' |')
        foreach ($row in $piece.Rows) {
            $display = foreach ($key in $keys) {
                if ($key -eq 'Margin') { '{0:P2}' -f $row.$key }
                elseif ($key -eq 'ASP') { '{0:F1}' -f $row.$key }
                else { '{0:F0}' -f $row.$key }
            }
            $lines.Add('| '+($display -join ' | ')+' |')
        }
        $lines.Add('')
        $lines.Add(('P11 revenue {0:F3}, EBIT {1:F3}, interest {2:F3}, NOPAT {3:F3}, net {4:F3}, new return {5:P3}, investment {6:F3}, D&A {7:F3}, capex {8:F3}, WC {9:F3}, other {10:F3}, borrowing {11:F3}, owner cash {12:F3}. P1–P10 PV {13:F3}, P11+ PV {14:F3}, gross value {15:F5}.' -f
            $piece.TermRevenue,$piece.TermEBIT,$piece.TermInterest,$piece.TermNOPAT,$piece.TermNet,$piece.R,$piece.TermInvestment,
            $piece.TermDA,$piece.TermCapex,$piece.TermWC,($piece.TermInvestment-$piece.TermCapex+$piece.TermDA-$piece.TermWC),
            $piece.TermBorrow,$piece.TermCash,$piece.YearPV,$piece.TermPV,$piece.Raw))
        $lines.Add('')
    }
    $distress = $revised[3]
    $lines.Add(('D gross {0:F3}, costs {1:F3}, claims {2:F3}, residual {3:F3}, gross PV per share {4:F5}.' -f $distress.Gross,$distress.Costs,$distress.Claims,$distress.Residual,$distress.Raw))
    $lines.Add($json)
    $lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding UTF8
}
