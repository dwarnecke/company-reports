# QXO stage 03 model: outcome DCFs as of 2026-11-09
# All amounts are USD millions except per-share values and ratios.
# Decimal arithmetic is used throughout, including repeated multiplication for discount factors.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function A([string[]]$xs) { return @($xs | ForEach-Object { D $_ }) }
function R2([decimal]$x) { return [decimal]::Round($x, 2) }
function R4([decimal]$x) { return [decimal]::Round($x, 4) }
function Pct([decimal]$x) { return [decimal]::Round($x * (D '100'), 2) }
function Max0([decimal]$x) { if ($x -gt 0) { return $x } else { return (D '0') } }
function AbsD([decimal]$x) { if ($x -lt 0) { return -$x } else { return $x } }

# Required constants
$Treasury10Y = D '0.0488'       # Treasury Daily Par Yield Curve, 2026-11-09
$ImpliedERP = D '0.0420'        # Damodaran, 2026-10-01, TTM adjusted payout
$Hurdle = $Treasury10Y + $ImpliedERP
$ValuationDate = [datetime]'2026-11-09'
$Shares = D '1707.991565'
$ExcessAssets = D '449.6'
$OperatingCash = D '500.0'
$OpeningDebt = D '8959.8'

# Post-TopBuild pro forma combined opening operating balance sheet.
$OpeningTotalAssets = D '34865.5'
$OperatingLiabilities = (D '1774.5') + (D '942.7') + (D '224.3') + (D '887.7') + (D '58.3') + (D '148.0') + (D '2668.1') + (D '86.6')
$OpeningInvestedCapital = $OpeningTotalAssets - $ExcessAssets - $OperatingLiabilities
$LeverageShare = $OpeningDebt / $OpeningInvestedCapital
$OpeningNWC = ((D '2280.0') + (D '2396.7') + (D '487.6') + (D '52.5') + (D '153.8')) - ((D '1774.5') + (D '942.7'))
$OpeningNetPPE = D '1155.8'
$OpeningOtherInvestedAssets = $OpeningInvestedCapital - $OperatingCash - $OpeningNWC - $OpeningNetPPE

# Rebuild the 2026-Q3 annualized revenue run rate into three segments using filed 2025 mix.
$Beacon2025ProFormaRevenue = (D '6842.2') + (D '2694.6')
$Beacon2024RoofMix = ((D '4833.5') + (D '2674.1')) / (D '9763.2')
$Roof2025 = $Beacon2025ProFormaRevenue * $Beacon2024RoofMix
$Distribution2025 = ($Beacon2025ProFormaRevenue * ((D '1') - $Beacon2024RoofMix)) + (D '2337.8') + (D '2226.233')
$Installation2025 = D '3182.853'
$RunRateRevenue = (D '4895') * (D '4')
$MixScale = $RunRateRevenue / ($Roof2025 + $Distribution2025 + $Installation2025)
$OpeningRoof = $Roof2025 * $MixScale
$OpeningDistribution = $Distribution2025 * $MixScale
$OpeningInstallation = $Installation2025 * $MixScale

# A single transparent acquisition price: 8x acquired EBITDA at 12.5% margin = 1.0x sales.
$AcquisitionInvestmentPerRevenue = (D '8') * (D '0.125')
$Periods = 1..10
$PeriodEnds = @($Periods | ForEach-Object { $ValuationDate.AddYears($_).ToString('yyyy-MM-dd') })
$BenchmarkOrganicGrowth = A @('-0.04','-0.01','0.02','0.03','0.03','0.03','0.025','0.025','0.02','0.02')

function New-Outcome(
    [string]$Id, [string]$Name, [decimal]$Probability,
    [decimal[]]$RoofPrice, [decimal[]]$RoofVolume,
    [decimal[]]$DistPrice, [decimal[]]$DistVolume,
    [decimal[]]$InstPrice, [decimal[]]$InstVolume,
    [decimal[]]$AcqTotal, [decimal[]]$EbitdaMargin,
    [decimal[]]$SbcMargin, [decimal[]]$IntegrationMargin,
    [decimal[]]$DepMargin, [decimal[]]$AmortMargin,
    [decimal[]]$CapexMargin, [decimal[]]$NwcRatio,
    [decimal[]]$TaxRate, [decimal[]]$InterestRate,
    [decimal]$TerminalGrowth,
    [int]$DistressPeriod, [int]$IntegrationFailureFrom
) {
    return [ordered]@{
        Id=$Id; Name=$Name; Probability=$Probability
        RoofPrice=$RoofPrice; RoofVolume=$RoofVolume
        DistPrice=$DistPrice; DistVolume=$DistVolume
        InstPrice=$InstPrice; InstVolume=$InstVolume
        AcqTotal=$AcqTotal; EbitdaMargin=$EbitdaMargin
        SbcMargin=$SbcMargin; IntegrationMargin=$IntegrationMargin
        DepMargin=$DepMargin; AmortMargin=$AmortMargin
        CapexMargin=$CapexMargin; NwcRatio=$NwcRatio
        TaxRate=$TaxRate; InterestRate=$InterestRate
        TerminalGrowth=$TerminalGrowth
        DistressPeriod=$DistressPeriod; IntegrationFailureFrom=$IntegrationFailureFrom
    }
}

