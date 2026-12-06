$ErrorActionPreference = 'Stop'

# Outside conventions used exclusively in these diagnostics. Dollar inputs are USD billions.
$morningstarShares = [decimal]1700/[decimal]92
$moneybaseRate = [decimal]0.10
$moneybaseGrowth = [decimal]0.03
$moneybaseShares = [decimal]1554/[decimal]86.28
$globlexShares = [decimal]2000/[decimal]111
$damodaranRate = [decimal]0.0974
$damodaranTerminalRate = [decimal]0.0913
$damodaranGrowth = [decimal]0.049
$damodaranReturn = [decimal]0.15
$damodaranTax = [decimal]0.25
$damodaranShares = [decimal]15.90184
$damodaranAwardClaim = [decimal]127.42725
$damodaranFailure = [decimal]0.10
$damodaranRecovery = [decimal]0.50
$damodaranSalesToCapitalEarly = [decimal]2.75
$damodaranSalesToCapitalLate = [decimal]3.00
# November 2026 trailing proxy for measuring the first year's sales increase.
$openingRevenueProxy = [decimal]33.242 + [decimal]6.50 + [decimal]7.20 + ([decimal]4.585-[decimal]2.545)/[decimal]3
$aardvarkDiscount = [decimal]0.12
$aardvarkMultiple = [decimal]30
$aardvarkTax = [decimal]0.21
$aardvarkCash = [decimal]80.8
$aardvarkAfterTaxInterest = [decimal]4
$aardvarkFutureDilution = [decimal]0.02
$aardvarkBaseShares = [decimal]18.013

if ([decimal]121 / (([decimal]1+[decimal]0.10)*([decimal]1+[decimal]0.10)) -ne [decimal]100) {
    throw 'Known discount check failed.'
}
. (Join-Path $PSScriptRoot '04-refute-valuation.ps1') | Out-Null

$cases = @{}
foreach ($id in $ids) { $cases[$id]=Build-Case $id $r $true $false $true $true $true }

function Get-WeightedValue([hashtable]$set) {
    [decimal]$value = 0
    foreach ($id in $ids) {
        $case = $cases[$id]
        if ($set.EarningsMultiple) {
            $yearFour=$case.Rows[3]
            $income=$yearFour.NetIncome
            if ($null -ne $set.EarningsTax) { $income=$yearFour.EBIT*([decimal]1-$set.EarningsTax) }
            $income+=$set.TreasuryIncome
            [decimal]$fourYearFactor=1
            for ($year=1; $year -le 4; $year++) { $fourYearFactor*=[decimal]1+$set.Rate }
            $earningsValue=$income*$set.EarningsMultiple/$fourYearFactor
            $equity=$earningsValue/([decimal]1+$set.FutureDilution)+$set.Cash
            $value += $probability[$id]*[math]::Max([decimal]0,$equity)/$set.Shares
            continue
        }
        $g = $inputs[$id].G
        if ($null -ne $set.Growth) { $g=$set.Growth }
        $costOfNewCapital = $r
        if ($id -eq 'A') { $costOfNewCapital=$workflowReturn }
        if ($null -ne $set.Return) { $costOfNewCapital=$set.Return }
        $pool = $taxState.Clone()
        [decimal]$discountFactor = 1
        [decimal]$annualPv = 0
        $previousSales=$openingRevenueProxy
        foreach ($row in $case.Rows) {
            $discountFactor *= [decimal]1+$set.Rate
            $pretax=$row.NetIncome+$row.Tax
            if ($set.FirmCash) { $pretax=$row.EBIT }
            $modeledTax=Measure-Tax $pretax $row.Sales $row.Year $pool $true $true
            $cashFlow=$row.OwnerCF
            if ($set.FirmCash) {
                $netInvestment=$row.NetIncome+$row.Borrowing-$row.OwnerCF
                if ($set.SalesToCapital) {
                    $turnover=$damodaranSalesToCapitalEarly
                    if ($row.Year -gt 5) { $turnover=$damodaranSalesToCapitalLate }
                    $netInvestment=($row.Sales-$previousSales)/$turnover
                }
                $cashFlow=$row.EBIT-$modeledTax-$netInvestment
            }
            $annualPv += $cashFlow/$discountFactor
            $previousSales=$row.Sales
        }
        $final=$case.Rows[-1]
        $nextSales=$final.Sales*([decimal]1+$g)
        $nextEbit=$final.EBIT*([decimal]1+$g)
        $nextPretax=$nextEbit
        $shareFinanced=$l
        $openingDebtCharge=[decimal]0
        if ($set.FirmCash) {
            $shareFinanced=[decimal]0
            $openingDebtCharge=$forecastOpening.Debt
        } else {
            $nextPretax-=$final.Debt*$inputs[$id].Rate
        }
        $normalizedTax=[math]::Max($nextSales*$cashTaxRate,$nextPretax*$set.Tax)
        $netInvestment=$g/$costOfNewCapital*$nextEbit*([decimal]1-$set.Tax)
        $nextCash=$nextPretax-$normalizedTax-$netInvestment*([decimal]1-$shareFinanced)
        $terminalPv=$nextCash/($set.TerminalRate-$g)/$discountFactor
        $shieldPv=[decimal]0
        $futureTaxable=$nextPretax
        $futureSales=$nextSales
        for ($period=11; $period -le 110 -and $futureTaxable -gt 0; $period++) {
            if ($pool.FederalNol+$pool.NewNol+$pool.StateNol+$pool.FedCredit+$pool.StateCredit -le [decimal]0.00000001) { break }
            $discountFactor *= [decimal]1+$set.TerminalRate
            # Finite relief uses the existing modeled statutory tax basis for both bills.
            $normal=[math]::Max($futureSales*$cashTaxRate,$futureTaxable*($firstTax+$secondTax))
            $actual=Measure-Tax $futureTaxable $futureSales $period $pool $true $true
            $shieldPv+=($normal-$actual)/$discountFactor
            $futureTaxable*=[decimal]1+$g
            $futureSales*=[decimal]1+$g
        }
        $operatingValue=$annualPv+$terminalPv+$shieldPv
        $weight=$probability[$id]
        if ($null -ne $set.FailureProbability) {
            $operatingValue *= [decimal]1-$set.FailureProbability*([decimal]1-$set.FailureRecovery)
            $weight /= [decimal]1-$probability.E
        }
        $equity=$operatingValue+$set.Cash-$openingDebtCharge-$set.Options
        $value += $weight*[math]::Max([decimal]0,$equity)/$set.Shares
    }
    return $value
}

