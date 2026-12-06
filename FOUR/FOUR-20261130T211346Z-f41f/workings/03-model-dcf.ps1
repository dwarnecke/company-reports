$ErrorActionPreference = 'Stop'
$baseRate = [decimal]0.0493 + [decimal]0.0441
$baseReturnWithMoat = [decimal]0.11
$commonShares = [decimal]74.943944 + [decimal]2.897424
$preferredShares = [decimal]10.253296
$shares = $commonShares + $preferredShares * [decimal]1.2224
$quarterlyPreferredDividend = $preferredShares * [decimal]100 * [decimal]0.06 / 4

# Sep-2026 filed values and model opening bridge, USD millions except volume.
$bs = @{
    Assets = 9470d; Liabilities = 7890d; CarryDebt = 5483d; GrossDebt = 5539d
    Cash = 1242d; Securities = 8d; ReserveNote = 633d; OperatingCash = 250d
    SettlementAssets = 720d; SettlementLiabilities = 710d; Receivables = 740d; Prepaids = 127d
    Payables = 648d; Accruals = 270d; ROUAssets = 55d; LeaseDebt = 57d
    OtherNoncurrentAssets = 78d; OtherNoncurrentLiabilities = 37d
    CoreAssets = 594d; Intangibles = 2586d; Goodwill = 2739d; NetDTA = 131d
    TRA = 227d; LegacyEarnout = 15d; CurrentLegacyEarnout = 6d
    AccruedPreferred = 10d; PreferredBook = 988d; MinorityBook = 127d
    ParamountCash = 143d; ParamountInitialEarnout = 70d; ParamountIntangibleShare = 0.30d
}
$q4 = @{
    Volume = 67d; Yield = 64d; Refund = 105d; Sub = 99d
    ParamountNovember = 0.75d; ParamountDecember = 3.50d; ParamountCashCostShare = 0.60d
    CashCogs = 135d; Gna = 203d; Sales = 25d; RD = 2d; SBC = 25d
    CoreDA = 63d; AcqDA = 57d; Capex = 76d; CAC = 20d; Rights = 3d; WC = 20d
    CashFlowBeforeFinancing = 130d; IntegrationAdjust = 29d
}
$ytd = @{Volume = 178d; Pay = 1149d; Refund = 358d; Sub = 314d}
$networkBps = 107d
$reportedQuarterLastYear = 610d
$ltmNet = 2431d
$acquiredCalendar = [decimal[]]@(223,208,197,191,190,185,180,175,170,165)
$traPayments = [decimal[]]@(14,20,22,24,25,25,25,25,24,23)
$legacyPayments = [decimal[]]@(6,9,0,0,0,0,0,0,0,0)
$taxRate = 0.26d
$federalTax = 0.21d
$usableOpeningNOL = 150d
$domesticTaxableShare = 0.65d
$annualNOLCap = 35d
$legacyAmortNotDeductible = 0.70d
$ordinaryDebtRate = 0.063d
$refiYear = 6
$drawLimit = 550d
$openingMinorityAnnualPayout = 8d
$replacementAssetLife = 7
$paramountAnnualDA = 8d
$paramountFullFY27 = 44d
$taxCashFY25 = 63d
$fy25Pretax = 195d
$bookTaxFY25 = 48d
$toastEBIT = 292d
$toastBookEquity24 = 1545d
$toastBookEquity25 = 2124d
$historical = @{
    EBIT2024 = 247d; EBIT2025 = 351d; EBITLTM = 403d
    Assets2024 = 5041d; Liabs2024 = 4023d; Cash2024 = 1212d; Investments2024 = 3d; Debt2024 = 2841d; TRA2024 = 365d
    Assets2025 = 8713d; Liabs2025 = 6756d; Cash2025 = 964d; Investments2025 = 5d; Debt2025 = 4546d; TRA2025 = 369d
}
# Recovery marks apply to economic buckets, outside the going-concern DCF.
$recovery = @{
    IntangibleRecovery = 0.72d; TangibleRecovery = 0.60d; ReceivablesRecovery = 0.90d
    OtherCurrentRecovery = 0.50d; OtherNoncurrentRecovery = 0.50d
    ProfessionalCost = 125d; TerminalPeriod = 1
}