$zero = A @('0','0','0','0','0','0','0','0','0','0')
$tax = A @('0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25')
$interest = A @('0.0728','0.0725','0.0725','0.0725','0.0700','0.0700','0.0700','0.0700','0.0700','0.0700')

$outcomes = @()
$outcomes += New-Outcome 'O1' 'Capital Reset' (D '0.08') `
    (A @('0.01','0.01','0.01','0','0','0','0','0','0','0')) (A @('-0.08','-0.10','-0.12','0','0','0','0','0','0','0')) `
    (A @('0.00','0.00','0.00','0','0','0','0','0','0','0')) (A @('-0.08','-0.10','-0.12','0','0','0','0','0','0','0')) `
    (A @('0.01','0.01','0.01','0','0','0','0','0','0','0')) (A @('-0.10','-0.12','-0.15','0','0','0','0','0','0','0')) `
    $zero (A @('0.07','0.04','0.01','0','0','0','0','0','0','0')) `
    (A @('0.014','0.012','0.010','0','0','0','0','0','0','0')) (A @('0.020','0.020','0.020','0','0','0','0','0','0','0')) `
    (A @('0.017','0.016','0.015','0','0','0','0','0','0','0')) (A @('0.059','0.053','0.046','0','0','0','0','0','0','0')) `
    (A @('0.010','0.008','0.006','0','0','0','0','0','0','0')) (A @('0.135','0.120','0.100','0','0','0','0','0','0','0')) `
    $tax (A @('0.0728','0.09','0.12','0','0','0','0','0','0','0')) (D '0') 3 2

$outcomes += New-Outcome 'O2' 'Integration Erosion' (D '0.18') `
    (A @('0.015','0.01','0.01','0.01','0.012','0.015','0.017','0.018','0.018','0.018')) (A @('-0.04','-0.05','-0.03','-0.01','0','0.002','0.003','0.004','0.004','0.004')) `
    (A @('0.005','0.005','0.008','0.01','0.012','0.015','0.017','0.018','0.018','0.018')) (A @('-0.045','-0.055','-0.035','-0.01','0','0.002','0.003','0.004','0.004','0.004')) `
    (A @('0.015','0.01','0.01','0.01','0.012','0.015','0.017','0.018','0.018','0.018')) (A @('-0.06','-0.06','-0.04','-0.015','0','0.002','0.003','0.004','0.004','0.004')) `
    $zero (A @('0.10','0.085','0.075','0.074','0.071','0.068','0.066','0.064','0.062','0.060')) `
    (A @('0.016','0.014','0.012','0.010','0.009','0.008','0.007','0.006','0.006','0.006')) (A @('0.018','0.016','0.014','0.012','0.010','0.009','0.008','0.007','0.006','0.005')) `
    (A @('0.017','0.016','0.015','0.015','0.015','0.014','0.014','0.014','0.014','0.014')) (A @('0.059','0.053','0.046','0.038','0.030','0.023','0.016','0.010','0.005','0.002')) `
    (A @('0.012','0.011','0.010','0.010','0.010','0.011','0.012','0.013','0.014','0.014')) (A @('0.150','0.153','0.155','0.155','0.153','0.151','0.149','0.147','0.145','0.145')) `
    $tax $interest (D '0.015') 0 2

