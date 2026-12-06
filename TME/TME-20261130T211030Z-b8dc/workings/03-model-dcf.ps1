param([ValidateSet('Summary','Schedules','All')][string]$OutputMode = 'All')
$ErrorActionPreference = 'Stop'

# Dates, rate and security. Monetary input amounts are RMB millions unless noted.
$asOf = '2026-11-30'
$fx = 6.6527d
$shares = 1579.933851d
$treasury10 = 0.0493d
$erp = 0.0441d
$r = $treasury10 + $erp
$probabilities = [ordered]@{ A = 0.50d; B = 0.15d; C = 0.30d; D = 0.05d }

# September 2026 6-K, balance sheet and income statements. June Note 23
# balances are proxies for subcomponents of September other payables.
$sep = @{ Assets = 122357d; Liability = 41776d; Equity = 80581d;
    Cash = 22633d; TermCurrent = 12719d; TermNoncurrent = 16140d;
    FVOCI = 18608d; EquityMethod = 2759d; OtherInvestment = 1074d;
    PPE = 1645d; Land = 2236d; ROU = 296d; Intangible = 5550d; Goodwill = 29773d;
    OtherLongAssets = 463d; DTA = 574d; DTL = 1584d; LongDeferred = 480d;
    Inventory = 96d; Receivable = 3659d; CurrentOtherAsset = 4132d;
    AP = 7098d; OtherCurrentLiability = 4232d; CurrentTax = 869d; CurrentDeferred = 4844d; OtherLongLiability = 573d;
    CurrentLoan = 5855d; LongLoan = 5878d; Notes = 10034d; Leases = 329d }
$claims = @{ CurrentInvestment = 410d; CurrentPut = 218d; LongPut = 230d; CurrentDeal = 108d; LongDeal = 216d }
$hist24 = @{ Equity = 69726d; Debt = 5726d; Leases = 325d; Claims = 0d; Cash = 37582d; Investments = 19522d; Sales = 28401d }
$hist25 = @{ Equity = 83050d; Debt = 3497d; Leases = 316d; Claims = 380d; Cash = 38043d; Investments = 28276d; Sales = 32902d }
$histSep25 = @{ Equity = 85433d; Debt = 3534d; Leases = 331d; Claims = 365d; Cash = 36080d; Investments = 33151d; Sales = 31719d }
$history = @{ LtmSales = 34410d; LtmCoreEBIT = 9895d; LtmTax = 1888d; LtmPBT = 11083d;
    FY25CoreEBIT = 9678d; FY25Tax = 1924d; FY25CashTax = 1821d; FY25PBT = 13277d; FY25UMG = 2373d }
$minCashRate = 0.07d
$trappedShare = 0.25d
$investmentRecovery = 0.90d,0.70d,0.60d
$minorityShare = 0.03d
$octNovBuybacks = 0d # Unverified as of valuation. Add verified amount here if obtained.
$quarterInterestRate = 0.0325d
$quarterTaxRate = 0.18d
$quarterCapex = 0.041d
$quarterDA = 0.05d

# Stream order: legacy membership, legacy marketing/consumption, Ximalaya, social/other.
# 9M membership/marketing include parts of Ximalaya. Its 9M revenue is
# H1 filed RMB407m plus a Q3 judgment, then allocated using the membership mix.
$ytdMembership = 14345d
$ytdCommercial = 7456d
$ytdSocial = 3968d
$audioH1 = 407d
$audioQ3 = 850d
$audioMembershipMix = 0.53d
$q4 = [decimal[]](4600,2400,880,1280)
$q4Gross = [decimal[]](0.50d,0.26d,0.52d,0.40d)
$q4Opex = [decimal[]](0.035d,0.070d,0.065d)

