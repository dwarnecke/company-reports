param(
    [ValidateSet('Initial','Final')][string]$Version = 'Final',
    [ValidateSet('Summary','Schedules','Screen','All')][string]$Output = 'All'
)

$ErrorActionPreference = 'Stop'
$treasury = [decimal]0.0508
$premium = [decimal]0.0462
$discountRate = $treasury + $premium
$shares = [decimal]384.045881
$excessAssets = [decimal]0
$financingDebt = [decimal]0
$financingInterestRate = [decimal]0
$openingCommonEquity = [decimal]2363
$debtShare = $financingDebt / ($openingCommonEquity + $financingDebt)
$taxBasis = [decimal]59
$minimumTax = [decimal]40
$at1Coupon = [decimal]23
$unmodeledQuarterShare = [decimal]27 / 92
$q4Prior = @{
    GMV=43600; Revenue=1057; Merchant=661; Consumer=106; Subscription=43; Advertising=50
    LoanInterest=157; LiquidityInterest=26; LoanSales=14
    Processing=282; Credit=203; Funding=143; Tech=114; Sales=94; Service=48; Admin=63
    DA=22; SBC=39; Capex=11; Tax=18; Noncommon=6
}
$baseBalance = [ordered]@{
    Liquidity=6332; Loans=10001; BankOther=518; Trade=522; Productive=347; Goodwill=659
    OtherAssets=560; BankDebt=1728; Accrual=484; Merchants=1007; OtherLiab=393
    Deposits=12733; Noncommon=231; Common=2363
}
$parameters = [ordered]@{
    MerchantYield = [decimal]0
    CreditScale = [decimal]1
    OverheadScale = [decimal]1
    PurchaseScale = [decimal]1
    DepositRate = [decimal]0.0255
    ProcessingShift = [decimal]0
    RetentionShift = [decimal]0
    LoanSaleShift = [decimal]0
    PaidScale = [decimal]1
    TerminalGrowth = [decimal]0.0325
    TerminalReturn = [decimal]0.125
    CET1 = [decimal]0.165
    CapexShift = [decimal]0
    DASHift = [decimal]0
    WorkingCapitalScale = [decimal]1
    CashTaxRate = [decimal]0.23
    AwardNet = [decimal]346.437
}
$ranges = [ordered]@{
    MerchantYield=@(-0.0015,0.0012)
    CreditScale=@(0.84,1.18)
    OverheadScale=@(0.87,1.18)
    PurchaseScale=@(0.86,1.18)
    DepositRate=@(0.022,0.036)
    ProcessingShift=@(-0.0006,0.0008)
    RetentionShift=@(-0.12,0.10)
    LoanSaleShift=@(-0.009,0.004)
    PaidScale=@(0.65,1.35)
    TerminalGrowth=@(0.025,0.0375)
    TerminalReturn=@(0.105,0.145)
    CET1=@(0.14,0.195)
    CapexShift=@(-0.003,0.003)
    DASHift=@(-0.002,0.003)
    WorkingCapitalScale=@(0.8,1.25)
    CashTaxRate=@(0.206,0.26)
    AwardNet=@(0,750)
}
$awardInYear = 4
$resolutionInYear = 3
$liquidation = @{
    LiquidHaircut=[decimal]0.04; LoanHaircut=[decimal]0.13; OtherHaircut=[decimal]0.20
    Workout=[decimal]260; NetCourtToEstate=[decimal]150
}
$phase = @(0, 0.14, 0.29, 0.43, 0.57, 0.71, 0.86, 1, 1, 1)
$creditStress = @(0, 0, 0.0025, 0.0017, 0.0004, 0.00045, 0.00055, 0.00055, 0.00055, 0.00055)
$fundingStress = @(0, 0, 0.006, 0.003, 0, 0, 0, 0, 0, 0)
$riskStress = @(0, 0, 0.044, 0.026, 0, 0, 0, 0, 0, 0)
$cases = @(
    @{
        ID='K1'; Name='Checkout Franchise'; Probability=[decimal]0.50; Size5=7000; Size10=10500
        Users=@(129,137,139,145,151,156,160,163,166,168)
        Frequency=@(12.1,13.3,14.3,14.8,15.25,16.5,17.5,18.2,18.8,19.3)
        Ticket=@(105,106,107,108,109,109,109,109,109,109)
        US=0.32; USFair=0.46; ExFair=0.12; Full=0.14; FairHold=0.45; PayLaterHold=0.56
        PriceAdj=0.0003; Paid=0.068; CodeCost=1.00; Rewards=0.0001; SBCRate=0.032
        Capex=0.019; DA=0.017; TaxFactor=1.00; CapitalBuffer=0; Structural=$true
    },
    @{
        ID='K2'; Name='Everyday Network'; Probability=[decimal]0.25; Size5=9000; Size10=17500
        Users=@(129,143,154,165,172,179,187,195,200,204)
        Frequency=@(12.1,13.6,15.5,17,18,21.2,24,27.4,29.7,30.45)
        Ticket=@(105,104,103,101,99,98,97,96,95,95)
        US=0.36; USFair=0.40; ExFair=0.11; Full=0.31; FairHold=0.42; PayLaterHold=0.54
        PriceAdj=-0.0003; Paid=0.119; CodeCost=1.02; Rewards=0.00045; SBCRate=0.034
        Capex=0.022; DA=0.019; TaxFactor=1.02; CapitalBuffer=0.005; Structural=$true
    },
    @{
        ID='K3'; Name='Gatekeeper Squeeze'; Probability=[decimal]0.20; Size5=4200; Size10=4800
        Users=@(129,132,127,129,131,132,133,134,135,136)
        Frequency=@(12.1,12.5,12.7,12.9,13,13.3,13.65,14,14.4,14.7)
        Ticket=@(105,106,106,106,106,106,106,106,106,106)
        US=0.24; USFair=0.34; ExFair=0.075; Full=0.15; FairHold=0.45; PayLaterHold=0.58
        PriceAdj=-0.0039; Paid=0.043; CodeCost=0.86; Rewards=0.0001; SBCRate=0.035
        Capex=0.0155; DA=0.015; TaxFactor=1; CapitalBuffer=0.005; Structural=$true
    }
)

