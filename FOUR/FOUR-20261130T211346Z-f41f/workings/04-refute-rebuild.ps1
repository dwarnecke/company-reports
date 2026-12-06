$ErrorActionPreference = 'Stop'
# USD millions, except payment volume in billions and retained yield in bps.
# Filed FY25, 9M26, 9M25 series and P1 bridge from the written Model assumptions.
$history = [ordered]@{
    Gross=@(4180d,3735d,2991d); EBIT=@(351d,275d,223d); NetIncome=@(147d,76d,94d)
    Payments=@(3471d,3063d,2552d); Network=@(2199d,1914d,1620d)
    Refund=@(255d,358d,130d); Sub=@(454d,314d,309d); Volume=@(209d,178d,150d)
    CashFromOperations=@(634d,418d,410d); DA=@(432d,403d,298d); AcquiredDA=@(253d,227d,171d)
    SBC=@(82d,66d,57d); CAC=@(61d,56d,41d); Acquisition=@(2745d,-42d,2568d)
    CapexEquipment=@(125d,96d,89d); CapexSoftware=@(99d,90d,68d); CapexPPE=@(10d,17d,9d)
    ResidualBuyouts=@(27d,4d,20d); CoreWC=@(6d,40d,18d); SponsorBankDeposits=@(16d,13d,27d)
    Gna=@(682d,663d,473d); GnaSbc=@(85d,67d,58d); OtherCostOfSales=@(553d,524d,393d)
    ProductionDAinCostOfSales=@(142d,132d,99d)
}
$sep = @{
    Assets=9470d; Liabilities=7890d; Cash=1242d; Securities=8d; FaceDebt=5539d; CarryingDebt=5483d
    TRA=227d; OldEarnout=15d; CurrentEarnout=6d; PreferredPayable=10d; PreferredBook=988d; NCI=127d
    SettlementAssets=720d; SettlementLiab=710d; Receivables=740d; OtherCurrent=127d; Payables=648d
    Accruals=270d; Equipment=265d; PPE=42d; CAC=109d; Software=178d; Intangibles=2764d
    Goodwill=2739d; ROU=55d; LeaseLiab=57d; OtherNC=78d; OtherNCLiab=37d; NetDeferredTax=131d
}
$q4 = @{
    Volume=67d; Yield=64d; Refund=105d; Sub=99d; RailNov=0.75d; RailDec=3.5d
    Cogs=135d; Gna=203d; Sales=25d; RD=2d; SBC=25d; CoreDA=63d; LegacyDA=57d
    Capex=76d; CAC=20d; Rights=3d; WC=20d; CFOlessCapex=130d; Adj=29d; RailCogs=0.6d
}
$budget = @{
    Treasury=.0493d; ERP=.0441d; AobReturn=.11d; RiskStep=.01d
    CashMinimum=250d; NoteEarmark=633d; NoteCashCoupon=.005d
    Upfront=143d; PcoOpeningEarnout=70d; IntangibleAllocation=.30d
    OctCommon=74.943944d; Awards=2.897424d; PrefShares=10.253296d; Conversion=1.2224d
    PrefFace=100d; PrefQuarter=1.50d; CashTax=.26d; FederalTax=.21d
    NOLBalance=150d; AnnualNOL=35d; DomesticShare=.65d; NOLLimit=.8d; OldTaxBasisPenalty=.70d
    EarlierQ4Net=610d; FY27Rail=44d; FirstDebtRate=.063d; Facility=550d; NetworkBps=107d
    PcoDA=8d; OtherDAyears=7; MinorityAnnual=8d; TerminalYears=500
    LegacyAfter2030=1710d; LegacyAmortStep=5d
    TRApays=@(14d,20d,22d,24d,25d,25d,25d,25d,24d,23d)
    LegacyCalendar=@(223d,208d,197d,191d,190d,185d,180d,175d,170d,165d)
}
# Independent input transcription. Each path has five values, a terminal endpoint,
# and coefficient units as set out in 03-model.md. No prior valuation schedule is loaded.
$caseInput = @'
ID|P|G|K|Ceiling|Reset|Earn|NCI|Vol|Yield|TfsCount|TfsYield|SubCount|SubYield|Rail|Cogs|Gna|Sales|RD|SBC|Capex|CoreDA|CAC|Rights|WC
A|.45|.028|.063|3.75|0|70|.025|.10 .09 .08 .075 .07 .032|64 64 63.5 63 62.5 61.5|.05 .055 .05 .045 .04 .03|0 0 0 0 0 -.002|.07 .065 .06 .055 .05 .035|-.06 -.045 -.03 -.025 -.02 -.005|0 .13 .12 .10 .09 .035|.214 .213 .211 .210 .210 .215|.320 .311 .301 .293 .285 .277|.046 .044 .042 .041 .040 .039|.003 .003 .004 .004 .004 .004|.037 .037 .037 .036 .036 .035|.114 .113 .112 .112 .112 .112|.094 .094 .095 .096 .097 .101|.031 .031 .031 .031 .031 .031|.017 .018 .019 .020 .021 .025|.12 .12 .12 .12 .12 .12
B|.20|.032|.061|3.75|0|115|.04|.12 .145 .14 .125 .11 .036|64.5 65.5 66 66.5 66 64|.055 .065 .06 .055 .05 .035|0 0 .005 .005 0 -.001|.08 .08 .075 .07 .06 .038|-.065 -.05 -.035 -.025 -.02 -.005|0 .19 .18 .15 .13 .04|.218 .218 .214 .210 .207 .209|.324 .317 .300 .284 .271 .266|.049 .049 .045 .042 .040 .038|.004 .005 .005 .005 .005 .005|.038 .038 .038 .037 .037 .036|.126 .129 .125 .120 .117 .115|.094 .096 .098 .101 .103 .105|.034 .035 .033 .031 .030 .030|.018 .019 .020 .022 .023 .025|.16 .17 .16 .15 .14 .13
C|.20|.020|.0725|3.25|20|45|.02|.05 .025 .015 .01 .018 .025|62 59 57 54.5 53 52|.05 .05 .045 .04 .035 .028|0 0 0 0 0 -.002|.045 .035 .03 .025 .022 .025|-.05 -.045 -.038 -.028 -.02 -.006|0 .09 .075 .065 .055 .028|.226 .235 .244 .250 .250 .244|.340 .337 .330 .324 .316 .300|.048 .049 .047 .045 .043 .039|.003 .003 .003 .004 .004 .004|.037 .037 .036 .035 .034 .034|.111 .108 .105 .103 .102 .102|.094 .094 .094 .094 .094 .095|.033 .034 .034 .033 .032 .030|.012 .011 .011 .012 .013 .019|.15 .15 .14 .13 .13 .13
D|.10|.024|.0675|3.50|35|45|-.025|.095 .085 .075 .067 .060 .029|63.8 63.5 63 62.5 62 60.5|-.07 -.10 -.07 -.04 -.01 .015|-.05 -.065 -.04 -.02 -.01 0|.06 .055 .05 .045 .042 .03|-.06 -.045 -.03 -.025 -.017 -.005|0 .11 .095 .08 .07 .03|.226 .232 .232 .229 .225 .219|.330 .325 .314 .301 .290 .281|.047 .046 .044 .042 .040 .039|.003 .003 .004 .004 .004 .004|.037 .037 .037 .036 .035 .035|.111 .109 .108 .108 .109 .110|.094 .094 .095 .096 .097 .100|.031 .031 .031 .031 .031 .031|.014 .015 .017 .019 .020 .023|.15 .15 .14 .13 .12 .12
'@
$caseList = $caseInput | ConvertFrom-Csv -Delimiter '|'
$r = $budget.Treasury + $budget.ERP
$prob = .05d
foreach ($case in $caseList) { $prob += [decimal]$case.P }
if ($prob -ne 1d -or 121d / (1.10d * 1.10d) -ne 100d) { throw 'Known calculation or probability check failed.' }