$starting=@{ FirmCash=$false; Rate=$r; TerminalRate=$r; Shares=$shares; Cash=$excess;
    Return=$null; Growth=$null; Tax=($firstTax+$secondTax); Options=[decimal]0;
    SalesToCapital=$false;
    FailureProbability=$null; FailureRecovery=$null;
    EarningsMultiple=$null; EarningsTax=$null; TreasuryIncome=[decimal]0; FutureDilution=[decimal]0 }
$base = Get-WeightedValue $starting
[decimal]$verified=0
foreach ($id in $ids) { $verified += $probability[$id]*$cases[$id].PerShare }
if ([math]::Abs($base-$verified) -gt [decimal]0.000000001) { throw 'Refute weighted value check failed.' }

$walks=[ordered]@{
    Morningstar=@(
        @{ Label='Firm cash flow with opening financing debt deduction'; Change=@{FirmCash=$true} }
        @{ Label='Perpetual return on new capital at discount rate'; Change=@{Return=$r} }
        @{ Label='Approximate implied denominator, 1700/92'; Change=@{Shares=$morningstarShares} }
    )
    Moneybase=@(
        @{ Label='Firm cash flow with opening financing debt deduction'; Change=@{FirmCash=$true} }
        @{ Label='10% WACC with existing returns held'; Change=@{Rate=$moneybaseRate;TerminalRate=$moneybaseRate} }
        @{ Label='3% perpetual growth'; Change=@{Growth=$moneybaseGrowth} }
        @{ Label='Approximate implied denominator, 1554/86.28'; Change=@{Shares=$moneybaseShares} }
    )
    Globlex=@(
        @{ Label='Approximate implied denominator, 2000/111'; Change=@{Shares=$globlexShares} }
    )
    Damodaran=@(
        @{ Label='Firm cash flow with opening financing debt deduction'; Change=@{FirmCash=$true} }
        @{ Label='9.74% explicit discount rate'; Change=@{Rate=$damodaranRate} }
        @{ Label='9.13% terminal discount rate'; Change=@{TerminalRate=$damodaranTerminalRate} }
        @{ Label='Forecast net reinvestment using 2.75x then 3x incremental sales to capital'; Change=@{SalesToCapital=$true} }
        @{ Label='4.90% perpetual growth'; Change=@{Growth=$damodaranGrowth} }
        @{ Label='15% perpetual new-capital return'; Change=@{Return=$damodaranReturn} }
        @{ Label='25% normalized terminal tax'; Change=@{Tax=$damodaranTax} }
        @{ Label='10% failure risk with 50% recovery of operating value'; Change=@{FailureProbability=$damodaranFailure;FailureRecovery=$damodaranRecovery} }
        @{ Label='Options valued separately alongside paired basic share count'; Change=@{Options=$damodaranAwardClaim;Shares=$damodaranShares} }
    )
    Aardvark=@(
        @{ Label='12% discount rate'; Change=@{Rate=$aardvarkDiscount;TerminalRate=$aardvarkDiscount} }
        @{ Label='Discount 30 times period-four earnings, replacing the owner cash flow forecast and perpetuity'; Change=@{EarningsMultiple=$aardvarkMultiple} }
        @{ Label='Use 21% normalized tax on operating earnings'; Change=@{EarningsTax=$aardvarkTax} }
        @{ Label='Add 4 billion of after-tax interest to period-four earnings'; Change=@{TreasuryIncome=$aardvarkAfterTaxInterest} }
        @{ Label='Use preliminary net incremental IPO cash in equity bridge'; Change=@{Cash=$aardvarkCash} }
        @{ Label='Use preliminary fully diluted share denominator'; Change=@{Shares=$aardvarkBaseShares} }
        @{ Label='Apply 2% future public-benefit dilution to pre-raise earnings value'; Change=@{FutureDilution=$aardvarkFutureDilution} }
    )
}

$rows = foreach ($source in $walks.Keys) {
    $set=$starting.Clone()
    $previous=$base
    foreach ($step in $walks[$source]) {
        foreach ($key in $step.Change.Keys) { $set[$key]=$step.Change[$key] }
        $after=Get-WeightedValue $set
        [pscustomobject]@{ Source=$source; Convention=$step.Label; PerShareEffect=$after-$previous; RunningValue=$after }
        $previous=$after
    }
}
$rows | ConvertTo-Csv -NoTypeInformation