if ($Version -eq 'Final') {
    # PayPal's continuing support and software costs and SoFi's acquisition spending
    # warrant a slightly higher mature spend allowance. Early contractual costs are unchanged.
    $parameters.OverheadScale = [decimal]1.05
}

if (([decimal]121 / ([decimal]1.1 * [decimal]1.1)) -ne [decimal]100) {
    throw 'Known discounting calculation failed.'
}
if (([decimal]0.05 + $cases[0].Probability + $cases[1].Probability + $cases[2].Probability) -ne [decimal]1) {
    throw 'Probabilities must total one.'
}

function Mix([decimal]$start, [decimal]$end, [decimal]$fraction) {
    $start + ($end - $start) * $fraction
}

function Copy-Inputs($source) {
    $copy = [ordered]@{}
    foreach ($key in $source.Keys) { $copy[$key] = $source[$key] }
    $copy
}

function Balance-Roll($prior, $unit, [decimal]$cashCapex, [decimal]$da, $p, [decimal]$f, [decimal]$capitalStress, [decimal]$capitalBuffer) {
    $b = [ordered]@{}
    $b.Loans = $unit.LoanFlow
    $b.Liquidity = [decimal]0.435 * $b.Loans + [decimal]0.0132 * $unit.GMV
    $b.BankOther = [decimal]0.00335 * $unit.GMV
    $b.Trade = [decimal]0.125 * $unit.Revenue
    $b.Productive = [decimal]$prior.Productive + $cashCapex - $da
    if ($b.Productive -le 0) { throw 'Modeled productive assets must be positive.' }
    $b.Goodwill = [decimal]$prior.Goodwill
    $b.OtherAssets = [decimal]25 + [decimal]0.127 * $unit.Revenue
    $b.Accrual = [decimal]0.115 * $unit.Revenue
    $b.Merchants = (Mix 0.245 0.17 $f) * $p.WorkingCapitalScale * $unit.Revenue
    $b.OtherLiab = [decimal]0.095 * $unit.Revenue
    if ($p.Contains('FixedNWCRatio')) {
        $b.Merchants = $b.Trade + $b.OtherAssets - $b.Accrual - $b.OtherLiab - $p.FixedNWCRatio * $unit.Revenue
    }
    $b.Noncommon = [decimal]231
    $b.BankDebt = [decimal]0.172 * $b.Loans
    # Regulatory capital proxy anchored to the September net loan base and June bank ratios.
    $b.RWA = (Mix 0.79 0.72 $f) * $b.Loans + [decimal]0.09 * $unit.Revenue
    $b.CET1 = $b.RWA * ($p.CET1 + $capitalBuffer * $f + $capitalStress)
    $commonNeeded = $b.CET1 + $b.Productive + $b.Goodwill
    # First period's excess buffer is phased into the chosen through-cycle target.
    $b.Common = $commonNeeded + [decimal]30 * (1 - $f)
    $b.Assets = $b.Liquidity + $b.Loans + $b.BankOther + $b.Trade + $b.Productive + $b.Goodwill + $b.OtherAssets
    $b.Deposits = $b.Assets - $b.BankDebt - $b.Accrual - $b.Merchants - $b.OtherLiab - $b.Noncommon - $b.Common
    $b.Liabilities = $b.Deposits + $b.BankDebt + $b.Accrual + $b.Merchants + $b.OtherLiab
    $b.NWC = $b.Trade + $b.OtherAssets - $b.Accrual - $b.Merchants - $b.OtherLiab
    $b.NetBank = $b.Loans + $b.Liquidity + $b.BankOther - $b.Deposits - $b.BankDebt
    if ([Math]::Abs($b.Assets - $b.Liabilities - $b.Common - $b.Noncommon) -gt [decimal]0.00000001 -or $b.Deposits -lt 0) {
        throw 'Operating balance sheet failed.'
    }
    $b
}

