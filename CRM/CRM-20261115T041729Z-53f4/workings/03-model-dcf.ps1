# Salesforce (CRM) stage 03 model: outcome DCFs and reproducing tables.
# All currency inputs and outputs are USD millions except per-share values.
# Percentages are decimals. Discount factors use repeated [decimal] multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([object]$x) { return [decimal]$x }
function A([decimal]$x) { if ($x -lt (D '0')) { return -$x } else { return $x } }
function F([decimal]$x, [int]$n = 1) { return $x.ToString("N$n", [Globalization.CultureInfo]::InvariantCulture) }
function P([decimal]$x, [int]$n = 1) { return ($x * 100).ToString("N$n", [Globalization.CultureInfo]::InvariantCulture) + '%' }

# Common inputs
$ValuationDate = [datetime]'2026-11-14'
$Treasury10Y = D '0.0515'       # U.S. Treasury, 2026-11-13
$ImpliedERP = D '0.0441'        # Damodaran, 2026-11-01, TTM adjusted payout
$Hurdle = $Treasury10Y + $ImpliedERP
$Shares = D '789.64'

# July 31, 2026 balance sheet and research-stage operating-cash judgment.
$Debt = D '39288'
$Equity = D '38378'
$CashAndMarketable = D '11403'
$StrategicInvestments = D '11324'
$MinimumOperatingCash = D '6000'
$JulyExcessAssets = ($CashAndMarketable - $MinimumOperatingCash) + $StrategicInvestments
$JulyInvestedCapital = $Debt + $Equity - $JulyExcessAssets
$Leverage = $Debt / $JulyInvestedCapital

# Contentful ($1.5bn) and Fin ($3.6bn) closed after July 31 but before valuation.
# In the absence of a later filed balance sheet, deduct their stated cash prices from
# excess cash and add the same amount to opening operating invested capital.
$PostBalanceClosedDeals = D '5100'
$ExcessAssets = $JulyExcessAssets - $PostBalanceClosedDeals
$OpeningInvestedCapital = $JulyInvestedCapital + $PostBalanceClosedDeals

# Period-one timing bridge. P1 is 2026-11-15 through 2027-11-14.
$FY27RevenueMid = D '46250'
$FY27H1Revenue = D '22478'
$FY27Q3RevenueMid = D '11460'
$FY27Q4Implied = $FY27RevenueMid - $FY27H1Revenue - $FY27Q3RevenueMid
$Q4FutureDays = D '78'
$Q4Days = D '92'
$FY28DaysInP1 = D '287'
$YearDays = D '365'
$BrazeCashPrice = D '5660'      # signed, expected to close in fiscal FY28

# Opening-debt interest rate: latest quarterly interest expense annualized divided by debt.
# Later rates reflect refinancing low-coupon 2028-31 maturities near current issuance costs.
$InterestRates = @((D '0.04816'),(D '0.052'),(D '0.053'),(D '0.054'),(D '0.055'),(D '0.055'),(D '0.055'),(D '0.055'),(D '0.055'),(D '0.055'))

function New-Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability, [decimal]$FY28Growth,
        [decimal[]]$Growth, [decimal[]]$OrganicGrowth, [decimal[]]$AcquiredGrowth,
        [decimal[]]$ServiceMix, [decimal[]]$OpMargin, [decimal[]]$DA,
        [decimal[]]$Capex, [decimal[]]$WC, [decimal[]]$Other,
        [decimal[]]$Tax, [decimal]$TerminalGrowth, [decimal]$TerminalROIC,
        [decimal]$TerminalMargin, [decimal]$TerminalDA, [decimal]$TerminalCapex,
        [decimal]$TerminalWC
    )
    return [ordered]@{
        Id=$Id; Name=$Name; Probability=$Probability; FY28Growth=$FY28Growth;
        Growth=$Growth; OrganicGrowth=$OrganicGrowth; AcquiredGrowth=$AcquiredGrowth;
        ServiceMix=$ServiceMix; OpMargin=$OpMargin; DA=$DA; Capex=$Capex; WC=$WC;
        Other=$Other; Tax=$Tax; TerminalGrowth=$TerminalGrowth; TerminalROIC=$TerminalROIC;
        TerminalMargin=$TerminalMargin; TerminalDA=$TerminalDA;
        TerminalCapex=$TerminalCapex; TerminalWC=$TerminalWC
    }
}