# Each linear path has anchors at P1, P5 and P10. Revenue rates are decimals.
# 'Quantity' is monetized activity, not always a discrete customer count.
$cases = @{
 A = @{ Name='Music Retention'; G=0.02d; R=0.125d;
    Members=0.015d,0.014d,0.004d; ARPU=0.04d,0.03d,0.016d;
    CommerceQty=0.04d,0.027d,0.015d; CommerceYield=0.01d,0.012d,0.008d;
    AudioQty=0.05d,0.033d,0.013d; AudioYield=0.03d,0.019d,0.009d;
    SocialQty=-0.08d,-0.035d,-0.007d; SocialYield=-0.03d,-0.016d,0d;
    GrossMembership=0.505d,0.520d,0.510d; GrossCommerce=0.260d,0.283d,0.285d;
    GrossAudio=0.510d,0.525d,0.520d; GrossSocial=0.395d,0.370d,0.355d;
    SM=0.036d,0.038d,0.037d; RD=0.069d,0.068d,0.067d; GA=0.062d,0.057d,0.058d;
    CA=0.228d,0.227d,0.225d; NWC=-0.238d,-0.232d,-0.220d;
    Capex=0.041d,0.052d,0d; DA=0.048d,0.035d,0.032d; Interest=0.0325d,0.037d,0.038d }
 B = @{ Name='Audio Integration'; G=0.025d; R=0.135d;
    Members=0.02d,0.018d,0.006d; ARPU=0.045d,0.037d,0.019d;
    CommerceQty=0.055d,0.037d,0.019d; CommerceYield=0.015d,0.013d,0.010d;
    AudioQty=0.12d,0.075d,0.020d; AudioYield=0.065d,0.04d,0.014d;
    SocialQty=-0.08d,-0.035d,-0.007d; SocialYield=-0.03d,-0.016d,0d;
    GrossMembership=0.510d,0.530d,0.520d; GrossCommerce=0.260d,0.293d,0.295d;
    GrossAudio=0.515d,0.560d,0.550d; GrossSocial=0.395d,0.370d,0.355d;
    SM=0.038d,0.039d,0.037d; RD=0.073d,0.072d,0.070d; GA=0.064d,0.057d,0.055d;
    CA=0.235d,0.243d,0.238d; NWC=-0.228d,-0.214d,-0.205d;
    Capex=0.048d,0.065d,0d; DA=0.050d,0.042d,0.036d; Interest=0.0325d,0.037d,0.038d }
 C = @{ Name='Competitive Erosion'; G=0.010d; R=$r;
    Members=-0.01d,-0.030d,-0.005d; ARPU=0.018d,0.002d,0.013d;
    CommerceQty=0.01d,-0.015d,0.010d; CommerceYield=-0.02d,-0.015d,0.002d;
    AudioQty=0.03d,0.006d,0.01d; AudioYield=0.01d,0.002d,0.006d;
    SocialQty=-0.10d,-0.05d,-0.01d; SocialYield=-0.03d,-0.02d,-0.004d;
    GrossMembership=0.487d,0.449d,0.433d; GrossCommerce=0.250d,0.225d,0.221d;
    GrossAudio=0.495d,0.470d,0.455d; GrossSocial=0.385d,0.345d,0.330d;
    SM=0.043d,0.060d,0.052d; RD=0.071d,0.073d,0.068d; GA=0.066d,0.067d,0.063d;
    CA=0.236d,0.250d,0.245d; NWC=-0.228d,-0.183d,-0.171d;
    Capex=0.042d,0.046d,0d; DA=0.048d,0.037d,0.030d; Interest=0.0325d,0.044d,0.046d }
}
$taxPath = 0.18d,0.19d,0.20d
$preFade = 5
$distress = @{ Years=3; LiquidFraction=0.15d; FVOCIFraction=0.70d; CostFraction=0.08d }