function Get-Opening {
    # Uniform within-quarter allocation of the issuer midpoint plus a seasonal warehouse/deposit build.
    $b = Copy-Inputs $baseBalance
    $elapsed = 1 - $unmodeledQuarterShare
    $b.Loans += 800 * $elapsed
    $b.Liquidity += 150 * $elapsed
    $b.BankOther += 50 * $elapsed
    $b.Trade += 100 * $elapsed
    $b.Productive += ([decimal]$q4Prior.Capex - $q4Prior.DA) * $elapsed
    $b.Accrual += 40 * $elapsed
    $b.Merchants += 180 * $elapsed
    $b.BankDebt += 100 * $elapsed
    $b.Common += ([decimal]25) * $elapsed
    $b.Assets = $b.Liquidity + $b.Loans + $b.BankOther + $b.Trade + $b.Productive + $b.Goodwill + $b.OtherAssets
    $b.Deposits = $b.Assets - $b.BankDebt - $b.Accrual - $b.Merchants - $b.OtherLiab - $b.Noncommon - $b.Common
    $b.Liabilities = $b.Deposits + $b.BankDebt + $b.Accrual + $b.Merchants + $b.OtherLiab
    $b.NWC = $b.Trade + $b.OtherAssets - $b.Accrual - $b.Merchants - $b.OtherLiab
    $b.NetBank = $b.Loans + $b.Liquidity + $b.BankOther - $b.Deposits - $b.BankDebt
    $b
}