$outcomes += New-Outcome 'O3' 'Acquisition Expansion' (D '0.24') `
    (A @('0.02','0.02','0.02','0.022','0.022','0.022','0.022','0.022','0.022','0.02')) (A @('-0.02','0.01','0.015','0.02','0.022','0.022','0.02','0.018','0.015','0.012')) `
    (A @('0.01','0.015','0.02','0.022','0.022','0.022','0.022','0.022','0.022','0.02')) (A @('-0.025','0.01','0.02','0.025','0.025','0.023','0.02','0.018','0.015','0.012')) `
    (A @('0.02','0.02','0.025','0.025','0.025','0.025','0.023','0.022','0.02','0.02')) (A @('-0.03','0.005','0.02','0.025','0.025','0.023','0.02','0.018','0.015','0.012')) `
    (A @('0','1000','1700','1800','1600','1400','1200','1000','800','500')) (A @('0.115','0.120','0.128','0.135','0.140','0.143','0.145','0.146','0.147','0.148')) `
    (A @('0.016','0.014','0.012','0.010','0.009','0.008','0.007','0.006','0.006','0.006')) (A @('0.018','0.014','0.012','0.010','0.009','0.008','0.007','0.006','0.005','0.004')) `
    (A @('0.017','0.017','0.017','0.017','0.016','0.016','0.015','0.015','0.015','0.015')) (A @('0.059','0.055','0.052','0.048','0.044','0.040','0.035','0.030','0.025','0.020')) `
    (A @('0.015','0.015','0.016','0.016','0.016','0.016','0.016','0.016','0.016','0.016')) (A @('0.145','0.142','0.140','0.138','0.136','0.134','0.132','0.130','0.130','0.130')) `
    $tax $interest (D '0.025') 0 0

$outcomes += New-Outcome 'O4' 'Platform Breakthrough' (D '0.18') `
    (A @('0.025','0.025','0.025','0.025','0.025','0.025','0.024','0.023','0.022','0.02')) (A @('0.005','0.035','0.04','0.04','0.035','0.03','0.025','0.02','0.012','0.008')) `
    (A @('0.02','0.025','0.025','0.025','0.025','0.025','0.024','0.023','0.022','0.02')) (A @('0.005','0.04','0.045','0.045','0.04','0.035','0.03','0.022','0.014','0.008')) `
    (A @('0.025','0.025','0.025','0.025','0.025','0.025','0.024','0.023','0.022','0.02')) (A @('0.00','0.035','0.045','0.045','0.04','0.035','0.03','0.022','0.014','0.008')) `
    $zero (A @('0.118','0.128','0.142','0.150','0.154','0.156','0.158','0.159','0.159','0.159')) `
    (A @('0.016','0.014','0.012','0.010','0.009','0.008','0.007','0.006','0.006','0.006')) (A @('0.016','0.011','0.008','0.006','0.004','0.003','0.002','0.001','0','0')) `
    (A @('0.017','0.016','0.015','0.015','0.014','0.014','0.014','0.014','0.014','0.014')) (A @('0.059','0.053','0.046','0.038','0.030','0.023','0.016','0.010','0.005','0.002')) `
    (A @('0.018','0.018','0.018','0.018','0.017','0.017','0.017','0.016','0.016','0.016')) (A @('0.140','0.135','0.130','0.125','0.120','0.118','0.116','0.115','0.115','0.115')) `
    $tax $interest (D '0.025') 0 0

$outcomes += New-Outcome 'O5' 'Durable Distribution' (D '0.32') `
    (A @('0.02','0.02','0.022','0.022','0.022','0.022','0.021','0.021','0.02','0.02')) (A @('-0.02','0','0.01','0.015','0.02','0.02','0.018','0.016','0.014','0.012')) `
    (A @('0.01','0.015','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02')) (A @('-0.02','-0.005','0.01','0.015','0.02','0.02','0.018','0.016','0.014','0.012')) `
    (A @('0.02','0.02','0.025','0.025','0.025','0.025','0.023','0.022','0.02','0.02')) (A @('-0.03','-0.01','0.01','0.015','0.02','0.02','0.018','0.016','0.014','0.012')) `
    (A @('0','250','300','350','400','400','400','350','300','200')) (A @('0.114','0.117','0.120','0.123','0.125','0.127','0.128','0.129','0.130','0.130')) `
    (A @('0.016','0.014','0.012','0.010','0.009','0.008','0.007','0.006','0.006','0.006')) (A @('0.017','0.013','0.010','0.008','0.006','0.005','0.004','0.003','0.002','0.001')) `
    (A @('0.017','0.016','0.015','0.015','0.014','0.014','0.014','0.014','0.014','0.014')) (A @('0.059','0.053','0.046','0.038','0.030','0.023','0.016','0.010','0.005','0.002')) `
    (A @('0.014','0.014','0.014','0.014','0.014','0.014','0.014','0.014','0.014','0.014')) (A @('0.145','0.142','0.139','0.136','0.133','0.130','0.128','0.126','0.125','0.125')) `
    $tax $interest (D '0.020') 0 0

function Get-InputValue($Outcome, [string]$Field, [int]$Index, [bool]$HoldPreFade) {
    $use = $Index
    if ($HoldPreFade -and $Index -ge 7 -and $Field -ne 'AcqTotal' -and $Field -ne 'InterestRate' -and $Field -ne 'TaxRate') { $use = 6 }
    return [decimal]$Outcome[$Field][$use]
}