function Sum-Decimal([decimal[]]$Values) {
    [decimal]$result = 0
    foreach ($value in $Values) { $result += $value }
    $result
}
function At-Period([decimal[]]$Points, [int]$Period) {
    if ($Period -le 5) { return $Points[0] + ($Points[1] - $Points[0]) * ([decimal]($Period - 1) / 4d) }
    $Points[1] + ($Points[2] - $Points[1]) * ([decimal]($Period - 5) / 5d)
}
function Get-Discount([decimal]$Rate, [int]$Years) {
    [decimal]$factor = 1
    for ($year = 1; $year -le $Years; $year++) { $factor *= 1d + $Rate }
    $factor
}
function Assert-Near([decimal]$Actual, [decimal]$Expected, [string]$Message) {
    if ([math]::Abs($Actual - $Expected) -gt 0.0000000001d) { throw "$Message ($Actual vs $Expected)" }
}
Assert-Near (Get-Discount 0.1d 2) 1.21d 'Discount check failed'
Assert-Near (Sum-Decimal ([decimal[]]@($probabilities.Values))) 1d 'Probabilities do not sum to one'

$startCash = $sep.Cash + $sep.TermCurrent + $sep.TermNoncurrent
$startInvestments = $sep.FVOCI + $sep.EquityMethod + $sep.OtherInvestment
$fundedDebt = $sep.CurrentLoan + $sep.LongLoan + $sep.Notes + $sep.Leases
$currentClaims = $claims.CurrentInvestment + $claims.CurrentPut + $claims.CurrentDeal
$longClaims = $claims.LongPut + $claims.LongDeal
$nonFundedClaims = $currentClaims + $longClaims
$fixedSep = $sep.PPE + $sep.Land + $sep.ROU + $sep.Intangible
$otherAssets = $sep.Goodwill + $sep.OtherLongAssets + $sep.DTA
$otherLiab = $sep.DTL + $sep.LongDeferred + $sep.OtherLongLiability - $longClaims
$caSep = $sep.Inventory + $sep.Receivable + $sep.CurrentOtherAsset
$clSep = $sep.AP + $sep.OtherCurrentLiability + $sep.CurrentTax + $sep.CurrentDeferred - $currentClaims
$cashMin = $history.LtmSales * $minCashRate
$wcSep = $caSep + $cashMin - $clSep
$investedCapital = $fixedSep + $otherAssets - $otherLiab + $wcSep
$L = $fundedDebt / $investedCapital
Assert-Near ($investedCapital - $fundedDebt) ($sep.Equity + $nonFundedClaims - $startCash - $startInvestments + $cashMin) 'Opening operating capital does not reconcile'

$q4Total = Sum-Decimal $q4
$q4GrossProfit = 0d
for ($i = 0; $i -lt $q4.Count; $i++) { $q4GrossProfit += $q4[$i] * $q4Gross[$i] }
$q4Ebit = $q4GrossProfit - $q4Total * (Sum-Decimal $q4Opex)
$audioYtd = $audioH1 + $audioQ3
$fy26 = [decimal[]]@(
    ($ytdMembership - $audioYtd * $audioMembershipMix + $q4[0]),
    ($ytdCommercial - $audioYtd * (1d - $audioMembershipMix) + $q4[1]),
    ($audioYtd + $q4[2]),
    ($ytdSocial + $q4[3])
)
$fy26Total = Sum-Decimal $fy26
$decFraction = 1d / 3d
$stub = 1d - $decFraction
$novSalesBasis = $history.LtmSales + $stub * ($fy26Total - $history.LtmSales)
$caNov = $caSep * $novSalesBasis / $history.LtmSales
$clNov = $clSep * $novSalesBasis / $history.LtmSales
$minNov = $minCashRate * $novSalesBasis
$wcNov = $caNov + $minNov - $clNov
$stubCapex = $stub * $q4Total * $quarterCapex
$stubDA = $stub * $q4Total * $quarterDA
$stubNI = ($stub * $q4Ebit - $fundedDebt * $quarterInterestRate / 6d) * (1d - $quarterTaxRate) * (1d - $minorityShare)
$stubInvestment = $stubCapex - $stubDA + $wcNov - $wcSep
$stubBorrowing = $L * $stubInvestment
$stubFCFE = $stubNI - $stubInvestment + $stubBorrowing
$openDebt = $fundedDebt + $stubBorrowing
$openFixed = $fixedSep + $stubCapex - $stubDA
$openEquity = $openFixed + $otherAssets - $otherLiab + $wcNov - $openDebt
$novLiquid = $startCash + $stubFCFE + $minNov - $cashMin - $octNovBuybacks
$trappedCash = $trappedShare * ($novLiquid - $minNov)
$equityAssets = $novLiquid - $minNov - $trappedCash + $sep.FVOCI * $investmentRecovery[0] + $sep.EquityMethod * $investmentRecovery[1] + $sep.OtherInvestment * $investmentRecovery[2] - $nonFundedClaims