function Build-Units($c, $p, [int]$i, [decimal]$priorVolume, $prior, [decimal]$f) {
    $t = $i + 1
    $users = [decimal]$c.Users[$i]
    $frequency = [decimal]$c.Frequency[$i] * (Mix 1 $p.PurchaseScale $f)
    $ticket = [decimal]$c.Ticket[$i]
    $volume = $users * $frequency * $ticket
    if ($t -eq 3) { $volume = [decimal]0.72 * $volume + [decimal]0.28 * [decimal]0.87 * $priorVolume }
    if ($t -eq 4) { $volume *= [decimal]0.985 }
    $us = Mix 0.237 $c.US $f
    $usFair = Mix 0.425 $c.USFair $f
    $exFair = Mix 0.066 $c.ExFair $f
    if ($t -eq 3) {
        $usFair *= [decimal]0.92
        $exFair *= [decimal]0.92
    }
    $fullPct = Mix 0.105 $c.Full $f
    $ff = $volume * ($us * $usFair + (1 - $us) * $exFair)
    $full = $volume * $fullPct
    $pl = $volume - $ff - $full
    $usPL = $volume * $us * (1 - $usFair - $fullPct)
    $exPL = $pl - $usPL
    $usFF = $volume * $us * $usFair
    $exFF = $ff - $usFF
    $merchant = $usPL * [decimal]0.032 + $exPL * [decimal]0.0153 +
        $usFF * [decimal]0.017 + $exFF * [decimal]0.0125 +
        $full * ($us * [decimal]0.010 + (1 - $us) * [decimal]0.0065) +
        $volume * ([decimal]$c.PriceAdj + $p.MerchantYield) * $f
    $ffHold = (Mix 0.41 $c.FairHold $f) + $p.RetentionShift * $f
    $plHold = Mix 0.60 $c.PayLaterHold $f
    $ffBalances = $ff * $ffHold * [decimal]155 / 365
    $plBalances = $pl * $plHold * [decimal]30 / 365
    $loanFlow = [decimal]1.08 * ($ffBalances + $plBalances)
    $liqTarget = [decimal]0.435 * $loanFlow + [decimal]0.0132 * $volume
    $consumer = $volume * [decimal]0.00235
    $subs = $users * (Mix 0.022 $c.Paid $f) * [decimal]62 * (Mix 1 $p.PaidScale $f)
    $ads = $volume * [decimal]0.00145
    $interest = $ffBalances * [decimal]0.164 + $plBalances * [decimal]0.020
    $liquidityInterest = ([decimal]$prior.Liquidity + $liqTarget) / 2 * [decimal]0.027
    $salePremium = (Mix 0.013 ([decimal]0.024 + $p.LoanSaleShift) $f) - [decimal]$fundingStress[$i] * [decimal]0.50
    $loanSales = $ff * (1 - $ffHold) * $salePremium
    $revenue = $merchant + $consumer + $subs + $ads + $interest + $liquidityInterest + $loanSales
    [ordered]@{
        Purchasers=$users; Purchases=($volume / $ticket); GMV=$volume; USGMV=($volume*$us)
        PL=$pl; FF=$ff; Full=$full; Merchant=$merchant; Consumer=$consumer; Subscription=$subs
        Advertising=$ads; LoanInterest=$interest; LiquidityInterest=$liquidityInterest; LoanSales=$loanSales
        LoanFlow=$loanFlow; PLHold=$plHold; FFHold=$ffHold; USFF=$usFF; ExFF=$exFF
        Revenue=$revenue
    }
}