function Invoke-OutcomeModel($Outcome, [bool]$UseNetBorrowing, [bool]$HoldPreFade) {
    $roof = $OpeningRoof; $dist = $OpeningDistribution; $inst = $OpeningInstallation
    $organicRoof = $OpeningRoof; $organicDist = $OpeningDistribution; $organicInst = $OpeningInstallation
    $nwc = $OpeningNWC; $netPpe = $OpeningNetPPE; $otherAssets = $OpeningOtherInvestedAssets
    $debt = $OpeningDebt; $df = D '1'; $pv = D '0'; $cumulativeAcquiredRevenue = D '0'
    $rows = @()

    foreach ($t in $Periods) {
        $i = $t - 1
        if ($Outcome.DistressPeriod -gt 0 -and $t -gt $Outcome.DistressPeriod) {
            $rows += [pscustomobject][ordered]@{ Period=$t; EndDate=$PeriodEnds[$i]; RoofRevenue=0; DistributionRevenue=0; InstallationRevenue=0; Revenue=0; OrganicGrowth=0; AcquiredRevenue=0; CumulativeAcquiredRevenue=$cumulativeAcquiredRevenue; EBITDA=0; EbitdaMargin=0; SBC=0; Integration=0; Depreciation=0; Amortization=0; DA=0; EBIT=0; Interest=0; Pretax=0; Tax=0; NetIncomeCommon=0; Capex=0; NWC=0; WCInvestment=0; OtherReinvestment=0; NetInvestment=0; NetBorrowing=0; OwnerCashPreBorrowing=0; OwnerCash=0; Debt=0; NetPPE=0; OtherInvestedAssets=0; InvestedCapital=0; OperatingEquity=0; NOPAT=0; CurrentPerimeterRevenue=0; CurrentPerimeterEBITDA=0; DiscountFactor=$df; PV=0 }
            continue
        }

        $rp = Get-InputValue $Outcome 'RoofPrice' $i $HoldPreFade
        $rv = Get-InputValue $Outcome 'RoofVolume' $i $HoldPreFade
        $dp = Get-InputValue $Outcome 'DistPrice' $i $HoldPreFade
        $dv = Get-InputValue $Outcome 'DistVolume' $i $HoldPreFade
        $ip = Get-InputValue $Outcome 'InstPrice' $i $HoldPreFade
        $iv = Get-InputValue $Outcome 'InstVolume' $i $HoldPreFade
        $acq = Get-InputValue $Outcome 'AcqTotal' $i $HoldPreFade
        $acqRoof = $acq * (D '0.25'); $acqDist = $acq * (D '0.55'); $acqInst = $acq * (D '0.20')

        $priorOrganicTotal = $organicRoof + $organicDist + $organicInst
        $organicRoof = $organicRoof * ((D '1') + $rp) * ((D '1') + $rv)
        $organicDist = $organicDist * ((D '1') + $dp) * ((D '1') + $dv)
        $organicInst = $organicInst * ((D '1') + $ip) * ((D '1') + $iv)
        $organicTotal = $organicRoof + $organicDist + $organicInst
        $organicGrowth = ($organicTotal / $priorOrganicTotal) - (D '1')

        $roof = $roof * ((D '1') + $rp) * ((D '1') + $rv) + $acqRoof
        $dist = $dist * ((D '1') + $dp) * ((D '1') + $dv) + $acqDist
        $inst = $inst * ((D '1') + $ip) * ((D '1') + $iv) + $acqInst
        $revenue = $roof + $dist + $inst
        $cumulativeAcquiredRevenue += $acq

        $ebitdaMargin = Get-InputValue $Outcome 'EbitdaMargin' $i $HoldPreFade
        $sbcMargin = Get-InputValue $Outcome 'SbcMargin' $i $HoldPreFade
        $integrationMargin = Get-InputValue $Outcome 'IntegrationMargin' $i $HoldPreFade
        $depMargin = Get-InputValue $Outcome 'DepMargin' $i $HoldPreFade
        $amortMargin = Get-InputValue $Outcome 'AmortMargin' $i $HoldPreFade
        $capexMargin = Get-InputValue $Outcome 'CapexMargin' $i $HoldPreFade
        $nwcRatio = Get-InputValue $Outcome 'NwcRatio' $i $HoldPreFade
        $taxRate = Get-InputValue $Outcome 'TaxRate' $i $HoldPreFade
        $interestRate = Get-InputValue $Outcome 'InterestRate' $i $HoldPreFade

        $ebitda = $revenue * $ebitdaMargin
        $sbc = $revenue * $sbcMargin
        $integration = $revenue * $integrationMargin
        $dep = $revenue * $depMargin
        $amort = $revenue * $amortMargin
        $da = $dep + $amort
        $ebit = $ebitda - $sbc - $integration - $da
        $interestExpense = $debt * $interestRate
        $pretax = $ebit - $interestExpense
        $taxExpense = D '0'
        if ($pretax -gt 0) { $taxExpense = $pretax * $taxRate }
        $netIncome = $pretax - $taxExpense
        $capex = $revenue * $capexMargin
        $newNwc = $revenue * $nwcRatio
        $wcInvestment = $newNwc - $nwc
        $otherReinvestment = $acq * $AcquisitionInvestmentPerRevenue
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = D '0'
        if ($UseNetBorrowing) { $netBorrowing = $LeverageShare * $netInvestment }
        $preBorrowOwnerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment
        $ownerCash = $preBorrowOwnerCash + $netBorrowing
        $debt += $netBorrowing
        $netPpe += $capex - $dep
        $otherAssets += $otherReinvestment - $amort
        $nwc = $newNwc
        $investedCapital = $OperatingCash + $nwc + $netPpe + $otherAssets
        $operatingEquity = $investedCapital - $debt
        $nopat = $ebit
        if ($ebit -gt 0) { $nopat = $ebit * ((D '1') - $taxRate) }
        $currentPerimeterEbitda = $organicTotal * $ebitdaMargin

        $df = $df * ((D '1') + $Hurdle)
        $periodPv = $ownerCash / $df
        $pv += $periodPv
        $rows += [pscustomobject][ordered]@{ Period=$t; EndDate=$PeriodEnds[$i]; RoofRevenue=$roof; DistributionRevenue=$dist; InstallationRevenue=$inst; Revenue=$revenue; OrganicGrowth=$organicGrowth; AcquiredRevenue=$acq; CumulativeAcquiredRevenue=$cumulativeAcquiredRevenue; EBITDA=$ebitda; EbitdaMargin=$ebitdaMargin; SBC=$sbc; Integration=$integration; Depreciation=$dep; Amortization=$amort; DA=$da; EBIT=$ebit; Interest=$interestExpense; Pretax=$pretax; Tax=$taxExpense; NetIncomeCommon=$netIncome; Capex=$capex; NWC=$nwc; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCashPreBorrowing=$preBorrowOwnerCash; OwnerCash=$ownerCash; Debt=$debt; NetPPE=$netPpe; OtherInvestedAssets=$otherAssets; InvestedCapital=$investedCapital; OperatingEquity=$operatingEquity; NOPAT=$nopat; CurrentPerimeterRevenue=$organicTotal; CurrentPerimeterEBITDA=$currentPerimeterEbitda; DiscountFactor=$df; PV=$periodPv }
    }

    # Capital Reset ends old common at the P3 event; no terminal recovery.
    if ($Outcome.DistressPeriod -gt 0) {
        $unfloored = $pv + $ExcessAssets
        $floored = Max0 $unfloored
        return [pscustomobject]@{ Outcome=$Outcome; Rows=$rows; PVExplicit=$pv; Terminal=$null; PVTerminal=0; EquityUnfloored=$unfloored; EquityValue=$floored; PerShareUnfloored=($unfloored/$Shares); PerShare=($floored/$Shares); HoldPreFade=$HoldPreFade; UseNetBorrowing=$UseNetBorrowing }
    }

    $last = $rows[-1]
    $g = [decimal]$Outcome.TerminalGrowth
    $rev11 = $last.Revenue * ((D '1') + $g)
    $ebitdaMargin11 = Get-InputValue $Outcome 'EbitdaMargin' 9 $HoldPreFade
    $sbcMargin11 = Get-InputValue $Outcome 'SbcMargin' 9 $HoldPreFade
    $integrationMargin11 = Get-InputValue $Outcome 'IntegrationMargin' 9 $HoldPreFade
    $depMargin11 = Get-InputValue $Outcome 'DepMargin' 9 $HoldPreFade
    $amortMargin11 = Get-InputValue $Outcome 'AmortMargin' 9 $HoldPreFade
    $capexMargin11 = Get-InputValue $Outcome 'CapexMargin' 9 $HoldPreFade
    $nwcRatio11 = Get-InputValue $Outcome 'NwcRatio' 9 $HoldPreFade
    $taxRate11 = Get-InputValue $Outcome 'TaxRate' 9 $HoldPreFade
    $interestRate11 = Get-InputValue $Outcome 'InterestRate' 9 $HoldPreFade
    $ebitda11 = $rev11 * $ebitdaMargin11
    $sbc11 = $rev11 * $sbcMargin11
    $integration11 = $rev11 * $integrationMargin11
    $dep11 = $rev11 * $depMargin11
    $amort11 = $rev11 * $amortMargin11
    $da11 = $dep11 + $amort11
    $ebit11 = $ebitda11 - $sbc11 - $integration11 - $da11
    $nopat11 = $ebit11 * ((D '1') - $taxRate11)
    $interest11 = $last.Debt * $interestRate11
    $pretax11 = $ebit11 - $interest11
    $tax11 = D '0'; if ($pretax11 -gt 0) { $tax11 = $pretax11 * $taxRate11 }
    $netIncome11 = $pretax11 - $tax11
    $capex11 = $rev11 * $capexMargin11
    $nwc11 = $rev11 * $nwcRatio11
    $wcInvestment11 = $nwc11 - $last.NWC
    $terminalNetInvestment = $last.InvestedCapital * $g
    # Research found only the installed local network-density moat to be structural.
    # O3 and O5 therefore receive no terminal return on new capital above r; the
    # balancing reinvestment is increased to cap their implied RONIC at r.
    if ($Outcome.Id -eq 'O3' -or $Outcome.Id -eq 'O5') {
        $noExcessReturnInvestment = ($nopat11 * $g) / $Hurdle
        if ($noExcessReturnInvestment -gt $terminalNetInvestment) { $terminalNetInvestment = $noExcessReturnInvestment }
    }
    $otherReinvestment11 = $terminalNetInvestment - ($capex11 - $da11 + $wcInvestment11)
    $netBorrowing11 = D '0'; if ($UseNetBorrowing) { $netBorrowing11 = $LeverageShare * $terminalNetInvestment }
    $preBorrowOwnerCash11 = $netIncome11 + $da11 - $capex11 - $wcInvestment11 - $otherReinvestment11
    $ownerCash11 = $preBorrowOwnerCash11 + $netBorrowing11
    $reinvestmentRate = $terminalNetInvestment / $nopat11
    $impliedRonic = $g / $reinvestmentRate
    $balanceSheetRonic = ($nopat11 - $last.NOPAT) / $terminalNetInvestment

    if ($UseNetBorrowing) {
        $terminalValue = $ownerCash11 / ($Hurdle - $g)
    } else {
        # With debt held nominally flat, the operating component grows at g but after-tax interest is level.
        $operatingOwnerCash11 = $ebit11 * ((D '1') - $taxRate11) + $da11 - $capex11 - $wcInvestment11 - $otherReinvestment11
        $afterTaxInterest11 = $interest11 * ((D '1') - $taxRate11)
        $terminalValue = ($operatingOwnerCash11 / ($Hurdle - $g)) - ($afterTaxInterest11 / $Hurdle)
    }
    $pvTerminal = $terminalValue / $last.DiscountFactor
    $unfloored = $pv + $pvTerminal + $ExcessAssets
    $floored = Max0 $unfloored
    $terminal = [pscustomobject][ordered]@{ Revenue=$rev11; EBITDA=$ebitda11; EbitdaMargin=$ebitdaMargin11; SBC=$sbc11; Integration=$integration11; Depreciation=$dep11; Amortization=$amort11; DA=$da11; EBIT=$ebit11; Interest=$interest11; Tax=$tax11; NetIncomeCommon=$netIncome11; Capex=$capex11; NWC=$nwc11; WCInvestment=$wcInvestment11; OtherReinvestment=$otherReinvestment11; NetInvestment=$terminalNetInvestment; NetBorrowing=$netBorrowing11; OwnerCash=$ownerCash11; NOPAT=$nopat11; ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$impliedRonic; BalanceSheetRONIC=$balanceSheetRonic; Growth=$g; TerminalValue=$terminalValue }
    return [pscustomobject]@{ Outcome=$Outcome; Rows=$rows; PVExplicit=$pv; Terminal=$terminal; PVTerminal=$pvTerminal; EquityUnfloored=$unfloored; EquityValue=$floored; PerShareUnfloored=($unfloored/$Shares); PerShare=($floored/$Shares); HoldPreFade=$HoldPreFade; UseNetBorrowing=$UseNetBorrowing }
}