# First five calendar-year rates, followed by the period-10 endpoint (linear fade).
# Cash cost, G&A, sales/professional, R&D, and cash investment rates are fractions of net revenue.
$cases = [ordered]@{
 A = @{
    Odds=0.45d; G=0.028d; HasMoat=$true; Refi=0.063d; Leverage=3.75d
    Vol=@(.10d,.09d,.08d,.075d,.07d,.032d); Yield=@(64d,64d,63.5d,63d,62.5d,61.5d)
    TfsVol=@(.05d,.055d,.05d,.045d,.04d,.03d); TfsFee=@(0d,0d,0d,0d,0d,-.002d)
    SubUnits=@(.07d,.065d,.06d,.055d,.05d,.035d); SubPrice=@(-.06d,-.045d,-.03d,-.025d,-.02d,-.005d)
    Rail=@(.14d,.13d,.12d,.10d,.09d,.035d)
    Cogs=@(.214d,.213d,.211d,.210d,.210d,.215d); Gna=@(.320d,.311d,.301d,.293d,.285d,.277d)
    Sales=@(.046d,.044d,.042d,.041d,.040d,.039d); RD=@(.003d,.003d,.004d,.004d,.004d,.004d)
    SBC=@(.037d,.037d,.037d,.036d,.036d,.035d)
    Capex=@(.114d,.113d,.112d,.112d,.112d,.112d); CoreDA=@(.094d,.094d,.095d,.096d,.097d,.101d)
    CAC=@(.031d,.031d,.031d,.031d,.031d,.031d); Rights=@(.017d,.018d,.019d,.020d,.021d,.025d)
    WC=@(.12d,.12d,.12d,.12d,.12d,.12d); ResetWC=0d; Earnout=70d; MinorityGrowth=.025d
 }
 B = @{
    Odds=0.20d; G=0.032d; HasMoat=$true; Refi=0.061d; Leverage=3.75d
    Vol=@(.12d,.145d,.14d,.125d,.11d,.036d); Yield=@(64.5d,65.5d,66d,66.5d,66d,64d)
    TfsVol=@(.055d,.065d,.06d,.055d,.05d,.035d); TfsFee=@(0d,0d,.005d,.005d,0d,-.001d)
    SubUnits=@(.08d,.08d,.075d,.07d,.06d,.038d); SubPrice=@(-.065d,-.05d,-.035d,-.025d,-.02d,-.005d)
    Rail=@(.18d,.19d,.18d,.15d,.13d,.04d)
    Cogs=@(.218d,.218d,.214d,.210d,.207d,.209d); Gna=@(.324d,.317d,.300d,.284d,.271d,.266d)
    Sales=@(.049d,.049d,.045d,.042d,.040d,.038d); RD=@(.004d,.005d,.005d,.005d,.005d,.005d)
    SBC=@(.038d,.038d,.038d,.037d,.037d,.036d)
    Capex=@(.126d,.129d,.125d,.120d,.117d,.115d); CoreDA=@(.094d,.096d,.098d,.101d,.103d,.105d)
    CAC=@(.034d,.035d,.033d,.031d,.030d,.030d); Rights=@(.018d,.019d,.020d,.022d,.023d,.025d)
    WC=@(.16d,.17d,.16d,.15d,.14d,.13d); ResetWC=0d; Earnout=115d; MinorityGrowth=.04d
 }
 C = @{
    Odds=0.20d; G=0.020d; HasMoat=$false; Refi=0.0725d; Leverage=3.25d
    Vol=@(.05d,.025d,.015d,.01d,.018d,.025d); Yield=@(62d,59d,57d,54.5d,53d,52d)
    TfsVol=@(.05d,.05d,.045d,.04d,.035d,.028d); TfsFee=@(0d,0d,0d,0d,0d,-.002d)
    SubUnits=@(.045d,.035d,.03d,.025d,.022d,.025d); SubPrice=@(-.05d,-.045d,-.038d,-.028d,-.02d,-.006d)
    Rail=@(.10d,.09d,.075d,.065d,.055d,.028d)
    Cogs=@(.226d,.235d,.244d,.250d,.250d,.244d); Gna=@(.340d,.337d,.330d,.324d,.316d,.300d)
    Sales=@(.048d,.049d,.047d,.045d,.043d,.039d); RD=@(.003d,.003d,.003d,.004d,.004d,.004d)
    SBC=@(.037d,.037d,.036d,.035d,.034d,.034d)
    Capex=@(.111d,.108d,.105d,.103d,.102d,.102d); CoreDA=@(.094d,.094d,.094d,.094d,.094d,.095d)
    CAC=@(.033d,.034d,.034d,.033d,.032d,.030d); Rights=@(.012d,.011d,.011d,.012d,.013d,.019d)
    WC=@(.15d,.15d,.14d,.13d,.13d,.13d); ResetWC=20d; Earnout=45d; MinorityGrowth=.02d
 }
 D = @{
    Odds=0.10d; G=0.024d; HasMoat=$true; Refi=0.0675d; Leverage=3.50d
    Vol=@(.095d,.085d,.075d,.067d,.060d,.029d); Yield=@(63.8d,63.5d,63d,62.5d,62d,60.5d)
    TfsVol=@(-.07d,-.10d,-.07d,-.04d,-.01d,.015d); TfsFee=@(-.05d,-.065d,-.04d,-.02d,-.01d,0d)
    SubUnits=@(.06d,.055d,.05d,.045d,.042d,.03d); SubPrice=@(-.06d,-.045d,-.03d,-.025d,-.017d,-.005d)
    Rail=@(.12d,.11d,.095d,.08d,.07d,.03d)
    Cogs=@(.226d,.232d,.232d,.229d,.225d,.219d); Gna=@(.330d,.325d,.314d,.301d,.290d,.281d)
    Sales=@(.047d,.046d,.044d,.042d,.040d,.039d); RD=@(.003d,.003d,.004d,.004d,.004d,.004d)
    SBC=@(.037d,.037d,.037d,.036d,.035d,.035d)
    Capex=@(.111d,.109d,.108d,.108d,.109d,.110d); CoreDA=@(.094d,.094d,.095d,.096d,.097d,.100d)
    CAC=@(.031d,.031d,.031d,.031d,.031d,.031d); Rights=@(.014d,.015d,.017d,.019d,.020d,.023d)
    WC=@(.15d,.15d,.14d,.13d,.12d,.12d); ResetWC=35d; Earnout=45d; MinorityGrowth=-.025d
 }
}
$eOdds = 0.05d
$totalOdds = $eOdds
foreach ($case in $cases.Values) { $totalOdds += $case.Odds }
if ($totalOdds -ne 1d) { throw 'Outcome probabilities do not total one.' }