function Historical-IC($Row) {
    $Row.Equity + $Row.Debt + $Row.Leases + $Row.Claims - $Row.Cash - $Row.Investments + $minCashRate * $Row.Sales
}
$ic24 = Historical-IC $hist24
$ic25 = Historical-IC $hist25
$normTax25 = $history.FY25Tax / ($history.FY25PBT - $history.FY25UMG)
$cashTax25 = $history.FY25CashTax / ($history.FY25PBT - $history.FY25UMG)
$roic25 = $history.FY25CoreEBIT * (1d - $normTax25) / (($ic24 + $ic25) / 2d)
$icSep25 = Historical-IC $histSep25
$roicLtm = $history.LtmCoreEBIT * (1d - $history.LtmTax / $history.LtmPBT) / (($icSep25 + $investedCapital) / 2d)

function Get-Model([string]$Id, [decimal]$Discount, [bool]$NoBorrowing, [object]$Frozen) {
    $case = $cases[$Id]
    $newReturn = $case.R
    if ($Id -eq 'C') { $newReturn = $Discount }
    # Fixed operating capex assumptions for pure discount sensitivities.
    $capitalReturnForCapex = $case.R
    $debtShare = $L
    if ($NoBorrowing) { $debtShare = 0d }
    $debt = $openDebt
    $fixed = $openFixed
    $wc = $wcNov
    $equity = $openEquity
    [decimal]$pv = 0
    $schedule = [System.Collections.Generic.List[object]]::new()
    $revenue = $fy26
    for ($p = 1; $p -le 10; $p++) {
        $qty = (At-Period $case.Members $p),(At-Period $case.CommerceQty $p),(At-Period $case.AudioQty $p),(At-Period $case.SocialQty $p)
        $price = (At-Period $case.ARPU $p),(At-Period $case.CommerceYield $p),(At-Period $case.AudioYield $p),(At-Period $case.SocialYield $p)
        $grossRate = (At-Period $case.GrossMembership $p),(At-Period $case.GrossCommerce $p),(At-Period $case.GrossAudio $p),(At-Period $case.GrossSocial $p)
        $sales = [decimal[]]::new(4)
        $fiscal27 = [decimal[]]::new(4)
        for ($j = 0; $j -lt 4; $j++) {
            $growth = (1d + $qty[$j]) * (1d + $price[$j])
            if ($p -eq 1) {
                $runRate = $fy26[$j]
                if ($j -eq 2) { $runRate = 4d * $q4[$j] }
                $fiscal27[$j] = $runRate * $growth
                $sales[$j] = $q4[$j] * $decFraction + $fiscal27[$j] * (1d - $decFraction * $q4[$j] / $runRate)
            } else {
                $sales[$j] = $revenue[$j] * $growth
            }
        }
        $totalSales = Sum-Decimal $sales
        $priorTotal = Sum-Decimal $revenue
        if ($p -eq 1) { $priorTotal = $novSalesBasis }
        $grossProfit = 0d
        for ($j = 0; $j -lt 4; $j++) { $grossProfit += $sales[$j] * $grossRate[$j] }
        $sm = $totalSales * (At-Period $case.SM $p)
        $rd = $totalSales * (At-Period $case.RD $p)
        $ga = $totalSales * (At-Period $case.GA $p)
        $ebit = $grossProfit - $sm - $rd - $ga
        $taxRate = At-Period $taxPath $p
        $interestRate = At-Period $case.Interest $p
        $caRatio = At-Period $case.CA $p
        $wcRatio = At-Period $case.NWC $p
        $daRatio = At-Period $case.DA $p
        # Set mature capex from required steady-state net investment, then
        # fade toward it beginning after the pre-fade anchor. P10 mix supplies
        # the exact margin for the terminal steady-state reconciliation.
        if ($p -le 5) {
            $capexRatio = At-Period $case.Capex $p
        } else {
            $targetCapex = $case.DA[2] + ($case.G / $capitalReturnForCapex) * ($ebit / $totalSales) * (1d - $taxPath[2]) - ($case.NWC[2] + $minCashRate) * $case.G / (1d + $case.G)
            $capexRatio = At-Period @($case.Capex[0],$case.Capex[1],$targetCapex) $p
        }
        if ($null -ne $Frozen -and $p -gt $preFade) {
            $ebit = $totalSales * $Frozen.Margin
            # Preserve the selling/R&D paths, with the frozen margin difference in G&A.
            $ga = $grossProfit - $sm - $rd - $ebit
            $caRatio = $Frozen.CARatio
            $wcRatio = $Frozen.WCRatio
            $capexRatio = $Frozen.CapexRatio
            $daRatio = $Frozen.DARatio
        }
        $interest = $debt * $interestRate
        $tax = ($ebit - $interest) * $taxRate
        $nci = ($ebit - $interest - $tax) * $minorityShare
        $ni = $ebit - $interest - $tax - $nci
        $ca = $totalSales * $caRatio
        $opCash = $totalSales * $minCashRate
        $cl = $ca - $totalSales * $wcRatio
        $endingWC = $ca + $opCash - $cl
        $changeWC = $endingWC - $wc
        $capex = $totalSales * $capexRatio
        $da = $totalSales * $daRatio
        $netInvestment = $capex - $da + $changeWC
        $borrowing = $debtShare * $netInvestment
        $fcfe = $ni - $netInvestment + $borrowing
        $debt += $borrowing
        $equity += $ni - $fcfe
        $fixed += $capex - $da
        $operatingAssets = $ca + $opCash + $fixed + $otherAssets
        $operatingLiab = $cl + $otherLiab
        Assert-Near $operatingAssets ($operatingLiab + $debt + $equity) "$Id balance sheet failed at P$p"
        $pv += $fcfe / (Get-Discount $Discount $p)
        $schedule.Add([pscustomobject]@{ P=$p; Sales=$sales; Fiscal27=$fiscal27; Revenue=$totalSales; Growth=$totalSales/$priorTotal-1d;
            Qty=$qty; Price=$price; Gross=$grossProfit; SM=$sm; RD=$rd; GA=$ga; EBIT=$ebit; Margin=$ebit/$totalSales;
            Interest=$interest; InterestRate=$interestRate; Tax=$tax; TaxRate=$taxRate; NCI=$nci; NI=$ni;
            DA=$da; Capex=$capex; ChangeWC=$changeWC; Investment=$netInvestment; NetBorrow=$borrowing; FCFE=$fcfe;
            CA=$ca; Cash=$opCash; CL=$cl; Fixed=$fixed; Assets=$operatingAssets; OperatingLiab=$operatingLiab; Debt=$debt; Equity=$equity;
            CARatio=$caRatio; WCRatio=$wcRatio; CapexRatio=$capexRatio; DARatio=$daRatio })
        $revenue = $sales
        $wc = $endingWC
    }

    $p10 = $schedule[9]
    $p11Revenue = $p10.Revenue * (1d + $case.G)
    $p11Ebit = $p11Revenue * $p10.Margin
    $p11Nopat = $p11Ebit * (1d - $p10.TaxRate)
    $p11Interest = $debt * $p10.InterestRate
    $p11Tax = ($p11Ebit - $p11Interest) * $p10.TaxRate
    $p11Nci = ($p11Ebit - $p11Interest - $p11Tax) * $minorityShare
    $p11NI = $p11Ebit - $p11Interest - $p11Tax - $p11Nci
    $p11Investment = $case.G / $newReturn * $p11Nopat
    $p11Borrowing = $debtShare * $p11Investment
    $p11FCFE = $p11NI - $p11Investment + $p11Borrowing
    if ($null -eq $Frozen -and $Discount -eq $r) {
        $investmentFromRatios = $p11Revenue * ($p10.CapexRatio - $p10.DARatio) + ($p11Revenue - $p10.Revenue) * ($p10.WCRatio + $minCashRate)
        Assert-Near $investmentFromRatios $p11Investment "$Id terminal reinvestment does not reconcile"
    }
    $terminal = $p11FCFE / ($Discount - $case.G)
    $pvTerminal = $terminal / (Get-Discount $Discount 10)
    $raw = ($pv + $pvTerminal + $equityAssets) / $fx / $shares
    [pscustomobject]@{ Schedule=$schedule; G=$case.G; R=$newReturn; PV=$pv; PVTerminal=$pvTerminal; Terminal=$terminal; Raw=$raw;
        Price=[math]::Max(0d,$raw); P11=[pscustomobject]@{ Sales=$p11Revenue; EBIT=$p11Ebit; NOPAT=$p11Nopat; Interest=$p11Interest;
        Tax=$p11Tax; NCI=$p11Nci; NI=$p11NI; Investment=$p11Investment; Borrow=$p11Borrowing; FCFE=$p11FCFE } }
}