function Print-Row($list) {
    ($list | ForEach-Object {
        if ($_ -is [decimal]) { $_.ToString('0.000000',[Globalization.CultureInfo]::InvariantCulture) } else { $_ }
    }) -join '|'
}
function Assert-Tie([decimal]$left, [decimal]$right, [string]$label) {
    if ([Math]::Abs($left - $right) -gt .000001d) { throw "$label failed: $left versus $right" }
}

$ttm = @{}
foreach ($name in $history.Keys) { $ttm[$name] = $history[$name][0] + $history[$name][1] - $history[$name][2] }
$ttmNet = $ttm.Gross - $ttm.Network
$ttmCapex = $ttm.CapexEquipment + $ttm.CapexSoftware + $ttm.CapexPPE
Assert-Tie ($ttm.Payments + $ttm.Refund + $ttm.Sub) $ttm.Gross 'Trailing products'
foreach ($name in $history.Keys) { Print-Row @('TTM', $name, $ttm[$name]) }
Print-Row @('TTM', 'NetRevenue', $ttmNet)
Print-Row @('TTM', 'Capex', $ttmCapex)
Print-Row @('TTM', 'OCFlessCapex', ($ttm.CashFromOperations-$ttmCapex))
Print-Row @('TTM', 'CashCogs', ($ttm.OtherCostOfSales-$ttm.ProductionDAinCostOfSales))
Print-Row @('TTM', 'CashGna', ($ttm.Gna-$ttm.GnaSbc))

