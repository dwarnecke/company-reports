[CmdletBinding()]
param([switch]$Export,[switch]$OriginalAdMix)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
# USD billion. Use the prior model's driver vectors only. The historical anchors,
# calculations, operating balance sheet and discount factors below are separate.
$priorScript = Join-Path $PSScriptRoot '02-model-valuation.ps1'
$parseTokens = $null
$parseErrors = $null
$priorAst = [System.Management.Automation.Language.Parser]::ParseFile($priorScript,[ref]$parseTokens,[ref]$parseErrors)
if ($parseErrors.Count) { throw 'Prior driver definitions did not parse.' }
$driverNames = @('Q3','NineMonth','Scenarios','CycleMarket','CycleCounterfactual','LossCycle','FreightCycle','TaxShield','DExtraLoss')
foreach ($driver in $driverNames) {
    $a = $priorAst.Find({
        param($node)
        $node -is [System.Management.Automation.Language.AssignmentStatementAst] -and
        $node.Left -is [System.Management.Automation.Language.VariableExpressionAst] -and
        $node.Left.VariablePath.UserPath -eq $driver
    },$false)
    if ($null -eq $a) { throw "Missing original driver vector $driver." }
    Set-Variable -Name $driver -Value (& ([scriptblock]::Create($a.Right.Extent.Text)))
}

$tenYear = [decimal]0.0484
$erp = [decimal]0.0462
$r = $tenYear + $erp
$g = [decimal]0.035
$valuationDate = [datetime]'2026-12-16'
$quarterLength = ([datetime]'2026-12-31' - [datetime]'2026-09-30').Days
$quarterPast = [decimal](($valuationDate - [datetime]'2026-09-30').Days) / $quarterLength
$remaining = 1 - $quarterPast
$shares = ([decimal]50696802 + (50697106 - 50696994)) / 1000000000
$cashAvailable = [decimal]8.126 - [decimal]0.226
$operatingCash = [decimal]2.4
$sepExcess = $cashAvailable - $operatingCash
$sepEquity = [decimal]8.200
$sepDedicated = [decimal]4.164 + [decimal]3.119
$sepFinancing = [decimal]13.190 - $sepDedicated
$sepIC = $sepEquity + $sepFinancing - $sepExcess
$leverage = $sepFinancing / $sepIC
$sepLoans = [decimal]13.040
$creditAdvance = $sepDedicated / $sepLoans
$grossJun = [decimal]16.375
$grossSep = [decimal]17.884
$grossDec = [decimal]20
$netFraction = $sepLoans / $grossSep
$q3GMV = [decimal]22.818
$q3Items = [decimal]0.867
$q3Acquiring = [decimal]68.279
$q3Users = [decimal]0.093
$q3Sales = [decimal]10.750
$q3Ticket = $q3GMV / $q3Items
# MELI Q3 2024 release reported 2.0% ad penetration. Q3 2025 and Q3 2026
# letters reported dollar ad growth of 56% and 58%. Keep those source inputs
# separate from BTG's outside estimate.
$adGMVSept24 = [decimal]12.907
$adPenetrationSept24 = [decimal]0.020
$adGrowthSept25 = [decimal]0.56
$adGrowthSept26 = [decimal]0.58
$q3AdRate = if ($OriginalAdMix) {
    [decimal]0.018
} else {
    $adGMVSept24*$adPenetrationSept24*(1+$adGrowthSept25)*(1+$adGrowthSept26)/$q3GMV
}
$q3MemberRate = [decimal]0.004
$holidayAdStep = [decimal]0.0015
$q3ParcelCost = [decimal]2.23
$q3UnitFunding = [decimal]0.132
$q3AvgGross = ($grossJun + $grossSep)/2
$creditYield = [decimal]2.420 * 4 / $q3AvgGross
$q3ModeledCreditFunding = $q3AvgGross*$netFraction*$creditAdvance*$q3UnitFunding/4
$q3Residual = ([decimal]6.366 - [decimal]1.528*[decimal]0.86 -
    $q3Items/[decimal]1.13*$q3ParcelCost - $q3Acquiring*[decimal]0.0093 - $q3ModeledCreditFunding)/$q3Sales
