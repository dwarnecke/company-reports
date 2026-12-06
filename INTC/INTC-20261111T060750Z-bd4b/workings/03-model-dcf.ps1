$ErrorActionPreference = 'Stop'

# Intel Corporation model-stage DCF. USD millions except per-share amounts.
# All percentages and rates are decimals. Source inputs are stated in the report.
function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function A([string]$values) { return @($values.Split(',') | ForEach-Object { D $_.Trim() }) }
function Pct([decimal]$value) { return [decimal]::Round($value * (D '100'), 2) }
function R2([decimal]$value) { return [decimal]::Round($value, 2) }

# Required decimal arithmetic smoke test.
if (((D '100') + (D '50') - (D '20')) -ne (D '130')) { throw 'Decimal arithmetic smoke test failed' }

$valuationDate = [datetime]'2026-11-11'
$treasury10Y = D '0.0498'       # U.S. Treasury, 2026-11-10 nominal 10-year par yield
$impliedERP = D '0.0441'        # Damodaran, 2026-11-01 TTM adjusted-payout implied ERP
$r = $treasury10Y + $impliedERP
if ($r -ne (D '0.0939')) { throw "Hurdle-rate check failed: $r" }

$shares = D '5378'
$excessLiquidity = D '44005'
$equityInvestments = D '8798'
$excessAssets = $excessLiquidity + $equityInvestments
$openingDebt = D '50134'
$openingIntelEquity = D '114914'
$openingNCI = D '16642'
$openingInvestedCapital = $openingDebt + $openingIntelEquity + $openingNCI - $excessAssets
$L = $openingDebt / $openingInvestedCapital

# Operating-balance-sheet components at 2026-09-26, used as valuation-date proxies.
$openingPPE = D '105314'
$openingNWC = (D '4093') + (D '13068') - (D '8831') - (D '3905')
$openingOtherOperatingCapital = $openingInvestedCapital - $openingPPE - $openingNWC
if (($openingPPE + $openingNWC + $openingOtherOperatingCapital) -ne $openingInvestedCapital) { throw 'Opening invested-capital reconciliation failed' }

$probabilities = [ordered]@{
    O1 = D '0.32'
    O2 = D '0.34'
    O3 = D '0.15'
    O4 = D '0.16'
    O5 = D '0.03'
}
$probabilityTotal = D '0'
foreach ($p in $probabilities.Values) { $probabilityTotal += $p }
if ($probabilityTotal -ne (D '1')) { throw "Probability sum failed: $probabilityTotal" }

function New-Config {
    param(
        [string]$ID, [string]$Name, [decimal]$G,
        [decimal[]]$CCPGGrowth, [decimal[]]$DCAIGrowth, [decimal[]]$ExternalGrowth, [decimal[]]$OtherGrowth,
        [decimal[]]$GrossMargin, [decimal[]]$OperatingMargin, [decimal[]]$RDPct, [decimal[]]$SBCPct,
        [decimal[]]$DAPct, [decimal[]]$CapexPct, [decimal[]]$WCPct, [decimal[]]$OtherReinvestmentPct,
        [decimal[]]$TaxRate, [decimal[]]$NCI, [decimal[]]$InterestRate,
        [decimal[]]$FoundryRevenue, [decimal[]]$FoundryOM, [decimal[]]$ProductOM,
        [decimal[]]$Designs, [decimal[]]$Designs14A, [decimal[]]$Separation, [decimal[]]$Restructuring,
        [decimal]$P1CCPG, [decimal]$P1DCAI, [decimal]$P1External, [decimal]$P1Other,
        [int]$EventPeriod
    )
    $arrays = @($CCPGGrowth,$DCAIGrowth,$ExternalGrowth,$OtherGrowth,$GrossMargin,$OperatingMargin,$RDPct,$SBCPct,$DAPct,$CapexPct,$WCPct,$OtherReinvestmentPct,$TaxRate,$NCI,$InterestRate,$FoundryRevenue,$FoundryOM,$ProductOM,$Designs,$Designs14A,$Separation,$Restructuring)
    foreach ($array in $arrays) { if ($array.Count -ne 10) { throw "$ID has an array that is not ten periods long" } }
    return [pscustomobject]@{
        ID=$ID; Name=$Name; G=$G; CCPGGrowth=$CCPGGrowth; DCAIGrowth=$DCAIGrowth; ExternalGrowth=$ExternalGrowth; OtherGrowth=$OtherGrowth
        GrossMargin=$GrossMargin; OperatingMargin=$OperatingMargin; RDPct=$RDPct; SBCPct=$SBCPct; DAPct=$DAPct; CapexPct=$CapexPct
        WCPct=$WCPct; OtherReinvestmentPct=$OtherReinvestmentPct; TaxRate=$TaxRate; NCI=$NCI; InterestRate=$InterestRate
        FoundryRevenue=$FoundryRevenue; FoundryOM=$FoundryOM; ProductOM=$ProductOM; Designs=$Designs; Designs14A=$Designs14A
        Separation=$Separation; Restructuring=$Restructuring; P1CCPG=$P1CCPG; P1DCAI=$P1DCAI; P1External=$P1External; P1Other=$P1Other
        EventPeriod=$EventPeriod
    }
}

