[CmdletBinding()]
param(
    [string]$InputFile = (Join-Path $PSScriptRoot '02-model-inputs.ps1'),
    [string]$OverrideKey = '',
    [decimal]$OverrideValue = 0,
    [switch]$WriteSchedules,
    [switch]$ReturnModel
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. $InputFile
if ($OverrideKey) {
    if (!$cfg.Contains($OverrideKey)) { throw "Unknown model input $OverrideKey" }
    $cfg[$OverrideKey] = $OverrideValue
}
function Min([decimal]$A, [decimal]$B) { [math]::Min($A, $B) }
function Max([decimal]$A, [decimal]$B) { [math]::Max($A, $B) }
function Abs([decimal]$A) { [math]::Abs($A) }
function Assert-Close([decimal]$A, [decimal]$B, [string]$Message) {
    if ((Abs ($A-$B)) -gt [decimal]0.000000001) { throw "$Message ($A against $B)" }
}
function Get-Factor([decimal]$Rate, [int]$Period) {
    $factor = [decimal]1
    for ($i=0; $i -lt $Period; $i++) { $factor = $factor * (1 + $Rate) }
    $factor
}
Assert-Close (Get-Factor 0.10 2) 1.21 'Discounting smoke test failed'
Assert-Close ([decimal]121 / (Get-Factor 0.10 2)) 100 'PV smoke test failed'
$valuationDate = [datetime]::new(2026,12,16)
$r = $cfg.Treasury + $cfg.ERP
$g = $cfg.Growth
if ($g -ge ($r - [decimal]0.01)) { throw 'Terminal growth exceeds a sensitivity discount rate' }
$shares = $cfg.BaseShares + $cfg.BenefitShares * $cfg.BenefitRelease
$yearBefore = [datetime]::new(2026,9,30)
$yearEnd = [datetime]::new(2026,12,31)
$stubDone = [decimal]($valuationDate-$yearBefore).Days / [decimal]($yearEnd-$yearBefore).Days
$stubLeft = 1 - $stubDone
$decDone = [decimal]$valuationDate.Day / [decimal]31
$stubRev = $cfg.Q4RevenueOct+$cfg.Q4RevenueNov+$cfg.Q4RevenueDec*$decDone
$stubCashCosts = $cfg.Q4ComputeCash+$cfg.Q4PersonnelCash+$cfg.Q4PartnerSales+$cfg.Q4Admin+
    $cfg.Q4Capex+$cfg.Q4Other+$cfg.Q4Working+$cfg.Q4Tax+$cfg.Q4IntOnDebt
$stubCashMovement = $stubRev - $stubDone*$stubCashCosts + $cfg.StubTreasuryInterest
$atDateCash = $cfg.CashProForma+$stubCashMovement
$excess = $atDateCash-$cfg.AssetReserve-$cfg.SettlemReserve+$cfg.OptionProceeds
$workingSept = $cfg.OpeningAR+$cfg.OpeningTradePrepaid-$cfg.OpeningAdjustedAP-$cfg.OpeningDeferred
$opLeaseNet = $cfg.OperatingLeaseAsset-$cfg.OperatingLeaseDebt
$capitalOther = $cfg.OtherLongAssets+$cfg.Goodwill+$cfg.Restricted-$cfg.OtherOpLiab
$capitalSept = $cfg.AssetReserve+$cfg.OpeningPPE+$workingSept+$opLeaseNet+$capitalOther
$loanShare = $cfg.OpeningDebt / $capitalSept
$openingFixed = $cfg.OpeningPPE+$stubDone*($cfg.Q4Capex-$cfg.Q4Dep)
$openingOther = $capitalOther+$stubDone*$cfg.Q4Other
$openingCA = $cfg.OpeningAR+[decimal]0.75*$stubDone*$cfg.Q4Working
$openingPrepaid = $cfg.OpeningTradePrepaid+[decimal]0.25*$stubDone*$cfg.Q4Working
$openingNOWC = $openingCA+$openingPrepaid-$cfg.OpeningAdjustedAP-$cfg.OpeningDeferred
$openingEquity = $cfg.AssetReserve+$opLeaseNet+$openingNOWC+$openingFixed+$openingOther-$cfg.OpeningDebt
$fiscal2026Revenue = [decimal]33.242+$cfg.Q4RevenueOct+$cfg.Q4RevenueNov+$cfg.Q4RevenueDec
$fy24Cap = ([decimal]0.095+[decimal]2.076-[decimal]0.333-[decimal]0.028)+[decimal]0.019+
    ([decimal]0.035-[decimal]0.052)+([decimal]2.373+[decimal]0.013)+[decimal]2.522/4
$fy25Cap = ([decimal]0.909+[decimal]2.560-([decimal]2.511-[decimal]0.541-[decimal]0.750)-[decimal]0.269)+[decimal]0.146+
    ([decimal]0.126-[decimal]0.117)+([decimal]0.476+[decimal]0.154+[decimal]0.013-([decimal]0.823-[decimal]0.450-[decimal]0.028))+[decimal]7.326/4
$oldROIC = (-[decimal]8.060+[decimal]1.500+[decimal]0.541)/(($fy24Cap+$fy25Cap)/2)
$recentROIC = (-[decimal]4.096+[decimal]2.627)/(($fy25Cap+$capitalSept)/2)
$financeContract = [decimal[]]@(.121,.438,.422,.406,.390,.173)

function Get-AnnualPortion([int]$Year) {
    $days = if ([datetime]::IsLeapYear($Year)) { 366 } else { 365 }
    [decimal]15/[decimal]$days
}
function Read-Amount([decimal[]]$Values,[int]$Index) {
    if ($Index -lt $Values.Length) { $Values[$Index] } else { [decimal]0 }
}
function Get-Payment([decimal[]]$Amounts,[int]$YearIndex) {
    $first = if ($YearIndex -eq 1) { $stubLeft } else { Get-AnnualPortion (2025 + $YearIndex) }
    $second = 1 - (Get-AnnualPortion (2026 + $YearIndex))
    $first * (Read-Amount $Amounts ($YearIndex-1)) + $second * (Read-Amount $Amounts $YearIndex)
}
function Get-Scenario([string]$Id,[decimal]$Rate,[bool]$NoBorrow=$false,[bool]$Freeze=$false) {
    $p = $paths[$Id]
    $n = $p.Accounts.Length
    if ($n -ne 10 -and $n -ne 20) { throw "Invalid horizon in $Id" }
    $borrowingShare = if ($NoBorrow) { [decimal]0 } else { $loanShare }
    $debt = $cfg.OpeningDebt
    $fixed = $openingFixed
    $otherCapital = $openingOther
    $working = $openingNOWC
    $bookEquity = $openingEquity
    $revenuePrevious = $fiscal2026Revenue
    $fedLoss = $cfg.FedNOL*$cfg.InitialNOLUse
    $stateLoss = $cfg.StateNOL*$cfg.InitialNOLUse
    $oldStateLoss = $stateLoss
    $fedCredit = $cfg.FedCredit*$cfg.InitialNOLUse
    $stateCredit = $cfg.StateCredit*$cfg.InitialNOLUse
    $pvFlows = [decimal]0
    $factor = [decimal]1
    $out = [System.Collections.Generic.List[object]]::new()
    for ($i=0; $i -lt $n; $i++) {
        $t = $i+1
        $year = 2026+$t
        $blend = [decimal]$i / [decimal]($n-1)
        $phase = Min ([decimal]1) ([decimal]$i / 5)
        $cloudUsageRatio = $p.CloudStart+($p.CloudEnd-$p.CloudStart)*$blend
        $volumeCase = switch ($Id) {
            'B' { $cfg.PortablePaidVolume }
            'C' { $cfg.RapidPaidVolume }
            default { $cfg.CommonPaidVolume }
        }
        $accountScale = 1+($volumeCase-1)*$phase
        $meterPriceScale = 1+($cfg.NetMeterPrice-1)*$phase
        $inferenceScale = 1+($cfg.MatureInferenceCost-1)*$phase
        $account = $p.Accounts[$i]*$accountScale
        $job = $account*$p.Jobs[$i]
        $seatCount = $p.Seats[$i]*$accountScale
        $direct = $job*$p.Prices[$i]*$meterPriceScale*(1-$cloudUsageRatio)
        $market = $job*$p.Prices[$i]*$meterPriceScale*$cloudUsageRatio*$cfg.MeterRelativeCloudPrice
        $usage = $direct+$market
        $sub = $seatCount*$p.SeatPrice[$i]*12/1000
        $revenue = $usage+$sub
        $cap = $revenue*$p.Capex[$i]*(1+($cfg.CapitalIntensity-1)*$phase)
        $otherInvest = $revenue*$p.Other[$i]*(1+($cfg.LateReinvestment-1)*$phase)
        $servingBase = $job*$p.Prices[$i]*$p.Inference[$i]+$sub*$p.SeatServe[$i]
        $servingAllocation = [decimal]0.42+[decimal]0.58*$phase
        $reclassification = $servingBase*(1-$servingAllocation)
        $inference = $servingBase*$servingAllocation*$inferenceScale
        $training = $revenue*$p.Training[$i]+[decimal]0.85*$reclassification
        $idle = $revenue*$p.Idle[$i]+[decimal]0.15*$reclassification
        $labour = $revenue*$p.Personnel[$i]
        $sbc = $revenue*$p.SBC[$i]*(1+($cfg.OwnerSBC-1)*$phase)
        $partnerPremium = if ($Id -in @('B','S','R')) { [decimal]0.02 } else { [decimal]0 }
        $partnerRate = $cfg.InitialPartnerTake+($cfg.PartnerTake+$partnerPremium-$cfg.InitialPartnerTake)*$phase
        $sales = $revenue*$p.Sales[$i]+$market*$partnerRate
        $admin = $revenue*$p.Admin[$i]
        if ($t -eq 1) {
            $following = 1-(Get-AnnualPortion $year)
            $decRev = $cfg.Q4RevenueDec*(1-$decDone)
            $direct = $following*$direct+$decRev*$cfg.Q4UsageMix*([decimal]1-[decimal]0.55)
            $market = $following*$market+$decRev*$cfg.Q4UsageMix*[decimal]0.55
            $usage = $direct+$market
            $sub = $following*$sub+$decRev*(1-$cfg.Q4UsageMix)
            $revenue = $usage+$sub
            $cap = $following*$cap+$stubLeft*$cfg.Q4Capex
            $otherInvest = $following*$otherInvest+$stubLeft*$cfg.Q4Other
            $inference = $following*$inference
            $training = $following*$training
            $idle = $following*$idle+$stubLeft*$cfg.Q4ComputeCash
            $labour = $following*$labour+$stubLeft*$cfg.Q4PersonnelCash
            $sbc = $following*$sbc+$stubLeft*$cfg.Q4SBC
            $sales = $following*$sales+$stubLeft*$cfg.Q4PartnerSales
            $admin = $following*$admin+$stubLeft*$cfg.Q4Admin
        }
        $committed = (Get-Payment $cfg.Contract $t)*$p.Honor[$i]*$cfg.TakeOrPay
        $embeddedCapital = Min ($cfg.Q4CapacityCapCredit*$cap+$cfg.CapacityOtherCredit*$otherInvest) ([decimal]0.35*$committed)
        $floor = Max 0 ($committed-$embeddedCapital-(Get-Payment $financeContract $t))
        $cashCompute = Max $floor ($inference+$training+$idle)
        $da = Min ($fixed+$cap) ($fixed*$cfg.DepRate+$cap*$cfg.HalfDepRate)
        $cashOpex = $cashCompute+$labour+$sales+$admin
        $ar = $revenue*($p.DSO[$i]+$cfg.DaysShift)/365
        $prepaid = $revenue*[decimal]0.017
        $ap = $cashOpex*$p.PayablesDays/365
        $deferred = $sub*[decimal]0.12+$usage*[decimal]0.013
        if ($Freeze -and $t -gt $p.Fade) {
            $target = $out[$p.Fade-1]
            $cap = $target.Capex/$target.Revenue*$revenue
            $da = Min ($fixed+$cap) ($target.DA/$target.Revenue*$revenue)
            $cashCompute = $target.ComputeCash/$target.Revenue*$revenue
            $labour = $target.Labour/$target.Revenue*$revenue
            $sbc = $target.SBC/$target.Revenue*$revenue
            $sales = $target.Sales/$target.Revenue*$revenue
            $admin = $target.Admin/$target.Revenue*$revenue
            $ar = $target.AR/$target.Revenue*$revenue
            $prepaid = $target.Prepaid/$target.Revenue*$revenue
            $ap = $target.AP/$target.Revenue*$revenue
            $deferred = $target.Deferred/$target.Revenue*$revenue
        }
        $beginDebt = $debt
        $interest = $beginDebt*$cfg.DebtCoupon
        $compute = $cashCompute+$da
        $ebit = $revenue-$compute-$labour-$sbc-$sales-$admin
        $preTax = $ebit-$interest
        $profit = Max $preTax 0
        if ($preTax -lt 0) {
            $fedLoss -= [decimal]0.75*$preTax
            $stateLoss -= [decimal]0.45*$preTax
        }
        $fedUsed = Min (Min $fedLoss ($profit*$cfg.NOLOffset)) ($cfg.AnnualTaxShield/$cfg.Federal)
        $fedLoss -= $fedUsed
        $fedBeforeCredit = ($profit-$fedUsed)*$cfg.Federal
        $fedCreditUsed = Min $fedCredit (Min $fedBeforeCredit (Max 0 ($cfg.AnnualTaxShield-$fedUsed*$cfg.Federal)))
        $fedCredit -= $fedCreditUsed
        if ($year -eq 2033) {
            $writeoff = $oldStateLoss / 2
            $stateLoss -= $writeoff
            $oldStateLoss -= $writeoff
        }
        $stateUsed = Min $stateLoss ($profit*[decimal]0.50)
        $oldStateLoss = Max 0 ($oldStateLoss-$stateUsed)
        $stateLoss -= $stateUsed
        $localBeforeCredit = ($profit-$stateUsed)*$cfg.OtherTax
        $stateCreditUsed = Min $stateCredit ($localBeforeCredit*[decimal]0.5)
        $stateCredit -= $stateCreditUsed
        $tax = $fedBeforeCredit-$fedCreditUsed+(Max ($revenue*$cfg.ForeignFloor) ($localBeforeCredit-$stateCreditUsed))
        $ni = $preTax-$tax
        $nowc = $ar+$prepaid-$ap-$deferred
        $wcChange = $nowc-$working
        $working = $nowc
        $invest = $cap-$da+$wcChange+$otherInvest
        $borrowing = Max (-$beginDebt) ($borrowingShare*$invest)
        $debt = $beginDebt+$borrowing
        $fcfe = $ni-$invest+$borrowing
        $factor *= 1+$Rate
        $pv = $fcfe/$factor
        $pvFlows += $pv
        $fixed += $cap-$da
        $otherCapital += $otherInvest
        $bookEquity += $ni-$fcfe
        $opLeaseAsset = $cfg.OperatingLeaseAsset + [decimal]0.02*($revenue-$fiscal2026Revenue)
        $opLeaseLiab = $opLeaseAsset-$opLeaseNet
        $assets = $cfg.AssetReserve+$ar+$prepaid+$fixed+$opLeaseAsset+$otherCapital
        $opLiabilities = $ap+$deferred+$opLeaseLiab
        $error = $assets-$opLiabilities-$debt-$bookEquity
        Assert-Close $error 0 "$Id period $t operating balance"
        $out.Add([pscustomobject][ordered]@{
            ID=$Id; P=$t; Year=$year; Accounts=$account; JobK=$p.Jobs[$i]; Price=$p.Prices[$i]*$meterPriceScale
            CSP=$market; Direct=$direct; Consumption=$usage; Seats=$seatCount; SeatPrice=$p.SeatPrice[$i]
            Subscription=$sub; Revenue=$revenue; Growth=$revenue/$revenuePrevious-1
            GrossCommit=$committed; OperatingFloor=$floor; Inference=$inference; Training=$training; Idle=$idle
            ComputeCash=$cashCompute; Compute=$compute; Labour=$labour; SBC=$sbc; Sales=$sales; Admin=$admin
            EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; Tax=$tax; NetIncome=$ni; FederalNOL=$fedLoss
            DA=$da; Capex=$cap; WCChange=$wcChange; OtherInvest=$otherInvest; NetInvestment=$invest
            NetBorrow=$borrowing; FCFE=$fcfe; PV=$pv; AR=$ar; Prepaid=$prepaid; AP=$ap; Deferred=$deferred
            NWC=$nowc; PPE=$fixed; OtherAssets=$otherCapital; LeaseAsset=$opLeaseAsset; LeaseLiab=$opLeaseLiab
            OpCash=$cfg.AssetReserve; Assets=$assets; OpLiabilities=$opLiabilities; Debt=$debt; BookEquity=$bookEquity
            BalanceError=$error
        })
        $revenuePrevious = $revenue
    }
    $last = $out[$n-1]
    $terminalSales = $last.Revenue*(1+$g)
    $terminalEBIT = $terminalSales*$last.Margin
    $terminalTax = $cfg.Federal+$cfg.OtherTax
    $terminalNOPAT = $terminalEBIT*(1-$terminalTax)
    # Current moat evidence ends by the explicit horizon for all five cases.
    $return = $Rate
    $termInvest = $g/$return*$terminalNOPAT
    $termInt = $last.Debt*$cfg.DebtCoupon
    $termNI = ($terminalEBIT-$termInt)*(1-$terminalTax)
    $termFCFE = $termNI-$termInvest+$borrowingShare*$termInvest
    $tv = $termFCFE/($Rate-$g)
    $pvTV = $tv/$factor
    $rawEquity = $pvFlows+$pvTV+$excess
    [pscustomobject]@{
        ID=$Id; Name=$p.Name; Probability=$p.Prob; L=$borrowingShare; Rows=$out; Last=$n
        Rev5=$out[4].Revenue; Rev10=$out[9].Revenue; Margin=$last.Margin; R=$return
        ReinvestmentRate=$g/$return; TermRevenue=$terminalSales; TermEBIT=$terminalEBIT; TermNI=$termNI
        TermNOPAT=$terminalNOPAT; TermInvestment=$termInvest; TermBorrow=$termInvest*$borrowingShare
        TermFCFE=$termFCFE; TV=$tv; PvTV=$pvTV; PvFCFE=$pvFlows; EquityRaw=$rawEquity
        Raw=$rawEquity/$shares; PerShare=(Max 0 $rawEquity)/$shares; Excess=$excess
    }
}
function Get-Distress([decimal]$Rate,[bool]$NoBorrow=$false) {
    $loan = if ($NoBorrow) { 0 } else { $distress.Secured }
    $liquidity = $atDateCash-$cfg.SettlemReserve+$loan
    $fundingTrack = for ($i=0; $i -lt $distress.Years; $i++) {
        $liquidity += $distress.CashCollections[$i]-$distress.CashUses[$i]
        $liquidity
    }
    $proceeds = ($distress.CashRealized+$distress.GrossAR*$distress.ARRecover+
        $distress.GrossEquipment*$distress.EquipmentRecover+$distress.IPAndBusiness)*$cfg.ExitRecovery
    $claims = $loan+$distress.FinanceLeaseAndPriority+$distress.Administrative+
        $distress.Trade+$distress.AmazonUnconvertedCash+$distress.RejectionClaims
    $net = ($proceeds-$claims)/(Get-Factor $Rate $distress.Years)
    [pscustomobject]@{
        ID='X'; Name='Contract Restructuring'; Probability=$distress.Prob; Rows=@()
        EquityRaw=$net; Raw=$net/$shares; PerShare=(Max 0 $net)/$shares
        Proceeds=$proceeds; Claims=$claims; FundingTrack=@($fundingTrack); RecoveryYears=$distress.Years
    }
}
function Get-Value([decimal]$Rate,[bool]$NoBorrow=$false,[bool]$Freeze=$false) {
    $cases = foreach ($id in $paths.Keys) { Get-Scenario $id $Rate $NoBorrow $Freeze }
    $cases = @($cases) + @(Get-Distress $Rate $NoBorrow)
    $pw = [decimal]0
    $prob = [decimal]0
    foreach ($case in $cases) {
        $pw += $case.Probability*$case.PerShare
        $prob += $case.Probability
    }
    Assert-Close $prob 1 'Probabilities do not sum to one'
    [pscustomobject]@{ Weighted=$pw; Cases=$cases }
}
$base = Get-Value $r
if ($ReturnModel) {
    return $base
}
$low = Get-Value ($r-[decimal]0.01)
$high = Get-Value ($r+[decimal]0.01)
$noBorrow = Get-Value $r $true
$freeze = Get-Value $r $false $true
[pscustomobject][ordered]@{
    Date=$valuationDate.ToString('yyyy-MM-dd'); R=$r; G=$g; Shares=$shares; Excess=$excess
    SeptemberIC=$capitalSept; SeptFinancingDebt=$cfg.OpeningDebt; L=$loanShare; LiquidCash=$atDateCash
    CashStub=$stubCashMovement; StubRevenue=$stubRev; Q4Revenue=$cfg.Q4RevenueOct+$cfg.Q4RevenueNov+$cfg.Q4RevenueDec
    FY26=$fiscal2026Revenue; ROIC25=$oldROIC; ROIC_LTMProxy=$recentROIC; Weighted=$base.Weighted
} | Format-List
$summary = for ($i=0; $i -lt $base.Cases.Length; $i++) {
    $c = $base.Cases[$i]
    [pscustomobject][ordered]@{
        ID=$c.ID; P=$c.Probability; Raw=$c.Raw; Value=$c.PerShare
        Minus100=$low.Cases[$i].PerShare; Plus100=$high.Cases[$i].PerShare
        NoBorrow=$noBorrow.Cases[$i].PerShare; PreFade=$freeze.Cases[$i].PerShare
    }
}
$summary | Format-Table -AutoSize
"Weighted: $($base.Weighted); -100: $($low.Weighted); +100: $($high.Weighted); no borrow: $($noBorrow.Weighted); pre-fade: $($freeze.Weighted)"
$base.Cases | Select-Object ID,Rev5,Rev10,Margin,TermRevenue,TermNOPAT,TermNI,TermInvestment,TermBorrow,TermFCFE,TV,PvTV,PvFCFE,EquityRaw | Format-Table -AutoSize
$base.Cases[-1] | Select-Object Proceeds, Claims, FundingTrack, RecoveryYears | Format-List
if ($WriteSchedules) {
    $allRows = foreach ($case in $base.Cases) { $case.Rows }
    $allRows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv') -Encoding utf8
    $summary | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv') -Encoding utf8
}




