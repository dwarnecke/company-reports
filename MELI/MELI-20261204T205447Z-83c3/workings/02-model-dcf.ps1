param(
    [string]$Only = '',
    [string]$Assumption = '',
    [decimal]$At = 0,
    [switch]$Export
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Get-Interpolated([decimal]$Start, [decimal]$End, [int]$Index, [int]$From, [int]$To) {
    $Start + ($End - $Start) * [decimal]($Index - $From) / [decimal]($To - $From)
}
function Get-Setting([string]$Name, [hashtable]$Overrides) {
    if ($Overrides.ContainsKey($Name)) { return [decimal]$Overrides[$Name] }
    if ($EvidenceChanges.ContainsKey($Name)) { return [decimal]$EvidenceChanges[$Name] }
    if ($Model.Contains($Name)) { return [decimal]$Model[$Name] }
    return [decimal]0
}
function Get-Path([string]$ID, [int]$Period, [hashtable]$Override, [switch]$Volume) {
    $data = if ($Volume) { $VolumeAnchors } else { $CostAnchors }
    $first = $data | Where-Object ID -eq 'All'
    $set = $data | Where-Object ID -eq $ID
    $p5 = $set | Where-Object Period -eq '5'
    $p10 = $set | Where-Object Period -eq '10'
    $p20 = $set | Where-Object Period -eq '20'
    $result = @{}
    foreach ($key in $first.PSObject.Properties.Name) {
        if ($key -in 'ID','Period') { continue }
        $start = [decimal]$first.$key
        $mid = [decimal]$p5.$key
        $mature = [decimal]$p10.$key
        if ($Period -le 5) { $result[$key] = Get-Interpolated $start $mid $Period 1 5 }
        elseif ($Period -le 10) { $result[$key] = Get-Interpolated $mid $mature $Period 5 10 }
        elseif ($Volume) {
            # Fade marginal growth rates from the P10 trajectory to the mature pace.
            $priorGrowth = ($mature - $mid) / ([decimal]5 * $mature)
            $value = $mature
            foreach ($year in 11..$Period) {
                $growth = Get-Interpolated $priorGrowth $EndingGrowth[$key] $year 10 20
                $value *= 1 + $growth
            }
            $result[$key] = $value
        } else { $result[$key] = Get-Interpolated $mature ([decimal]$p20.$key) $Period 10 20 }
    }
    $weight = [decimal]([Math]::Min($Period - 1, 9)) / [decimal]9
    if ($Volume) {
        $result.ItemsPerBuyer += (Get-Setting P10ItemsChange $Override) * $weight
        $result.Buyers *= 1 + (Get-Setting BuyerChange $Override) * $weight
        $result.LoanClose *= 1 + (Get-Setting LoanScaleChange $Override) * $weight
        $result.TPVPerMAU *= 1 + (Get-Setting TPVChange $Override) * $weight
        $result.ServicePerMAU += (Get-Setting FinServiceChange $Override) * $weight
    } else {
        $map = @{
            ParcelUnit='ParcelCostChange'; MarketFee='MarketFeeChange'; ProvisionYield='ProvisionChange'
            AcquireYield='AcquireYieldChange'; Tech='CentralCostChange'; CapexPerParcel='CapexPerParcelChange'
            CommerceWC='CommerceWCChange'; LoanFundShare='LoanFundChange'; CreditYield='LoanYieldChange'
            AcquireCost='ProcessingCostChange'; TaxRate='TaxRateChange'; LoanCostRate='LoanFundingCostChange'; AdsYield='AdsYieldChange'
        }
        foreach ($key in $map.Keys) { $result[$key] += (Get-Setting $map[$key] $Override) * $weight }
    }
    return $result
}

$incomeKeys = 'Products','Marketplace','Shipping','Ads','Subscription','Acquiring','FinServices','Credit'
$costKeys = 'GoodsCost','Logistics','CommerceServiceCost','PaymentCost','FinServiceCost','FundingCost','Provision','SalesTax','Tech','Marketing','Admin'
$operatingKeys = $incomeKeys + $costKeys + @('TaxRate','Capex','Parcels','SBC')
function Measure-Money([System.Collections.IDictionary]$Row, [string[]]$Keys) {
    $total = [decimal]0
    foreach ($key in $Keys) { $total += [decimal]$Row[$key] }
    return $total
}
function Get-Operations([hashtable]$Vol, [hashtable]$Cost, [decimal]$PriorGross, [int]$Period, [bool]$KeepGeo) {
    $row = @{}
    foreach ($key in ($operatingKeys + @('GMV','TPV','Items'))) { $row[$key] = [decimal]0 }
    $geo = @()
    $loanAvg = ($PriorGross + $Vol.LoanClose) / [decimal]2
    $loanFunding = $loanAvg * (1 - $Cost.LoanAllowance) * $Cost.LoanFundShare
    foreach ($place in $SegmentMix) {
        $commerceWeight = [decimal]$place.CommerceWeight + [decimal]$place.RecurringBuyerTrend * [decimal]($Period - 1)
        $finWeight = [decimal]$place.PaymentWeight
        $creditWeight = [decimal]$place.LoanWeight
        $data = @{}
        $buyer = $Vol.Buyers * $commerceWeight
        $mau = $Vol.MAU * $finWeight
        $data.Items = $buyer * $Vol.ItemsPerBuyer / [decimal]1000
        $data.Parcels = $data.Items * $Cost.ParcelPerItem
        $data.GMV = $data.Items * $Vol.ItemPrice * [decimal]$place.BuyerPrice
        $data.TPV = $mau * $Vol.TPVPerMAU / [decimal]1000
        $data.Products = $data.GMV * $Cost.RetailMix
        $thirdParty = $data.GMV - $data.Products
        $data.Marketplace = $thirdParty * $Cost.MarketFee
        $data.Shipping = $thirdParty * $Cost.ShipYield
        $data.Ads = $data.GMV * $Cost.AdsYield
        $data.Subscription = $buyer * $Cost.SubShare * [decimal]26 / [decimal]1000
        $data.Acquiring = $data.TPV * $Cost.AcquireYield
        $data.FinServices = $mau * $Vol.ServicePerMAU / [decimal]1000
        $data.Credit = $loanAvg * $creditWeight * $Cost.CreditYield
        $revenue = Measure-Money $data $incomeKeys
        $data.GoodsCost = $data.Products * $Cost.GoodsRatio
        $data.Logistics = $data.Parcels * $Cost.ParcelUnit * [decimal]$place.ParcelCost
        $data.CommerceServiceCost = $thirdParty * $Cost.CommerceService
        $data.PaymentCost = $data.TPV * $Cost.AcquireCost
        $data.FinServiceCost = $mau * $Cost.ServeMAU / [decimal]1000
        $data.FundingCost = $loanFunding * $creditWeight * $Cost.LoanCostRate + $data.TPV * [decimal]'.011' * $Cost.SettlementRate
        $data.Provision = $loanAvg * $creditWeight * $Cost.ProvisionYield
        $data.SalesTax = $revenue * $Cost.SalesTax
        $data.Tech = $revenue * $Cost.Tech
        $data.Marketing = $revenue * $Cost.Marketing
        $data.Admin = $revenue * $Cost.Admin
        $data.SBC = $revenue * $Cost.SBC
        $data.Capex = $data.Parcels * $Cost.CapexPerParcel + $revenue * $Cost.TechCapex
        $data.TaxRate = [decimal]0
        foreach ($key in $row.Keys.Clone()) { $row[$key] += [decimal]$data[$key] }
        if ($KeepGeo) { $geo += [pscustomobject][ordered]@{
            Market=$place.Market; Buyers=$buyer; MAU=$mau; GMV=$data.GMV; Items=$data.Items; Parcels=$data.Parcels; OffTPV=$data.TPV
            AverageGrossLoan=$loanAvg*$creditWeight; Products=$data.Products; MarketFees=$data.Marketplace; Shipping=$data.Shipping
            Ads=$data.Ads; Subscription=$data.Subscription; Acquiring=$data.Acquiring; FinancialServices=$data.FinServices; Credit=$data.Credit
            GoodsCost=$data.GoodsCost; Logistics=$data.Logistics; CommerceServiceCost=$data.CommerceServiceCost; Processing=$data.PaymentCost
            FinServiceCost=$data.FinServiceCost; Funding=$data.FundingCost; Provision=$data.Provision; SalesTax=$data.SalesTax; Technology=$data.Tech
            Marketing=$data.Marketing; Admin=$data.Admin; Revenue=$revenue; EBIT=$revenue-(Measure-Money $data $costKeys); Capex=$data.Capex
        } }
    }
    $row.TaxRate = $Cost.TaxRate
    $row.AverageGrossLoans = $loanAvg
    $row.Geography = $geo
    return $row
}

$rate = $Model.Treasury + $Model.ERP
$excess = $Model.ExcessShortLiquidityBeforeReserves - $Model.OperatingCash - $Model.TrappedCash
$bookDebt = $Model.SepFinancing - $Model.SepLoanFunding - $Model.SepSettlementFunding
$bookIC = $Model.SepEquity + $bookDebt - $excess
$debtShare = $bookDebt / $bookIC
$grossOpening = $Model.OpeningLoanGross
$openingAllowance = $grossOpening * $Model.OpeningLoanAllowance
# Pro-rata estimate for 65 pre-valuation Q4 days. No unverified increase in excess assets.
$elapsed = [decimal]$Model.PreValuationQ4Days / [decimal]$Model.Q4Days
$quarterFraction = [decimal]$Model.Fiscal2026TailDays / [decimal]$Model.Q4Days
$fyFraction = [decimal]$Model.Fiscal2027ModelDays / [decimal]365
$netLoansOpening = $grossOpening - $openingAllowance
$loanFundingOpening = $Model.SepLoanFunding + ($netLoansOpening - $Model.SepLoansNet) * [decimal]'.60'
$fixedOpening = $Model.SepProductiveAssets + ($Quarter.Capex - $Quarter.DA) * $elapsed
$otherOpening = $bookIC - ($Model.SepProductiveAssets + $Model.OperatingCash + $Model.SepCommerceWC + $Model.SepSettlementWC + $Model.SepLoansNet - $Model.SepLoanFunding)
$openingIC = $fixedOpening + $Model.OperatingCash + $Model.SepCommerceWC + $Model.SepSettlementWC + $netLoansOpening - $loanFundingOpening + $otherOpening
$openingDebt = $bookDebt + ($openingIC - $bookIC) * $debtShare
$openingEquity = $openingIC + $excess - $openingDebt
$priorFYBase = [decimal]'29.764' + (Measure-Money $Quarter $incomeKeys)
$bookIC24 = $Model.Book2024 + $Model.Financing2024 - $Model.Matched2024 - ($Model.Liquid2024 - $Model.Reserve2024)
$bookIC25 = $Model.Book2025 + $Model.Financing2025 - $Model.Matched2025 - ($Model.Liquid2025 - $Model.Reserve2025)
$historicalROIC = $Model.FY25EBIT * (1 - $Model.FY25Tax) / (($bookIC24 + $bookIC25) / [decimal]2)

function Get-Valuation([pscustomobject]$Scenario, [hashtable]$Override, [decimal]$Rate, [decimal]$Leverage, [bool]$Freeze, [bool]$KeepGeo=$false) {
    $id = $Scenario.ID
    $g = Get-Setting Growth $Override
    $rNew = if ($Scenario.Moat -eq 'yes') { Get-Setting ReturnWithMoat $Override } else { $Rate }
    if ($Rate -le $g) { throw 'The terminal discount rate must exceed terminal growth.' }
    if ($id -eq 'E') {
        $claims = $Model.ReorgLiabilities + $Model.ReorgWindDown
        $assets = $Model.ReorgAssets - $Model.SepLoansNet*$Model.ReorgLoanHaircut - $Model.ReorgCardReceivables*$Model.ReorgCardHaircut - $Model.ReorgOtherAtRiskAssets*$Model.ReorgOtherHaircut
        $discount = [decimal]1
        foreach ($year in 1..$Model.ReorgYear) { $discount *= 1 + $Rate }
        $unfloored = ($assets - $claims) / $discount / $Model.Shares
        return [pscustomobject]@{ID=$id; Name=$Scenario.Name; Value=[Math]::Max([decimal]0,$unfloored); Unfloored=$unfloored; RecoveryAssets=$assets; RecoveryClaims=$claims; Rows=@(); Geo=@()}
    }
    $report = @()
    $geographies = @()
    $pv = [decimal]0
    $factor = [decimal]1
    $prevDebt = $openingDebt
    $prevEquity = $openingEquity
    $prevIC = $openingIC
    $prevFixed = $fixedOpening
    $prevTrade = $Model.SepCommerceWC
    $prevSettle = $Model.SepSettlementWC
    $prevCreditNet = $netLoansOpening - $loanFundingOpening
    $prevCash = $Model.OperatingCash
    $prevGross = $grossOpening
    $prevRevenue = $priorFYBase
    $frozen = @{}
    foreach ($period in 1..20) {
        $volume = Get-Path $id $period $Override -Volume
        $cost = Get-Path $id $period $Override
        $structuralClose = $volume.LoanClose
        if ($period -in 3,14) {
            # Temporary adverse vintage/funding conditions are separate from structural paths.
            $volume.TPVPerMAU *= [decimal]'.96'
            $volume.LoanClose *= [decimal]'.96'
            $volume.ItemsPerBuyer *= [decimal]'.98'
            $cost.ProvisionYield += [decimal]'.035'
            $cost.LoanCostRate += [decimal]'.0125'
        }
        $periodOpeningGross = if ($period -eq 1) { $Model.FT2026Q4Assets } else { $prevGross }
        $op = Get-Operations $volume $cost $periodOpeningGross $period $KeepGeo
        $forecastClose = $volume.LoanClose
        if ($period -eq 1) {
            foreach ($key in $operatingKeys) {
                if ($key -in 'TaxRate','SBC','Parcels') { continue }
                $op[$key] = $op[$key] * $fyFraction + $Quarter[$key] * $quarterFraction
            }
            $op.GMV = $op.GMV * $fyFraction + [decimal]'26.0' * $quarterFraction
            $op.TPV = $op.TPV * $fyFraction + [decimal]'63.8' * $quarterFraction
            $op.Items = $op.Items * $fyFraction + [decimal]'1.01' * $quarterFraction
            $op.Parcels = $op.Parcels * $fyFraction + [decimal]'.80' * $quarterFraction
            $op.SBC = $op.SBC * $fyFraction + [decimal]'.095' * $quarterFraction
            $op.TaxRate = $op.TaxRate * $fyFraction + $Quarter.TaxRate * (1 - $fyFraction)
            $forecastClose = $volume.LoanClose * $fyFraction + $Model.FT2026Q4Assets * (1 - $fyFraction)
            $op.AverageGrossLoans = ($grossOpening + $forecastClose) / [decimal]2
        }
        $revenue = Measure-Money $op $incomeKeys
        $commerce = Measure-Money $op $incomeKeys[0..4]
        $fintech = $revenue - $commerce
        $ebit = $revenue - (Measure-Money $op $costKeys)
        $capex = $op.Capex
        $da = $prevFixed * $cost.DAOverAsset
        if ($period -eq 1) { $da = $da * $fyFraction + $Quarter.DA * $quarterFraction }
        $trade = $commerce * $cost.CommerceWC
        $settle = $op.TPV * $cost.PaymentWC
        if ($period -eq [int]$Scenario.FadeYear) {
            $frozen = @{ Margin=$ebit/$revenue; Capex=$capex/$revenue; DA=$da/$revenue; Trade=$trade/$revenue; Settle=$settle/$revenue }
        }
        if ($Freeze -and $period -gt [int]$Scenario.FadeYear) {
            $ebit = $revenue * $frozen.Margin
            $capex = $revenue * $frozen.Capex
            $da = $revenue * $frozen.DA
            $trade = $revenue * $frozen.Trade
            $settle = $revenue * $frozen.Settle
        }
        $fixed = $prevFixed + $capex - $da
        if ($fixed -lt 0) { throw "Negative assets in $id/$period." }
        $loanAllowance = $forecastClose * $cost.LoanAllowance
        $loanNet = $forecastClose - $loanAllowance
        $loanFunding = $loanNet * $cost.LoanFundShare
        $loanCapital = $loanNet - $loanFunding
        $cash = $revenue * $cost.CashRatio
        $workingInvestment = $trade + $settle - $prevTrade - $prevSettle
        $otherInvestment = $loanCapital - $prevCreditNet + $cash - $prevCash
        $netInvestment = $capex - $da + $workingInvestment + $otherInvestment
        $netBorrowing = [Math]::Max(-$prevDebt, $Leverage * $netInvestment)
        $debt = $prevDebt + $netBorrowing
        $interest = $prevDebt * $Model.DebtRate
        $fxLoss = $revenue * (Get-Setting NormalFX $Override)
        $preTax = $ebit - $interest - $fxLoss
        $creditBenefit = if ($period -le 3) { [decimal]'.055' } else { [decimal]0 }
        $tax = [Math]::Max([decimal]0, $preTax * $op.TaxRate - $creditBenefit)
        $netIncome = $preTax - $tax
        $ownerCash = $netIncome - $netInvestment + $netBorrowing
        $equity = $prevEquity + $netIncome - $ownerCash
        $ic = $fixed + $trade + $settle + $loanCapital + $cash + $otherOpening
        $check = $ic + $excess - $debt - $equity
        if ([Math]::Abs($check) -gt [decimal]'.00000001' -or [Math]::Abs($ic-$prevIC-$netInvestment) -gt [decimal]'.00000001') {
            throw "Balance sheet does not balance for $id/$period."
        }
        $factor *= 1 + $Rate
        $pvCash = $ownerCash / $factor
        $pv += $pvCash
        $geoRevenue = [decimal]0
        foreach ($entry in $op.Geography) {
            if ($period -eq 1) {
                # Estimated Q4 geography uses the same operating mix as the adjoining FY27 forecast.
                $unblended = Measure-Money $Quarter $incomeKeys
                $geoScale = $fyFraction + $quarterFraction * $unblended / ($revenue / $fyFraction - $quarterFraction * $unblended / $fyFraction)
            } else { $geoScale = [decimal]1 }
            $anniversaryRevenue = $entry.Revenue * $geoScale
            $geoRevenue += $anniversaryRevenue
            $anniversaryEBIT = if ($period -eq 1) {
                $fullYearEbit = $entry.EBIT * $fyFraction
                $q4Ebit = (Measure-Money $Quarter $incomeKeys) - (Measure-Money $Quarter $costKeys)
                $fullYearEbit + $q4Ebit * $quarterFraction * $anniversaryRevenue / $revenue
            } else { $entry.EBIT }
            $entry | Add-Member -NotePropertyName AnniversaryEBIT -NotePropertyValue $anniversaryEBIT
            $entry | Add-Member -NotePropertyName CommonNetIncomeAllocated -NotePropertyValue ($anniversaryEBIT - ($interest+$tax+$fxLoss) * $anniversaryRevenue/$revenue)
            $entry | Add-Member -NotePropertyName Outcome -NotePropertyValue $id
            $entry | Add-Member -NotePropertyName Period -NotePropertyValue $period
            $entry | Add-Member -NotePropertyName TimeBasis -NotePropertyValue $(if ($period -eq 1) { 'FY27 before Q4 stub; consolidated stub in annual schedule' } else { 'Anniversary year' })
            $entry | Add-Member -NotePropertyName AnniversaryRevenue -NotePropertyValue $anniversaryRevenue
            $geographies += $entry
        }
        if ($KeepGeo -and [Math]::Abs($geoRevenue - $revenue) -gt [decimal]'.00000001') { throw "Geographical revenue failed to reconcile for $id/$period." }
        $report += [pscustomobject][ordered]@{
            ID=$id; Period=$period; EndDate="12/04/$((2026+$period))"; Revenue=$revenue; Commerce=$commerce; Fintech=$fintech
            Products=$op.Products; Marketplace=$op.Marketplace; Shipping=$op.Shipping; Ads=$op.Ads; Subscription=$op.Subscription
            Acquiring=$op.Acquiring; FinServices=$op.FinServices; Credit=$op.Credit; GMV=$op.GMV; Items=$op.Items; Parcels=$op.Parcels
            OffTPV=$op.TPV; Buyers=$volume.Buyers; MAU=$volume.MAU; AvgGrossLoans=$op.AverageGrossLoans
            GoodsCost=$op.GoodsCost; Logistics=$op.Logistics; CommerceServiceCost=$op.CommerceServiceCost; PaymentCost=$op.PaymentCost
            FinServiceCost=$op.FinServiceCost; FundingCost=$op.FundingCost; Provision=$op.Provision; SalesTax=$op.SalesTax
            Technology=$op.Tech; Marketing=$op.Marketing; Admin=$op.Admin; CashRetentionAndEquitySBCIncluded=$op.SBC
            Growth=$revenue/$prevRevenue-1; EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; NormalizedFXLoss=$fxLoss; Tax=$tax; NetIncome=$netIncome
            DA=$da; Capex=$capex; WorkingInvestment=$workingInvestment; OtherInvestment=$otherInvestment; NetInvestment=$netInvestment
            Borrowing=$netBorrowing; OwnerCash=$ownerCash; PVCash=$pvCash
            ProductiveAssets=$fixed; CommerceWorkingCapital=$trade; SettlementWorkingCapital=$settle; GrossLoans=$forecastClose
            LoanAllowance=$loanAllowance; NetLoans=$loanNet; OperatingLoanFunding=$loanFunding; NetCreditOperatingCapital=$loanCapital
            OperatingCash=$cash; OtherBookedNetOperatingAssets=$otherOpening; InvestedCapital=$ic
            ExcessAssets=$excess; FinDebt=$debt; Equity=$equity; BalanceCheck=$check; TaxRate=$op.TaxRate
        }
        $prevDebt = $debt
        $prevEquity = $equity
        $prevIC = $ic
        $prevFixed = $fixed
        $prevTrade = $trade
        $prevSettle = $settle
        $prevCreditNet = $loanCapital
        $prevCash = $cash
        $prevGross = $forecastClose
        $prevRevenue = $revenue
    }
    $last = $report[-1]
    $terminalRevenue = $last.Revenue * (1 + $g)
    $terminalEBIT = $terminalRevenue * $last.Margin
    $terminalInterest = $last.FinDebt * $Model.DebtRate
    $terminalNOPAT = $terminalEBIT * (1 - $last.TaxRate)
    $terminalFX = $terminalRevenue * (Get-Setting NormalFX $Override)
    $terminalIncome = ($terminalEBIT - $terminalInterest - $terminalFX) * (1 - $last.TaxRate)
    $terminalInvestment = $g / $rNew * $terminalNOPAT
    $terminalBorrowing = $Leverage * $terminalInvestment
    $terminalCash = $terminalIncome - $terminalInvestment + $terminalBorrowing
    $tv = $terminalCash / ($Rate - $g)
    $pvTerminal = $tv / $factor
    $unfloored = ($pv + $pvTerminal + $excess) / $Model.Shares
    return [pscustomobject]@{
        ID=$id; Name=$Scenario.Name; Value=[Math]::Max([decimal]0,$unfloored); Unfloored=$unfloored; Rows=$report; Geo=$geographies
        PV=$pv; PVTerminal=$pvTerminal; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT; TerminalInterest=$terminalInterest
        TerminalNOPAT=$terminalNOPAT; TerminalIncome=$terminalIncome; TerminalInvestment=$terminalInvestment
        TerminalBorrowing=$terminalBorrowing; TerminalCash=$terminalCash; R=$rNew; Reinvest=$g/$rNew
    }
}

function Get-Weighted([hashtable]$Override) {
    $total = [decimal]0
    foreach ($scenario in $Scenarios) {
        $result = Get-Valuation $scenario $Override $rate $debtShare $false
        $total += [decimal]$scenario.Probability * $result.Value
    }
    return $total
}

$known = [decimal]1
1..2 | ForEach-Object { $known *= [decimal]'1.10' }
if ($known -ne [decimal]'1.21') { throw 'Decimal multiplication check failed.' }
$probability = [decimal]0
foreach ($scenario in $Scenarios) { $probability += [decimal]$scenario.Probability }
if ($probability -ne 1) { throw 'Probabilities must sum to one.' }
if ($Assumption) {
    if (-not $Ranges.Contains($Assumption)) { throw "Unknown assumption $Assumption." }
    $overrides = @{}
    $overrides[$Assumption] = $At
    Write-Output (Get-Weighted $overrides)
    return
}
Write-Output ("r={0:P4}; g={1:P2}; shares={2}; excess={3:N3}; L={4:P4}; Sep IC={5:N3}; opening IC={6:N3}; opening debt={7:N3}; opening equity={8:N3}; indicative historical ROIC={9:P2}" -f $rate,$Model.Growth,$Model.Shares,$excess,$debtShare,$bookIC,$openingIC,$openingDebt,$openingEquity,$historicalROIC)
$summary = @()
$references = @()
$allAnnual = @()
$allGeo = @()
$weighted = [decimal]0
foreach ($scenario in $Scenarios) {
    if ($Only -and $scenario.ID -ne $Only) { continue }
    $valuation = Get-Valuation $scenario @{} $rate $debtShare $false $true
    $weighted += [decimal]$scenario.Probability * $valuation.Value
    $allAnnual += $valuation.Rows
    $allGeo += $valuation.Geo
    $lowerRate = Get-Valuation $scenario @{} ($rate - [decimal]'.01') $debtShare $false
    $higherRate = Get-Valuation $scenario @{} ($rate + [decimal]'.01') $debtShare $false
    $noDebt = Get-Valuation $scenario @{} $rate ([decimal]0) $false
    $noFade = Get-Valuation $scenario @{} $rate $debtShare $true
    $summary += [pscustomobject][ordered]@{
        ID=$scenario.ID; Name=$scenario.Name; Probability=[decimal]$scenario.Probability; Value=$valuation.Value; Unfloored=$valuation.Unfloored
        Minus100bp=$lowerRate.Value; Plus100bp=$higherRate.Value; NoNewBorrowing=$noDebt.Value; PreFadeRatios=$noFade.Value
    }
    if ($scenario.ID -eq 'E') {
        Write-Output ("E gross workout proceeds {0:N3}, total claims/costs {1:N3}" -f $valuation.RecoveryAssets,$valuation.RecoveryClaims)
        continue
    }
    $first = $valuation.Rows[0]
    $p5 = $valuation.Rows[4]
    $p10 = $valuation.Rows[9]
    $last = $valuation.Rows[-1]
    $gap5 = $p5.Revenue/[decimal]$scenario.Size5-1
    $gap10 = $p10.Revenue/[decimal]$scenario.Size10-1
    if ([Math]::Abs($gap5) -gt [decimal]'.25' -or [Math]::Abs($gap10) -gt [decimal]'.25') { throw "Resolve large revenue size gap for $($scenario.ID)." }
    Write-Output ("{0}: P1, P5, P10, P20 margins {1:P2}, {2:P2}, {3:P2}, {4:P2}; P20 growth {5:P2}; PV {6:N2}; PVTV {7:N2}" -f $scenario.ID,$first.Margin,$p5.Margin,$p10.Margin,$last.Margin,$last.Growth,$valuation.PV,$valuation.PVTerminal)
    $references += [pscustomobject][ordered]@{
        ID=$scenario.ID; Rev1=$first.Revenue; Rev5=$p5.Revenue; Gap5=$gap5; Rev10=$p10.Revenue; Gap10=$gap10; Rev20=$last.Revenue
        Gr20=$last.Growth; Margin20=$last.Margin; TerminalRev=$valuation.TerminalRevenue; TermEBIT=$valuation.TerminalEBIT
        TermInterest=$valuation.TerminalInterest; TermNOPAT=$valuation.TerminalNOPAT; TermNI=$valuation.TerminalIncome
        TermInvest=$valuation.TerminalInvestment; TermBorrow=$valuation.TerminalBorrowing; TermCash=$valuation.TerminalCash
        R=$valuation.R; ReinvestmentFraction=$valuation.Reinvest; PV=$valuation.PV; PVTerminal=$valuation.PVTerminal; Excess=$excess
    }
}
$summary | Format-Table -AutoSize
$references | Format-Table -AutoSize
Write-Output ("Weighted contribution = {0:N4}" -f $weighted)
if ($Only) { return }

$screen = foreach ($name in $Ranges.Keys) {
    $bounds = $Ranges[$name]
    $lowOverride=@{}; $lowOverride[$name]=$bounds[0]
    $highOverride=@{}; $highOverride[$name]=$bounds[1]
    $lowValue = Get-Weighted $lowOverride
    $highValue = Get-Weighted $highOverride
    [pscustomobject][ordered]@{ Assumption=$name; Low=$bounds[0]; High=$bounds[1]; WeightedAtLow=$lowValue; WeightedAtHigh=$highValue; Span=[Math]::Abs($highValue-$lowValue) }
}
$screen = $screen | Sort-Object Span -Descending
$screen | Format-Table -AutoSize

if ($Export) {
    $allAnnual | Export-Csv (Join-Path $PSScriptRoot '02-model-annual.csv') -NoTypeInformation -Encoding UTF8
    $allGeo | Export-Csv (Join-Path $PSScriptRoot '02-model-geographies.csv') -NoTypeInformation -Encoding UTF8
    $summary | Export-Csv (Join-Path $PSScriptRoot '02-model-valuations.csv') -NoTypeInformation -Encoding UTF8
    $references | Export-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv') -NoTypeInformation -Encoding UTF8
    $screen | Export-Csv (Join-Path $PSScriptRoot '02-model-evidence-screen.csv') -NoTypeInformation -Encoding UTF8
    $annualLines = foreach ($r in $allAnnual) {
        ('| {0} | {1} | {2:F1} | {3:F1} | {4:F1} | {5:F1} | {6:P1} | {7:F1} | {8:F1} | {9:F1} | {10:F1} | {11:F1} | {12:F1} | {13:F1} | {14:F1} | {15:F1} | {16:F1} |' -f $r.ID,$r.Period,$r.Commerce,$r.Fintech,$r.Revenue,$r.EBIT,$r.Margin,$r.NetIncome,$r.DA,$r.Capex,$r.WorkingInvestment,$r.OtherInvestment,$r.Borrowing,$r.OwnerCash,$r.InvestedCapital,$r.FinDebt,$r.Equity)
    }
    @('# Annual cash flow and operating balance sheet', '', '| ID | Year | C | F | Rev | EBIT | Margin | NI | DA | Capex | WC inv. | Other inv. | Borrowing | Owner CF | IC | Debt | Equity |','|--|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|') + $annualLines |
        Set-Content (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
}



