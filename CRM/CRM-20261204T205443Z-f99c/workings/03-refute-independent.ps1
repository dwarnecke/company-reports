param(
    [switch]$Export,
    [switch]$ApplyAcquisitionBridge,
    [decimal]$Treasury = 0.0508d,
    [decimal]$Premium = 0.0462d,
    [decimal]$RestrictedCash = 0d,
    [switch]$UseSustainableInterest
)
$ErrorActionPreference = 'Stop'
# Input curves and assumptions only. This script does not load any prior valuation functions.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Independent extraction from the October 10-Q and December 2 8-K.
$filing = @{
    RevenueYtd=34.108d; PriorRevenueYtd=30.324d; AnnualRevenue=41.525d; Q3Revenue=11.630d
    GuidanceQ4Low=12.140d; GuidanceQ4High=12.290d; Q3Interest=0.467d; GuidanceOperatingMargin=0.2d; EBITytd=7.335d
    SharesNov27=0.796d; GuideDiluted=0.807d; GuideBasic=0.797d
    Cash=6.624d; Marketable=0.702d; Strategic=12.226d; Equity=40.963d
    BorrowingsCarrying=39.295d; BorrowingsPrincipal=39.5d; FinanceLeases=0.560d
    Receivables=6.365d; CurrentPrepaids=2.327d; Payables=7.221d; Deferred=17.040d
    CurrentCommissions=2.086d; NoncurrentCommissions=2.787d; PPE=2.829d; OpLeaseAsset=1.754d
    Goodwill=62.695d; Intangible=7.205d; OtherAssets=3.106d; OtherLiabs=3.779d; OpLeaseLiabs=2.408d
    Listen=1.9d; Braze=5.66d; Cresta=2.7d
    PublicPortfolio=0.023d; PrivatePortfolioCost=7.530d
}
# Braze July 31, 2026 10-Q, current operating assets and liabilities, USD billions.
$brazeWCInputs = @{ AR=0.112474d; Prepaid=0.047089d; AP=0.001535d; Accrued=0.079231d; DeferredRevenue=0.346716d }
$brazeAcquiredWC = $brazeWCInputs.AR+$brazeWCInputs.Prepaid-$brazeWCInputs.AP-$brazeWCInputs.Accrued-$brazeWCInputs.DeferredRevenue
$curveKnots = @(1,2,3,5,7,10)
$debtRefinance = @{
    2=@(3.5d,0.045d,1.5d,0.037d,1d,0.015d)
    3=@(4.25d,0.0465d)
    5=@(6d,0.0437d,1.5d,0.0195d,3.75d,0.049d)
    7=@(2.75d,0.052d)
    10=@(4.5d,0.0555d)
}
$calendar = [datetime]'2026-12-04'
$fiscalClose = [datetime]'2027-01-31'
$quarterStart = [datetime]'2026-10-31'
$quarterDays = ($fiscalClose-$quarterStart).Days
$stubDays = ($fiscalClose-$calendar).Days
$year1FY28Days = ($calendar.AddYears(1)-$fiscalClose).Days
$q4mid = ($filing.GuidanceQ4Low+$filing.GuidanceQ4High)/2d
$year27 = $filing.RevenueYtd+$q4mid
$stubCashRevenue = $q4mid*$stubDays/$quarterDays
$weight = $stubCashRevenue/$year27
$shares = $filing.SharesNov27+$filing.GuideDiluted-$filing.GuideBasic
$interest1 = $filing.Q3Interest*4d
$initialReserve = ($filing.AnnualRevenue+$filing.RevenueYtd-$filing.PriorRevenueYtd)*$Opening.ReserveRate
$financingBook = $filing.BorrowingsCarrying+$filing.FinanceLeases
$financingFace = $filing.BorrowingsPrincipal+$filing.FinanceLeases
$capital = $filing.Equity+$financingBook-($filing.Cash+$filing.Marketable-$initialReserve)-$filing.Strategic
$financingFraction = $financingBook/$capital
$startingWorking = $filing.Receivables+$filing.CurrentPrepaids-$filing.Payables+$Opening.FinanceCurrent-$filing.Deferred+$initialReserve
$unmarked = ($filing.Strategic-$filing.PublicPortfolio)*$Opening.PortfolioRealization
$portfolio = $filing.PublicPortfolio+$unmarked-[math]::Max(0d,$unmarked-$filing.PrivatePortfolioCost)*$Opening.PortfolioTax
$excessAssets = $filing.Cash+$filing.Marketable-$filing.Listen-$initialReserve+$portfolio-$RestrictedCash
$discountRate = $Treasury+$Premium