$configs = @(
    New-Config -ID 'O1' -Name 'Foundry platform' -G (D '0.03') `
        -P1CCPG (D '31000') -P1DCAI (D '27500') -P1External (D '800') -P1Other (D '2000') `
        -CCPGGrowth (A '0,.02,.03,.04,.04,.04,.035,.03,.025,.025') -DCAIGrowth (A '0,.15,.12,.10,.09,.08,.07,.06,.05,.04') `
        -ExternalGrowth (A '0,1.50,1.00,.75,.57142857142857142857,.36363636363636363636,.26666666666666666667,.21052631578947368421,.17391304347826086957,.11111111111111111111') `
        -OtherGrowth (A '0,.04,.04,.04,.04,.04,.035,.03,.03,.025') `
        -GrossMargin (A '.375,.40,.43,.46,.49,.51,.53,.54,.55,.55') -OperatingMargin (A '.04,.06,.09,.12,.15,.17,.19,.20,.205,.21') `
        -RDPct (A '.20,.195,.19,.185,.18,.175,.17,.165,.16,.16') -SBCPct (A '.04,.038,.036,.034,.032,.03,.028,.027,.026,.025') `
        -DAPct (A '.22022838499184339315,.22,.215,.20,.18,.16,.145,.13,.12,.11') -CapexPct (A '.39967373572593800979,.38618640920906052729,.33714623245828152520,.28020394461367002964,.23068179983212955881,.19012430326947758444,.165,.16,.16,.159') `
        -WCPct (A '.015,.014,.012,.011,.01,.009,.008,.008,.008,.008') -OtherReinvestmentPct (A '0,0,0,0,0,0,0,0,0,0') `
        -TaxRate (A '.31,.10,.14,.16,.18,.19,.19,.19,.19,.19') -NCI (A '1100,1100,1200,1300,1400,1500,1600,1700,1800,1900') `
        -InterestRate (A '.048,.048,.048,.048,.048,.048,.048,.048,.048,.048') `
        -FoundryRevenue (A '25000,28000,31000,35000,39000,43000,47000,51000,55000,58000') -FoundryOM (A '-.25,-.18,-.12,-.06,-.02,.01,.04,.07,.09,.10') `
        -ProductOM (A '.32,.33,.34,.35,.35,.35,.35,.35,.35,.35') -Designs (A '0,0,1,2,2,2,2,3,3,3') -Designs14A (A '0,0,0,1,1,1,1,2,2,2') `
        -Separation (A '0,0,0,0,0,0,0,0,0,0') -Restructuring (A '0,0,0,0,0,0,0,0,0,0') -EventPeriod 0

    New-Config -ID 'O2' -Name 'Product-led IDM' -G (D '0.02') `
        -P1CCPG (D '31000') -P1DCAI (D '27500') -P1External (D '800') -P1Other (D '2000') `
        -CCPGGrowth (A '0,-.02,.02,.03,.03,.025,.025,.02,.02,.02') -DCAIGrowth (A '0,.08,.07,.06,.05,.05,.04,.04,.03,.03') `
        -ExternalGrowth (A '0,.25,.20,.16666666666666666667,.07142857142857142857,0,0,0,0,0') -OtherGrowth (A '0,.02,.02,.02,.02,.02,.02,.02,.02,.02') `
        -GrossMargin (A '.375,.40,.43,.45,.47,.48,.49,.495,.50,.50') -OperatingMargin (A '.04,.07,.10,.12,.14,.15,.16,.165,.17,.17') `
        -RDPct (A '.20,.195,.19,.185,.18,.175,.17,.165,.16,.16') -SBCPct (A '.04,.038,.036,.034,.032,.03,.029,.028,.027,.026') `
        -DAPct (A '.22022838499184339315,.22,.21,.20,.19,.18,.17,.16,.15,.14') -CapexPct (A '.34257748776508972268,.30,.22,.13,.13,.14,.145,.15,.16,.17') `
        -WCPct (A '.015,.012,.01,.008,.006,.005,.004,.004,.004,.004') -OtherReinvestmentPct (A '0,0,0,0,0,0,0,0,0,0') `
        -TaxRate (A '.31,.10,.15,.17,.18,.19,.19,.19,.19,.19') -NCI (A '1100,1100,900,800,700,600,500,450,425,400') `
        -InterestRate (A '.048,.048,.048,.048,.048,.048,.048,.048,.048,.048') `
        -FoundryRevenue (A '25000,26000,26000,25000,24000,23000,22000,21000,20000,19000') -FoundryOM (A '-.25,-.20,-.15,-.10,-.08,-.06,-.05,-.04,-.03,-.02') `
        -ProductOM (A '.32,.33,.34,.34,.34,.34,.33,.33,.32,.32') -Designs (A '0,0,0,1,1,1,1,1,1,1') -Designs14A (A '0,0,0,0,0,0,0,0,0,0') `
        -Separation (A '0,0,0,0,0,0,0,0,0,0') -Restructuring (A '0,0,0,0,0,0,0,0,0,0') -EventPeriod 0

    New-Config -ID 'O3' -Name 'Strategic separation' -G (D '0.025') `
        -P1CCPG (D '31000') -P1DCAI (D '27500') -P1External (D '800') -P1Other (D '2000') `
        -CCPGGrowth (A '0,-.02,.03,.035,.035,.03,.03,.025,.025,.02') -DCAIGrowth (A '0,.08,.08,.07,.06,.055,.05,.045,.04,.035') `
        -ExternalGrowth (A '0,-.25,-1,0,0,0,0,0,0,0') -OtherGrowth (A '0,0,.02,.02,.02,.02,.02,.02,.02,.02') `
        -GrossMargin (A '.375,.40,.44,.48,.51,.53,.54,.55,.55,.55') -OperatingMargin (A '.04,.06,.11,.15,.18,.20,.21,.22,.22,.22') `
        -RDPct (A '.20,.195,.19,.18,.17,.165,.16,.155,.15,.15') -SBCPct (A '.04,.038,.035,.032,.03,.028,.027,.026,.025,.025') `
        -DAPct (A '.22022838499184339315,.21,.14,.10,.08,.07,.065,.06,.06,.06') -CapexPct (A '.32626427406199021207,.25,.14,.10,.09,.09,.095,.10,.11,.11') `
        -WCPct (A '.015,.012,.009,.007,.006,.005,.005,.005,.005,.005') -OtherReinvestmentPct (A '0,0,0,0,0,0,0,0,0,0') `
        -TaxRate (A '.31,.10,.15,.17,.18,.19,.19,.19,.19,.19') -NCI (A '1100,800,300,250,225,200,200,200,200,200') `
        -InterestRate (A '.048,.048,.048,.048,.048,.048,.048,.048,.048,.048') `
        -FoundryRevenue (A '25000,24000,0,0,0,0,0,0,0,0') -FoundryOM (A '-.25,-.20,0,0,0,0,0,0,0,0') `
        -ProductOM (A '.32,.33,.34,.35,.35,.35,.35,.35,.35,.35') -Designs (A '0,0,0,0,0,0,0,0,0,0') -Designs14A (A '0,0,0,0,0,0,0,0,0,0') `
        -Separation (A '0,1,1,1,1,1,1,1,1,1') -Restructuring (A '0,0,0,0,0,0,0,0,0,0') -EventPeriod 0

    New-Config -ID 'O4' -Name 'Integrated erosion' -G (D '0') `
        -P1CCPG (D '29000') -P1DCAI (D '26000') -P1External (D '500') -P1Other (D '2000') `
        -CCPGGrowth (A '0,-.08,-.05,-.04,-.03,-.02,-.01,0,0,0') -DCAIGrowth (A '0,0,-.02,-.03,-.03,-.02,-.01,0,0,0') `
        -ExternalGrowth (A '0,-.20,-.25,-.33333333333333333333,0,0,0,0,0,0') -OtherGrowth (A '0,-.05,-.05,-.04,-.04,-.03,-.03,-.02,-.02,-.02') `
        -GrossMargin (A '.35,.33,.32,.31,.31,.31,.31,.31,.31,.31') -OperatingMargin (A '0,-.02,-.03,-.025,-.015,0,.015,.03,.045,.06') `
        -RDPct (A '.21,.21,.205,.20,.195,.19,.185,.18,.175,.17') -SBCPct (A '.045,.045,.043,.041,.039,.037,.035,.033,.031,.03') `
        -DAPct (A '.23478260869565217391,.23,.22,.21,.20,.19,.18,.17,.16,.15') -CapexPct (A '.30434782608695652174,.26,.21,.18,.17,.16,.15,.14,.145,.15') `
        -WCPct (A '.01,.006,.003,0,0,0,0,0,0,0') -OtherReinvestmentPct (A '0,0,0,0,0,0,0,0,0,0') `
        -TaxRate (A '0,0,0,0,0,0,0,0,0,0') -NCI (A '1100,900,800,700,650,600,550,525,500,500') `
        -InterestRate (A '.05,.052,.054,.056,.058,.06,.06,.06,.06,.06') `
        -FoundryRevenue (A '24000,23000,22000,21000,20000,19000,18000,17000,16000,15000') -FoundryOM (A '-.30,-.32,-.34,-.35,-.35,-.34,-.33,-.32,-.31,-.30') `
        -ProductOM (A '.30,.28,.25,.22,.20,.18,.16,.14,.12,.10') -Designs (A '0,0,0,0,0,0,0,0,0,0') -Designs14A (A '0,0,0,0,0,0,0,0,0,0') `
        -Separation (A '0,0,0,0,0,0,0,0,0,0') -Restructuring (A '0,0,0,0,0,0,0,0,0,0') -EventPeriod 0

    New-Config -ID 'O5' -Name 'Financial restructuring' -G (D '0') `
        -P1CCPG (D '28000') -P1DCAI (D '24500') -P1External (D '500') -P1Other (D '2000') `
        -CCPGGrowth (A '0,-.10,-.15,-1,0,0,0,0,0,0') -DCAIGrowth (A '0,-.10,-.15,-1,0,0,0,0,0,0') `
        -ExternalGrowth (A '0,-.20,-.50,-1,0,0,0,0,0,0') -OtherGrowth (A '0,-.10,-.15,-1,0,0,0,0,0,0') `
        -GrossMargin (A '.32,.28,.24,0,0,0,0,0,0,0') -OperatingMargin (A '-.04,-.10,-.18,0,0,0,0,0,0,0') `
        -RDPct (A '.22,.22,.21,0,0,0,0,0,0,0') -SBCPct (A '.05,.05,.05,0,0,0,0,0,0,0') `
        -DAPct (A '.23,.22,.20,0,0,0,0,0,0,0') -CapexPct (A '.32,.25,.18,0,0,0,0,0,0,0') `
        -WCPct (A '.015,.01,0,0,0,0,0,0,0,0') -OtherReinvestmentPct (A '0,0,0,0,0,0,0,0,0,0') `
        -TaxRate (A '0,0,0,0,0,0,0,0,0,0') -NCI (A '1000,800,500,0,0,0,0,0,0,0') `
        -InterestRate (A '.055,.062,.062,0,0,0,0,0,0,0') `
        -FoundryRevenue (A '23000,20000,16000,0,0,0,0,0,0,0') -FoundryOM (A '-.35,-.45,-.60,0,0,0,0,0,0,0') `
        -ProductOM (A '.25,.18,.08,0,0,0,0,0,0,0') -Designs (A '0,0,0,0,0,0,0,0,0,0') -Designs14A (A '0,0,0,0,0,0,0,0,0,0') `
        -Separation (A '0,0,0,0,0,0,0,0,0,0') -Restructuring (A '0,0,0,1,1,1,1,1,1,1') -EventPeriod 4
)

function Get-DiscountFactor([decimal]$rate, [int]$period) {
    $factor = D '1'
    1..$period | ForEach-Object { $factor = $factor * ((D '1') + $rate) }
    return $factor
}

function Build-Model {
    param([pscustomobject]$Config, [bool]$ZeroBorrowing=$false, [bool]$PreFadeRatios=$false)

    $rows = @()
    $ccpg = $Config.P1CCPG
    $dcai = $Config.P1DCAI
    $external = $Config.P1External
    $other = $Config.P1Other
    $debt = $openingDebt
    $ppe = $openingPPE
    $nwc = $openingNWC
    $otherCapital = $openingOtherOperatingCapital
    $cumOCF4 = D '0'
    $cumBorrowing4 = D '0'
    $cumNetInvestment = D '0'
    $ocfMarginPassCount = 0
    $productProfitPassCount = 0
    $previousExternalPass = 0

    for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        if ($i -gt 0) {
            $ccpg = $ccpg * ((D '1') + $Config.CCPGGrowth[$i])
            $dcai = $dcai * ((D '1') + $Config.DCAIGrowth[$i])
            $external = $external * ((D '1') + $Config.ExternalGrowth[$i])
            $other = $other * ((D '1') + $Config.OtherGrowth[$i])
        }
        $revenue = $ccpg + $dcai + $external + $other
        $eventReached = ($Config.EventPeriod -gt 0 -and $period -ge $Config.EventPeriod)

        $ratioIndex = $i
        if ($PreFadeRatios -and $period -ge 6) { $ratioIndex = 4 }
        $grossMargin = $Config.GrossMargin[$ratioIndex]
        $operatingMargin = $Config.OperatingMargin[$ratioIndex]
        $rdPct = $Config.RDPct[$ratioIndex]
        $sbcPct = $Config.SBCPct[$ratioIndex]
        $daPct = $Config.DAPct[$ratioIndex]
        $capexPct = $Config.CapexPct[$ratioIndex]
        $wcPct = $Config.WCPct[$ratioIndex]
        $otherPct = $Config.OtherReinvestmentPct[$ratioIndex]
        $taxRate = $Config.TaxRate[$ratioIndex]

        if ($eventReached) {
            $revenue = D '0'; $ccpg = D '0'; $dcai = D '0'; $external = D '0'; $other = D '0'
            $grossMargin = D '0'; $operatingMargin = D '0'; $rdPct = D '0'; $sbcPct = D '0'; $daPct = D '0'; $capexPct = D '0'; $wcPct = D '0'; $otherPct = D '0'; $taxRate = D '0'
        }

        $grossProfit = $revenue * $grossMargin
        $operatingIncome = $revenue * $operatingMargin
        $rd = $revenue * $rdPct
        $mgaOther = $grossProfit - $operatingIncome - $rd
        $sbc = $revenue * $sbcPct
        $interest = if ($eventReached) { D '0' } else { $debt * $Config.InterestRate[$i] }
        $pretax = $operatingIncome - $interest
        $tax = if ($pretax -gt (D '0')) { $pretax * $taxRate } else { D '0' }
        $netIncomeConsolidated = $pretax - $tax
        $nciIncome = if ($eventReached) { D '0' } else { $Config.NCI[$i] }
        $netIncomeCommon = $netIncomeConsolidated - $nciIncome
        $da = $revenue * $daPct
        $capex = $revenue * $capexPct
        $wcInvestment = $revenue * $wcPct
        $otherReinvestment = $revenue * $otherPct
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $cumNetInvestment += $netInvestment

        $financingShare = $L
        if ($Config.ID -eq 'O5') {
            if ($period -eq 2) { $financingShare = $L / (D '2') }
            if ($period -ge 3) { $financingShare = D '0' }
        }
        $netBorrowing = if ($ZeroBorrowing -or $eventReached) { D '0' } else { $financingShare * $netInvestment }
        $ownerCashFlow = if ($eventReached) { D '0' } else { $netIncomeCommon + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing }
        $ownerCashMargin = if ($revenue -ne (D '0')) { $ownerCashFlow / $revenue } else { D '0' }

        $openingDebtForPeriod = $debt
        $debt = $debt + $netBorrowing
        $ppe = $ppe + $capex - $da
        $nwc = $nwc + $wcInvestment
        $otherCapital = $otherCapital + $otherReinvestment
        $investedCapital = $ppe + $nwc + $otherCapital
        $ownerOperatingCapital = $investedCapital - $debt
        $capitalCheckDifference = $investedCapital - ($openingInvestedCapital + $cumNetInvestment)
        if ($capitalCheckDifference -lt (D '0')) { $capitalCheckDifference = -$capitalCheckDifference }
        if ($capitalCheckDifference -gt (D '0.000001')) {
            # This exact decimal reconciliation is an audit check of the roll-forward.
            throw "$($Config.ID) invested-capital roll-forward failed in P$period"
        }

        $foundryRevenue = $Config.FoundryRevenue[$i]
        $foundryOI = $foundryRevenue * $Config.FoundryOM[$i]
        $externalShare = if ($foundryRevenue -gt (D '0')) { $external / $foundryRevenue } else { D '0' }
        $externalPass = if ($externalShare -ge (D '.20')) { 1 } else { 0 }
        $twoYearExternalPass = if ($externalPass -eq 1 -and $previousExternalPass -eq 1) { 1 } else { 0 }
        $previousExternalPass = $externalPass
        $foundryProfitPass = if ($foundryRevenue -gt (D '0') -and $foundryOI -ge (D '0')) { 1 } else { 0 }
        $designPass = if ($Config.Designs[$i] -ge (D '2') -and $Config.Designs14A[$i] -ge (D '1')) { 1 } else { 0 }
        $o1CombinedPass = if ($designPass -eq 1 -and $twoYearExternalPass -eq 1 -and $foundryProfitPass -eq 1) { 1 } else { 0 }

        $productOI = ($ccpg + $dcai) * $Config.ProductOM[$i]
        $productProfitPass = if ($productOI -gt (D '0')) { 1 } else { 0 }
        $ocfMarginPass = if ($ownerCashMargin -ge (D '.03')) { 1 } else { 0 }
        if ($period -ge 4) { $cumOCF4 += $ownerCashFlow; $cumBorrowing4 += $netBorrowing }
        if ($period -ge 6 -and $period -le 10) {
            if ($productProfitPass -eq 1) { $productProfitPassCount++ }
            if ($ocfMarginPass -eq 1) { $ocfMarginPassCount++ }
        }
        $o2CombinedPass = if ($period -eq 10 -and $Config.Separation[$i] -eq (D '0') -and $o1CombinedPass -eq 0 -and $productProfitPassCount -ge 3 -and $cumOCF4 -gt (D '0') -and $ocfMarginPassCount -ge 3 -and $cumBorrowing4 -le (D '0')) { 1 } else { 0 }

        $rows += [pscustomobject]@{
            Period=$period; EndDate=$valuationDate.AddYears($period).AddDays(-1).ToString('yyyy-MM-dd')
            CCPG=$ccpg; DCAI=$dcai; ExternalFoundry=$external; OtherRevenue=$other; Revenue=$revenue
            GrossMargin=$grossMargin; GrossProfit=$grossProfit; RD=$rd; MGAOther=$mgaOther; SBC=$sbc; OperatingMargin=$operatingMargin; OperatingIncome=$operatingIncome
            OpeningDebt=$openingDebtForPeriod; InterestRate=$Config.InterestRate[$i]; Interest=$interest; Pretax=$pretax; TaxRate=$taxRate; Tax=$tax
            NetIncomeConsolidated=$netIncomeConsolidated; NCI=$nciIncome; NetIncomeCommon=$netIncomeCommon
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            FinancingShare=$financingShare; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow; OwnerCashMargin=$ownerCashMargin
            EndingPPE=$ppe; EndingNWC=$nwc; EndingOtherOperatingCapital=$otherCapital; EndingInvestedCapital=$investedCapital; EndingDebt=$debt; EndingOwnerOperatingCapital=$ownerOperatingCapital
            FoundryRevenue=$foundryRevenue; FoundryOI=$foundryOI; ExternalShare=$externalShare; Designs=$Config.Designs[$i]; Designs14A=$Config.Designs14A[$i]
            Separation=$Config.Separation[$i]; Restructuring=$Config.Restructuring[$i]; DesignPass=$designPass; TwoYearExternalPass=$twoYearExternalPass; FoundryProfitPass=$foundryProfitPass; O1Pass=$o1CombinedPass
            ProductOI=$productOI; ProductProfitPass=$productProfitPass; ProductProfitPassCount=$productProfitPassCount; OCFMarginPass=$ocfMarginPass; OCFMarginPassCount=$ocfMarginPassCount
            CumulativeOCF4=$cumOCF4; CumulativeBorrowing4=$cumBorrowing4; O2Pass=$o2CombinedPass; EventReached=$eventReached
        }
    }

    $terminal = $null
    if ($Config.EventPeriod -eq 0) {
        $p10 = $rows[9]
        $terminalRevenue = $p10.Revenue * ((D '1') + $Config.G)
        $ratioIndex = if ($PreFadeRatios) { 4 } else { 9 }
        $terminalGrossMargin = $Config.GrossMargin[$ratioIndex]
        $terminalOperatingMargin = $Config.OperatingMargin[$ratioIndex]
        $terminalDA = $terminalRevenue * $Config.DAPct[$ratioIndex]
        $terminalCapex = $terminalRevenue * $Config.CapexPct[$ratioIndex]
        $terminalWC = $terminalRevenue * $Config.WCPct[$ratioIndex]
        $terminalOther = $terminalRevenue * $Config.OtherReinvestmentPct[$ratioIndex]
        $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
        $terminalNetBorrowing = if ($ZeroBorrowing) { D '0' } else { $L * $terminalNetInvestment }
        $terminalInterest = $p10.EndingDebt * $Config.InterestRate[9]
        $terminalOperatingIncome = $terminalRevenue * $terminalOperatingMargin
        $terminalPretax = $terminalOperatingIncome - $terminalInterest
        $terminalTax = if ($terminalPretax -gt (D '0')) { $terminalPretax * $Config.TaxRate[$ratioIndex] } else { D '0' }
        $terminalNCI = $Config.NCI[9] * ((D '1') + $Config.G)
        $terminalNICommon = $terminalPretax - $terminalTax - $terminalNCI
        $terminalOCF = $terminalNICommon + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalNetBorrowing
        $terminalNOPAT = $terminalOperatingIncome * ((D '1') - $Config.TaxRate[$ratioIndex])
        $reinvestmentRate = if ($terminalNOPAT -ne (D '0')) { $terminalNetInvestment / $terminalNOPAT } else { D '0' }
        $impliedRONC = if ($reinvestmentRate -ne (D '0')) { $Config.G / $reinvestmentRate } else { D '0' }
        $terminalIC = $p10.EndingInvestedCapital + $terminalNetInvestment
        $p10NOPAT = $p10.OperatingIncome * ((D '1') - $p10.TaxRate)
        $balanceSheetRONC = if ($terminalNetInvestment -ne (D '0')) { ($terminalNOPAT - $p10NOPAT) / $terminalNetInvestment } else { D '0' }
        $terminal = [pscustomobject]@{
            Revenue=$terminalRevenue; GrossMargin=$terminalGrossMargin; OperatingMargin=$terminalOperatingMargin; DA=$terminalDA; Capex=$terminalCapex; WCInvestment=$terminalWC
            OtherReinvestment=$terminalOther; NetInvestment=$terminalNetInvestment; NetBorrowing=$terminalNetBorrowing; NICommon=$terminalNICommon; OwnerCashFlow=$terminalOCF
            NOPAT=$terminalNOPAT; ReinvestmentRate=$reinvestmentRate; ImpliedRONC=$impliedRONC; EndingInvestedCapital=$terminalIC; BalanceSheetRONC=$balanceSheetRONC
        }
    }
    return [pscustomobject]@{ Rows=$rows; Terminal=$terminal }
}

function Get-Valuation {
    param([pscustomobject]$Model, [pscustomobject]$Config, [decimal]$Rate)
    $pvOCF = D '0'
    foreach ($row in $Model.Rows) { $pvOCF += $row.OwnerCashFlow / (Get-DiscountFactor $Rate $row.Period) }
    $tv = D '0'; $pvTV = D '0'
    if ($null -ne $Model.Terminal) {
        if ($Rate -le $Config.G) { throw "$($Config.ID) rate is not above terminal growth" }
        $tv = $Model.Terminal.OwnerCashFlow / ($Rate - $Config.G)
        $pvTV = $tv / (Get-DiscountFactor $Rate 10)
    }
    $unflooredEquity = $pvOCF + $pvTV + $excessAssets
    $unflooredPerShare = $unflooredEquity / $shares
    $flooredEquity = if ($unflooredEquity -lt (D '0')) { D '0' } else { $unflooredEquity }
    return [pscustomobject]@{ PVOCF=$pvOCF; TerminalValue=$tv; PVTerminal=$pvTV; ExcessAssets=$excessAssets; UnflooredEquity=$unflooredEquity; UnflooredPerShare=$unflooredPerShare; Equity=$flooredEquity; PerShare=($flooredEquity/$shares) }
}

Write-Output 'CONSTANTS'
Write-Output ("Valuation date {0}; Treasury 10Y {1}%; ERP {2}%; r {3}%; diluted shares {4}m; excess assets {5}; invested capital {6}; debt {7}; L {8}%" -f $valuationDate.ToString('yyyy-MM-dd'), (Pct $treasury10Y), (Pct $impliedERP), (Pct $r), $shares, $excessAssets, $openingInvestedCapital, $openingDebt, (Pct $L))
Write-Output ("Opening operating balance sheet: PP&E {0}; NWC {1}; other operating capital {2}; total {3}" -f $openingPPE, $openingNWC, $openingOtherOperatingCapital, $openingInvestedCapital)

$results = [ordered]@{}
foreach ($config in $configs) {
    $model = Build-Model $config $false $false
    $zeroModel = Build-Model $config $true $false
    $preFadeModel = Build-Model $config $false $true
    $valuation = Get-Valuation $model $config $r
    $zeroValuation = Get-Valuation $zeroModel $config $r
    $preFadeValuation = Get-Valuation $preFadeModel $config $r
    $lowRateValuation = Get-Valuation $model $config ($r - (D '.01'))
    $highRateValuation = Get-Valuation $model $config ($r + (D '.01'))
    $results[$config.ID] = [pscustomobject]@{ Config=$config; Model=$model; Valuation=$valuation; ZeroValuation=$zeroValuation; PreFadeValuation=$preFadeValuation; LowRate=$lowRateValuation; HighRate=$highRateValuation }

    Write-Output ''
    Write-Output ("{0} {1} SCHEDULE (USD millions)" -f $config.ID, $config.Name)
    Write-Output 'P | End | CCPG | DCAI | ExtFoundry | Other | Revenue | GM% | OM% | OpIncome | Interest | Tax | NCI | NI common | D&A | Capex | WC inv | Other inv | Net borrow | Owner CF | OCF%'
    foreach ($x in $model.Rows) {
        Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} | {13} | {14} | {15} | {16} | {17} | {18} | {19} | {20}" -f $x.Period,$x.EndDate,(R2 $x.CCPG),(R2 $x.DCAI),(R2 $x.ExternalFoundry),(R2 $x.OtherRevenue),(R2 $x.Revenue),(Pct $x.GrossMargin),(Pct $x.OperatingMargin),(R2 $x.OperatingIncome),(R2 $x.Interest),(R2 $x.Tax),(R2 $x.NCI),(R2 $x.NetIncomeCommon),(R2 $x.DA),(R2 $x.Capex),(R2 $x.WCInvestment),(R2 $x.OtherReinvestment),(R2 $x.NetBorrowing),(R2 $x.OwnerCashFlow),(Pct $x.OwnerCashMargin))
    }
    Write-Output 'INCOME STATEMENT DETAILS'
    Write-Output 'P | Revenue | Gross profit | R&D | MG&A/other | SBC embedded | Operating income | Interest | Pretax | Tax | NCI | NI common'
    foreach ($x in $model.Rows) {
        Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11}" -f $x.Period,(R2 $x.Revenue),(R2 $x.GrossProfit),(R2 $x.RD),(R2 $x.MGAOther),(R2 $x.SBC),(R2 $x.OperatingIncome),(R2 $x.Interest),(R2 $x.Pretax),(R2 $x.Tax),(R2 $x.NCI),(R2 $x.NetIncomeCommon))
    }
    Write-Output 'OPERATING BALANCE SHEET'
    Write-Output 'P | PP&E | NWC | Other operating capital | Invested capital | Debt | Owner operating capital'
    foreach ($x in $model.Rows) {
        Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6}" -f $x.Period,(R2 $x.EndingPPE),(R2 $x.EndingNWC),(R2 $x.EndingOtherOperatingCapital),(R2 $x.EndingInvestedCapital),(R2 $x.EndingDebt),(R2 $x.EndingOwnerOperatingCapital))
    }
    Write-Output 'PARTITION TESTS'
    Write-Output 'P | Restructuring | Separation | Designs | 14A designs | Ext% | 2yr ext pass | Foundry OI | Foundry profit pass | O1 pass | Product OI | Product profit count P6-10 | OCF>=3% count P6-10 | Cum OCF P4+ | Cum borrowing P4+ | O2 pass'
    foreach ($x in $model.Rows) {
        Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} | {13} | {14} | {15}" -f $x.Period,[int]$x.Restructuring,[int]$x.Separation,(R2 $x.Designs),(R2 $x.Designs14A),(Pct $x.ExternalShare),$x.TwoYearExternalPass,(R2 $x.FoundryOI),$x.FoundryProfitPass,$x.O1Pass,(R2 $x.ProductOI),$x.ProductProfitPassCount,$x.OCFMarginPassCount,(R2 $x.CumulativeOCF4),(R2 $x.CumulativeBorrowing4),$x.O2Pass)
    }
    if ($null -ne $model.Terminal) {
        $t = $model.Terminal
        Write-Output ("TERMINAL: revenue {0}; GM {1}%; OM {2}%; D&A {3}; capex {4}; WC {5}; other reinvestment {6}; net investment {7}; net borrowing {8}; owner CF {9}; reinvestment rate {10}%; implied RONC {11}%; balance-sheet incremental return {12}%" -f (R2 $t.Revenue),(Pct $t.GrossMargin),(Pct $t.OperatingMargin),(R2 $t.DA),(R2 $t.Capex),(R2 $t.WCInvestment),(R2 $t.OtherReinvestment),(R2 $t.NetInvestment),(R2 $t.NetBorrowing),(R2 $t.OwnerCashFlow),(Pct $t.ReinvestmentRate),(Pct $t.ImpliedRONC),(Pct $t.BalanceSheetRONC))
    } else {
        Write-Output 'TERMINAL: none; common recovery at the P4 restructuring event is zero.'
    }
    Write-Output ("VALUATION: PV OCF {0}; PV terminal {1}; excess assets {2}; unfloored equity {3}; unfloored/share {4}; floored/share {5}; zero-net-borrowing/share {6}; pre-fade-ratios/share {7}; r-100bp/share {8}; r+100bp/share {9}" -f (R2 $valuation.PVOCF),(R2 $valuation.PVTerminal),(R2 $valuation.ExcessAssets),(R2 $valuation.UnflooredEquity),(R2 $valuation.UnflooredPerShare),(R2 $valuation.PerShare),(R2 $zeroValuation.PerShare),(R2 $preFadeValuation.PerShare),(R2 $lowRateValuation.PerShare),(R2 $highRateValuation.PerShare))
}

$weightedValue = D '0'
Write-Output ''
Write-Output 'OUTCOME VALUES'
Write-Output 'ID | Probability | Per-share value | Weighted contribution'
foreach ($id in $probabilities.Keys) {
    $value = $results[$id].Valuation.PerShare
    $contribution = $probabilities[$id] * $value
    $weightedValue += $contribution
    Write-Output ("{0} | {1}% | {2} | {3}" -f $id,(Pct $probabilities[$id]),(R2 $value),(R2 $contribution))
}
Write-Output ("Weighted scenario value per share: {0}" -f (R2 $weightedValue))