function Revalue($c, $p, [decimal]$rate, [bool]$noNewDebt, [bool]$freeze) {
    $b = Get-Opening
    $rows = [System.Collections.Generic.List[object]]::new()
    $discount = [decimal]1
    $pv = [decimal]0
    $debt = $financingDebt
    $remainingTaxShield = $taxBasis
    $priorVolume = [decimal]150000
    $priorRevenue = [decimal]4120
    $fixedEscalator = [decimal]1
    $oldBalance = $b
    $preFade = $null
    for ($index = 0; $index -lt 10; $index++) {
        $period = $index + 1
        $f = [decimal]$phase[$index]
        $fixedEscalator = if ($period -eq 1) { [decimal]1 } else { $fixedEscalator * [decimal]1.03 }
        $u = Build-Units $c $p $index $priorVolume $b $f
        $unitsForCosts = $u
        $unblendedFY27 = $u.GMV
        if ($period -eq 1) {
            $unitsForCosts = Copy-Inputs $u
            # A full FY27 operating forecast less the final 27 days, plus those days of Q4 FY26.
            $remove = $unmodeledQuarterShare * [decimal]0.29
            foreach ($item in @('GMV','Revenue','Merchant','Consumer','Subscription','Advertising','LoanInterest','LiquidityInterest','LoanSales')) {
                $u[$item] = $u[$item] * (1 - $remove) + [decimal]$q4Prior[$item] * $unmodeledQuarterShare
            }
            foreach ($item in @('USGMV','PL','FF','Full','USFF','ExFF','Purchases')) {
                $u[$item] *= $u.GMV / $unblendedFY27
            }
            # Loan balance measures stock at December 4 and follows the current origination pace.
        }
        $rev = [decimal]$u.Revenue
        $gmv = [decimal]$u.GMV
        $costGMV = [decimal]$unitsForCosts.GMV
        $costRevenue = [decimal]$unitsForCosts.Revenue
        $processing = $unitsForCosts.USGMV * (Mix 0.0145 0.0101 $f) + ($costGMV - $unitsForCosts.USGMV) * (Mix 0.00460 0.00485 $f) +
            $costGMV * ($p.ProcessingShift + [decimal]$c.Rewards) * $f
        $credit = ($unitsForCosts.PL * [decimal]0.0037 + $unitsForCosts.USFF * [decimal]0.022 + $unitsForCosts.ExFF * [decimal]0.012 +
            $unitsForCosts.Full * [decimal]0.00045) * (Mix 1 $p.CreditScale $f) +
            $costGMV * [decimal]$creditStress[$index]
        $tech = (245 * $fixedEscalator + [decimal]0.0012 * $costGMV) * (Mix 1 ($p.OverheadScale * [decimal]$c.CodeCost) $f)
        $sales = (127 * $fixedEscalator + [decimal]0.00175 * $costGMV) * (Mix 1 ($p.OverheadScale * [decimal]$c.CodeCost) $f)
        $service = (101 * $fixedEscalator + [decimal]0.00058 * $costGMV) * (Mix 1 ($p.OverheadScale * [decimal]$c.CodeCost) $f)
        $admin = (155 * $fixedEscalator + [decimal]0.00065 * $costGMV) * (Mix 1 ($p.OverheadScale * [decimal]$c.CodeCost) $f)
        $capRate = Mix 0.012 ([decimal]$c.Capex + $p.CapexShift) $f
        $daRate = Mix 0.0185 ([decimal]$c.DA + $p.DASHift) $f
        $sbc = $costRevenue * (Mix 0.038 $c.SBCRate $f)
        $balanceParams = $p
        if ($freeze -and $period -gt 7) {
            $capRate = $preFade.CapexRate
            $daRate = $preFade.DARate
            $balanceParams = Copy-Inputs $p
            $balanceParams.FixedNWCRatio = $preFade.NWC / $preFade.Revenue
        }
        $capex = $costRevenue * $capRate
        $da = $costRevenue * $daRate
        if ($period -eq 1) {
            $capex = $capex * (1 - $unmodeledQuarterShare * [decimal]0.29) + [decimal]$q4Prior.Capex * $unmodeledQuarterShare
            $da = $da * (1 - $unmodeledQuarterShare * [decimal]0.29) + [decimal]$q4Prior.DA * $unmodeledQuarterShare
        }
        $nextBalance = Balance-Roll $b $u $capex $da $balanceParams $f ([decimal]$riskStress[$index]) ([decimal]$c.CapitalBuffer)
        $depositYield = (Mix 0.024 $p.DepositRate $f) + [decimal]$fundingStress[$index] / 3
        $funding = ([decimal]$b.Deposits + $nextBalance.Deposits) / 2 * $depositYield +
            ([decimal]$b.BankDebt + $nextBalance.BankDebt) / 2 * ([decimal]0.049 + [decimal]$fundingStress[$index]) +
            $unitsForCosts.PL * (1 - $u.PLHold) * [decimal]0.0042 + $costGMV * ([decimal]0.00030 + [decimal]$fundingStress[$index] * [decimal]0.033)
        if ($period -eq 1) {
            $share = $unmodeledQuarterShare * [decimal]0.29
            $processing = $processing * (1 - $share) + [decimal]$q4Prior.Processing * $unmodeledQuarterShare
            $credit = $credit * (1 - $share) + [decimal]$q4Prior.Credit * $unmodeledQuarterShare
            $funding = $funding * (1 - $share) + [decimal]$q4Prior.Funding * $unmodeledQuarterShare
            $tech = $tech * (1 - $share) + [decimal]$q4Prior.Tech * $unmodeledQuarterShare
            $sales = $sales * (1 - $share) + [decimal]$q4Prior.Sales * $unmodeledQuarterShare
            $service = $service * (1 - $share) + [decimal]$q4Prior.Service * $unmodeledQuarterShare
            $admin = $admin * (1 - $share) + [decimal]$q4Prior.Admin * $unmodeledQuarterShare
            $sbc = $sbc * (1 - $share) + [decimal]$q4Prior.SBC * $unmodeledQuarterShare
        }
        $contribution = $rev - $processing - $credit - $funding
        $op = $contribution - $tech - $sales - $service - $admin - $da - $sbc
        if ($freeze -and $period -gt 7) {
            $otherOpRatio = ($preFade.Revenue - $preFade.Operating - $preFade.DA) / $preFade.Revenue
            $op = $rev * (1 - $otherOpRatio) - $da
        }
        $pretax = $op - $debt * $financingInterestRate
        $grossTax = [Math]::Max($minimumTax * ($rev / 4120), $pretax * $p.CashTaxRate * [decimal]$c.TaxFactor)
        $usedShield = [Math]::Min($remainingTaxShield, [Math]::Max(0, ($grossTax - $minimumTax * $rev / 4120) / 2))
        $remainingTaxShield -= $usedShield
        $tax = $grossTax - $usedShield
        $commonNI = $pretax - $tax - $at1Coupon
        $deltaWC = $nextBalance.NWC - $b.NWC
        $deltaBank = $nextBalance.NetBank - $b.NetBank
        $investment = $capex - $da + $deltaWC + $deltaBank
        $borrowing = if ($noNewDebt) { [decimal]0 } else { $debtShare * $investment }
        $debt += $borrowing
        $fcfe = $commonNI - $investment + $borrowing
        if ([Math]::Abs($investment - ($nextBalance.Common - $b.Common)) -gt [decimal]0.00000001) {
            throw "Common capital roll failed in $($c.ID), period $period."
        }
        $discount /= (1 + $rate)
        $pv += $fcfe * $discount
        $row = [pscustomobject]@{
            Period=$period; Year=(2026 + $period); Purchasers=$u.Purchasers; Purchases=$u.Purchases
            GMV=$gmv; USGMV=$u.USGMV; PL=$u.PL; FF=$u.FF; Full=$u.Full
            Merchant=$u.Merchant; Consumer=$u.Consumer; Subscription=$u.Subscription; Advertising=$u.Advertising
            LoanInterest=$u.LoanInterest; LiquidityInterest=$u.LiquidityInterest; LoanSales=$u.LoanSales
            Revenue=$rev; Growth=($rev/$priorRevenue - 1); Processing=$processing; Credit=$credit; Funding=$funding
            TMD=$contribution; Tech=$tech; Sales=$sales; Service=$service; Admin=$admin; SBC=$sbc
            DA=$da; Operating=$op; Margin=($op/$rev); Tax=$tax; AT1=$at1Coupon; CommonNI=$commonNI
            Capex=$capex; CapexRate=($capex/$rev); DARate=($da/$rev); MerchantRatio=($nextBalance.Merchants/$rev)
            WCInv=$deltaWC; OtherReinv=$deltaBank; Borrow=$borrowing; Investment=$investment
            FCFE=$fcfe; Factor=$discount; PV=($fcfe*$discount)
            Liquidity=$nextBalance.Liquidity; Loans=$nextBalance.Loans; BankOther=$nextBalance.BankOther
            Trade=$nextBalance.Trade; Productive=$nextBalance.Productive; Goodwill=$nextBalance.Goodwill
            OtherAssets=$nextBalance.OtherAssets; Assets=$nextBalance.Assets; Deposits=$nextBalance.Deposits
            BankDebt=$nextBalance.BankDebt; Accrual=$nextBalance.Accrual; Merchants=$nextBalance.Merchants
            OtherLiab=$nextBalance.OtherLiab; Liabilities=$nextBalance.Liabilities; Noncommon=$nextBalance.Noncommon
            Common=$nextBalance.Common; RWA=$nextBalance.RWA; RequiredCET1=$nextBalance.CET1
            NWC=$nextBalance.NWC; NetBank=$nextBalance.NetBank; EquityRoll=($b.Common + $commonNI - $fcfe + $borrowing)
        }
        $rows.Add($row)
        if ($period -eq 7) { $preFade = $row }
        $priorVolume = $gmv
        $priorRevenue = $rev
        $b = $nextBalance
    }
    $last = $rows[9]
    $g = $p.TerminalGrowth
    $return = if ($c.Structural) { $p.TerminalReturn } else { $rate }
    if ($rate -le $g -or $return -le $g) { throw 'Invalid terminal parameters.' }
    $terminalRevenue = $last.Revenue * (1 + $g)
    $terminalOp = $last.Margin * $terminalRevenue
    $terminalTax = [Math]::Max([decimal]($minimumTax * ($terminalRevenue / 4120)), [decimal]($terminalOp * $p.CashTaxRate * [decimal]$c.TaxFactor))
    $terminalNOPAT = $terminalOp - $terminalTax
    $terminalNI = $terminalNOPAT - $at1Coupon * (1 + $g) - $debt * $financingInterestRate * (1 - $p.CashTaxRate)
    $netInvestment = $g / $return * $terminalNOPAT
    $terminalBorrow = if ($noNewDebt) { [decimal]0 } else { $debtShare * $netInvestment }
    $terminalFCFE = $terminalNI - $netInvestment + $terminalBorrow
    $terminalValue = $terminalFCFE / ($rate - $g)
    $awardFactor = [decimal]1
    for ($i = 1; $i -le $awardInYear; $i++) { $awardFactor /= (1 + $rate) }
    $awardPV = $p.AwardNet * $awardFactor
    $beforeOptions = $pv + $terminalValue * $discount + $excessAssets + $awardPV
    $raw = $beforeOptions / $shares
    # Priority to already-issued legacy restricted units. Struck claims use an intrinsic-value
    # waterfall, leaving the headline denominator fixed. Grouped remaining strikes are disclosed averages.
    $strikes = @(
        @{ Units=[decimal]3.6809575; Strike=[decimal]24.2 }
        @{ Units=[decimal]3.530696; Strike=[decimal]32.5 }
        @{ Units=[decimal]24.452652; Strike=[decimal]52.7 }
        @{ Units=[decimal]27.132727; Strike=[decimal]60.6 }
        @{ Units=[decimal]10.223454; Strike=[decimal]84 }
    )
    $claims = [decimal]0
    if ($raw -gt 0) {
        $bottom = [decimal]0
        $top = $raw
        for ($j = 0; $j -lt 55; $j++) {
            $mid = ($top + $bottom) / 2
            $recovery = $mid * [decimal]1.994972
            foreach ($grant in $strikes) { $recovery += $grant.Units * [Math]::Max([decimal]0, [decimal]($mid - $grant.Strike)) }
            if (($mid * $shares + $recovery) -gt $beforeOptions) { $top = $mid } else { $bottom = $mid }
        }
        $raw = ($top + $bottom) / 2
        $claims = $beforeOptions - $raw * $shares
    }
    [pscustomobject]@{
        ID=$c.ID; Name=$c.Name; Probability=$c.Probability; Rows=$rows; Opening=$oldBalance
        Rate=$rate; R=$return; Growth=$g; TerminalRevenue=$terminalRevenue; TerminalOP=$terminalOp
        TerminalNOPAT=$terminalNOPAT; TerminalNI=$terminalNI; TerminalReinvestment=$netInvestment
        TerminalDebt=$terminalBorrow; TerminalFCFE=$terminalFCFE; TerminalValue=$terminalValue
        PVTerminal=($terminalValue * $discount); PVForecast=$pv; AwardPV=$awardPV; Claims=$claims
        Raw=$raw; PerShare=[Math]::Max([decimal]0,[decimal]$raw); Size5=$c.Size5; Size10=$c.Size10; PreFade=$preFade
    }
}