function RateAt ($curve, [int]$year) {
    $k = 1
    while ($curveKnots[$k] -lt $year) { $k++ }
    $a = $curveKnots[$k-1]
    $b = $curveKnots[$k]
    return ([decimal]$curve[$k-1]*($b-$year)+[decimal]$curve[$k]*($year-$a))/(100d*($b-$a))
}

function Build-Path ([string]$id, [decimal]$rate, [string]$mode='Base') {
    $discountFactor = 1d
    if ($id -eq 'E') {
        foreach ($year in 1..4) { $discountFactor /= 1d+$rate }
        $raw = (1.80d/$rate+5.00d-$financingFace-2.30d)*$discountFactor/$shares
        return [pscustomobject]@{Id=$id;Value=[math]::Max(0d,$raw);Raw=$raw}
    }
    $assumption = $Cases[$id]
    $debtFraction = $financingFraction
    if ($mode -eq 'NoBorrow') { $debtFraction=0d }
    $coupon = $assumption.DebtRate/100d
    $plant = $filing.PPE
    $patents = $filing.Intangible+$filing.Listen*0.35d
    $goodwill = $filing.Goodwill+$filing.Listen*0.65d
    $commission = $filing.CurrentCommissions+$filing.NoncurrentCommissions
    $priorWork = $startingWorking
    $debt = $financingFace
    $interest = $interest1
    $ownerBook = $capital+$filing.Listen-$debt
    $pv = 0d
    $lastBuckets = $Fy27Revenue.Clone()
    $constantNetAssets = $filing.OpLeaseAsset+$filing.OtherAssets-$filing.OpLeaseLiabs-
        ($filing.OtherLiabs-($filing.FinanceLeases-$Opening.FinanceCurrent))
    $rows = foreach ($yr in 1..10) {
        $money = @{}
        foreach ($key in $assumption.Vol.Keys) {
            $priceCurve = $CommonPrices[$key]
            if ($assumption.Price -and $assumption.Price.ContainsKey($key)) { $priceCurve = $assumption.Price[$key] }
            $multiplier = (1d+(RateAt $assumption.Vol[$key] $yr))*(1d+(RateAt $priceCurve $yr))
            if ($yr -eq 1) {
                if ($key -eq 'Braze') { $money[$key]=$Period1Braze; continue }
                if ($key -eq 'Cresta') { $money[$key]=$Period1Cresta; continue }
                $money[$key]=$lastBuckets[$key]*($weight+(1d-$weight)*$multiplier)
            } else { $money[$key]=$lastBuckets[$key]*$multiplier }
        }
        $rev = 0d
        foreach ($dollars in $money.Values) { $rev += $dollars }
        $cost = @{}
        foreach ($key in $assumption.Cost.Keys) { $cost[$key]=RateAt $assumption.Cost[$key] $yr }
        if ($id -eq 'B' -and $yr -ge 5) { $cost.Usage += $Revisions.UseCostB*($yr-4)/600d }
        $usage = $money.AppUsage+$money.DataUsage+$money.Cresta
        $professional=$money.Consulting
        $core=$rev-$usage-$professional
        $margin=1d-($core*$cost.Core+$usage*$cost.Usage+$professional*$cost.Services)/$rev-
            $cost.RD-$cost.SM-$cost.GA-$cost.Reorg
        $fixed = $mode -in @('OldFade','ExactFade') -and $yr -gt 5
        if ($fixed) {
            $margin=$fixedMargin
            $cost.Def=$fixedDeferral
            $cost.Capex=$fixedCapex
        }
        $ebit=$rev*$margin
        $liveInterest=$interest
        $net=$ebit-$liveInterest
        $tax=[math]::Max(0d,$net*$TaxRate[$yr-1]/100d-$TaxCredit[$yr-1])
        $net-=$tax
        $cap=$rev*$cost.Capex
        $deal=0d
        if ($yr -eq 1) { $deal=$filing.Braze+$filing.Cresta }
        $tech=$rev*$cost.Dev
        $addedFinite=0.55d*$tech+0.35d*$deal
        $depr=0.30d*($plant+$cap/2d)
        $amort=0.235d*($patents+$addedFinite/2d)
        if ($fixed) { $depr=$rev*$fixedDep; $amort=$rev*$fixedAmort }
        # An exact sensitivity reallocates an existing unamortized asset if needed.
        # The reallocation is noncash and holds group net investment to the chosen ratios.
        $reclass=0d
        if ($mode -eq 'ExactFade' -and $fixed) {
            $plantGap=[math]::Max(0d,$depr-$plant-$cap)
            $patentGap=[math]::Max(0d,$amort-$patents-$addedFinite)
            $reclass=$plantGap+$patentGap
            $plant+=$plantGap
            $patents+=$patentGap
            $goodwill-=$reclass
        }
        $depr=[math]::Min($depr,$plant+$cap)
        $amort=[math]::Min($amort,$patents+$addedFinite)
        $plant+=$cap-$depr
        $patents+=$addedFinite-$amort
        $goodwill+=$tech+$deal-$addedFinite
        $deferred=$rev*$cost.Def
        $newWork=$rev*($Opening.ReserveRate+0.143d+0.051d-0.154d)-$deferred
        $acquiredWC=0d
        if ($ApplyAcquisitionBridge -and $yr -eq 1) { $acquiredWC=$brazeAcquiredWC }
        $wc=$newWork-$priorWork-$acquiredWC
        # Purchase allocation offsets the working-capital liability assumed at close.
        $goodwill-=$acquiredWC
        $commissionAdded=$rev*$cost.Comm
        $netCommission=$commissionAdded-0.36d*($commission+$commissionAdded/2d)
        $commission+=$netCommission
        $other=$netCommission+$tech+$deal
        $reinvestment=$cap-$depr-$amort+$wc+$other
        $netBorrow=$debtFraction*$reinvestment
        $cash=$net-$reinvestment+$netBorrow
        $debt+=$netBorrow
        $ownerBook+=$net-$cash
        $interest+=$coupon*$netBorrow
        if ($debtRefinance.ContainsKey($yr)) {
            $coupons=$debtRefinance[$yr]
            for ($i=0;$i -lt $coupons.Count;$i+=2) { $interest+=$coupons[$i]*($coupon-$coupons[$i+1]) }
        }
        $discountFactor/=1d+$rate
        $pv+=$cash*$discountFactor
        $operatingCapital=$constantNetAssets+$newWork+$commission+$plant+$patents+$goodwill
        if ($yr -eq 5) {
            $fixedMargin=$margin
            $fixedDep=$depr/$rev
            $fixedAmort=$amort/$rev
            $fixedDeferral=$cost.Def
            $fixedCapex=$cost.Capex
        }
        [pscustomobject]@{
            Id=$id;P=$yr; Revenue=$rev; EBIT=$ebit; Margin=$margin; NetIncome=$net; Tax=$tax; Interest=$liveInterest
            DA=$depr+$amort; Capex=$cap; WC=$wc; WorkingWithCash=$newWork; Other=$other; Reinvestment=$reinvestment
            DebtAdded=$netBorrow; OwnerCash=$cash; Capital=$operatingCapital; Debt=$debt; Equity=$ownerBook
            BalanceError=$operatingCapital-$debt-$ownerBook; Reclass=$reclass
        }
        $lastBuckets=$money
        $priorWork=$newWork
    }
    $last=$rows[-1]
    $g=$Rates.Growth
    $return=$rate
    if ($assumption.Moat) { $return=[math]::Max($Rates.MoatReturn,$rate) }
    $terminalNOPAT=$last.EBIT*(1d+$g)*0.77d
    $terminalInvestment=$g*$terminalNOPAT/$return
    $terminalBorrow=$terminalInvestment*$debtFraction
    $terminalInterestAsModeled=$interest
    # Optional diagnostic, retaining opening debt and all net borrowing after year 10.
    $perpetuityInterestCorrection=($coupon*$terminalBorrow-$g*$interest)/$rate
    if ($UseSustainableInterest) { $interest+=$perpetuityInterestCorrection }
    $terminalNI=$terminalNOPAT-$interest*0.77d
    $terminalCash=$terminalNI-$terminalInvestment+$terminalBorrow
    $termPV=$terminalCash*$discountFactor/($rate-$g)
    $raw=($pv+$termPV+$excessAssets)/$shares
    return [pscustomobject]@{
        Id=$id;Value=[math]::Max(0d,$raw);Raw=$raw; Rows=$rows; R=$return; ExplicitPV=$pv; TerminalPV=$termPV
        TerminalNOPAT=$terminalNOPAT; TerminalNI=$terminalNI; TerminalInterest=$interest; TerminalInvestment=$terminalInvestment
        TerminalBorrow=$terminalBorrow; TerminalCash=$terminalCash; TerminalValue=$terminalCash/($rate-$g)
        TerminalInterestAdjustment=$perpetuityInterestCorrection
        TerminalCapital=$last.Capital+$terminalInvestment; TerminalDebt=$last.Debt+$terminalBorrow
        TerminalEquity=$last.Equity+$terminalInvestment-$terminalBorrow
    }
}