# Rebuild opening capital from the cash and operating accounts, and separately from total assets and liabilities.
$q4Pay = $q4.Volume * $q4.Yield / 10d
$q4Net = $q4Pay + $q4.Refund + $q4.Sub
$q4Ebit = $q4Net - ($q4.Cogs+$q4.Gna+$q4.Sales+$q4.RD+$q4.SBC+$q4.CoreDA+$q4.LegacyDA)
$novRevenue = $ttmNet + ($q4Net-$budget.EarlierQ4Net)*2d/3d + $q4.RailNov
$fiscal26 = @{
    Volume=$history.Volume[1]+$q4.Volume; Pay=$history.Payments[1]-$history.Network[1]+$q4Pay
    Refund=$history.Refund[1]+$q4.Refund; Sub=$history.Sub[1]+$q4.Sub; Rail=$q4.RailNov+$q4.RailDec
}
$excess = $sep.Cash + $q4.CFOlessCapex*2d/3d - $budget.PrefQuarter*$budget.PrefShares -
    $budget.Upfront - $budget.NoteEarmark - $budget.CashMinimum + $sep.Securities
$shares = $budget.OctCommon + $budget.Awards + $budget.PrefShares*$budget.Conversion
$quarterDiv = $budget.PrefShares*$budget.PrefQuarter
# Both scheduled semiannual cash payments precede the end of P1.
$noteCouponCash = $budget.NoteEarmark*$budget.NoteCashCoupon
$wcSep = $sep.SettlementAssets - $sep.SettlementLiab + $sep.Receivables + $sep.OtherCurrent -
    $sep.Payables - $sep.Accruals + $sep.PreferredPayable + $sep.CurrentEarnout
$nonmoving = $sep.ROU-$sep.LeaseLiab+$sep.OtherNC-$sep.Securities-$sep.OtherNCLiab+
    ($sep.OldEarnout-$sep.CurrentEarnout)+$sep.NetDeferredTax+$budget.CashMinimum
$coreSep = $sep.Equipment+$sep.PPE+$sep.CAC+$sep.Software
$oldRights = $sep.Intangibles-$sep.Software
$icSep = $wcSep+$nonmoving+$coreSep+$oldRights+$sep.Goodwill
$sepTopDown = $sep.Assets-$sep.Cash-$sep.Securities+$budget.CashMinimum -
    ($sep.Liabilities-$sep.CarryingDebt-$sep.TRA-$sep.OldEarnout-$sep.PreferredPayable)