function Get-Pv([decimal]$Cash, [decimal]$Rate, [int]$Periods) {
    $factor = 1d
    for ($i = 0; $i -lt $Periods; $i++) { $factor *= (1d + $Rate) }
    return $Cash / $factor
}
if ((Get-Pv 121d .10d 2) -ne 100d) { throw 'Known discount calculation failed.' }

$latestIC = $bs.Assets - $bs.Cash - $bs.Securities + $bs.OperatingCash -
    ($bs.Liabilities - $bs.CarryDebt - $bs.TRA - $bs.LegacyEarnout - $bs.AccruedPreferred)
$L = $bs.GrossDebt / $latestIC
$knownQuarterPayments = $q4.Volume * $q4.Yield / 10d
$q4Net = $knownQuarterPayments + $q4.Refund + $q4.Sub
$fy26 = @{Volume = $ytd.Volume + $q4.Volume; Pay = $ytd.Pay + $knownQuarterPayments
    Refund = $ytd.Refund + $q4.Refund; Sub = $ytd.Sub + $q4.Sub
    Rail = $q4.ParamountNovember + $q4.ParamountDecember }
$lastNovRevenue = $ltmNet + ($q4Net - $reportedQuarterLastYear) * 2d / 3d + $q4.ParamountNovember
$asOfCash = $bs.Cash + $q4.CashFlowBeforeFinancing * 2d / 3d -
    $quarterlyPreferredDividend - $bs.ParamountCash
$excess = $asOfCash - $bs.ReserveNote - $bs.OperatingCash + $bs.Securities
$openingDebt = $bs.GrossDebt - $bs.ReserveNote
$openingWC = $bs.SettlementAssets + $bs.Receivables + $bs.Prepaids - $bs.SettlementLiabilities -
    $bs.Payables - $bs.Accruals + $bs.AccruedPreferred + $bs.CurrentLegacyEarnout + $q4.WC * 2d / 3d
