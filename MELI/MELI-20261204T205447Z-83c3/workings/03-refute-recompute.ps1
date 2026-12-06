param([switch]$Export, [switch]$BaselineOnly, [switch]$NoBankPremium)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$applyLabor = $env:MELI_REFUTE_APPLY_BRAZIL_LABOR -eq '1'
# Load only the stated drivers. The model's functions and schedules are not inputs.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$history = @{
    NineMonthRevenue = [decimal]'29.764'
    LatestQuarterRevenue = [decimal]'10.750'
    LatestQuarterOperating = [decimal]'.676'
    BasicShares = [decimal]50696802
    QuarterlyIncrement = [decimal](50697106 - 50696994)
    CashAndShortInvestments = [decimal]'4.162' + [decimal]'3.213' - [decimal]'.473'
    LoansNet = [decimal]'13.040'
    NetPropertyAndEquipment = [decimal]'2.998'
    FiniteIntangibles = [decimal]'.011'
    Financing = [decimal]'13.190'
    Equity = [decimal]'8.200'
    RecoveryBookAssets = [decimal]'57.254'
    RecoveryClaims = [decimal]'49.054'
}
$valuationDate = [datetime]'2026-12-04'
$endOfFY = [datetime]'2026-12-31'
$latestBalanceSheet = [datetime]'2026-09-30'
$lastDayOfP1 = $valuationDate.AddYears(1)
$q4Length = ($endOfFY - $latestBalanceSheet).Days
$firstStubDays = ($endOfFY - $valuationDate).Days
$followingFiscalDays = ($lastDayOfP1 - $endOfFY).Days
$w0 = [decimal]$firstStubDays / $q4Length
$w1 = [decimal]$followingFiscalDays / 365
$elapsedQ4 = [decimal]($valuationDate - $latestBalanceSheet).Days / $q4Length
$shares = ($history.BasicShares + $history.QuarterlyIncrement) / [decimal]'1000000000'
$excess = $history.CashAndShortInvestments - $Model.OperatingCash - $Model.TrappedCash
$bookDebt = $history.Financing - ($Model.SepLoanFunding + $Model.SepSettlementFunding)
$bookCapital = $history.Equity + $bookDebt - $excess
$leverage = $bookDebt / $bookCapital
$openingCredit = $history.LoansNet - $Model.SepLoanFunding +
    ($Model.OpeningLoanGross * (1 - $Model.OpeningLoanAllowance) - $history.LoansNet) * [decimal]'.40'
$openingProperty = $Model.SepProductiveAssets + ($Quarter.Capex - $Quarter.DA) * $elapsedQ4
$continuingOther = $bookCapital - $Model.SepProductiveAssets - $Model.OperatingCash - $Model.SepCommerceWC -
    $Model.SepSettlementWC - ($history.LoansNet - $Model.SepLoanFunding)
$openingCapital = $continuingOther + $openingCredit + $openingProperty +
    $Model.OperatingCash + $Model.SepCommerceWC + $Model.SepSettlementWC
$openingDebt = $bookDebt + ($openingCapital - $bookCapital) * $leverage
$openingEquity = $openingCapital + $excess - $openingDebt
$rate = $Model.Treasury + $Model.ERP
$g = $Model.Growth
$labor = @{
    BrazilLogisticsEmployees = [decimal]78100
    LoadedPayBRL = [decimal]36000
    BRLPerUSD = ([decimal]'5.6928'+[decimal]'5.6934')/2
    NetExposure = [decimal]'.50'
    Dec2026At42 = [decimal]16
    P1At42 = [decimal]354
    P2At42 = [decimal]11
    P2At40 = [decimal]355
}
$laborPayroll = $labor.BrazilLogisticsEmployees*$labor.LoadedPayBRL/$labor.BRLPerUSD/[decimal]'1000000000'
$step42 = ([decimal]44/42-1)*$laborPayroll*$labor.NetExposure
$step40 = ([decimal]44/40-1)*$laborPayroll*$labor.NetExposure