Assert-Tie $icSep $sepTopDown 'Sep operating capital'
$L = $sep.FaceDebt / $icSep
$basis = $budget.Upfront + $budget.PcoOpeningEarnout
$opening = @{
    WC=$wcSep+$q4.WC*2d/3d; Core=$coreSep+($q4.Capex+$q4.CAC-$q4.CoreDA)*2d/3d
    Intangible=$oldRights+($q4.Rights-$q4.LegacyDA)*2d/3d+$basis*$budget.IntangibleAllocation
    Goodwill=$sep.Goodwill+$basis*(1d-$budget.IntangibleAllocation)
    Debt=$sep.FaceDebt-$budget.NoteEarmark; Claims=$sep.TRA+$sep.OldEarnout+$budget.PcoOpeningEarnout
}
$openingIC = $opening.WC + $opening.Core + $opening.Intangible + $opening.Goodwill + $nonmoving
$capitalMovement = $basis + 2d/3d*($q4.WC+$q4.Capex+$q4.CAC+$q4.Rights-$q4.CoreDA-$q4.LegacyDA)
Assert-Tie $openingIC ($icSep+$capitalMovement) 'Nov operating capital'
$filedAmortization = $q4.LegacyDA + $budget.LegacyAfter2030
foreach ($amortization in $budget.LegacyCalendar[0..3]) { $filedAmortization += $amortization }
Assert-Tie $filedAmortization $oldRights 'Filed acquired amortization pool'
$openingCommon = $openingIC-$opening.Debt-$opening.Claims-$sep.PrefBook-$sep.NCI
Print-Row @('CONSTANTS',$r,$prob,$shares,$excess,$L,$icSep,$openingIC)
Print-Row @('Q4',$q4.Volume,$q4Pay,$q4.Refund,$q4.Sub,$q4Net,$q4Ebit,($q4Ebit+$q4.CoreDA+$q4.LegacyDA+$q4.SBC+$q4.Adj))