function Resolve-Default([decimal]$rate) {
    $award = $liquidation.NetCourtToEstate
    $reserve = [decimal]$baseBalance.Liquidity * $liquidation.LiquidHaircut +
        [decimal]$baseBalance.Loans * $liquidation.LoanHaircut +
        [decimal]$baseBalance.Goodwill + [decimal]323 +
        ([decimal]518 + 522 + 560) * $liquidation.OtherHaircut + $liquidation.Workout
    $residual = $openingCommonEquity - $reserve + $award
    $factor = [decimal]1
    for ($i = 1; $i -le $resolutionInYear; $i++) { $factor /= (1+$rate) }
    $raw = $residual * $factor / $shares
    [pscustomobject]@{ID='K4'; Name='Funding Restructuring'; Probability=[decimal]0.05; Raw=$raw; PerShare=[Math]::Max([decimal]0,[decimal]$raw); Residual=$residual; Charges=$reserve; Factor=$factor}
}

function Get-Pack($p, [decimal]$rate, [bool]$noDebt = $false, [bool]$freeze = $false) {
    foreach ($c in $cases) { Revalue $c $p $rate $noDebt $freeze }
    Resolve-Default $rate
}

function Get-Weighted($results) {
    $weighted = [decimal]0
    foreach ($result in $results) { $weighted += $result.Probability * $result.PerShare }
    $weighted
}