function Sum-Audit([decimal[]]$Values) {
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += $value }
    $sum
}
function Interpolate-Audit([decimal]$Left, [decimal]$Right, [decimal]$Position) {
    $Left * (1 - $Position) + $Right * $Position
}
$caseDrivers = @{}
foreach ($case in $Scenarios | Where-Object ID -ne E) {
    $anchorVolume = @{}; $anchorCosts = @{}
    foreach ($entry in $VolumeAnchors | Where-Object { $_.ID -in 'All',$case.ID }) { $anchorVolume[[int]$entry.Period] = $entry }
    foreach ($entry in $CostAnchors | Where-Object { $_.ID -in 'All',$case.ID }) { $anchorCosts[[int]$entry.Period] = $entry }
    $previousTrendLevel = @{}
    $years = foreach ($y in 1..20) {
        $v = @{}; $c = @{}
        $low = if ($y -le 5) { 1 } elseif ($y -le 10) { 5 } else { 10 }
        $high = if ($y -le 5) { 5 } elseif ($y -le 10) { 10 } else { 20 }
        $weight = [decimal]($y-$low) / ($high-$low)
        foreach ($field in $anchorCosts[1].PSObject.Properties.Name) {
            if ($field -in 'ID','Period') { continue }
            $c[$field] = Interpolate-Audit ([decimal]$anchorCosts[$low].$field) ([decimal]$anchorCosts[$high].$field) $weight
        }
        foreach ($field in $anchorVolume[1].PSObject.Properties.Name) {
            if ($field -in 'ID','Period') { continue }
            if ($y -le 10) {
                $v[$field] = Interpolate-Audit ([decimal]$anchorVolume[$low].$field) ([decimal]$anchorVolume[$high].$field) $weight
            } else {
                $atTen = [decimal]$anchorVolume[10].$field
                $atFive = [decimal]$anchorVolume[5].$field
                $rateAtTen = (1 - $atFive/$atTen)/5
                $fadedRate = Interpolate-Audit $rateAtTen $EndingGrowth[$field] $weight
                $v[$field] = $previousTrendLevel[$field] * (1 + $fadedRate)
            }
            $previousTrendLevel[$field] = $v[$field]
        }
        if ($y -in 3,14) {
            $v.ItemsPerBuyer *= [decimal]'.98'; $v.TPVPerMAU *= [decimal]'.96'; $v.LoanClose *= [decimal]'.96'
            $c.ProvisionYield += [decimal]'.035'; $c.LoanCostRate += [decimal]'.0125'
        }
        $priceMix = [decimal]0; $shipCostMix = [decimal]0
        foreach ($country in $SegmentMix) {
            $weightByCountry = [decimal]$country.CommerceWeight + ($y-1) * [decimal]$country.RecurringBuyerTrend
            $priceMix += $weightByCountry * [decimal]$country.BuyerPrice
            $shipCostMix += $weightByCountry * [decimal]$country.ParcelCost
        }
        $brazil = $SegmentMix | Where-Object Market -eq 'Brazil'
        $brazilWeight = [decimal]$brazil.CommerceWeight + ($y-1)*[decimal]$brazil.RecurringBuyerTrend
        [pscustomobject]@{ Period=$y; Volume=$v; Cost=$c; PriceMix=$priceMix; ParcelCostMix=$shipCostMix; BrazilWeight=$brazilWeight }
    }
    $caseDrivers[$case.ID] = $years
}
$qCommerce = Sum-Audit @($Quarter.Products,$Quarter.Marketplace,$Quarter.Shipping,$Quarter.Ads,$Quarter.Subscription)
$qFinance = Sum-Audit @($Quarter.Acquiring,$Quarter.FinServices,$Quarter.Credit)
$qSales = $qCommerce + $qFinance
$qCommerceCost = Sum-Audit @($Quarter.GoodsCost,$Quarter.Logistics,$Quarter.CommerceServiceCost)
$qFinancingCost = Sum-Audit @($Quarter.PaymentCost,$Quarter.FinServiceCost,$Quarter.FundingCost,$Quarter.Provision)
$qShared = Sum-Audit @($Quarter.SalesTax,$Quarter.Tech,$Quarter.Marketing,$Quarter.Admin)
$qEBIT = $qSales - $qCommerceCost - $qFinancingCost - $qShared
$qNet = ($qEBIT - ($openingDebt * $Model.DebtRate * [decimal]$q4Length/365) - $qSales*$Model.NormalFX) * (1 - $Quarter.TaxRate)