function Expand-Values([string]$data) {
    $knots = [decimal[]]($data.Split(' '))
    for ($i=0;$i -lt 10;$i++) {
        if ($i -lt 5) { $knots[$i] } else { ($knots[4]*(9-$i)+$knots[5]*($i-4))/5d }
    }
}
function Incremental-Debt([decimal]$capNeed,[decimal]$creditEBITDA,[decimal]$grossDebt,
    [decimal]$multiple,[bool]$noAdvances) {
    if ($capNeed -lt 0d) { return [Math]::Max(-$grossDebt,$capNeed*$L) }
    if ($noAdvances) { return 0d }
    $available = [Math]::Max(0d,$multiple*$creditEBITDA-($grossDebt-$budget.CashMinimum))
    return [Math]::Min($available,[Math]::Min($budget.Facility,$capNeed*$L))
}
function Calculate-Scenario($case,[decimal]$discount,[bool]$noAdvances,[bool]$hold,[int]$revision,[bool]$printSchedule) {
    $grow = [decimal]$case.G
    $costOfDebt = [decimal]$case.K
    $loanMultiple = [decimal]$case.Ceiling
    $p = @{}
    $costKeys = @('Cogs','Gna','Sales','RD','SBC','Capex','CoreDA','CAC','Rights')
    foreach ($name in @('Vol','Yield','TfsCount','TfsYield','SubCount','SubYield','Rail','WC') + $costKeys) {
        $p[$name] = Expand-Values $case.$name
    }
    $state = $opening.Clone()
    $fiscal = $fiscal26.Clone()
    $currentRevenue = $novRevenue
    $depreciationCohorts = @()
    $previousDA = $q4.LegacyDA*4d
    $oldDAUsed = 0d
    $taxLosses = $budget.NOLBalance
    $explicitPV = 0d
    $timeFactor = 1d
    $common = $openingCommon
    $preferred = $sep.PrefBook
    $openingEarnout = $budget.PcoOpeningEarnout
    $explicitReinvestmentReturn = $budget.AobReturn
    if ($case.ID -eq 'C') { $explicitReinvestmentReturn = $r }
    for ($i=0;$i -lt 10;$i++) {
        $last = $fiscal.Clone()
        $fiscal.Volume *= 1d+$p.Vol[$i]
        $fiscal.Pay = $fiscal.Volume*$p.Yield[$i]/10d
        $fiscal.Refund *= (1d+$p.TfsCount[$i])*(1d+$p.TfsYield[$i])
        $fiscal.Sub *= (1d+$p.SubCount[$i])*(1d+$p.SubYield[$i])
        $fiscal.Rail *= 1d+$p.Rail[$i]
        if ($i -eq 0) { $fiscal.Rail = $budget.FY27Rail }
        $calendar = @{}
        foreach ($key in @('Volume','Pay','Refund','Sub','Rail')) { $calendar[$key] = ($last[$key]+11d*$fiscal[$key])/12d }
        if ($i -eq 0) {
            $dec = @{Volume=$q4.Volume/3d; Pay=$q4Pay/3d; Refund=$q4.Refund/3d; Sub=$q4.Sub/3d; Rail=$q4.RailDec}
            foreach ($key in $dec.Keys) { $calendar[$key] = 11d*$fiscal[$key]/12d+$dec[$key] }
        }
        $netRevenue = $calendar.Pay+$calendar.Refund+$calendar.Sub+$calendar.Rail
        $cost = @{}
        foreach ($key in $costKeys) {
            $cost[$key] = $netRevenue*$p[$key][$i]
            if ($i -eq 0) {
                $decCost = $q4[$key]/3d
                if ($key -eq 'Cogs') { $decCost += $q4.RailDec*$q4.RailCogs }
                $cost[$key] = ($fiscal.Pay+$fiscal.Refund+$fiscal.Sub+$fiscal.Rail)*11d/12d*$p[$key][$i]+$decCost
            }
        }
        $legacyDA = ($previousDA + 11d*$budget.LegacyCalendar[$i])/12d
        $previousDA = $budget.LegacyCalendar[$i]
        $oldDAUsed += $legacyDA
        $acquiredDA = $legacyDA
        if ($i -lt 8) { $acquiredDA += $budget.PcoDA }
        if ($i -eq 0) { $acquiredDA -= $budget.PcoDA/12d }
        foreach ($age in $depreciationCohorts) { $acquiredDA += $age/$budget.OtherDAyears }
        $da = $acquiredDA + $cost.CoreDA
        $deltaRevenue = $netRevenue-$currentRevenue
        $wcCoef = $p.WC[$i]
        if ($hold -and $i -ge 5) { $wcCoef = $p.WC[4] }
        $wcInvestment = $deltaRevenue*$wcCoef
        if ($i -eq 0) { $wcInvestment += $q4.WC/3d }
        if ($i -lt 2) { $wcInvestment += [decimal]$case.Reset/2d }
        $ebit = $netRevenue - ($cost.Cogs+$cost.Gna+$cost.Sales+$cost.RD+$cost.SBC+$da)
        if ($hold -and $i -ge 5) {
            $cost.Capex = $heldCapex*$netRevenue
            $da = $heldDA*$netRevenue
            $cost.CoreDA = $da-$acquiredDA
            $ebit = $heldMargin*$netRevenue
            Assert-Tie $wcInvestment ($p.WC[4]*$deltaRevenue) 'Held working capital'
        }
        if ($i -eq 4) {
            $heldMargin = $ebit/$netRevenue
            $heldCapex = $cost.Capex/$netRevenue
            $heldDA = $da/$netRevenue
        }
        $investment = $cost.Capex+$cost.CAC+$cost.Rights+$wcInvestment-$da
        if ($i -ge 5) {
            $sustain = $grow/$explicitReinvestmentReturn*[Math]::Max(0d,$ebit*(1d-$budget.CashTax) -
                $legacyDA*$budget.OldTaxBasisPenalty*$budget.CashTax)
            $addedRights = [Math]::Max(0d,$sustain-$investment)*($i-4)/5d
            $cost.Rights += $addedRights
            $investment += $addedRights
        }
        $depreciationCohorts += $cost.Rights
        if ($depreciationCohorts.Count -gt $budget.OtherDAyears) { $depreciationCohorts = $depreciationCohorts[1..($depreciationCohorts.Count-1)] }
        $interest = $state.Debt*$budget.FirstDebtRate
        if ($i -ge 5) { $interest = $state.Debt*$costOfDebt }
        if ($revision -ge 4 -and $i -eq 0) { $interest += $noteCouponCash }
        $preTaxCashBasis = $ebit - $interest + $legacyDA*$budget.OldTaxBasisPenalty
        $lossUsed = [Math]::Max(0d, [Math]::Min($taxLosses,[Math]::Min($budget.AnnualNOL,
            $preTaxCashBasis*$budget.DomesticShare*$budget.NOLLimit)))
        $taxLosses -= $lossUsed
        $tax = [Math]::Max(0d,$preTaxCashBasis*$budget.CashTax-$lossUsed*$budget.FederalTax)
        $minority = $budget.MinorityAnnual*(1d+$i*[decimal]$case.NCI)
        $preferredCash = 0d
        if ($i -eq 0) { $preferredCash=4d*$quarterDiv }
        if ($i -eq 1) { $preferredCash=2d*$quarterDiv }
        $commonIncome = $ebit-$interest-$tax-$minority-$preferredCash
        $payments = $budget.TRApays[$i]
        if ($i -eq 0) { $payments += $sep.CurrentEarnout }
        if ($i -eq 1) {
            $payments += $sep.OldEarnout-$sep.CurrentEarnout
            $revaluation = [decimal]$case.Earn-$openingEarnout
            $state.Goodwill += $revaluation
            $state.Claims += $revaluation
        }
        if ($i -eq 2) { $payments += [decimal]$case.Earn }
        $debtChange = Incremental-Debt $investment ($ebit+$da+$cost.SBC) $state.Debt $loanMultiple $noAdvances
        $netBorrowing = $debtChange-$payments
        $ownerFlow = $commonIncome+$da-$cost.Capex-$wcInvestment-$cost.CAC-$cost.Rights+$netBorrowing
        Assert-Tie $ownerFlow ($commonIncome-$investment+$netBorrowing) 'Owner cash flow'
        $state.WC += $wcInvestment
        $state.Core += $cost.Capex+$cost.CAC-$cost.CoreDA
        $state.Intangible += $cost.Rights-$acquiredDA
        $state.Debt += $debtChange
        $state.Claims -= $payments
        $common += $commonIncome-$ownerFlow
        if ($i -eq 1) { $common += $preferred; $preferred = 0d }
        $ic = $state.WC+$state.Core+$state.Intangible+$state.Goodwill+$nonmoving
        $funding = $state.Debt+$state.Claims+$preferred+$common+$sep.NCI
        Assert-Tie $ic $funding "$($case.ID) P$($i+1) operating balance sheet"
        $timeFactor *= 1d+$discount
        $explicitPV += $ownerFlow/$timeFactor
        if ($i -eq 0) { $yearOneRevenue = $netRevenue; $yearOneEBIT = $ebit }
        if ($printSchedule) {
            Print-Row @('YEAR',$case.ID,($i+1),$netRevenue,($netRevenue+$calendar.Volume*$budget.NetworkBps/10d),
                $ebit,$commonIncome,$da,$cost.Capex,$wcInvestment,($cost.CAC+$cost.Rights),
                $netBorrowing,$ownerFlow,($ownerFlow/$timeFactor),$ic,$funding,$state.Debt)
        }
        $growthCheck = $netRevenue/$currentRevenue-1d
        $currentRevenue = $netRevenue
    }
    if ([Math]::Abs($growthCheck-$grow) -gt .02d) { throw 'P10 growth outside fade limit.' }
    $terminalR = $discount
    if ($revision -lt 2 -and $case.ID -ne 'C') { $terminalR = $budget.AobReturn }
    $p11EBIT = $ebit*(1d+$grow)
    $p11ProxyDA = $legacyDA*(1d+$grow)
    $p11LegacyGAAP = $budget.LegacyCalendar[-1] - $budget.LegacyAmortStep*11d/12d
    $legacyBalance = $oldRights - $q4.LegacyDA*2d/3d - $oldDAUsed
    # Roll the actual legacy amortization only while the original capital remains.
    $p11Penalty = $p11ProxyDA*$budget.OldTaxBasisPenalty
    if ($revision -ge 3) { $p11Penalty = [Math]::Min($legacyBalance,$p11LegacyGAAP)*$budget.OldTaxBasisPenalty }
    $nopat = $p11EBIT - [Math]::Max(0d,($p11EBIT+$p11Penalty)*$budget.CashTax)
    $p11Investment = $grow/$terminalR*$nopat
    $p11Credit = ($ebit+$da+$cost.SBC)*(1d+$grow)
    $p11Minority = $minority*(1d+$grow)
    $p11DebtChange = Incremental-Debt $p11Investment $p11Credit $state.Debt $loanMultiple $noAdvances
    $p11Interest = $state.Debt*$costOfDebt
    $p11Tax = [Math]::Max(0d,($p11EBIT+$p11Penalty-$p11Interest)*$budget.CashTax)
    $p11NetIncome = $p11EBIT-$p11Interest-$p11Tax-$p11Minority
    $p11Owner = $p11NetIncome-$p11Investment+$p11DebtChange
    $p11Capex = $cost.Capex*(1d+$grow)
    $p11DA = $da*(1d+$grow)
    $p11WC = $netRevenue*$grow*$wcCoef
    $p11Other = $p11Investment-$p11Capex+$p11DA-$p11WC
    Assert-Tie $p11Investment ($p11Capex-$p11DA+$p11WC+$p11Other) 'P11 reinvestment tie'
    $tv = $p11Owner/($discount-$grow)
    $firstDraw = 0
    if ($revision -ge 1) {
        # Accrue interest on opening principal, advance at period end, and re-test
        # the same assumed lender constraints in every terminal year.
        $tv = 0d
        $scale = 1d
        $df = 1d
        $roll = $state.Debt
        $left = $legacyBalance
        for ($t=0;$t -lt $budget.TerminalYears;$t++) {
            $df *= 1d+$discount
            $taxPenalty = $p11Penalty*$scale
            if ($revision -ge 3) {
                $charge = [Math]::Min($left,[Math]::Max(0d,$p11LegacyGAAP-$budget.LegacyAmortStep*$t))
                $left -= $charge
                $taxPenalty = $charge*$budget.OldTaxBasisPenalty
            }
            # Current NOPAT is authoritative when finite tax amortization changes.
            $nowEbit = $p11EBIT*$scale
            $nowNopat = $nowEbit-[Math]::Max(0d,($nowEbit+$taxPenalty)*$budget.CashTax)
            $nowInvestment = $grow/$terminalR*$nowNopat
            $advance=Incremental-Debt $nowInvestment ($p11Credit*$scale) $roll $loanMultiple $noAdvances
            if ($firstDraw -eq 0 -and $advance -gt 0d) { $firstDraw=11+$t }
            $chargeInterest = $costOfDebt*$roll
            $chargeTax = [Math]::Max(0d,($nowEbit+$taxPenalty-$chargeInterest)*$budget.CashTax)
            $nowOwner = $nowEbit-$chargeInterest-$chargeTax-$p11Minority*$scale-$nowInvestment+$advance
            if ($t -eq 0) { Assert-Tie $nowOwner $p11Owner 'Terminal cash flow timing' }
            $tv += $nowOwner/$df
            $roll += $advance
            $scale *= 1d+$grow
        }
    }
    $unfloored = ($explicitPV + $tv/$timeFactor + $excess)/$shares
    return [pscustomobject]@{
        Value=[Math]::Max(0d,$unfloored); Unfloored=$unfloored; PV=$explicitPV; PVTV=$tv/$timeFactor
        R=$terminalR; Nopat=$nopat; NI=$p11Investment; FirstDebt=$p11DebtChange; FirstCF=$p11Owner
        FirstDraw=$firstDraw; ResidualLegacy=$legacyBalance; Margin=$ebit/$netRevenue; Year10Growth=$growthCheck
        P5Margin=$heldMargin; P5Capex=$heldCapex; P5DA=$heldDA; P5WC=$p.WC[4]; ClosingDebt=$state.Debt
        NetIncome=$p11NetIncome; TerminalCapex=$p11Capex; TerminalDA=$p11DA; TerminalWC=$p11WC
        TerminalOther=$p11Other; TerminalLegacy=$p11LegacyGAAP; ReinvestmentShare=$grow/$terminalR
        LastInvestment=$investment; IncrementalEBIT=($ebit-$yearOneEBIT)/($netRevenue-$yearOneRevenue)
        GordonDifference=$tv-$p11Owner/($discount-$grow)
    }
}