function Get-ValueAtRate($Model, [decimal]$Rate) {
    $df = D '1'; $pv = D '0'
    foreach ($row in $Model.Rows) {
        $df *= ((D '1') + $Rate)
        $pv += ([decimal]$row.OwnerCash / $df)
    }
    if ($null -ne $Model.Terminal) {
        $tv = [decimal]$Model.Terminal.OwnerCash / ($Rate - [decimal]$Model.Terminal.Growth)
        $pv += $tv / $df
    }
    $equity = $pv + $ExcessAssets
    return (Max0 $equity) / $Shares
}

function Get-PartitionTests($Model) {
    $rows = @(); $weakPrior = $false; $cumOutgrowthEarly = 0; $cumOutgrowthLate = 0; $cumOcfLate = 0; $cumulativePeerDelta = D '0'
    foreach ($row in $Model.Rows) {
        $i = $row.Period - 1
        $distress = 0; if ($Model.Outcome.DistressPeriod -eq $row.Period) { $distress = 1 }
        $cumulativePeerDelta += ([decimal]$row.OrganicGrowth - $BenchmarkOrganicGrowth[$i])
        $under = $cumulativePeerDelta
        $weak = (($under -le (D '-0.05')) -and ([decimal]$row.EbitdaMargin -lt (D '0.09')))
        $integrationFailure = ($Model.Outcome.IntegrationFailureFrom -gt 0 -and $row.Period -ge $Model.Outcome.IntegrationFailureFrom)
        $cashFailure = ($integrationFailure -and ([decimal]$row.OwnerCashPreBorrowing -le 0))
        $erosionPass = 0; if ($row.Period -ge 3 -and $weakPrior -and $weak) { $erosionPass = 1 }
        if ($row.Period -ge 3 -and $cashFailure -and $rows[-1].CashFailure -eq 1) { $erosionPass = 1 }
        $weakPrior = $weak
        $acqPass = 0; if ([decimal]$row.CumulativeAcquiredRevenue -ge (D '5000')) { $acqPass = 1 }
        $outgrowth = 0; if ([decimal]$row.OrganicGrowth -gt $BenchmarkOrganicGrowth[$i]) { $outgrowth = 1 }
        if ($row.Period -ge 2 -and $row.Period -le 4) { $cumOutgrowthEarly += $outgrowth }
        if ($row.Period -ge 5) { $cumOutgrowthLate += $outgrowth }
        $preBorrowMargin = D '0'; if ([decimal]$row.Revenue -ne 0) { $preBorrowMargin = [decimal]$row.OwnerCashPreBorrowing / [decimal]$row.Revenue }
        if ($row.Period -ge 5 -and $preBorrowMargin -ge (D '0.05')) { $cumOcfLate++ }
        $platformPass = 0
        if ($row.Period -eq 10 -and [decimal]$Model.Rows[3].CurrentPerimeterEBITDA -ge (D '3500') -and (([decimal]$Model.Rows[3].OwnerCashPreBorrowing/[decimal]$Model.Rows[3].Revenue) -ge (D '0.05')) -and $cumOcfLate -ge 4 -and $cumOutgrowthEarly -ge 2 -and $cumOutgrowthLate -ge 3) { $platformPass = 1 }
        $rows += [pscustomobject][ordered]@{ Period=$row.Period; EndDate=$row.EndDate; Distress=$distress; Underperformance=$under; WeakRevenueMargin=([int]$weak); CashFailure=([int]$cashFailure); ErosionPass=$erosionPass; CumulativeAcquiredRevenue=$row.CumulativeAcquiredRevenue; AcquisitionPass=$acqPass; CurrentPerimeterEBITDA=$row.CurrentPerimeterEBITDA; PreBorrowOwnerCashMargin=$preBorrowMargin; OrganicOutgrowth=$outgrowth; EarlyOutgrowthCount=$cumOutgrowthEarly; LateOutgrowthCount=$cumOutgrowthLate; LateOcfCount=$cumOcfLate; PlatformPass=$platformPass }
    }
    return $rows
}