$names = @('BR','MX','AR','Other')
$phase = [decimal[]]@(.06,.13,.25,.38,.52,.64,.76,.86,.94,1)
$oldHoliday = [decimal]8.759/[decimal]28.893
$legacyTax = [decimal]0.120

function Assert-Equal([decimal]$a,[decimal]$b,[string]$fact) {
    if ([Math]::Abs($a-$b) -gt [decimal]0.00000001) { throw "$fact expected $b, calculated $a." }
}
function Interpolate([decimal]$initial,[decimal]$final,[decimal]$progress) {
    $initial*(1-$progress)+$final*$progress
}
function Get-Multiple([decimal]$rate,[int]$years) {
    $factor = [decimal]1
    for ($yr=0;$yr -lt $years;$yr++) { $factor *= 1+$rate }
    $factor
}
Assert-Equal (Get-Multiple ([decimal]0.1) 2) ([decimal]1.21) 'Known compound factor'
Assert-Equal ($q3Sales-[decimal]6.366-[decimal]0.745-[decimal]1.243-[decimal]0.378-[decimal]1.342) ([decimal]0.676) 'Filed Q3 EBIT'

# Reprice Q4 on the Q3 product mix, holiday volumes and average loans.
$q4Sales = [decimal]0
$q4Commerce = [decimal]0
$q4Acquiring = [decimal]0
$q4Parcels = [decimal]0
$q4Wallet = [decimal]0
$q4Retail = [decimal]0
$regional = for ($ix=0;$ix -lt 4;$ix++) {
    $q = $Q3[$ix]
    $quarterGMV = $q3GMV*[decimal]$q.GMVShare
    $quarterAcquiring = $q3Acquiring*[decimal]$q.PayShare
    $quarterUsers = $q3Users*[decimal]$q.PayShare
    $retailFraction = [decimal]$q.Retail/$quarterGMV
    $q3FreightRev = $quarterGMV/$q3Ticket/[decimal]1.13*[decimal]1.14
    $sellerYield = ([decimal]$q.CommerceService-$quarterGMV*($q3AdRate+$q3MemberRate)-$q3FreightRev)/($quarterGMV-[decimal]$q.Retail)
    $acquiringYield = ([decimal]$q.FService*[decimal]$q.AcquireMix)/$quarterAcquiring
    $walletYield = ((1-[decimal]$q.AcquireMix)*[decimal]$q.FService)/$quarterUsers
    $regionalCreditYield = [decimal]$q.Credit*4/($q3AvgGross*[decimal]$q.GrossLoanShare)
    $holidayGMV = $quarterGMV*[decimal]$q.Q4GMV
    $holidayAcquiring = $quarterAcquiring*[decimal]$q.Q4Pay
    $holidayUsers = $quarterUsers*[decimal]1.08
    $holidayShipping = $holidayGMV/($q3Ticket*[decimal]0.995*[decimal]1.12)
    $holidayRetail = $retailFraction*$holidayGMV
    $commerce = $holidayRetail+($holidayGMV-$holidayRetail)*$sellerYield+
        $holidayShipping*[decimal]1.14+$holidayGMV*($q3AdRate+$q3MemberRate+$holidayAdStep)
    $revenue = $commerce+$holidayAcquiring*$acquiringYield+$holidayUsers*$walletYield+
        ($grossSep+$grossDec)/2*[decimal]$q.GrossLoanShare*$regionalCreditYield/4+[decimal]$q.Terminal*[decimal]1.07
    $q4Sales += $revenue
    $q4Commerce += $commerce
    $q4Acquiring += $holidayAcquiring
    $q4Parcels += $holidayShipping
    $q4Wallet += $holidayUsers
    $q4Retail += $holidayRetail
    $baseGMV = [decimal]$NineMonth[$ix].GMV+$holidayGMV
    $baseAcquiring = [decimal]$NineMonth[$ix].Acq+$holidayAcquiring
    $seasonalWeight = $remaining*($revenue/($revenue+[decimal]$NineMonth[$ix].Total)+$oldHoliday)/2
    @{
        Q4GMV=$holidayGMV; Q4Acq=$holidayAcquiring; Q4Users=$holidayUsers
        AnnualGMV=$baseGMV; AnnualAcq=$baseAcquiring; SeasonalWeight=$seasonalWeight
        RetailFraction=$retailFraction; SellerYield=$sellerYield; PayYield=$acquiringYield; WalletYield=4*$walletYield
        CreditYield=$regionalCreditYield; DeviceYield=[decimal]$q.Terminal/$quarterAcquiring
    }
}
$yearSales = [decimal]29.764+$q4Sales
$yearCommerce = [decimal]16.771+$q4Commerce
$yearAcquiring = [decimal]188.351+$q4Acquiring
$yearParcels = [decimal]2.384/[decimal]1.13+$q4Parcels
$yearRetail = [decimal]4.10+$q4Retail