$Tax223 = @((D '.223')) * 10

$Outcomes = @(
    (New-Outcome -Id 'W1' -Name 'Agentic Platform' -Probability (D '.27') -FY28Growth (D '.125') `
      -Growth @((D '.125'),(D '.13'),(D '.125'),(D '.12'),(D '.115'),(D '.10'),(D '.09'),(D '.075'),(D '.06'),(D '.055')) `
      -OrganicGrowth @((D '.105'),(D '.115'),(D '.11'),(D '.105'),(D '.10'),(D '.09'),(D '.08'),(D '.065'),(D '.055'),(D '.05')) `
      -AcquiredGrowth @((D '.02'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.01'),(D '.01'),(D '.01'),(D '.005'),(D '.005')) `
      -ServiceMix @((D '.046'),(D '.045'),(D '.044'),(D '.043'),(D '.042'),(D '.040'),(D '.039'),(D '.037'),(D '.036'),(D '.035')) `
      -OpMargin @((D '.22'),(D '.23'),(D '.24'),(D '.25'),(D '.26'),(D '.265'),(D '.27'),(D '.27'),(D '.27'),(D '.27')) `
      -DA @((D '.095'),(D '.085'),(D '.075'),(D '.065'),(D '.055'),(D '.045'),(D '.040'),(D '.035'),(D '.030'),(D '.025')) `
      -Capex @((D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015')) `
      -WC @((D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
      -Other @((D '.015'),(D '.020'),(D '.020'),(D '.022'),(D '.025'),(D '.030'),(D '.035'),(D '.040'),(D '.046'),(D '.050')) `
      -Tax $Tax223 -TerminalGrowth (D '.04') -TerminalROIC (D '.20') -TerminalMargin (D '.27') -TerminalDA (D '.025') -TerminalCapex (D '.015') -TerminalWC (D '0')),

    (New-Outcome -Id 'W2' -Name 'Installed Harvest' -Probability (D '.45') -FY28Growth (D '.065') `
      -Growth @((D '.065'),(D '.07'),(D '.065'),(D '.06'),(D '.055'),(D '.05'),(D '.048'),(D '.045'),(D '.042'),(D '.04')) `
      -OrganicGrowth @((D '.045'),(D '.055'),(D '.05'),(D '.045'),(D '.04'),(D '.04'),(D '.038'),(D '.035'),(D '.032'),(D '.03')) `
      -AcquiredGrowth @((D '.02'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.01'),(D '.01'),(D '.01'),(D '.01'),(D '.01')) `
      -ServiceMix @((D '.047'),(D '.046'),(D '.045'),(D '.045'),(D '.044'),(D '.043'),(D '.042'),(D '.041'),(D '.040'),(D '.040')) `
      -OpMargin @((D '.21'),(D '.215'),(D '.22'),(D '.225'),(D '.23'),(D '.23'),(D '.23'),(D '.23'),(D '.23'),(D '.23')) `
      -DA @((D '.095'),(D '.090'),(D '.080'),(D '.070'),(D '.060'),(D '.050'),(D '.045'),(D '.040'),(D '.035'),(D '.030')) `
      -Capex @((D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015')) `
      -WC @((D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
      -Other @((D '.015'),(D '.025'),(D '.025'),(D '.028'),(D '.030'),(D '.035'),(D '.040'),(D '.045'),(D '.050'),(D '.054')) `
      -Tax $Tax223 -TerminalGrowth (D '.035') -TerminalROIC (D '.15') -TerminalMargin (D '.23') -TerminalDA (D '.030') -TerminalCapex (D '.015') -TerminalWC (D '0')),

    (New-Outcome -Id 'W3' -Name 'Acquisition Treadmill' -Probability (D '.20') -FY28Growth (D '.08') `
      -Growth @((D '.08'),(D '.08'),(D '.08'),(D '.075'),(D '.07'),(D '.065'),(D '.06'),(D '.055'),(D '.045'),(D '.04')) `
      -OrganicGrowth @((D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.015'),(D '.01'),(D '.01'),(D '.005'),(D '0')) `
      -AcquiredGrowth @((D '.06'),(D '.06'),(D '.06'),(D '.055'),(D '.05'),(D '.05'),(D '.05'),(D '.045'),(D '.04'),(D '.04')) `
      -ServiceMix @((D '.048'),(D '.048'),(D '.048'),(D '.047'),(D '.047'),(D '.046'),(D '.046'),(D '.045'),(D '.045'),(D '.045')) `
      -OpMargin @((D '.18'),(D '.18'),(D '.185'),(D '.19'),(D '.195'),(D '.20'),(D '.20'),(D '.20'),(D '.20'),(D '.20')) `
      -DA @((D '.105'),(D '.105'),(D '.100'),(D '.095'),(D '.090'),(D '.085'),(D '.080'),(D '.075'),(D '.070'),(D '.060')) `
      -Capex @((D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015')) `
      -WC @((D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
      -Other @((D '.015'),(D '.075'),(D '.075'),(D '.080'),(D '.080'),(D '.085'),(D '.085'),(D '.090'),(D '.092'),(D '.095')) `
      -Tax (@((D '.235')) * 10) -TerminalGrowth (D '.03') -TerminalROIC (D '.09') -TerminalMargin (D '.20') -TerminalDA (D '.060') -TerminalCapex (D '.015') -TerminalWC (D '0')),

    (New-Outcome -Id 'W4' -Name 'Workflow Displacement' -Probability (D '.08') -FY28Growth (D '-.015') `
      -Growth @((D '-.015'),(D '-.02'),(D '-.03'),(D '-.04'),(D '-.045'),(D '-.05'),(D '-.045'),(D '-.035'),(D '-.02'),(D '-.01')) `
      -OrganicGrowth @((D '-.035'),(D '-.04'),(D '-.04'),(D '-.045'),(D '-.05'),(D '-.05'),(D '-.045'),(D '-.035'),(D '-.02'),(D '-.01')) `
      -AcquiredGrowth @((D '.02'),(D '.02'),(D '.01'),(D '.005'),(D '.005'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
      -ServiceMix @((D '.050'),(D '.050'),(D '.050'),(D '.049'),(D '.048'),(D '.047'),(D '.046'),(D '.045'),(D '.045'),(D '.045')) `
      -OpMargin @((D '.14'),(D '.12'),(D '.10'),(D '.09'),(D '.08'),(D '.07'),(D '.06'),(D '.06'),(D '.06'),(D '.06')) `
      -DA @((D '.095'),(D '.090'),(D '.080'),(D '.070'),(D '.060'),(D '.050'),(D '.045'),(D '.040'),(D '.035'),(D '.030')) `
      -Capex @((D '.014'),(D '.014'),(D '.014'),(D '.013'),(D '.013'),(D '.013'),(D '.012'),(D '.012'),(D '.012'),(D '.012')) `
      -WC @((D '.020'),(D '.020'),(D '.015'),(D '.010'),(D '.005'),(D '.005'),(D '0'),(D '0'),(D '0'),(D '0')) `
      -Other @((D '.005'),(D '.005'),(D '.007'),(D '.010'),(D '.012'),(D '.015'),(D '.015'),(D '.017'),(D '.020'),(D '.021')) `
      -Tax $Tax223 -TerminalGrowth (D '.005') -TerminalROIC (D '.05') -TerminalMargin (D '.06') -TerminalDA (D '.030') -TerminalCapex (D '.012') -TerminalWC (D '0'))
)

function Discount-Factor([decimal]$rate, [int]$period) {
    $factor = D '1'
    1..$period | ForEach-Object { $factor = $factor * ((D '1') + $rate) }
    return $factor
}

function Run-Outcome([hashtable]$o) {
    $rows = @()
    $fy28Revenue = $FY27RevenueMid * ((D '1') + $o.FY28Growth)
    $p1Revenue = $FY27Q4Implied * $Q4FutureDays / $Q4Days + $fy28Revenue * $FY28DaysInP1 / $YearDays
    $openingIC = $OpeningInvestedCapital
    $openingDebt = $Debt
    $revenue = D '0'
    $sumPV = D '0'
    $discount = D '1'

    for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        if ($i -eq 0) { $revenue = $p1Revenue } else { $revenue = $revenue * ((D '1') + $o.Growth[$i]) }
        $service = $revenue * $o.ServiceMix[$i]
        $subscription = $revenue - $service
        $opIncome = $revenue * $o.OpMargin[$i]
        $interest = $openingDebt * $InterestRates[$i]
        $preTax = $opIncome - $interest
        $taxProvision = $preTax * $o.Tax[$i]
        $netIncome = $preTax - $taxProvision
        $da = $revenue * $o.DA[$i]
        $capex = $revenue * $o.Capex[$i]
        $wc = $revenue * $o.WC[$i]
        $other = $revenue * $o.Other[$i]
        if ($i -eq 0) { $other = $other + $BrazeCashPrice }
        $netInvestment = $capex - $da + $wc + $other
        $netBorrowing = $Leverage * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wc - $other + $netBorrowing
        $closingIC = $openingIC + $netInvestment
        $closingDebt = $openingDebt + $netBorrowing
        $discount = $discount * ((D '1') + $Hurdle)
        $pv = $ownerCash / $discount
        $sumPV += $pv
        $endDate = $ValuationDate.AddYears($period).ToString('yyyy-MM-dd')
        $rows += [pscustomobject]@{
            Period=$period; EndDate=$endDate; Subscription=$subscription; Services=$service;
            Revenue=$revenue; Growth=$o.Growth[$i]; OrganicGrowth=$o.OrganicGrowth[$i];
            AcquiredGrowth=$o.AcquiredGrowth[$i]; OpMargin=$o.OpMargin[$i]; OpIncome=$opIncome;
            Interest=$interest; TaxRate=$o.Tax[$i]; Tax=$taxProvision; NetIncome=$netIncome;
            DA=$da; Capex=$capex; WC=$wc; Other=$other; NetInvestment=$netInvestment;
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OpeningIC=$openingIC;
            ClosingIC=$closingIC; OpeningDebt=$openingDebt; ClosingDebt=$closingDebt;
            Discount=$discount; PV=$pv
        }
        $openingIC = $closingIC
        $openingDebt = $closingDebt
    }

    $last = $rows[-1]
    $rev11 = $last.Revenue * ((D '1') + $o.TerminalGrowth)
    $opIncome11 = $rev11 * $o.TerminalMargin
    $interest11 = $last.ClosingDebt * $InterestRates[-1]
    $preTax11 = $opIncome11 - $interest11
    $tax11 = $preTax11 * $o.Tax[-1]
    $netIncome11 = $preTax11 - $tax11
    $nopat11 = $opIncome11 * ((D '1') - $o.Tax[-1])
    $nopat10 = $last.OpIncome * ((D '1') - $last.TaxRate)
    $reinvestmentRate = $o.TerminalGrowth / $o.TerminalROIC
    # Investment during the continuing year is measured against opening (period-10)
    # NOPAT, so g / reinvestment rate equals change in NOPAT / change in invested capital.
    $netInvestment11 = $nopat10 * $reinvestmentRate
    $da11 = $rev11 * $o.TerminalDA
    $capex11 = $rev11 * $o.TerminalCapex
    $wc11 = $rev11 * $o.TerminalWC
    $other11 = $netInvestment11 - $capex11 + $da11 - $wc11
    $netBorrow11 = $Leverage * $netInvestment11
    $ownerCash11 = $netIncome11 + $da11 - $capex11 - $wc11 - $other11 + $netBorrow11
    $terminalValue = $ownerCash11 / ($Hurdle - $o.TerminalGrowth)
    $pvTerminal = $terminalValue / $last.Discount
    $equityValue = $sumPV + $pvTerminal + $ExcessAssets
    $unfloored = $equityValue / $Shares
    if ($unfloored -lt (D '0')) { $perShare = D '0' } else { $perShare = $unfloored }

    $balanceRONIC = ($nopat11 - $nopat10) / $netInvestment11
    $ownerMargin11 = $ownerCash11 / $rev11

    $sumPVNoBorrow = D '0'
    foreach ($row in $rows) { $sumPVNoBorrow += ($row.OwnerCash - $row.NetBorrowing) / $row.Discount }
    $tvNoBorrow = ($ownerCash11 - $netBorrow11) / ($Hurdle - $o.TerminalGrowth)
    $valueNoBorrow = ($sumPVNoBorrow + $tvNoBorrow / $last.Discount + $ExcessAssets) / $Shares

    function Rate-Value([decimal]$rate) {
        $v = D '0'
        foreach ($row in $rows) { $v += $row.OwnerCash / (Discount-Factor $rate $row.Period) }
        $v += ($ownerCash11 / ($rate - $o.TerminalGrowth)) / (Discount-Factor $rate 10)
        return ($v + $ExcessAssets) / $Shares
    }
    $rateMinus = Rate-Value ($Hurdle - (D '.01'))
    $ratePlus = Rate-Value ($Hurdle + (D '.01'))

    # Pre-fade sensitivity: apply period-8 growth and operating/reinvestment ratios to
    # period-10 revenue for the continuing year, holding those ratios thereafter.
    $pfIndex = 7
    $pfGrowth = $o.Growth[$pfIndex]
    $pfRevenue = $last.Revenue * ((D '1') + $pfGrowth)
    $pfOpIncome = $pfRevenue * $o.OpMargin[$pfIndex]
    $pfInterest = $last.ClosingDebt * $InterestRates[-1]
    $pfPreTax = $pfOpIncome - $pfInterest
    $pfNetIncome = $pfPreTax * ((D '1') - $o.Tax[$pfIndex])
    $pfDA = $pfRevenue * $o.DA[$pfIndex]
    $pfCapex = $pfRevenue * $o.Capex[$pfIndex]
    $pfWC = $pfRevenue * $o.WC[$pfIndex]
    $pfOther = $pfRevenue * $o.Other[$pfIndex]
    $pfNetInvestment = $pfCapex - $pfDA + $pfWC + $pfOther
    $pfBorrowing = $Leverage * $pfNetInvestment
    $pfOwnerCash = $pfNetIncome + $pfDA - $pfCapex - $pfWC - $pfOther + $pfBorrowing
    $pfTV = $pfOwnerCash / ($Hurdle - $pfGrowth)
    $pfPerShare = ($sumPV + $pfTV / $last.Discount + $ExcessAssets) / $Shares

    return [ordered]@{
        Outcome=$o; Rows=$rows; Terminal=[pscustomobject]@{
            Revenue=$rev11; OpMargin=$o.TerminalMargin; OpIncome=$opIncome11;
            Interest=$interest11; TaxRate=$o.Tax[-1]; NetIncome=$netIncome11; NOPAT=$nopat11;
            DA=$da11; Capex=$capex11; WC=$wc11; Other=$other11;
            NetInvestment=$netInvestment11; NetBorrowing=$netBorrow11; OwnerCash=$ownerCash11;
            OwnerMargin=$ownerMargin11; ReinvestmentRate=$reinvestmentRate;
            FormulaRONIC=($o.TerminalGrowth/$reinvestmentRate); BalanceRONIC=$balanceRONIC;
            ClosingIC=($last.ClosingIC+$netInvestment11); ClosingDebt=($last.ClosingDebt+$netBorrow11)
        }; SumPV=$sumPV; TerminalValue=$terminalValue; PVTerminal=$pvTerminal;
        EquityValue=$equityValue; Unfloored=$unfloored; PerShare=$perShare;
        NoBorrowPerShare=$valueNoBorrow; RateMinus=$rateMinus; RatePlus=$ratePlus;
        PreFadePerShare=$pfPerShare; PreFadeGrowth=$pfGrowth
    }
}

$Results = @()
foreach ($outcome in $Outcomes) { $Results += (Run-Outcome $outcome) }

"CONSTANTS"
"r=$(P $Hurdle 2) treasury=$(P $Treasury10Y 2) erp=$(P $ImpliedERP 2) shares=$(F $Shares 2)"
"JulyExcess=$(F $JulyExcessAssets 1) ValuationExcess=$(F $ExcessAssets 1) JulyIC=$(F $JulyInvestedCapital 1) OpeningIC=$(F $OpeningInvestedCapital 1) L=$(P $Leverage 4)"
"FY27Q4Implied=$(F $FY27Q4Implied 1)"

foreach ($result in $Results) {
    $o = $result.Outcome
    "`n$($o.Id) $($o.Name) OPERATING"
    "P|End|Sub|Services|Revenue|Growth|Organic|Acquired|OpMargin|OpIncome|Interest|TaxRate|Tax|NetIncome"
    foreach ($x in $result.Rows) {
        "$($x.Period)|$($x.EndDate)|$(F $x.Subscription)|$(F $x.Services)|$(F $x.Revenue)|$(P $x.Growth)|$(P $x.OrganicGrowth)|$(P $x.AcquiredGrowth)|$(P $x.OpMargin)|$(F $x.OpIncome)|$(F $x.Interest)|$(P $x.TaxRate)|$(F $x.Tax)|$(F $x.NetIncome)"
    }
    "$($o.Id) CASH_AND_BALANCE"
    "P|DA|Capex|WCInv|OtherInv|NetInv|NetBorrow|OwnerCash|CloseIC|CloseDebt|Discount|PV"
    foreach ($x in $result.Rows) {
        "$($x.Period)|$(F $x.DA)|$(F $x.Capex)|$(F $x.WC)|$(F $x.Other)|$(F $x.NetInvestment)|$(F $x.NetBorrowing)|$(F $x.OwnerCash)|$(F $x.ClosingIC)|$(F $x.ClosingDebt)|$(F $x.Discount 5)|$(F $x.PV)"
    }
    $t = $result.Terminal
    "$($o.Id) TERMINAL revenue=$(F $t.Revenue) margin=$(P $t.OpMargin) NI=$(F $t.NetIncome) DA=$(F $t.DA) capex=$(F $t.Capex) WC=$(F $t.WC) other=$(F $t.Other) netinv=$(F $t.NetInvestment) netborrow=$(F $t.NetBorrowing) OCF=$(F $t.OwnerCash) OCFmargin=$(P $t.OwnerMargin) reinvest=$(P $t.ReinvestmentRate) RONICformula=$(P $t.FormulaRONIC) RONICbalance=$(P $t.BalanceRONIC)"
    "$($o.Id) VALUE PV10=$(F $result.SumPV) TV=$(F $result.TerminalValue) PVTV=$(F $result.PVTerminal) equity=$(F $result.EquityValue) unfloored=$(F $result.Unfloored 2) perShare=$(F $result.PerShare 2) noBorrow=$(F $result.NoBorrowPerShare 2) r-100=$(F $result.RateMinus 2) r+100=$(F $result.RatePlus 2) prefade_g=$(P $result.PreFadeGrowth) prefade=$(F $result.PreFadePerShare 2)"
}

$weighted = D '0'
foreach ($result in $Results) { $weighted += $result.Outcome.Probability * $result.PerShare }
$probSum = D '0'
foreach ($outcome in $Outcomes) { $probSum += $outcome.Probability }

# Reproducibility checks: fail the run if a statement, bridge, balance roll or
# terminal-return identity does not reconcile to less than $0.000001 million.
$tol = D '0.000001'
$compoundTest = (D '1')
1..2 | ForEach-Object { $compoundTest = $compoundTest * ((D '1') + (D '.10')) }
if ($compoundTest -ne (D '1.21')) { throw 'Decimal compounding test failed.' }
if ($probSum -ne (D '1')) { throw 'Outcome probabilities do not sum to one.' }
foreach ($result in $Results) {
    foreach ($row in $result.Rows) {
        if ((A (($row.Subscription + $row.Services) - $row.Revenue)) -gt $tol) { throw "$($result.Outcome.Id) revenue identity failed." }
        if ((A (($row.OpIncome - $row.Interest - $row.Tax) - $row.NetIncome)) -gt $tol) { throw "$($result.Outcome.Id) income identity failed." }
        $bridge = $row.NetIncome + $row.DA - $row.Capex - $row.WC - $row.Other + $row.NetBorrowing
        if ((A ($bridge - $row.OwnerCash)) -gt $tol) { throw "$($result.Outcome.Id) owner-cash bridge failed." }
        if ((A (($row.OpeningIC + $row.NetInvestment) - $row.ClosingIC)) -gt $tol) { throw "$($result.Outcome.Id) invested-capital roll failed." }
        if ((A (($row.OpeningDebt + $row.NetBorrowing) - $row.ClosingDebt)) -gt $tol) { throw "$($result.Outcome.Id) debt roll failed." }
    }
    if ((A ($result.Terminal.FormulaRONIC - $result.Terminal.BalanceRONIC)) -gt $tol) { throw "$($result.Outcome.Id) terminal RONIC identity failed." }
}

"`nWEIGHTED=$(F $weighted 2) PROBSUM=$(F $probSum 9)"
"AUDIT=PASS decimal_compound=$(F $compoundTest 2) identities_tolerance=$(F $tol 6)"