function Get-Distress([decimal]$Rate) {
    $cashCollected = $novLiquid * $distress.LiquidFraction
    $investmentsCollected = $sep.FVOCI * $distress.FVOCIFraction
    $assets = $cashCollected + $investmentsCollected
    $cost = $assets * $distress.CostFraction
    $residual = $assets - $cost - $openDebt - $nonFundedClaims
    $raw = $residual / (Get-Discount $Rate $distress.Years) / $fx / $shares
    $cashBreakEven = (($openDebt + $nonFundedClaims) / (1d - $distress.CostFraction) - $investmentsCollected) / $novLiquid
    [pscustomobject]@{ Cash=$cashCollected; Investments=$investmentsCollected; Assets=$assets; Cost=$cost;
        Residual=$residual; CashBreakEven=$cashBreakEven; Raw=$raw; Price=[math]::Max(0d,$raw) }
}

function Write-Row([object[]]$Columns, [int]$Digits=2) {
    ($Columns | ForEach-Object { if ($_ -is [decimal]) { $_.ToString("F$Digits", [Globalization.CultureInfo]::InvariantCulture) } else { $_ } }) -join ' | '
}
function Money([decimal[]]$Amounts) { foreach ($amount in $Amounts) { $amount / $fx } }

$grossFinancialAssetValue = $sep.FVOCI * $investmentRecovery[0] + $sep.EquityMethod * $investmentRecovery[1] + $sep.OtherInvestment * $investmentRecovery[2]
Write-Row @('r',($r*100d),'L',($L*100d),'IC',($investedCapital/$fx),'excess',($equityAssets/$fx),'shares',$shares) 6
Write-Row (@('Opening bridge USD: Sep liquidity / min cash Sep / Nov / Oct-Nov NI / DA / capex / WC / borrowing / FCFE / Nov liquidity / trapped / investment proceeds / debt-like claims / Sep debt / Nov debt') + @(Money @($startCash,$cashMin,$minNov,$stubNI,$stubDA,$stubCapex,($wcNov-$wcSep),$stubBorrowing,$stubFCFE,$novLiquid,$trappedCash,$grossFinancialAssetValue,$nonFundedClaims,$fundedDebt,$openDebt))) 4
Write-Row (@('Opening operating BS USD: CA, cash, CL, fixed, other assets, other liabilities, debt, equity') + @(Money @($caNov,$minNov,$clNov,$openFixed,$otherAssets,$otherLiab,$openDebt,$openEquity))) 4
Write-Row @('Historical IC FY24/25 USD',($ic24/$fx),($ic25/$fx),'FY25 normalized tax/cash tax/ROIC %',($normTax25*100d),($cashTax25*100d),($roic25*100d)) 4
Write-Row @('Historical September 2025 IC USD',($icSep25/$fx),'LTM September 2026 ROIC %',($roicLtm*100d)) 4
Write-Row (@('Q4 2026 revenues / total / gross / EBIT USD') + @(Money $q4) + @(Money @($q4Total,$q4GrossProfit,$q4Ebit)))
Write-Row (@('FY26e revenues / total USD') + @(Money $fy26) + @(Money @($fy26Total)))