function New-OperatingBalance($rev,$commerce,$acq,$retail,$users,$gross,$netRatio,$advance,$space) {
    $salesMix = ([decimal]0.68*$commerce+[decimal]0.32*$rev)/([decimal]0.68*$yearCommerce+[decimal]0.32*$yearSales)
    @{
        Cash=$operatingCash*$rev/$yearSales
        SettleAsset=[decimal]9.200*$acq/$yearAcquiring+[decimal]15.490*$users/$q4Wallet
        SettleDue=[decimal]5.629*$acq/$yearAcquiring+[decimal]17.400*$users/$q4Wallet
        TradeAsset=[decimal]1.028*$retail/$yearRetail+[decimal]2.081*$salesMix
        TradeDue=([decimal]9.486-$legacyTax)*$salesMix
        Loans=$gross*$netRatio; Dedicated=$gross*$netRatio*$advance
        LeaseAsset=[decimal]2.932*$space; LeaseDue=[decimal]2.964*$space
    }
}
function Get-Capital($b) {
    $assets = $b.Cash+$b.SettleAsset+$b.TradeAsset+$b.Loans+$b.LeaseAsset+$b.Fixed+$b.DTA
    $liabs = $b.SettleDue+$b.TradeDue+$b.Dedicated+$b.LeaseDue+$b.DTL+$b.TaxClaim+$b.Debt
    @{
        Assets=$assets; Liabs=$liabs; IC=$assets-$liabs+$b.Debt
        WC=$b.Cash+$b.SettleAsset+$b.TradeAsset-$b.SettleDue-$b.TradeDue
        NetCredit=$b.Loans-$b.Dedicated
        Other=$b.LeaseAsset+$b.DTA-$b.LeaseDue-$b.DTL-$b.TaxClaim
    }
}
$sep = @{
    Cash=$operatingCash; SettleAsset=[decimal]24.690; SettleDue=[decimal]23.029
    TradeAsset=[decimal]3.109; TradeDue=[decimal]9.486-$legacyTax; TaxClaim=$legacyTax
    Loans=$sepLoans; Dedicated=$sepDedicated; LeaseAsset=[decimal]2.932; LeaseDue=[decimal]2.964
    Fixed=[decimal]3.181; DTA=[decimal]2.402; DTL=[decimal]0.385; Debt=$sepFinancing
}
$sepTotals = Get-Capital $sep
Assert-Equal ($sepTotals.Assets+$sepExcess) ([decimal]57.254) 'September assets'
Assert-Equal $sepTotals.Liabs ([decimal]49.054) 'September liabilities'
Assert-Equal $sepTotals.IC $sepIC 'September invested capital'
$dec = New-OperatingBalance $yearSales $yearCommerce $yearAcquiring $yearRetail $q4Wallet $grossDec $netFraction $creditAdvance ([decimal]1.095)
$dec.TradeAsset += [decimal]0.15
$dec.TradeDue += [decimal]0.12
$dec.Fixed = $sep.Fixed+$q4Sales*([decimal]0.047-[decimal]0.0275)
$historicalFreeze = @{
    EBIT=([decimal]1.970+[decimal]0.072*$q4Sales)/$yearSales
    DA=([decimal]0.844+[decimal]0.0275*$q4Sales)/$yearSales
    Capex=([decimal]1.215+[decimal]0.047*$q4Sales)/$yearSales
}
foreach ($item in @('Cash','SettleAsset','SettleDue','TradeAsset','TradeDue')) {
    $historicalFreeze[$item] = $dec[$item]/$yearSales
}
$opening = $sep.Clone()
foreach ($field in $dec.Keys) { $opening[$field] = Interpolate $sep[$field] $dec[$field] $quarterPast }
$openingTotals = Get-Capital $opening
$stubInvestment = $openingTotals.IC-$sepTotals.IC
$stubNI = ($q4Sales*[decimal]0.070-$sepFinancing*[decimal]0.056/4)*[decimal]0.71*$quarterPast
$stubDraw = $leverage*$stubInvestment
$opening.Debt += $stubDraw
$excess = $sepExcess+$stubNI-$stubInvestment+$stubDraw
$opening.Equity = $sepEquity+$stubNI-$excess
$openingTotals = Get-Capital $opening
Assert-Equal $openingTotals.Assets ($openingTotals.Liabs+$opening.Equity) 'Valuation date balance'