function Audit-Case([object]$Case, [decimal]$Discount, [decimal]$FinancingShare, [bool]$HoldRatios, [bool]$CorrectStubTax, [bool]$RemoveBankPremium, [bool]$ClassifyProductiveAssets=$false, [bool]$ApplyBrazilLabor=$false) {
    $factor = [decimal]1
    $valuePV = [decimal]0
    if ($Case.ID -eq 'E') {
        foreach ($y in 1..$Model.ReorgYear) { $factor *= 1 + $Discount }
        $proceeds = $history.RecoveryBookAssets - $history.LoansNet * $Model.ReorgLoanHaircut -
            $Model.ReorgCardReceivables * $Model.ReorgCardHaircut - $Model.ReorgOtherAtRiskAssets * $Model.ReorgOtherHaircut
        $claims = $history.RecoveryClaims + $Model.ReorgWindDown
        $raw = ($proceeds - $claims)/$factor/$shares
        return [pscustomobject]@{ Value=[Math]::Max([decimal]0,$raw); Raw=$raw; Rows=@(); Terminal=$null }
    }
    $grossStart = $Model.OpeningLoanGross
    $assetBasisReduction = if ($ClassifyProductiveAssets) { $Model.SepProductiveAssets - $history.NetPropertyAndEquipment - $history.FiniteIntangibles } else { [decimal]0 }
    $startFixed = $openingProperty - $assetBasisReduction
    $retainedOtherCapital = $continuingOther + $assetBasisReduction
    $startCredit = $openingCredit
    $startTrade = $Model.SepCommerceWC
    $startSettle = $Model.SepSettlementWC
    $startCash = $Model.OperatingCash
    $startDebt = $openingDebt
    $startEquity = $openingEquity
    $startIC = $openingCapital
    $frozen = @{}
    $initialBrazilParcels = [decimal]0
    $rows = foreach ($yr in $caseDrivers[$Case.ID]) {
        $y = $yr.Period; $v = $yr.Volume; $k = $yr.Cost
        $items = $v.Buyers * $v.ItemsPerBuyer / 1000
        $gmv = $items * $v.ItemPrice * $yr.PriceMix
        $direct = $gmv * $k.RetailMix
        $merchant = $gmv - $direct
        $parcels = $items * $k.ParcelPerItem
        $tpv = $v.MAU * $v.TPVPerMAU / 1000
        $grossEnd = $v.LoanClose
        $fyStart = if ($y -eq 1) { $Model.FT2026Q4Assets } else { $grossStart }
        $avgLoans = ($fyStart + $grossEnd) / 2
        $commerce = $direct + $merchant*($k.MarketFee+$k.ShipYield) + $gmv*$k.AdsYield + $v.Buyers*$k.SubShare*26/1000
        $finance = $tpv*$k.AcquireYield + $v.MAU*$v.ServicePerMAU/1000 + $avgLoans*$k.CreditYield
        $cCost = $direct*$k.GoodsRatio + $parcels*$k.ParcelUnit*$yr.ParcelCostMix + $merchant*$k.CommerceService
        $fCost = $tpv*$k.AcquireCost + $v.MAU*$k.ServeMAU/1000 + $avgLoans*$k.ProvisionYield +
            $avgLoans*(1-$k.LoanAllowance)*$k.LoanFundShare*$k.LoanCostRate + $tpv*[decimal]'.011'*$k.SettlementRate
        $commonCost = ($commerce+$finance)*($k.SalesTax+$k.Tech+$k.Marketing+$k.Admin)
        $capex = $parcels*$k.CapexPerParcel + ($commerce+$finance)*$k.TechCapex
        $da = $startFixed*$k.DAOverAsset
        $effective = $k.TaxRate
        $unblendedSales = $commerce+$finance
        $unblendedEBIT = $unblendedSales-$cCost-$fCost-$commonCost
        if ($y -eq 1) {
            $commerce = $commerce*$w1 + $qCommerce*$w0
            $finance = $finance*$w1 + $qFinance*$w0
            $cCost = $cCost*$w1 + $qCommerceCost*$w0
            $fCost = $fCost*$w1 + $qFinancingCost*$w0
            $commonCost = $commonCost*$w1 + $qShared*$w0
            $tpv = $tpv*$w1 + [decimal]'63.8'*$w0
            $grossEnd = Interpolate-Audit $Model.FT2026Q4Assets $grossEnd $w1
            $capex = $capex*$w1 + $Quarter.Capex*$w0
            $da = $da*$w1 + $Quarter.DA*$w0
            $effective = Interpolate-Audit $Quarter.TaxRate $k.TaxRate $w1
        }
        $laborCost = [decimal]0
        $laborInQ4Stub = [decimal]0
        if ($ApplyBrazilLabor) {
            $brazilParcels = $parcels*$yr.BrazilWeight
            if ($y -eq 1) {
                $initialBrazilParcels = $brazilParcels
                $laborInQ4Stub = $step42*$labor.Dec2026At42/365
                $laborCost = $step42*$labor.P1At42/365
                $unblendedEBIT -= ($step42*(365-$labor.Dec2026At42)+$step40*$labor.Dec2026At42)/365
            } elseif ($y -eq 2) {
                $laborCost = ($step42*$labor.P2At42+$step40*$labor.P2At40)/366*$brazilParcels/$initialBrazilParcels
            } else {
                $laborCost = $step40*$brazilParcels/$initialBrazilParcels
            }
            $cCost += $laborCost
        }
        $sales = $commerce + $finance
        $ebit = $sales - $cCost - $fCost - $commonCost
        $trade = $commerce*$k.CommerceWC
        $settle = $tpv*$k.PaymentWC
        if ($y -eq [int]$Case.FadeYear) {
            $frozen = @{ EBIT=$ebit/$sales; Capex=$capex/$sales; DA=$da/$sales; Trade=$trade/$sales; Settle=$settle/$sales }
        }
        if ($HoldRatios -and $y -gt [int]$Case.FadeYear) {
            $ebit=$sales*$frozen.EBIT; $capex=$sales*$frozen.Capex; $da=$sales*$frozen.DA
            $trade=$sales*$frozen.Trade; $settle=$sales*$frozen.Settle
        }
        $fixed = $startFixed + $capex - $da
        $credit = $grossEnd*(1-$k.LoanAllowance)*(1-$k.LoanFundShare)
        $cash = $sales*$k.CashRatio
        $capital = $fixed + $trade + $settle + $credit + $cash + $retainedOtherCapital
        $wc = ($trade + $settle) - ($startTrade + $startSettle)
        $otherInvestment = ($credit+$cash) - ($startCredit+$startCash)
        $investment = $capital - $startIC
        $borrowing = [Math]::Max(-$startDebt,$investment*$FinancingShare)
        $debt = $startDebt + $borrowing
        $interest = $startDebt*$Model.DebtRate
        $fx = $sales*$Model.NormalFX
        $pbt = $ebit-$interest-$fx
        $benefit = if ($y -le 3) { [decimal]'.055' } else { [decimal]0 }
        $taxBeforeBenefit = $pbt*$effective
        if ($y -eq 1 -and $CorrectStubTax) {
            # Match each tax rate to the taxable earnings generated in that component of P1.
            $stubEarnings = ($qEBIT - $qSales*$Model.NormalFX)*$w0 - $interest*(1-$w1) - $laborInQ4Stub
            $taxBeforeBenefit = $stubEarnings*$Quarter.TaxRate + ($pbt-$stubEarnings)*$k.TaxRate
        }
        $tax = [Math]::Max([decimal]0, $taxBeforeBenefit-$benefit)
        $net = $pbt-$tax
        $cf = $net - $investment + $borrowing
        $equity = $startEquity + $net - $cf
        $residual = $capital + $excess - $debt - $equity
        if ([Math]::Abs($residual) -gt [decimal]'.00000001' -or
            [Math]::Abs($investment - ($capex-$da+$wc+$otherInvestment)) -gt [decimal]'.00000001') { throw "Balance or investment mismatch $($Case.ID)/$y" }
        $factor *= 1 + $Discount
        $valuePV += $cf/$factor
        $allocatedCommerceEBIT = $commerce - $cCost - $commonCost*$commerce/$sales
        [pscustomobject][ordered]@{
            ID=$Case.ID; Period=$y; Revenue=$sales; Commerce=$commerce; Fintech=$finance
            EBIT=$ebit; NetIncome=$net; Tax=$tax; Pretax=$pbt; Margin=$ebit/$sales; BrazilLaborCost=$laborCost
            Fiscal2027RawRevenue = if ($y -eq 1) {$unblendedSales} else {$null}
            Fiscal2027RawEBIT = if ($y -eq 1) {$unblendedEBIT} else {$null}
            CorporateInterest=$interest; FX=$fx; DA=$da; Capex=$capex; TradeSettlementInvestment=$wc; OtherInvestment=$otherInvestment
            Borrowing=$borrowing; OwnerCash=$cf; PV=$cf/$factor; InvestedCapital=$capital; FinanceDebt=$debt; Equity=$equity; BalanceCheck=$residual
            GrossCredit=$grossEnd; NetCreditCapital=$credit; CommerceAndPaymentsEBITProxy=$allocatedCommerceEBIT
            RestrictedAndOperatingCashNettedCapital=$retainedOtherCapital+$cash; TaxRate=$k.TaxRate
        }
        $grossStart=$grossEnd; $startFixed=$fixed; $startCredit=$credit; $startTrade=$trade; $startSettle=$settle
        $startCash=$cash; $startDebt=$debt; $startEquity=$equity; $startIC=$capital
    }
    $last = $rows[-1]
    $rNew = if ($Case.Moat -eq 'yes' -and -not ($Case.ID -eq 'B' -and $RemoveBankPremium)) { $Model.ReturnWithMoat } else { $Discount }
    $terminalRevenue = $last.Revenue*(1+$g)
    $termOperating = $last.EBIT*(1+$g)
    $nopat = $termOperating*(1-$last.TaxRate)
    $terminalTaxedFx = $terminalRevenue*$Model.NormalFX*(1-$last.TaxRate)
    $terminalTaxedInterest = $last.FinanceDebt*$Model.DebtRate*(1-$last.TaxRate)
    $terminalNetIncome = $nopat - $terminalTaxedFx - $terminalTaxedInterest
    $terminalInvest = $nopat*$g/$rNew
    $terminalBorrow = $terminalInvest*$FinancingShare
    $terminalCash = $terminalNetIncome-$terminalInvest+$terminalBorrow
    $terminalPV = $terminalCash/($Discount-$g)/$factor
    $raw = ($valuePV+$terminalPV+$excess)/$shares
    [pscustomobject]@{ Value=[Math]::Max([decimal]0,$raw); Raw=$raw; Rows=$rows; Terminal=[pscustomobject][ordered]@{
        ID=$Case.ID; R=$rNew; Revenue=$terminalRevenue; EBIT=$termOperating; NOPAT=$nopat; NetIncome=$terminalNetIncome
        Investment=$terminalInvest; Borrowing=$terminalBorrow; OwnerCash=$terminalCash; ExplicitPV=$valuePV; TerminalPV=$terminalPV
    }}
}
function Cent([decimal]$Amount) { [decimal]::Round($Amount, 2, [MidpointRounding]::AwayFromZero) }
if ([decimal]'1.10'*[decimal]'1.10' -ne [decimal]'1.21') { throw 'Decimal check failed.' }
if ((Sum-Audit @($Scenarios | ForEach-Object { [decimal]$_.Probability })) -ne 1) { throw 'Probability error.' }
Write-Output ("r={0}; L={1}; excess={2}; shares={3}; period-1 days {4}+{5}; opening debt={6}; q4 rev/EBIT {7}/{8}" -f $rate,$leverage,$excess,$shares,$firstStubDays,$followingFiscalDays,$openingDebt,$qSales,$qEBIT)
$original = @{}; $taxFixed = @{}; $assetFixed = @{}; $bankFixed = @{}; $final = @{}; $sensitivity = @()
foreach ($case in $Scenarios) {
    $original[$case.ID] = Audit-Case $case $rate $leverage $false $false $false
    $taxFixed[$case.ID] = Audit-Case $case $rate $leverage $false $true $false
    $assetFixed[$case.ID] = Audit-Case $case $rate $leverage $false $true $false $true
    $bankFixed[$case.ID] = Audit-Case $case $rate $leverage $false $true ([bool]$NoBankPremium) $true
    $final[$case.ID] = if ($BaselineOnly) { $original[$case.ID] } else { Audit-Case $case $rate $leverage $false $true ([bool]$NoBankPremium) $true $applyLabor }
    $result = $final[$case.ID]
    'Case {0}, original {1:F8}, stub correction {2:F8}, asset correction {5:F8}, final {3:F8}, raw {4:F8}' -f $case.ID,$original[$case.ID].Value,$taxFixed[$case.ID].Value,$result.Value,$result.Raw,$assetFixed[$case.ID].Value
    if ($case.ID -ne 'E') {
        $five = $result.Rows[4]; $ten = $result.Rows[9]; $last = $result.Rows[-1]
        '  P1 revenue/NI/tax/OCF {0:F6}/{1:F6}/{2:F6}/{3:F6}; P2 revenue/NI {4:F6}/{5:F6}; P5/P10 revenue {6:F6}/{7:F6}; term NOPAT/reinvestment {8:F6}/{9:F6}; late commerce EBIT share/net credit capital share {10:P2}/{11:P2}' -f $result.Rows[0].Revenue,$result.Rows[0].NetIncome,$result.Rows[0].Tax,$result.Rows[0].OwnerCash,$result.Rows[1].Revenue,$result.Rows[1].NetIncome,$five.Revenue,$ten.Revenue,$result.Terminal.NOPAT,$result.Terminal.Investment,($last.CommerceAndPaymentsEBITProxy/$last.EBIT),($last.NetCreditCapital/$last.InvestedCapital)
    }
    $sensitivity += [pscustomobject][ordered]@{
        ID=$case.ID
        Minus100 = Cent (Audit-Case $case ($rate-[decimal]'.01') $leverage $false (-not $BaselineOnly) ([bool]$NoBankPremium) (-not $BaselineOnly) $applyLabor).Value
        Plus100 = Cent (Audit-Case $case ($rate+[decimal]'.01') $leverage $false (-not $BaselineOnly) ([bool]$NoBankPremium) (-not $BaselineOnly) $applyLabor).Value
        NoBorrow = Cent (Audit-Case $case $rate 0 $false (-not $BaselineOnly) ([bool]$NoBankPremium) (-not $BaselineOnly) $applyLabor).Value
        HoldRatios = Cent (Audit-Case $case $rate $leverage $true (-not $BaselineOnly) ([bool]$NoBankPremium) (-not $BaselineOnly) $applyLabor).Value
    }
}
$originalWeighted = [decimal]0
$printedOriginal = [decimal]0
$printedTaxFixed = [decimal]0
$printedAssetFixed = [decimal]0
$printedFinal = [decimal]0
foreach ($case in $Scenarios) {
    $odds = [decimal]$case.Probability
    $originalWeighted += $odds*$original[$case.ID].Value
    $printedOriginal += $odds*(Cent $original[$case.ID].Value)
    $printedTaxFixed += $odds*(Cent $taxFixed[$case.ID].Value)
    $printedAssetFixed += $odds*(Cent $assetFixed[$case.ID].Value)
    $printedFinal += $odds*(Cent $final[$case.ID].Value)
}
'Original unrounded {0:F9} / original recomputed from printed {1:F2} / stub tax from printed {2:F2} / asset correction from printed {4:F2} / final from printed {3:F2}' -f $originalWeighted,(Cent $printedOriginal),(Cent $printedTaxFixed),(Cent $printedFinal),(Cent $printedAssetFixed)
$sensitivity | Format-Table -AutoSize
if ($Export) {
    $verified = Import-Csv (Join-Path $PSScriptRoot '02-model-annual.csv')
    foreach ($row in $verified) {
        $our = $original[$row.ID].Rows[[int]$row.Period-1]
        foreach ($field in 'Revenue','EBIT','NetIncome','OwnerCash','InvestedCapital','FinDebt','Equity') {
            $auditField = if ($field -eq "FinDebt") { "FinanceDebt" } else { $field }
            $different = [Math]::Abs([decimal]$row.$field - [decimal]$our.$auditField)
            if ($different -gt [decimal]'.00000005') { throw "Rebuild mismatch $($row.ID) $($row.Period) $field : $different" }
        }
    }
    $finalRows = foreach ($case in $Scenarios) { $final[$case.ID].Rows }
    $finalRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv') -Encoding UTF8 -NoTypeInformation
    $terminal = foreach ($case in $Scenarios) { if ($null -ne $final[$case.ID].Terminal) { $final[$case.ID].Terminal } }
    $terminal | Export-Csv (Join-Path $PSScriptRoot '03-refute-terminal.csv') -Encoding UTF8 -NoTypeInformation
    $sensitivity | Export-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -Encoding UTF8 -NoTypeInformation
    $results = foreach ($case in $Scenarios) {
        [pscustomobject][ordered]@{
            ID=$case.ID; name=$case.Name; probability=[decimal]$case.Probability; fair_value=Cent $final[$case.ID].Value
            raw=$final[$case.ID].Raw; baseline=Cent $original[$case.ID].Value; taxfixed=Cent $taxFixed[$case.ID].Value; assetfixed=Cent $assetFixed[$case.ID].Value; bankfixed=Cent $bankFixed[$case.ID].Value
        }
    }
    $results | Export-Csv (Join-Path $PSScriptRoot '03-refute-valuations.csv') -Encoding UTF8 -NoTypeInformation
    'Verified original schedule line by line against independently rebuilt amounts.'
}