$models = @{}
foreach ($o in $outcomes) {
    $base = Invoke-OutcomeModel $o $true $false
    $zeroBorrow = Invoke-OutcomeModel $o $false $false
    $preFade = Invoke-OutcomeModel $o $true $true
    $models[$o.Id] = [pscustomobject]@{ Base=$base; ZeroBorrow=$zeroBorrow; PreFade=$preFade; Tests=(Get-PartitionTests $base) }
}

# Mechanical checks
$probabilitySum = D '0'; foreach ($o in $outcomes) { $probabilitySum += [decimal]$o.Probability }
$weightedPerShare = D '0'; foreach ($o in $outcomes) { $weightedPerShare += ([decimal]$o.Probability * [decimal]$models[$o.Id].Base.PerShare) }
if ($probabilitySum -ne (D '1')) { throw "Probability sum is $probabilitySum, not 1" }
if ((AbsD (($OpeningRoof + $OpeningDistribution + $OpeningInstallation) - $RunRateRevenue)) -gt (D '0.000001')) { throw 'Opening segment revenue does not reconcile.' }
if ((AbsD ($Hurdle - (D '0.0908'))) -gt (D '0.000000001')) { throw 'Hurdle check failed.' }

"CONSTANTS"
[pscustomobject]@{Treasury10Y=$Treasury10Y; ImpliedERP=$ImpliedERP; Hurdle=$Hurdle; Shares=$Shares; ExcessAssets=$ExcessAssets; OpeningInvestedCapital=$OpeningInvestedCapital; OpeningDebt=$OpeningDebt; L=$LeverageShare; OpeningNWC=$OpeningNWC; OpeningNetPPE=$OpeningNetPPE; OpeningOtherInvestedAssets=$OpeningOtherInvestedAssets; RunRateRevenue=$RunRateRevenue; OpeningRoof=$OpeningRoof; OpeningDistribution=$OpeningDistribution; OpeningInstallation=$OpeningInstallation} | Format-List