function Invoke-IndependentCase([string]$id,[decimal]$discountRate,[string]$policy,[bool]$repairTerminal) {
    $s = $Scenarios[$id]
    $b = $opening.Clone()
    $prev = Get-Capital $b
    $countryFrequencyGMV = [decimal[]]@($regional | ForEach-Object {$_.AnnualGMV})
    $previousCalendarGMV = $countryFrequencyGMV.Clone()
    $calendarAcquiring = [decimal[]]@($regional | ForEach-Object {$_.AnnualAcq})
    $wallet = [decimal[]]@($regional | ForEach-Object {$_.Q4Users})
    $ticket = [decimal[]]@($q3Ticket,$q3Ticket,$q3Ticket,$q3Ticket)
    $prevCycle = [decimal]1
    $calendarLoans = $grossDec
    $prevGross = Interpolate $grossSep $grossDec $quarterPast
    $prevCommerce = $yearCommerce
    $prevRevenue = $yearSales
    $pv = [decimal]0
    $freeze = @{}
    $rows = for ($j=0;$j -lt 10;$j++) {
        $period = $j+1
        $weight = $phase[$j]
        $cycle = [decimal]$CycleMarket[$j]/[decimal]$CycleCounterfactual[$j]
        $newCalendarLoans = $calendarLoans*(1+[decimal]$s.Loan[$j])
        $endGross = $newCalendarLoans-($newCalendarLoans-$calendarLoans)*$remaining/4
        $avgGross = ($endGross+$prevGross)/2
        $allowance = Interpolate (1-$netFraction) $s.Allowance10 $weight
        $advance = Interpolate $creditAdvance $s.Funded10 $weight
        $commerce = [decimal]0
        $fintech = [decimal]0
        $gmv = [decimal]0
        $acq = [decimal]0
        $retail = [decimal]0
        $parcels = [decimal]0
        $users = [decimal]0
        $totalAds = [decimal]0
        $sellerFees = [decimal]0
        $regions = [decimal[]]@(0,0,0,0)
        for ($i=0;$i -lt 4;$i++) {
            $q = $Q3[$i]
            $cal = $regional[$i]
            $country = Interpolate $q.CountryGrowth 1 $weight
            $ticket[$i] *= 1+[decimal]$q.TicketGrowth
            $countryFrequencyGMV[$i] *= (1+[decimal]$s.Buyer[$j]*$country)*
                (1+[decimal]$s.Frequency[$j]*$country)*(1+[decimal]$q.TicketGrowth)
            $thisGMV = $countryFrequencyGMV[$i]
            $thisAcq = $calendarAcquiring[$i]*(1+[decimal]$s.Acquire[$j]*$country)
            $thisUsers = $wallet[$i]*(1+[decimal]$s.Wallet[$j]*$country)
            if ($i -eq 1) {
                $thisGMV *= $cycle
                $thisAcq *= 1+[decimal]0.45*($cycle/$prevCycle-1)
                $thisUsers *= 1+[decimal]0.15*($cycle/$prevCycle-1)
            }
            if ($period -eq 1) {
                $forecastGMV = $thisGMV*(1-$cal.SeasonalWeight)+$cal.Q4GMV*$remaining
                $forecastAcq = $thisAcq*(1-$cal.SeasonalWeight)+$cal.Q4Acq*$remaining
            } else {
                $forecastGMV = Interpolate $thisGMV $previousCalendarGMV[$i] $cal.SeasonalWeight
                $forecastAcq = Interpolate $thisAcq $calendarAcquiring[$i] $cal.SeasonalWeight
            }
            $forecastUsers = $thisUsers*[decimal]0.85+$wallet[$i]*[decimal]0.15
            $countryGoods = $forecastGMV*(Interpolate $cal.RetailFraction $s.Retail10 $weight)
            $countryParcels = $forecastGMV/$ticket[$i]/(Interpolate ([decimal]1.12) ([decimal]1.20) $weight)
            $seller = ($forecastGMV-$countryGoods)*($cal.SellerYield-[decimal]$s.FeeFade*$weight)
            $ship = $countryParcels*[decimal]1.14*(1-[decimal]$s.ShipPaidFade*$weight)
            $adAndMember = $forecastGMV*($q3AdRate+$q3MemberRate+$holidayAdStep+[decimal]$s.AdGain*$weight)
            $totalAds += $adAndMember-$forecastGMV*$q3MemberRate
            $sellerFees += $seller
            $countryCommerce = $countryGoods+$seller+$ship+$adAndMember
            $mexicoRate = if ($i -eq 1) {1-[decimal]0.072*$weight} else {1}
            $walletChange = if ($id -eq 'B') {[decimal]0.05} else {[decimal]-0.09}
            $lending = $avgGross*[decimal]$q.GrossLoanShare*
                (Interpolate $cal.CreditYield ([decimal]$s.Yield10*$cal.CreditYield/$creditYield) $weight)
            $countryFintech = $lending+
                $forecastAcq*$cal.PayYield*(1-[decimal]0.115*$weight)*$mexicoRate+
                $forecastUsers*$cal.WalletYield*(1+$walletChange*$weight)+$forecastAcq*$cal.DeviceYield
            $commerce += $countryCommerce
            $fintech += $countryFintech
            $retail += $countryGoods
            $parcels += $countryParcels
            $gmv += $forecastGMV
            $acq += $forecastAcq
            $users += $forecastUsers
            $regions[$i] = $countryCommerce+$countryFintech
            $previousCalendarGMV[$i] = $thisGMV
            $calendarAcquiring[$i] = $thisAcq
            $wallet[$i] = $thisUsers
        }
        $rev = $commerce+$fintech
        Assert-Equal ($regions[0]+$regions[1]+$regions[2]+$regions[3]) $rev "$id P$period geographic revenue"
        $parcelSpend = $parcels*$q3ParcelCost*(1-[decimal]$s.ParcelEfficiency*$weight+[decimal]$FreightCycle[$j])
        $inventorySpend = $retail*(Interpolate ([decimal]0.86) ([decimal]0.855) $weight)
        $railCost = if ($id -eq 'D') {[decimal]0.0086} else {[decimal]0.0079}
        $paySpend = $acq*(Interpolate ([decimal]0.0093) $railCost $weight)
        $fundSpend = $avgGross*(1-$allowance)*$advance*(Interpolate $q3UnitFunding $s.FundRate10 $weight)
        $loss = (Interpolate ([decimal]0.323) $s.Loss10 $weight)+[decimal]$LossCycle[$j]
        if ($id -eq 'D') { $loss += [decimal]$DExtraLoss[$j] }
        $creditLoss = $avgGross*$loss
        $remainingCogs = $rev*($q3Residual-[decimal]$s.OtherCostFade*$weight)
        $tech = $rev*(Interpolate ([decimal]0.745/$q3Sales) $s.Tech10 $weight)
        $marketing = $rev*(Interpolate ([decimal]1.243/$q3Sales) $s.Marketing10 $weight)
        $admin = $rev*(Interpolate ([decimal]0.378/$q3Sales) $s.Admin10 $weight)
        $ebit = $rev-$parcelSpend-$inventorySpend-$paySpend-$fundSpend-$creditLoss-$remainingCogs-$tech-$marketing-$admin
        $da = $rev*(Interpolate ([decimal]0.0275) $s.DA10 $weight)
        $capex = $da+$rev*[decimal]$s.TechCapex10+[Math]::Max([decimal]0,$commerce-$prevCommerce)*[decimal]0.10
        $close = New-OperatingBalance $rev $commerce $acq $retail $users $endGross (1-$allowance) $advance ($parcels/$yearParcels)
        $close.DTA = $b.DTA-[decimal]$TaxShield[$j]
        $close.DTL = $b.DTL
        $close.TaxClaim = $b.TaxClaim
        $close.Debt = $b.Debt
        if ($period -eq 5) {
            $freeze = @{EBIT=$ebit/$rev; DA=$da/$rev; Capex=$capex/$rev}
            foreach ($key in @('Cash','SettleAsset','SettleDue','TradeAsset','TradeDue')) { $freeze[$key]=$close[$key]/$rev }
        }
        if ($policy -eq 'PreFade' -or ($policy -eq 'Freeze' -and $period -gt 5)) {
            $hold = if ($policy -eq 'PreFade') {$historicalFreeze} else {$freeze}
            $ebit = $rev*$hold.EBIT
            $da = $rev*$hold.DA
            $capex = $rev*$hold.Capex
            foreach ($key in @('Cash','SettleAsset','SettleDue','TradeAsset','TradeDue')) { $close[$key]=$rev*$hold[$key] }
        }
        $close.Fixed = $b.Fixed+$capex-$da
        $beforeDraw = Get-Capital $close
        $netCapital = $beforeDraw.IC-$prev.IC
        $draw = if ($policy -eq 'NoBorrow') {[decimal]0} else {[Math]::Max(-$b.Debt,$leverage*$netCapital)}
        $financeRate = Interpolate ([decimal]0.056) ([decimal]0.06) $weight
        $interest = $b.Debt*$financeRate
        $fx = $rev*(Interpolate ([decimal]0.004) ([decimal]0.0025) $weight)
        $taxRate = Interpolate ([decimal]0.305) ([decimal]0.30) $weight
        $beforeTax = $ebit-$interest-$fx
        $tax = [Math]::Max([decimal]0,$beforeTax*$taxRate)
        $ni = $beforeTax-$tax
        $claim = if ($period -eq 2) {$legacyTax} else {[decimal]0}
        $owner = $ni-$netCapital+$draw-$claim
        $close.TaxClaim -= $claim
        $close.Debt += $draw
        $close.Equity = $b.Equity+$ni-$owner
        $balance = Get-Capital $close
        Assert-Equal $balance.Assets ($balance.Liabs+$close.Equity) "$id P$period balance"
        Assert-Equal $netCapital ($capex-$da+($balance.WC-$prev.WC)+($balance.NetCredit-$prev.NetCredit)+
            ($balance.Other-$prev.Other)-$claim) "$id P$period investment"
        $pv += $owner/(Get-Multiple $discountRate $period)
        [pscustomobject]@{
            ID=$id; Period=$period; Date=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Brazil=$regions[0]; Mexico=$regions[1]; Argentina=$regions[2]; OtherCountries=$regions[3]
            Revenue=$rev; Commerce=$commerce; Fintech=$fintech; GMV=$gmv; Acquiring=$acq; GrossLoans=$endGross
            Ads=$totalAds; SellerFees=$sellerFees
            Growth=$rev/$prevRevenue-1; ParcelCost=$parcelSpend; GoodsCost=$inventorySpend; RailCost=$paySpend
            CreditFunding=$fundSpend; CreditLoss=$creditLoss; ResidualCost=$remainingCogs; Tech=$tech; Marketing=$marketing; Admin=$admin
            EBIT=$ebit; Margin=$ebit/$rev; Interest=$interest; FinanceRate=$financeRate; FX=$fx; Tax=$tax; TaxRate=$taxRate; NI=$ni
            DA=$da; Capex=$capex; WCInvestment=$balance.WC-$prev.WC; CreditInvestment=$balance.NetCredit-$prev.NetCredit
            OtherInvestment=$balance.Other-$prev.Other-$claim; Investment=$netCapital; Draw=$draw; Claims=$claim; Owner=$owner
            Assets=$balance.Assets; Liabilities=$balance.Liabs; Equity=$close.Equity; Debt=$close.Debt; IC=$balance.IC
        }
        $b = $close
        $prev = $balance
        $prevCycle = $cycle
        $calendarLoans = $newCalendarLoans
        $prevGross = $endGross
        $prevCommerce = $commerce
        $prevRevenue = $rev
    }
    $last = $rows[-1]
    $return = if ($s.RMoat) {[Math]::Max($discountRate,[decimal]0.12)} else {$discountRate}
    $terminalNOPAT = $last.EBIT*(1+$g)*(1-$last.TaxRate)
    $terminalNI = $terminalNOPAT-($last.Debt*$last.FinanceRate+$last.FX*(1+$g))*(1-$last.TaxRate)
    $investment = $g/$return*$terminalNOPAT
    $terminalDraw = if ($policy -eq 'NoBorrow') {[decimal]0} else {$leverage*$investment}
    $firstOwner = $terminalNI-$investment+$terminalDraw
    $gordon = $firstOwner/($discountRate-$g)
    # With beginning-of-period interest and growing net borrowing, only the
    # steady-state portion of opening debt grows. The balance-sheet intercept is fixed.
    $steadyDebt = $terminalDraw/$g
    $interestGap = ($steadyDebt-$last.Debt)*$last.FinanceRate*(1-$last.TaxRate)
    $terminalAdjustment = $interestGap*(1/$discountRate-1/($discountRate-$g))
    if ($repairTerminal) {
        $remainingDebt = $last.Debt
        $growthFactor = [decimal]1
        $discountFactor = [decimal]1
        $rolledPV = [decimal]0
        for ($n=1;$n -le 625;$n++) {
            $discountFactor /= 1+$discountRate
            $cashBeforeCorporateInterest = ($terminalNOPAT-$last.FX*(1+$g)*(1-$last.TaxRate)-$investment+$terminalDraw)*$growthFactor
            $cashAfterCorporateInterest = $cashBeforeCorporateInterest-$remainingDebt*$last.FinanceRate*(1-$last.TaxRate)
            $rolledPV += $discountFactor*$cashAfterCorporateInterest
            $remainingDebt += $terminalDraw*$growthFactor
            $growthFactor *= 1+$g
        }
        Assert-Equal $rolledPV ($gordon+$terminalAdjustment) "$id terminal debt recursion"
    }
    $terminalPV = if ($repairTerminal) {$gordon+$terminalAdjustment} else {$gordon}
    $pvTerminal = $terminalPV/(Get-Multiple $discountRate 10)
    $raw = ($pv+$pvTerminal+$excess)/$shares
    [pscustomobject]@{
        ID=$id; Name=$s.Name; Probability=[decimal]$s.Prob; Raw=$raw; Value=[Math]::Max([decimal]0,$raw)
        Rows=$rows; PVExplicit=$pv; TerminalPV=$pvTerminal; TerminalValue=$terminalPV
        NOPAT=$terminalNOPAT; R=$return; TerminalNI=$terminalNI; TerminalInvestment=$investment
        TerminalDraw=$terminalDraw; TerminalOwner=$firstOwner; TerminalGordon=$gordon; TailCorrection=$terminalAdjustment
        Debt10=$last.Debt; SteadyDebt=$steadyDebt; InterestGap=$interestGap
    }
}
function Get-Default([decimal]$discountRate) {
    $receipts = [decimal]23.390*[decimal]0.95+[decimal]9.639*[decimal]0.86+[decimal]13.040*[decimal]0.65+
        [decimal]1.028*[decimal]0.60+[decimal]4.823*[decimal]0.25+[decimal]3.50
    $claims = [decimal]49.054-[decimal]2.964+[decimal]0.90+[decimal]1.50
    $raw = ($receipts-$claims)/(Get-Multiple $discountRate 3)/$shares
    [pscustomobject]@{ID='E'; Name='Funding crisis'; Probability=[decimal]0.05; Receipts=$receipts; Claims=$claims; Raw=$raw; Value=[Math]::Max([decimal]0,$raw)}
}