$baseline=foreach($key in $Probabilities.Keys){ Build-Path $key $discountRate }
$primary=foreach($result in $baseline){
    $id=$result.Id
    $lower=Build-Path $id ($discountRate-0.01d)
    $higher=Build-Path $id ($discountRate+0.01d)
    $unfunded=Build-Path $id $discountRate 'NoBorrow'
    $old=Build-Path $id $discountRate 'OldFade'
    $exact=Build-Path $id $discountRate 'ExactFade'
    $deficit=0d
    foreach($entry in $exact.Rows){$deficit+=$entry.Reclass}
    [pscustomobject]@{
        Id=$id;Probability=$Probabilities[$id];Value=$result.Value;Raw=$result.Raw;Minus100=$lower.Value
        Plus100=$higher.Value;NoBorrow=$unfunded.Value;OldFade=$old.Value;ExactFade=$exact.Value;FadeReclass=$deficit
    }
}
$periods=foreach($case in $baseline){if($case.Id -ne 'E'){$case.Rows}}
$valuation=$baseline | Select-Object * -ExcludeProperty Rows
$sum=0d; $weighted=0d; $printed=0d
foreach($item in $primary){
    $sum+=$item.Probability
    $weighted+=$item.Probability*$item.Value
    $printed+=$item.Probability*[decimal]::Round($item.Value,2)
}
if([math]::Abs($sum-1d) -gt 0.000000001d){throw 'Probability sum invalid.'}
if($periods.Count -ne 40){throw 'Expected exactly 40 annual balances.'}
foreach($record in $periods){if([math]::Abs($record.BalanceError) -gt 0.0000001d){throw 'Annual balance error.'}}
foreach($record in $baseline | Where-Object {$_.Id -ne 'E'}){
    if([math]::Abs($record.TerminalCapital-$record.TerminalDebt-$record.TerminalEquity) -gt 0.0000001d){throw 'Terminal balance error.'}
    if([math]::Abs($record.TerminalInvestment-$Rates.Growth*$record.TerminalNOPAT/$record.R) -gt 0.0000001d){throw 'Terminal investment error.'}
}
if (12.50d*0.08d -ne 1d -or (1.08d*1.08d) -ne 1.1664d) { throw 'Decimal validation failed.' }
if ($Export) {
    $suffix = ''
    if ($ApplyAcquisitionBridge) { $suffix='-corrected' }
    $periods|Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-annual$suffix.csv") -NoTypeInformation
    $valuation|Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-valuations$suffix.csv") -NoTypeInformation
    $primary|Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-sensitivities$suffix.csv") -NoTypeInformation
}
[pscustomobject]@{
    Discount=$discountRate;Shares=$shares;Capital=$capital;L=$financingFraction;Excess=$excessAssets
    GuideQ4=$q4mid;GuidedQ4EBIT=$year27*$filing.GuidanceOperatingMargin-$filing.EBITytd
    StubDays=$stubDays;FY28Days=$year1FY28Days;StubRevenue=$stubCashRevenue;Q3Annualized=$filing.Q3Revenue*4d
    Probability=$sum;Weighted=$weighted;WeightedPrint=[decimal]::Round($printed,2)
} | Format-List
$primary | Format-Table -AutoSize | Out-String -Width 235
$periods | Where-Object {$_.P -in 1,2,5,10} | Format-Table Id,P,Revenue,NetIncome,Reinvestment,Capital -AutoSize | Out-String -Width 190
$valuation | Format-Table Id,TerminalNOPAT,TerminalInvestment,TerminalInterestAdjustment,TerminalPV -AutoSize | Out-String -Width 190