function Print-Rows($rows, $columns) {
    $rows | Select-Object $columns | ConvertTo-Csv -NoTypeInformation | ForEach-Object { $_ -replace '"','' }
}

$base = @(Get-Pack $parameters $discountRate)
if ($Output -in @('Summary','All')) {
    "Version=$Version, Treasury=$treasury, ERP=$premium, r=$discountRate, L=$debtShare, Shares=$shares, Excess=$excessAssets"
    "Weighted=$(Get-Weighted $base)"
    Print-Rows $base @('ID','Probability','Raw','PerShare','PVForecast','PVTerminal','AwardPV','Claims','R','Growth','TerminalRevenue','TerminalOP','TerminalNOPAT','TerminalNI','TerminalReinvestment','TerminalFCFE','TerminalValue','Charges','Residual')
    $down = @(Get-Pack $parameters ($discountRate - [decimal]0.01))
    $up = @(Get-Pack $parameters ($discountRate + [decimal]0.01))
    $delevered = @(Get-Pack $parameters $discountRate $true)
    $fixed = @(Get-Pack $parameters $discountRate $false $true)
    'ID,Minus100bp,Plus100bp,NoNewDebt,PreFade'
    for ($i = 0; $i -lt $base.Count; $i++) {
        "$($base[$i].ID),$($down[$i].PerShare),$($up[$i].PerShare),$($delevered[$i].PerShare),$($fixed[$i].PerShare)"
    }
}
if ($Output -in @('Schedules','All')) {
    foreach ($result in $base[0..2]) {
        "$($result.ID) operating schedule"
        Print-Rows $result.Rows @('Period','Purchases','GMV','USGMV','PL','FF','Full','Merchant','Consumer','Subscription','Advertising','LoanInterest','LiquidityInterest','LoanSales','Revenue','Growth','Processing','Credit','Funding','TMD','Tech','Sales','Service','Admin','DA','SBC','Operating','Margin','Tax','AT1','CommonNI')
        "$($result.ID) cash and balance schedule"
        Print-Rows $result.Rows @('Period','DA','Capex','WCInv','OtherReinv','Borrow','Investment','FCFE','Factor','PV','Liquidity','Loans','BankOther','Trade','Productive','Goodwill','OtherAssets','Assets','Deposits','BankDebt','Accrual','Merchants','OtherLiab','Liabilities','Noncommon','Common','RWA','RequiredCET1','NWC','NetBank','EquityRoll')
    }
    "Opening balance: $($base[0].Opening | ConvertTo-Json -Compress)"
}
if ($Output -in @('Screen','All')) {
    $screen = foreach ($key in $ranges.Keys) {
        $low = Copy-Inputs $parameters
        $high = Copy-Inputs $parameters
        $low[$key] = [decimal]$ranges[$key][0]
        $high[$key] = [decimal]$ranges[$key][1]
        $lowValue = Get-Weighted @(Get-Pack $low $discountRate)
        $highValue = Get-Weighted @(Get-Pack $high $discountRate)
        [pscustomobject]@{
            Assumption=$key; Base=$parameters[$key]; Low=$low[$key]; High=$high[$key]
            LowValue=$lowValue; HighValue=$highValue; Swing=[Math]::Abs($highValue-$lowValue)
        }
    }
    Print-Rows ($screen | Sort-Object Swing -Descending) @('Assumption','Base','Low','High','LowValue','HighValue','Swing')
}