[decimal]$weighted = 0
foreach ($id in @('A','B','C')) {
    $base = Get-Model $id $r $false $null
    $minus = Get-Model $id ($r-0.01d) $false $null
    $plus = Get-Model $id ($r+0.01d) $false $null
    $unleveredIncrement = Get-Model $id $r $true $null
    $held = Get-Model $id $r $false $base.Schedule[$preFade-1]
    $weighted += $base.Price * $probabilities[$id]
    Write-Row (@($id,'PV10/PVTV/TV USD') + @(Money @($base.PV,$base.PVTerminal,$base.Terminal)) + @('Unfloored/base/minus/plus/no new debt/pre-fade',$base.Raw,$base.Price,$minus.Price,$plus.Price,$unleveredIncrement.Price,$held.Price)) 4
    Write-Row @($id,'g/R/g over R %',($base.G*100d),($base.R*100d),($base.G/$base.R*100d),'P10 growth/margin/capex/D&A/WC ex cash %',($base.Schedule[9].Growth*100d),($base.Schedule[9].Margin*100d),($base.Schedule[9].CapexRatio*100d),($base.Schedule[9].DARatio*100d),($base.Schedule[9].WCRatio*100d)) 4
    Write-Row (@($id,'P11 revenue/EBIT/NOPAT/interest/tax/NCI/NI/investment/borrow/FCFE USD') + @(Money @($base.P11.Sales,$base.P11.EBIT,$base.P11.NOPAT,$base.P11.Interest,$base.P11.Tax,$base.P11.NCI,$base.P11.NI,$base.P11.Investment,$base.P11.Borrow,$base.P11.FCFE)))
    Write-Row (@($id,'Calendar FY27 projected stream revenues USD') + @(Money $base.Schedule[0].Fiscal27))
    if ($OutputMode -eq 'Summary') { continue }
    'P | membership | commerce | audio | social | sales | gross | S&M | R&D | G&A | EBIT | interest | tax | NCI | NI | D&A | capex | change WC | net borrowing | FCFE'
    foreach ($row in $base.Schedule) {
        Write-Row (@($row.P) + @(Money $row.Sales) + @(Money @($row.Revenue,$row.Gross,$row.SM,$row.RD,$row.GA,$row.EBIT,$row.Interest,$row.Tax,$row.NCI,$row.NI,$row.DA,$row.Capex,$row.ChangeWC,$row.NetBorrow,$row.FCFE))) 1
    }
    'P | CA ex cash | op cash | fixed | total assets | CL ex debt | total op liabilities | debt | op equity | growth % | EBIT margin %'
    foreach ($row in $base.Schedule) {
        Write-Row (@($row.P) + @(Money @($row.CA,$row.Cash,$row.Fixed,$row.Assets,$row.CL,$row.OperatingLiab,$row.Debt,$row.Equity)) + @(($row.Growth*100d),($row.Margin*100d))) 1
    }
}
$d = Get-Distress $r
$weighted += $d.Price * $probabilities['D']
Write-Row (@('D liquid / investments / gross recovery / costs / residual USD') + @(Money @($d.Cash,$d.Investments,$d.Assets,$d.Cost,$d.Residual)) + @('Break-even cash recovery percent/raw/base/minus/plus',($d.CashBreakEven*100d),$d.Raw,$d.Price,(Get-Distress ($r-0.01d)).Price,(Get-Distress ($r+0.01d)).Price)) 4
Write-Row @('Weighted USD per ADS',$weighted) 4