$purchase = $bs.ParamountCash + $bs.ParamountInitialEarnout
$openingCore = $bs.CoreAssets + ($q4.Capex + $q4.CAC - $q4.CoreDA) * 2d / 3d
$openingIntangibles = $bs.Intangibles + ($q4.Rights - $q4.AcqDA) * 2d / 3d + $purchase * $bs.ParamountIntangibleShare
$openingGoodwill = $bs.Goodwill + $purchase * (1d - $bs.ParamountIntangibleShare)
$netOtherOperating = $bs.ROUAssets - $bs.LeaseDebt + $bs.OtherNoncurrentAssets - $bs.Securities -
    $bs.OtherNoncurrentLiabilities + $bs.LegacyEarnout - $bs.CurrentLegacyEarnout + $bs.NetDTA
$openingCapital = $bs.OperatingCash + $openingWC + $openingCore + $openingIntangibles + $openingGoodwill + $netOtherOperating
$openingClaims = $bs.TRA + $bs.LegacyEarnout + $bs.ParamountInitialEarnout
$openingCommonBook = $openingCapital - $openingDebt - $openingClaims - $bs.MinorityBook - $bs.PreferredBook
$openingCheck = $latestIC + ($q4.Capex + $q4.CAC + $q4.Rights + $q4.WC - $q4.CoreDA - $q4.AcqDA) * 2d / 3d + $purchase
if ([Math]::Abs($openingCheck - $openingCapital) -gt .000001d) { throw 'Opening balance sheet failed.' }

function Get-Path([decimal[]]$Values, [int]$Year) {
    if ($Year -le 5) { return $Values[$Year - 1] }
    return $Values[4] + ($Values[5] - $Values[4]) * ($Year - 5) / 5d
}

function Get-Borrowing([decimal]$NetInvestment, [decimal]$Debt, [decimal]$EbitdaBeforeSbc,
    [decimal]$Ceiling, [bool]$NoNewBorrowing) {
    $policyBorrowing = $L * $NetInvestment
    if ($policyBorrowing -lt 0d) { return [Math]::Max(-$Debt, $policyBorrowing) }
    if ($NoNewBorrowing) { return 0d }
    $headroom = [Math]::Max(0d, $Ceiling * $EbitdaBeforeSbc - ($Debt - $bs.OperatingCash))
    return [Math]::Min($policyBorrowing, [Math]::Min($headroom, $drawLimit))
}