function Format-TableText($data) { $data | Format-Table -AutoSize | Out-String -Width 300 }
$first = @(foreach ($id in $Scenarios.Keys) { Invoke-IndependentCase $id $r 'Base' $false })
$repaired = @(foreach ($id in $Scenarios.Keys) { Invoke-IndependentCase $id $r 'Base' $true })
$default = Get-Default $r
$probability = [decimal]$default.Probability
foreach ($case in $repaired) { $probability += $case.Probability }
Assert-Equal $probability 1 'Probability sum'
"r=$r g=$g shareBn=$shares L=$leverage sepIC=$sepIC Q4=$q4Sales FY26=$yearSales stubInvestment=$stubInvestment stubNI=$stubNI stubDraw=$stubDraw valuationExcess=$excess"
"Q3 reconstructed ad sales=$($q3GMV*$q3AdRate) and ads/GMV=$q3AdRate"
"FY26PreFade EBIT=$($historicalFreeze.EBIT) capex=$($historicalFreeze.Capex) D&A=$($historicalFreeze.DA)"
"E receipts=$($default.Receipts) claims=$($default.Claims) unfloored=$($default.Raw)"
$summary = for ($idx=0;$idx -lt $repaired.Count;$idx++) {
    $entry = $repaired[$idx]
    $old = $first[$idx]
    [pscustomobject]@{
        ID=$entry.ID; RebuiltOriginal=$old.Value; TailAdjusted=$entry.Value
        P1Sales=$entry.Rows[0].Revenue; P1NI=$entry.Rows[0].NI; P2Sales=$entry.Rows[1].Revenue; P2NI=$entry.Rows[1].NI
        P5Sales=$entry.Rows[4].Revenue; P10Sales=$entry.Rows[9].Revenue
    }
    if ($Export) { $entry.Rows | Export-Csv -Encoding UTF8 -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot ('03-refute-'+$entry.ID+'-schedule.csv')) }
}
Format-TableText $summary
$terminal = $repaired | Select-Object ID,Debt10,SteadyDebt,NOPAT,R,TerminalNI,TerminalInvestment,TerminalDraw,TerminalOwner,TailCorrection,TerminalValue,PVExplicit,TerminalPV,Value
Format-TableText $terminal

$sensitivities = foreach ($id in $Scenarios.Keys) {
    $down = Invoke-IndependentCase $id ($r-[decimal]0.01) 'Base' $true
    $up = Invoke-IndependentCase $id ($r+[decimal]0.01) 'Base' $true
    $no = Invoke-IndependentCase $id $r 'NoBorrow' $true
    $fixed = Invoke-IndependentCase $id $r 'Freeze' $true
    $preFade = Invoke-IndependentCase $id $r 'PreFade' $true
    [pscustomobject]@{ID=$id; Minus100bp=$down.Value; Plus100bp=$up.Value; WithoutNewBorrowing=$no.Value; FrozenRatiosP5=$fixed.Value; FrozenRatiosPreFade=$preFade.Value}
}
Format-TableText $sensitivities
if ($Export) {
    $summary | Export-Csv -Encoding UTF8 -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
    $terminal | Export-Csv -Encoding UTF8 -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv')
    $sensitivities | Export-Csv -Encoding UTF8 -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
}