# Restructuring estate, entered independently from the stated property marks and claim ordering.
$estate = .72d*($opening.Goodwill+$opening.Intangible)+.60d*$opening.Core+$budget.CashMinimum+
    .90d*$sep.Receivables+.50d*($sep.OtherCurrent+$sep.OtherNC-$sep.Securities)+
    ($sep.SettlementAssets-$sep.SettlementLiab)-($sep.Payables+$sep.Accruals-$sep.PreferredPayable-$sep.CurrentEarnout)+($sep.ROU-$sep.LeaseLiab)
$senior = $opening.Debt+$opening.Claims+$budget.PrefFace*$budget.PrefShares+$sep.NCI+125d+4d*$quarterDiv
$ePrice = ($estate+$excess-$senior)/(1d+$r)/$shares
$ePriceCorrected = ($estate+$excess-$senior-$noteCouponCash)/(1d+$r)/$shares
Print-Row @('E','ESTATE',$estate,$senior,$ePrice,[Math]::Max(0d,$ePrice),($senior-$excess),
    ($estate+.28d*($opening.Goodwill+$opening.Intangible)+$excess-$senior),$ePriceCorrected,$noteCouponCash)
$priorPrices = @{}
$priorWeighted = 0d
for ($revision=0;$revision -le 4;$revision++) {
    $weighted = 0d
    foreach ($case in $caseList) {
        $result = Calculate-Scenario $case $r $false $false $revision $false
        $weighted += [decimal]$case.P*$result.Value
        Print-Row @('STAGE',$revision,$case.ID,$result.Value,$result.PV,$result.PVTV,$result.R,$result.Nopat,
            $result.NI,$result.FirstDebt,$result.FirstCF,$result.ClosingDebt,$result.ResidualLegacy,$result.FirstDraw)
        if ($revision -gt 0 -and $result.Value -ne $priorPrices[$case.ID]) {
            Print-Row @('CHANGE',$revision,$case.ID,[decimal]$case.P,$priorPrices[$case.ID],$result.Value)
        }
        $priorPrices[$case.ID] = $result.Value
    }
    Print-Row @('TOTAL',$revision,$weighted)
    if ($revision -gt 0) { Print-Row @('EFFECT',$revision,($weighted-$priorWeighted)) }
    $priorWeighted = $weighted
}
foreach ($case in $caseList) {
    $main = @(Calculate-Scenario $case $r $false $false 4 $true)
    $main[0..9] | Write-Output
    $value = $main[-1]
    $down = Calculate-Scenario $case ($r-$budget.RiskStep) $false $false 4 $false
    $up = Calculate-Scenario $case ($r+$budget.RiskStep) $false $false 4 $false
    $credit = Calculate-Scenario $case $r $true $false 4 $false
    $frozen = Calculate-Scenario $case $r $false $true 4 $false
    $oldDown = Calculate-Scenario $case ($r-$budget.RiskStep) $false $false 0 $false
    $oldUp = Calculate-Scenario $case ($r+$budget.RiskStep) $false $false 0 $false
    $oldCredit = Calculate-Scenario $case $r $true $false 0 $false
    $oldFrozen = Calculate-Scenario $case $r $false $true 0 $false
    Print-Row @('SENS',$case.ID,$down.Value,$up.Value,$credit.Value,$frozen.Value)
    Print-Row @('ORIGINAL-SENS',$case.ID,$oldDown.Value,$oldUp.Value,$oldCredit.Value,$oldFrozen.Value,
        $value.P5Margin,$value.P5Capex,$value.P5DA,$value.P5WC,$value.Margin,$value.Year10Growth)
    Print-Row @('TERMINAL',$case.ID,$value.NetIncome,$value.TerminalCapex,$value.TerminalDA,$value.TerminalWC,
        $value.TerminalOther,$value.TerminalLegacy,$value.ReinvestmentShare,$value.LastInvestment,
        $value.IncrementalEBIT,$value.GordonDifference)
    $endpointWC = (Expand-Values $case.WC)[-1]
    $reportedWC = $frozen.TerminalWC * $endpointWC / $frozen.P5WC
    Print-Row @('HELD-WC',$case.ID,$reportedWC,$frozen.TerminalWC,
        ($frozen.TerminalOther+$frozen.TerminalWC-$reportedWC),$frozen.TerminalOther)
}