function Get-Scenario($case, [decimal]$Rate, [bool]$NoNewBorrowing, [bool]$HoldRatios) {
    $last = $fy26
    $wcBalance = $openingWC
    $core = $openingCore
    $intangibles = $openingIntangibles
    $goodwill = $openingGoodwill
    $debt = $openingDebt
    $commonBook = $openingCommonBook
    $preferredBook = $bs.PreferredBook
    $tra = $bs.TRA
    $legacy = $bs.LegacyEarnout
    $earnout = $bs.ParamountInitialEarnout
    $nol = $usableOpeningNOL
    $lastRevenue = $lastNovRevenue
    $priorAcq = $q4.AcqDA * 4d
    $funds = [decimal[]]::new(10)
    $factor = 1d
    $pv = 0d
    $p5 = $null
    $g = $case.G
    if ($g -ge $Rate) { throw 'Terminal growth must be below the discount rate.' }
    $economicReturn = $baseRate
    $terminalReturn = $Rate
    if ($case.HasMoat) {
        $economicReturn = $baseReturnWithMoat
        $terminalReturn = $baseReturnWithMoat
    }
    $rows = for ($j = 1; $j -le 10; $j++) {
        $fiscal = @{
            Volume = $last.Volume * (1d + (Get-Path $case.Vol $j))
            Refund = $last.Refund * (1d + (Get-Path $case.TfsVol $j)) * (1d + (Get-Path $case.TfsFee $j))
            Sub = $last.Sub * (1d + (Get-Path $case.SubUnits $j)) * (1d + (Get-Path $case.SubPrice $j))
            Rail = $paramountFullFY27
        }
        if ($j -gt 1) { $fiscal.Rail = $last.Rail * (1d + (Get-Path $case.Rail $j)) }
        $fiscal.Pay = $fiscal.Volume * (Get-Path $case.Yield $j) / 10d
        $priorAmount = $last
        $priorWeight = 1d / 12d
        if ($j -eq 1) {
            $priorAmount = @{Volume=$q4.Volume; Pay=$knownQuarterPayments; Refund=$q4.Refund;
                Sub=$q4.Sub; Rail=3d*$q4.ParamountDecember}
            $priorWeight = 1d / 3d
        }
        $part = @{}
        foreach ($line in @('Volume','Pay','Refund','Sub','Rail')) {
            $part[$line] = $priorAmount[$line] * $priorWeight + $fiscal[$line] * 11d / 12d
        }
        $revenue = $part.Pay + $part.Refund + $part.Sub + $part.Rail
        $network = $part.Volume * $networkBps / 10d
        $fromNextFiscal = 11d / 12d * ($fiscal.Pay + $fiscal.Refund + $fiscal.Sub + $fiscal.Rail)
        $cashCosts = @{}
        foreach ($line in @('Cogs','Gna','Sales','RD','SBC','Capex','CoreDA','CAC','Rights')) {
            $cashCosts[$line] = $revenue * (Get-Path $case[$line] $j)
        }
        if ($j -eq 1) {
            foreach ($line in @('Gna','Sales','RD','SBC','Capex','CoreDA','CAC','Rights')) {
                $cashCosts[$line] = $q4[$line] / 3d + $fromNextFiscal * (Get-Path $case[$line] $j)
            }
            $cashCosts.Cogs = $q4.CashCogs / 3d + $fromNextFiscal * (Get-Path $case.Cogs $j) +
                $q4.ParamountDecember * $q4.ParamountCashCostShare
        }
        $legacyDA = $priorAcq / 12d + $acquiredCalendar[$j - 1] * 11d / 12d
        $priorAcq = $acquiredCalendar[$j - 1]
        $paramDA = $paramountAnnualDA
        if ($j -eq 1) { $paramDA *= 11d / 12d }
        if ($j -gt 8) { $paramDA = 0d }
        $replacementDA = 0d
        for ($k = [Math]::Max(0, $j - 1 - $replacementAssetLife); $k -lt $j - 1; $k++) {
            $replacementDA += $funds[$k] / $replacementAssetLife
        }
        $acquiredDA = $legacyDA + $paramDA + $replacementDA
        $da = $cashCosts.CoreDA + $acquiredDA
        $profileWC = Get-Path $case.WC $j
        $wc = ($revenue - $lastRevenue) * $profileWC
        if ($j -le 2) { $wc += $case.ResetWC / 2d }
        if ($j -eq 1) { $wc += $q4.WC / 3d }
        if ($HoldRatios -and $j -gt 5) {
            $cashCosts.Capex = $p5.CapexRatio * $revenue
            $da = $p5.DARatio * $revenue
            $cashCosts.CoreDA = $da - $acquiredDA
            $wc = $p5.WcRatio * ($revenue - $lastRevenue)
        }
        $gp = $revenue - $cashCosts.Cogs - .74d * $cashCosts.CoreDA - .33d * $acquiredDA
        $ebit = $revenue - $cashCosts.Cogs - $cashCosts.Gna - $cashCosts.Sales - $cashCosts.RD - $cashCosts.SBC - $da
        if ($HoldRatios -and $j -gt 5) { $ebit = $p5.Margin * $revenue }
        $capex = $cashCosts.Capex
        $other = $cashCosts.CAC + $cashCosts.Rights
        $netInvestment = $capex - $da + $wc + $other
        if ($j -gt 5) {
            $sustainableNopat = [Math]::Max(0d, $ebit * (1d - $taxRate) -
                $legacyDA * $legacyAmortNotDeductible * $taxRate)
            $sustainableInvestment = $g / $economicReturn * $sustainableNopat
            $extraRights = [Math]::Max(0d, $sustainableInvestment - $netInvestment) * ($j - 5) / 5d
            $cashCosts.Rights += $extraRights
            $other += $extraRights
            $netInvestment += $extraRights
        }
        $funds[$j - 1] = $cashCosts.Rights
        $debtRate = $ordinaryDebtRate
        if ($j -ge $refiYear) { $debtRate = $case.Refi }
        $interest = $debt * $debtRate
        $pretax = $ebit - $interest
        $taxable = $pretax + $legacyDA * $legacyAmortNotDeductible
        $use = [Math]::Min($nol, [Math]::Min($annualNOLCap, [Math]::Max(0d, $taxable) * $domesticTaxableShare * .80d))
        $nol -= $use
        $tax = [Math]::Max(0d, $taxable * $taxRate - $use * $federalTax)
        $minority = $openingMinorityAnnualPayout * (1d + $case.MinorityGrowth * ($j - 1))
        $pref = 0d
        if ($j -eq 1) { $pref = 4d * $quarterlyPreferredDividend }
        if ($j -eq 2) { $pref = 2d * $quarterlyPreferredDividend }
        $income = $pretax - $tax - $minority - $pref
        $newDebt = Get-Borrowing $netInvestment $debt ($ebit + $da + $cashCosts.SBC) $case.Leverage $NoNewBorrowing
        $financingPayments = $traPayments[$j - 1] + $legacyPayments[$j - 1]
        if ($j -eq 2) {
            $goodwill += $case.Earnout - $earnout
            $earnout = $case.Earnout
        }
        if ($j -eq 3) {
            $financingPayments += $earnout
            $earnout = 0d
        }
        $netBorrow = $newDebt - $financingPayments
        $ocf = $income - $netInvestment + $netBorrow
        $factor *= (1d + $Rate)
        $pv += $ocf / $factor

        $wcBalance += $wc
        $core += $capex + $cashCosts.CAC - $cashCosts.CoreDA
        $intangibles += $cashCosts.Rights - $acquiredDA
        $debt += $newDebt
        $tra -= $traPayments[$j - 1]
        $legacy -= $legacyPayments[$j - 1]
        $claims = $tra + $legacy + $earnout
        $commonBook += $income - $ocf
        if ($j -eq 2) { $commonBook += $preferredBook; $preferredBook = 0d }
        $operatingCapital = $bs.OperatingCash + $wcBalance + $core + $intangibles + $goodwill + $netOtherOperating
        $funded = $debt + $claims + $commonBook + $preferredBook + $bs.MinorityBook
        if ([Math]::Abs($operatingCapital - $funded) -gt .00001d) { throw "Year $j balance sheet failed." }
        $row = [pscustomobject]@{
            Year=$j; Volume=$part.Volume; Yield=$part.Pay * 10d / $part.Volume
            Pay=$part.Pay; Refund=$part.Refund; Sub=$part.Sub; Rail=$part.Rail; Network=$network
            Revenue=$revenue; Gross=$revenue + $network; Growth=$revenue / $lastRevenue - 1d
            GP=$gp; GNA=$cashCosts.Gna; Sales=$cashCosts.Sales; RD=$cashCosts.RD; SBC=$cashCosts.SBC; EBIT=$ebit
            Margin=$ebit / $revenue; Interest=$interest; Tax=$tax; NOL=$use; Minority=$minority; Preferred=$pref
            Income=$income; DA=$da; AcqDA=$acquiredDA; LegacyDA=$legacyDA; Capex=$capex; Other=$other; WC=$wc
            NewDebt=$newDebt; NetBorrow=$netBorrow; OCF=$ocf; PvOCF=$ocf / $factor
            WcRatio=$profileWC; CapexRatio=$capex/$revenue; DARatio=$da/$revenue
            WCClosing=$wcBalance; Core=$core; Intangibles=$intangibles; Goodwill=$goodwill; IC=$operatingCapital
            Debt=$debt; Claims=$claims; CommonBook=$commonBook; PreferredBook=$preferredBook; Check=$operatingCapital-$funded
            FiscalRevenue=$fromNextFiscal * 12d / 11d; FiscalVolume=$fiscal.Volume
        }
        if ($j -eq 5) { $p5 = $row }
        $lastRevenue = $revenue
        $last = $fiscal
        $row
    }
    $lastRow = $rows[-1]
    if ([Math]::Abs($lastRow.Growth - $g) -gt .02d) { throw 'Year 10 growth did not converge.' }
    $terminalEbit = $lastRow.EBIT * (1d + $g)
    $taxBasisAddback = $lastRow.LegacyDA * $legacyAmortNotDeductible * (1d + $g)
    $terminalNopat = $terminalEbit - [Math]::Max(0d, ($terminalEbit + $taxBasisAddback) * $taxRate)
    $terminalInterest = $debt * $case.Refi
    $terminalTax = [Math]::Max(0d, ($terminalEbit - $terminalInterest + $taxBasisAddback) * $taxRate)
    $terminalIncome = $terminalEbit - $terminalInterest - $terminalTax - $lastRow.Minority * (1d + $g)
    $terminalInvestment = $g / $terminalReturn * $terminalNopat
    $terminalCreditEBITDA = $terminalEbit + ($lastRow.DA + $lastRow.SBC) * (1d+$g)
    $terminalBorrow = Get-Borrowing $terminalInvestment $debt $terminalCreditEBITDA $case.Leverage $NoNewBorrowing
    $terminalOCF = $terminalIncome - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalOCF / ($Rate - $g)
    $presentTerminal = $terminalValue / $factor
    $unfloored = ($pv + $presentTerminal + $excess) / $shares
    # Debt roll diagnostic: borrowing rises with revenue, but inherited debt can differ
    # from the debt implied by the initial borrowing divided by long-run growth.
    $debtGap = $debt - $terminalBorrow / $g
    $interestCorrection = $debtGap * $case.Refi * (1d - $taxRate) *
        (1d / ($Rate - $g) - 1d / $Rate)
    $terminalCapex = $lastRow.Capex * (1d + $g)
    $terminalDA = $lastRow.DA * (1d + $g)
    $terminalWC = $lastRow.Revenue * $g * $lastRow.WcRatio
    $terminalOther = $terminalInvestment - $terminalCapex + $terminalDA - $terminalWC
    return [pscustomobject]@{
        Rows=$rows; PV=$pv; PVTerminal=$presentTerminal; Terminal=$terminalValue; TerminalOCF=$terminalOCF
        TI=$terminalInvestment; TB=$terminalBorrow; TNI=$terminalIncome; NOPAT=$terminalNopat
        Reinvest=$g/$terminalReturn; R=$terminalReturn; G=$g; Unfloored=$unfloored; Price=[Math]::Max(0d,$unfloored); P5=$p5
        TerminalInterest=$terminalInterest; TerminalTax=$terminalTax
        RsCapex=$terminalCapex; RsDA=$terminalDA; RsWC=$terminalWC; RsOther=$terminalOther
        InterestDiagnostic=$interestCorrection/$factor/$shares
        TerminalLeverage=($debt-$bs.OperatingCash)/$terminalCreditEBITDA
        UncappedBorrowPrice=$unfloored+($L*$terminalInvestment-$terminalBorrow)/($Rate-$g)/$factor/$shares
    }
}