foreach ($o in $outcomes) {
    $bundle = $models[$o.Id]; $m = $bundle.Base
    "OUTCOME $($o.Id) $($o.Name)"
    $m.Rows | Select-Object Period,EndDate,@{n='Roof';e={R2 $_.RoofRevenue}},@{n='Distribution';e={R2 $_.DistributionRevenue}},@{n='Installation';e={R2 $_.InstallationRevenue}},@{n='Revenue';e={R2 $_.Revenue}},@{n='EBITDA';e={R2 $_.EBITDA}},@{n='MarginPct';e={Pct $_.EbitdaMargin}},@{n='SBC';e={R2 $_.SBC}},@{n='Integration';e={R2 $_.Integration}},@{n='DA';e={R2 $_.DA}},@{n='EBIT';e={R2 $_.EBIT}},@{n='Interest';e={R2 $_.Interest}},@{n='Tax';e={R2 $_.Tax}},@{n='NICommon';e={R2 $_.NetIncomeCommon}} | Format-Table -AutoSize
    $m.Rows | Select-Object Period,@{n='NICommon';e={R2 $_.NetIncomeCommon}},@{n='DA';e={R2 $_.DA}},@{n='Capex';e={R2 $_.Capex}},@{n='WCInvestment';e={R2 $_.WCInvestment}},@{n='OtherReinvest';e={R2 $_.OtherReinvestment}},@{n='NetBorrowing';e={R2 $_.NetBorrowing}},@{n='OwnerCash';e={R2 $_.OwnerCash}},@{n='PreBorrowMarginPct';e={if ($_.Revenue -ne 0) {Pct ($_.OwnerCashPreBorrowing/$_.Revenue)} else {0}}} | Format-Table -AutoSize
    $m.Rows | Select-Object Period,@{n='OperatingCash';e={$OperatingCash}},@{n='NWC';e={R2 $_.NWC}},@{n='NetPPE';e={R2 $_.NetPPE}},@{n='OtherInvestedAssets';e={R2 $_.OtherInvestedAssets}},@{n='InvestedCapital';e={R2 $_.InvestedCapital}},@{n='Debt';e={R2 $_.Debt}},@{n='OperatingEquity';e={R2 $_.OperatingEquity}} | Format-Table -AutoSize
    $bundle.Tests | Select-Object Period,EndDate,Distress,@{n='UnderperfPct';e={Pct $_.Underperformance}},WeakRevenueMargin,CashFailure,ErosionPass,@{n='CumAcqRev';e={R2 $_.CumulativeAcquiredRevenue}},AcquisitionPass,@{n='CurrentPerimEBITDA';e={R2 $_.CurrentPerimeterEBITDA}},@{n='PreBorrowOCFPct';e={Pct $_.PreBorrowOwnerCashMargin}},OrganicOutgrowth,EarlyOutgrowthCount,LateOutgrowthCount,LateOcfCount,PlatformPass | Format-Table -AutoSize
    if ($null -ne $m.Terminal) { $m.Terminal | Format-List }
    [pscustomobject]@{PVExplicit=R2 $m.PVExplicit; PVTerminal=R2 $m.PVTerminal; EquityUnfloored=R2 $m.EquityUnfloored; EquityValue=R2 $m.EquityValue; PerShare=R2 $m.PerShare; PerShareZeroBorrow=R2 $bundle.ZeroBorrow.PerShare; PerSharePreFade=R2 $bundle.PreFade.PerShare; PerShareRateMinus100bp=R2 (Get-ValueAtRate $m ($Hurdle-(D '0.01'))); PerShareRatePlus100bp=R2 (Get-ValueAtRate $m ($Hurdle+(D '0.01')))} | Format-List
}

"OUTCOME TABLE"
$outcomes | ForEach-Object { [pscustomobject]@{ID=$_.Id; Name=$_.Name; Probability=$_.Probability; PerShare=R2 $models[$_.Id].Base.PerShare; WeightedContribution=R2 ($_.Probability*$models[$_.Id].Base.PerShare)} } | Format-Table -AutoSize
"ProbabilitySum=$probabilitySum"
"WeightedPerShare=$(R2 $weightedPerShare)"