function Show-Line($values) {
    ($values | ForEach-Object {
        if ($_ -is [decimal]) { $_.ToString('0.00',[Globalization.CultureInfo]::InvariantCulture) } else { $_ }
    }) -join '|'
}
$ic24 = $historical.Assets2024 - $historical.Cash2024 - $historical.Investments2024 + $bs.OperatingCash -
    ($historical.Liabs2024 - $historical.Debt2024 - $historical.TRA2024)
$ic25 = $historical.Assets2025 - $historical.Cash2025 - $historical.Investments2025 + $bs.OperatingCash -
    ($historical.Liabs2025 - $historical.Debt2025 - $historical.TRA2025)
Show-Line @('CONSTANTS-precise',$baseRate.ToString(),$shares.ToString(),$excess.ToString(),$L.ToString(),$latestIC)
Show-Line @('OPEN', $asOfCash, $openingWC, $openingCore, $openingIntangibles, $openingGoodwill, $netOtherOperating,
    $openingCapital, $openingDebt, $openingClaims, $openingCommonBook, $bs.PreferredBook, $bs.MinorityBook)
Show-Line @('HISTORY', $ic24, $ic25, (100d*$historical.EBIT2024*(1d-$taxRate)/$ic24),
    (100d*$historical.EBIT2025*(1d-$taxRate)/(($ic24+$ic25)/2d)),
    (100d*$historical.EBITLTM*(1d-$taxRate)/$latestIC), (100d*$taxCashFY25/$fy25Pretax),
    (100d*$bookTaxFY25/$fy25Pretax),
    (100d*$toastEBIT*(1d-$taxRate)/(($toastBookEquity24+$toastBookEquity25)/2d)))
$q4Ebit = $q4Net - $q4.CashCogs - $q4.Gna - $q4.Sales - $q4.RD - $q4.SBC - $q4.CoreDA - $q4.AcqDA
Show-Line @('Q4', $q4.Volume, $knownQuarterPayments, $q4.Refund, $q4.Sub, $q4Net,
    $q4Ebit, ($q4Ebit+$q4.CoreDA+$q4.AcqDA+$q4.SBC+$q4.IntegrationAdjust), $q4.CashFlowBeforeFinancing)
$weighted = 0d
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $value = Get-Scenario $case $baseRate $false $false
    $lo = Get-Scenario $case ($baseRate - .01d) $false $false
    $hi = Get-Scenario $case ($baseRate + .01d) $false $false
    $no = Get-Scenario $case $baseRate $true $false
    $held = Get-Scenario $case $baseRate $false $true
    $weighted += $case.Odds * $value.Price
    foreach ($r in $value.Rows) {
        Show-Line @($id,'IS',$r.Year,$r.Volume,$r.Yield,$r.Pay,$r.Refund,$r.Sub,$r.Rail,$r.Gross,$r.Revenue,
            (100d*$r.Growth),$r.GP,$r.GNA,$r.Sales,$r.RD,$r.SBC,$r.EBIT,(100d*$r.Margin),$r.Interest,
            $r.Tax,$r.Minority,$r.Preferred,$r.Income)
        Show-Line @($id,'CF',$r.Year,$r.DA,$r.Capex,$r.WC,$r.Other,$r.NewDebt,$r.NetBorrow,$r.OCF,$r.PvOCF,
            $r.WCClosing,$r.Core,$r.Intangibles,$r.Goodwill,$r.IC,$r.Debt,$r.Claims,$r.PreferredBook,$r.CommonBook,$r.Check)
    }
    Show-Line @($id,'P1',$value.Rows[0].FiscalVolume,$value.Rows[0].FiscalRevenue,($q4Net/3d+$q4.ParamountDecember))
    Show-Line @($id,'TV',(100d*$value.G),(100d*$value.R),(100d*$value.Reinvest),$value.NOPAT,$value.TNI,
        $value.TI,$value.TB,$value.TerminalOCF,$value.Terminal,$value.PV,$value.PVTerminal,$value.Unfloored,$value.Price)
    Show-Line @($id,'TERMINALDETAIL',$value.TerminalInterest,$value.TerminalTax,$value.RsCapex,$value.RsDA,
        $value.RsWC,$value.RsOther,$value.InterestDiagnostic,$value.TerminalLeverage,$value.UncappedBorrowPrice)
    Show-Line @($id,'SENS',$lo.Price,$hi.Price,$no.Price,$held.Price,
        (100d*$value.P5.Margin),(100d*$value.P5.CapexRatio),(100d*$value.P5.DARatio),(100d*$value.P5.WcRatio))
}
$recoverable = ($openingIntangibles + $openingGoodwill) * $recovery.IntangibleRecovery +
    $openingCore * $recovery.TangibleRecovery + $bs.OperatingCash +
    $bs.Receivables * $recovery.ReceivablesRecovery + $bs.Prepaids * $recovery.OtherCurrentRecovery +
    ($bs.OtherNoncurrentAssets - $bs.Securities) * $recovery.OtherNoncurrentRecovery +
    ($bs.SettlementAssets - $bs.SettlementLiabilities) - ($bs.Payables + $bs.Accruals -
    $bs.AccruedPreferred - $bs.CurrentLegacyEarnout) - ($bs.LeaseDebt - $bs.ROUAssets)
$senior = $openingDebt + $openingClaims + $preferredShares * 100d + $bs.MinorityBook +
    $recovery.ProfessionalCost + 4d * $quarterlyPreferredDividend
$netRecovery = $recoverable + $excess - $senior
$eValue = [Math]::Max(0d,(Get-Pv $netRecovery $baseRate $recovery.TerminalPeriod) / $shares)
$weighted += $eOdds * $eValue
Show-Line @('E','RECOVERY',$recoverable,$excess,$senior,$netRecovery,
    ((Get-Pv $netRecovery $baseRate $recovery.TerminalPeriod)/$shares),$eValue)
Show-Line @('WEIGHTED',$weighted)

