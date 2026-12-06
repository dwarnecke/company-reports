# FIS model-stage outcome DCFs
# All monetary inputs and outputs are USD millions except per-share values.
# Rates are decimals. Sources are documented in the accompanying model report.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq (D '0')) { return (D '0') }
    return ($Numerator / $Denominator) * (D '100')
}
function A([string[]]$Values) { return @($Values | ForEach-Object { D $_ }) }
function F0([decimal]$Value) { return ('{0:N0}' -f $Value) }
function F1([decimal]$Value) { return ('{0:N1}' -f $Value) }
function F2([decimal]$Value) { return ('{0:N2}' -f $Value) }
function FP([decimal]$Value) { return ('{0:N1}%' -f ($Value * (D '100'))) }

# Required decimal self-test.
$decimalTest = (D '1.25') + (D '2.75')
if ($decimalTest -ne (D '4.00')) { throw 'Decimal arithmetic self-test failed.' }

# Common constants.
$valuationDate = [datetime]'2026-11-10'
$periodEnds = @(1..10 | ForEach-Object { $valuationDate.AddYears($_) })
$treasury10Year = D '0.0488'       # 2026-11-09 Daily Treasury Par Yield Curve
$impliedERP = D '0.0441'           # 2026-11-01 Damodaran TTM adjusted-payout ERP
$r = $treasury10Year + $impliedERP
$shares = D '516.470244'
$excessAssets = D '140'

$openingDebt = D '20769'
$openingCommonEquity = D '16228'
$openingInvestedCapital = $openingDebt + $openingCommonEquity - $excessAssets
$L = $openingDebt / $openingInvestedCapital

# Operating working capital includes current operating net assets plus deferred
# contract costs: (2,357 + 247 + 1,294) - (2,361 + 939) + 1,306 = 1,904.
# Settlement balances and financing balances are excluded.
$openingWorkingCapital = D '1904'
$openingLongLivedOperatingAssets = $openingInvestedCapital - $openingWorkingCapital
$ttmOperatingIncome = D '2119'
$currentOperatingTaxProxy = D '0.20'
$currentBookOperatingReturn = ($ttmOperatingIncome * ((D '1') - $currentOperatingTaxProxy)) / $openingInvestedCapital

# A historical incremental-return check. The 2024-2025 policy net investment is
# negative because reported acquisition amortization exceeds capex, so its
# signed ratio is printed but is not an economically usable RONIC benchmark.
$historicalNOPATChange2023to2025 = ((D '1741') - (D '1447')) * ((D '1') - (D '0.21'))
$historicalNetInvestment2024to2025 = ((D '1004') - (D '1737') + (D '787')) + ((D '1174') - (D '1883') + (D '510'))
$historicalSignedIncrementalReturn = $historicalNOPATChange2023to2025 / $historicalNetInvestment2024to2025

# P1 construction reference points. 51 days remain after the valuation date in
# the 92-day 2026 fourth quarter; 314 days of calendar 2027 fall in P1.
$fy2026RevenueGuideMid = ((D '13445') + (D '13505')) / (D '2')
$nineMonth2026Revenue = D '10126'
$impliedQ42026Revenue = $fy2026RevenueGuideMid - $nineMonth2026Revenue
$prelim2027GrowthMid = ((D '-0.005') + (D '0.010')) / (D '2')
$prelimFY2027Revenue = $fy2026RevenueGuideMid * ((D '1') + $prelim2027GrowthMid)
$p1RevenueReference = ($impliedQ42026Revenue * (D '51') / (D '92')) + ($prelimFY2027Revenue * (D '314') / (D '365'))

function New-Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal]$BankP1, [decimal[]]$BankGrowth,
        [decimal]$CapitalMarketsP1, [decimal[]]$CapitalMarketsGrowth,
        [decimal]$CorporateP1, [decimal[]]$CorporateGrowth,
        [decimal]$RecurringP1, [decimal[]]$RecurringGrowth,
        [decimal[]]$EbitdaMargin, [decimal[]]$DARatio, [decimal[]]$CapexRatio,
        [decimal[]]$WCInvestmentRatio, [decimal[]]$OtherReinvestment,
        [decimal[]]$TaxRate, [decimal[]]$InterestRate,
        [decimal[]]$CostSynergy, [decimal[]]$RevenueSynergy,
        [decimal]$FinancingShare, [decimal]$TerminalGrowth,
        [decimal]$TerminalOtherReinvestmentRatio,
        [int]$SeparationPeriod, [decimal]$SaleMultiple,
        [decimal]$SaleNetFraction, [int]$RestructuringPeriod,
        [int]$ErosionCauseFlag, [bool]$AddExcessAssets
    )
    foreach ($x in @($BankGrowth,$CapitalMarketsGrowth,$CorporateGrowth,$RecurringGrowth,$EbitdaMargin,$DARatio,$CapexRatio,$WCInvestmentRatio,$OtherReinvestment,$TaxRate,$InterestRate,$CostSynergy,$RevenueSynergy)) {
        if ($x.Count -ne 10) { throw "$Id has an input array that is not ten periods long." }
    }
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        BankP1=$BankP1; BankGrowth=$BankGrowth
        CapitalMarketsP1=$CapitalMarketsP1; CapitalMarketsGrowth=$CapitalMarketsGrowth
        CorporateP1=$CorporateP1; CorporateGrowth=$CorporateGrowth
        RecurringP1=$RecurringP1; RecurringGrowth=$RecurringGrowth
        EbitdaMargin=$EbitdaMargin; DARatio=$DARatio; CapexRatio=$CapexRatio
        WCInvestmentRatio=$WCInvestmentRatio; OtherReinvestment=$OtherReinvestment
        TaxRate=$TaxRate; InterestRate=$InterestRate
        CostSynergy=$CostSynergy; RevenueSynergy=$RevenueSynergy
        FinancingShare=$FinancingShare; TerminalGrowth=$TerminalGrowth
        TerminalOtherReinvestmentRatio=$TerminalOtherReinvestmentRatio
        SeparationPeriod=$SeparationPeriod; SaleMultiple=$SaleMultiple
        SaleNetFraction=$SaleNetFraction; RestructuringPeriod=$RestructuringPeriod
        ErosionCauseFlag=$ErosionCauseFlag; AddExcessAssets=$AddExcessAssets
    }
}

$commonDA = A @('0.190','0.185','0.175','0.165','0.150','0.135','0.120','0.105','0.093','0.085')
$commonTax = A @('0.1225','0.130','0.140','0.150','0.160','0.170','0.180','0.180','0.180','0.180')
$commonInterest = A @('0.039','0.043','0.048','0.052','0.052','0.052','0.052','0.052','0.052','0.052')

$outcomes = @(
    (New-Outcome -Id 'O1' -Name 'Platform compounding' -Probability (D '0.27') `
        -BankP1 (D '10000') -BankGrowth (A @('0','0.040','0.047','0.048','0.045','0.040','0.037','0.034','0.032','0.030')) `
        -CapitalMarketsP1 (D '3330') -CapitalMarketsGrowth (A @('0','0.045','0.050','0.050','0.045','0.040','0.038','0.035','0.032','0.030')) `
        -CorporateP1 (D '270') -CorporateGrowth (A @('0','-0.150','-0.100','-0.050','0','0','0','0','0','0')) `
        -RecurringP1 (D '10950') -RecurringGrowth (A @('0','0.042','0.046','0.045','0.043','0.040','0.037','0.034','0.032','0.030')) `
        -EbitdaMargin (A @('0.375','0.380','0.385','0.390','0.395','0.400','0.402','0.400','0.398','0.395')) `
        -DARatio $commonDA -CapexRatio (A @('0.105','0.105','0.103','0.101','0.098','0.095','0.093','0.091','0.090','0.090')) `
        -WCInvestmentRatio (A @('0.040','0.035','0.030','0.025','0.020','0.015','0.012','0.009','0.007','0.006')) `
        -OtherReinvestment (A @('0','50','100','200','200','150','84','50','0','0')) `
        -TaxRate $commonTax -InterestRate $commonInterest `
        -CostSynergy (A @('40','80','110','125','125','125','125','125','125','125')) `
        -RevenueSynergy (A @('10','25','38','45','45','45','45','45','45','45')) `
        -FinancingShare $L -TerminalGrowth (D '0.030') -TerminalOtherReinvestmentRatio (D '0.003') `
        -SeparationPeriod 0 -SaleMultiple (D '0') -SaleNetFraction (D '0') -RestructuringPeriod 0 -ErosionCauseFlag 0 -AddExcessAssets $true),

    (New-Outcome -Id 'O2' -Name 'Sticky plateau' -Probability (D '0.53') `
        -BankP1 (D '9900') -BankGrowth (A @('0','0.028','0.030','0.030','0.028','0.027','0.026','0.025','0.025','0.025')) `
        -CapitalMarketsP1 (D '3310') -CapitalMarketsGrowth (A @('0','0.035','0.035','0.032','0.030','0.028','0.027','0.025','0.025','0.025')) `
        -CorporateP1 (D '270') -CorporateGrowth (A @('0','-0.150','-0.100','-0.050','0','0','0','0','0','0')) `
        -RecurringP1 (D '10850') -RecurringGrowth (A @('0','0.030','0.032','0.035','0.033','0.030','0.028','0.026','0.025','0.025')) `
        -EbitdaMargin (A @('0.370','0.365','0.370','0.372','0.375','0.377','0.378','0.378','0.377','0.375')) `
        -DARatio $commonDA -CapexRatio (A @('0.105','0.105','0.103','0.101','0.100','0.098','0.096','0.094','0.092','0.090')) `
        -WCInvestmentRatio (A @('0.040','0.035','0.030','0.026','0.022','0.018','0.015','0.012','0.009','0.007')) `
        -OtherReinvestment (A @('0','25','50','75','50','0','0','0','0','0')) `
        -TaxRate $commonTax -InterestRate $commonInterest `
        -CostSynergy (A @('40','75','100','115','125','125','125','125','125','125')) `
        -RevenueSynergy (A @('8','18','28','35','40','40','40','40','40','40')) `
        -FinancingShare $L -TerminalGrowth (D '0.025') -TerminalOtherReinvestmentRatio (D '0.002') `
        -SeparationPeriod 0 -SaleMultiple (D '0') -SaleNetFraction (D '0') -RestructuringPeriod 0 -ErosionCauseFlag 0 -AddExcessAssets $true),

    (New-Outcome -Id 'O3' -Name 'Portfolio separation' -Probability (D '0.08') `
        -BankP1 (D '9900') -BankGrowth (A @('0','0.028','0.030','0.030','0.028','0.027','0.026','0.025','0.025','0.025')) `
        -CapitalMarketsP1 (D '3310') -CapitalMarketsGrowth (A @('0','0.035','-1.000','0','0','0','0','0','0','0')) `
        -CorporateP1 (D '270') -CorporateGrowth (A @('0','-0.150','-0.100','-0.050','0','0','0','0','0','0')) `
        -RecurringP1 (D '10850') -RecurringGrowth (A @('0','0.030','-0.215','0.030','0.030','0.028','0.027','0.025','0.025','0.025')) `
        -EbitdaMargin (A @('0.370','0.365','0.330','0.340','0.350','0.360','0.370','0.375','0.378','0.380')) `
        -DARatio (A @('0.190','0.185','0.170','0.160','0.150','0.140','0.125','0.110','0.095','0.085')) `
        -CapexRatio (A @('0.105','0.105','0.105','0.103','0.101','0.099','0.097','0.095','0.093','0.092')) `
        -WCInvestmentRatio (A @('0.040','0.035','0.030','0.025','0.020','0.016','0.013','0.010','0.008','0.006')) `
        -OtherReinvestment (A @('0','50','0','0','0','0','0','0','0','0')) `
        -TaxRate $commonTax -InterestRate $commonInterest `
        -CostSynergy (A @('40','75','0','0','0','0','0','0','0','0')) `
        -RevenueSynergy (A @('8','18','0','0','0','0','0','0','0','0')) `
        -FinancingShare $L -TerminalGrowth (D '0.025') -TerminalOtherReinvestmentRatio (D '0.002') `
        -SeparationPeriod 2 -SaleMultiple (D '9.8') -SaleNetFraction (D '0.90') -RestructuringPeriod 0 -ErosionCauseFlag 0 -AddExcessAssets $true),

    (New-Outcome -Id 'O4' -Name 'Client erosion' -Probability (D '0.10') `
        -BankP1 (D '9600') -BankGrowth (A @('0','-0.010','-0.015','-0.020','-0.025','-0.020','-0.015','-0.010','-0.005','0.005')) `
        -CapitalMarketsP1 (D '3230') -CapitalMarketsGrowth (A @('0','-0.010','-0.020','-0.025','-0.025','-0.020','-0.015','-0.010','-0.005','0.005')) `
        -CorporateP1 (D '270') -CorporateGrowth (A @('0','-0.150','-0.100','-0.050','0','0','0','0','0','0')) `
        -RecurringP1 (D '10350') -RecurringGrowth (A @('0','-0.010','-0.020','-0.025','-0.020','-0.015','-0.010','0','0.003','0.005')) `
        -EbitdaMargin (A @('0.350','0.330','0.310','0.290','0.280','0.280','0.285','0.290','0.295','0.300')) `
        -DARatio $commonDA -CapexRatio (A @('0.110','0.110','0.108','0.105','0.103','0.101','0.099','0.097','0.095','0.093')) `
        -WCInvestmentRatio (A @('0.045','0.040','0.035','0.030','0.025','0.020','0.015','0.010','0.005','0.003')) `
        -OtherReinvestment (A @('300','300','250','200','150','100','50','0','0','0')) `
        -TaxRate $commonTax -InterestRate $commonInterest `
        -CostSynergy (A @('30','60','80','90','100','100','100','100','100','100')) `
        -RevenueSynergy (A @('5','10','12','15','15','15','15','15','15','15')) `
        -FinancingShare $L -TerminalGrowth (D '0.005') -TerminalOtherReinvestmentRatio (D '0') `
        -SeparationPeriod 0 -SaleMultiple (D '0') -SaleNetFraction (D '0') -RestructuringPeriod 0 -ErosionCauseFlag 1 -AddExcessAssets $true),

    (New-Outcome -Id 'O5' -Name 'Capital restructuring' -Probability (D '0.02') `
        -BankP1 (D '9380') -BankGrowth (A @('0','-1','0','0','0','0','0','0','0','0')) `
        -CapitalMarketsP1 (D '3150') -CapitalMarketsGrowth (A @('0','-1','0','0','0','0','0','0','0','0')) `
        -CorporateP1 (D '270') -CorporateGrowth (A @('0','-1','0','0','0','0','0','0','0','0')) `
        -RecurringP1 (D '9800') -RecurringGrowth (A @('0','-1','0','0','0','0','0','0','0','0')) `
        -EbitdaMargin (A @('0.330','0','0','0','0','0','0','0','0','0')) `
        -DARatio (A @('0.190','0','0','0','0','0','0','0','0','0')) `
        -CapexRatio (A @('0.110','0','0','0','0','0','0','0','0','0')) `
        -WCInvestmentRatio (A @('0.040','0','0','0','0','0','0','0','0','0')) `
        -OtherReinvestment (A @('1950','0','0','0','0','0','0','0','0','0')) `
        -TaxRate (A @('0.1225','0','0','0','0','0','0','0','0','0')) `
        -InterestRate (A @('0.045','0','0','0','0','0','0','0','0','0')) `
        -CostSynergy (A @('0','0','0','0','0','0','0','0','0','0')) `
        -RevenueSynergy (A @('0','0','0','0','0','0','0','0','0','0')) `
        -FinancingShare (D '0') -TerminalGrowth (D '0') -TerminalOtherReinvestmentRatio (D '0') `
        -SeparationPeriod 0 -SaleMultiple (D '0') -SaleNetFraction (D '0') -RestructuringPeriod 2 -ErosionCauseFlag 0 -AddExcessAssets $false)
)

$probabilitySum = D '0'
foreach ($o in $outcomes) { $probabilitySum += $o.Probability }
$probabilityDifference = $probabilitySum - (D '1')
if ($probabilityDifference -lt (D '0')) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt (D '0.000000001')) { throw "Probabilities sum to $probabilitySum" }

function Build-Model {
    param([pscustomobject]$Outcome, [bool]$HoldPreFadeRatios = $false)

    $rows = @()
    $bank = $Outcome.BankP1
    $cm = $Outcome.CapitalMarketsP1
    $corporate = $Outcome.CorporateP1
    $recurring = $Outcome.RecurringP1
    $debt = $openingDebt
    $investedCapital = $openingInvestedCapital
    $workingCapital = $openingWorkingCapital
    $discountFactor = D '1'
    $sumPV = D '0'
    $preFadeIndex = 4 # P5; P6-P10 are the fade window for the sensitivity.

    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $active = -not ($Outcome.RestructuringPeriod -gt 0 -and $period -ge $Outcome.RestructuringPeriod)
        if ($i -gt 0) {
            $bank *= ((D '1') + $Outcome.BankGrowth[$i])
            $cm *= ((D '1') + $Outcome.CapitalMarketsGrowth[$i])
            $corporate *= ((D '1') + $Outcome.CorporateGrowth[$i])
            $recurring *= ((D '1') + $Outcome.RecurringGrowth[$i])
        }
        if (-not $active) { $bank=D '0'; $cm=D '0'; $corporate=D '0'; $recurring=D '0' }

        $ratioIndex = if ($HoldPreFadeRatios -and $i -gt $preFadeIndex) { $preFadeIndex } else { $i }
        $revenue = $bank + $cm + $corporate
        $ebitdaMargin = $Outcome.EbitdaMargin[$ratioIndex]
        $daRatio = $Outcome.DARatio[$ratioIndex]
        $capexRatio = $Outcome.CapexRatio[$ratioIndex]
        $wcInvestmentRatio = $Outcome.WCInvestmentRatio[$ratioIndex]
        $taxRate = $Outcome.TaxRate[$i]
        $interestRate = $Outcome.InterestRate[$i]

        $openingDebtForPeriod = $debt
        $openingICForPeriod = $investedCapital
        $ebitda = $revenue * $ebitdaMargin
        $da = $revenue * $daRatio
        $operatingIncome = $ebitda - $da
        $interest = if ($active) { $openingDebtForPeriod * $interestRate } else { D '0' }
        $pretaxIncome = $operatingIncome - $interest
        $tax = if ($pretaxIncome -gt (D '0')) { $pretaxIncome * $taxRate } else { D '0' }
        $netIncome = $pretaxIncome - $tax
        $capex = $revenue * $capexRatio
        $wcInvestment = $revenue * $wcInvestmentRatio
        $otherReinvestment = if ($active) { $Outcome.OtherReinvestment[$i] } else { D '0' }

        # O3 central representative path: sell all Capital Markets at P2.
        # 9.8x is the primary-source FIS/GTCR Worldpay precedent. Ten percent of
        # gross EV is a judgment for taxes and transaction/stranded costs.
        $portfolioReceipt = D '0'
        if ($Outcome.SeparationPeriod -eq $period) {
            $capitalMarketsAdjustedEbitda = $cm * (D '0.52')
            $portfolioReceipt = $capitalMarketsAdjustedEbitda * $Outcome.SaleMultiple * $Outcome.SaleNetFraction
        }

        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment - $portfolioReceipt
        $netBorrowing = if ($active) { $Outcome.FinancingShare * $netInvestment } else { D '0' }
        $ownerCash = if ($active) { $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $portfolioReceipt + $netBorrowing } else { D '0' }

        if ($active) {
            $workingCapital += $wcInvestment
            $investedCapital += $netInvestment
            $debt += $netBorrowing
        } else {
            # Common is extinguished in the representative O5 restructuring.
            $workingCapital = D '0'; $investedCapital = D '0'; $debt = D '0'
        }
        $longLivedAssets = $investedCapital - $workingCapital
        $commonOperatingCapital = $investedCapital - $debt
        $nopat = $operatingIncome * ((D '1') - $taxRate)

        $discountFactor *= ((D '1') + $r)
        $pv = $ownerCash / $discountFactor
        $sumPV += $pv

        $rows += [pscustomobject]@{
            Period=$period; EndDate=$periodEnds[$i]; Active=$active
            BankRevenue=$bank; CapitalMarketsRevenue=$cm; CorporateRevenue=$corporate; Revenue=$revenue
            RecurringRevenue=$recurring; RecurringGrowth=$Outcome.RecurringGrowth[$i]
            EbitdaMargin=$ebitdaMargin; EBITDA=$ebitda; DARatio=$daRatio; DA=$da
            OperatingIncome=$operatingIncome; InterestRate=$interestRate; Interest=$interest
            PretaxIncome=$pretaxIncome; TaxRate=$taxRate; Tax=$tax; NetIncome=$netIncome
            CapexRatio=$capexRatio; Capex=$capex; WCInvestmentRatio=$wcInvestmentRatio; WCInvestment=$wcInvestment
            OtherReinvestment=$otherReinvestment; PortfolioReceipt=$portfolioReceipt; NetInvestment=$netInvestment
            FinancingShare=$Outcome.FinancingShare; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OpeningDebt=$openingDebtForPeriod; EndingDebt=$debt; OpeningInvestedCapital=$openingICForPeriod
            WorkingCapital=$workingCapital; LongLivedAssets=$longLivedAssets; InvestedCapital=$investedCapital
            CommonOperatingCapital=$commonOperatingCapital; NOPAT=$nopat
            CostSynergy=$Outcome.CostSynergy[$i]; RevenueSynergy=$Outcome.RevenueSynergy[$i]
            DiscountFactor=$discountFactor; PV=$pv
        }
    }

    $terminal = $null
    $terminalValue = D '0'
    if ($Outcome.RestructuringPeriod -eq 0) {
        $last = $rows[9]
        $terminalRevenue = $last.Revenue * ((D '1') + $Outcome.TerminalGrowth)
        $terminalEbitda = $terminalRevenue * $last.EbitdaMargin
        $terminalDA = $terminalRevenue * $last.DARatio
        $terminalOperatingIncome = $terminalEbitda - $terminalDA
        $terminalInterest = $last.EndingDebt * $last.InterestRate
        $terminalPretax = $terminalOperatingIncome - $terminalInterest
        $terminalTax = if ($terminalPretax -gt (D '0')) { $terminalPretax * $last.TaxRate } else { D '0' }
        $terminalNetIncome = $terminalPretax - $terminalTax
        $terminalCapex = $terminalRevenue * $last.CapexRatio
        $terminalWCInvestment = $last.WorkingCapital * $Outcome.TerminalGrowth
        $terminalOtherReinvestment = $terminalRevenue * $Outcome.TerminalOtherReinvestmentRatio
        $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWCInvestment + $terminalOtherReinvestment
        $terminalNetBorrowing = $Outcome.FinancingShare * $terminalNetInvestment
        $terminalOwnerCash = $terminalNetIncome + $terminalDA - $terminalCapex - $terminalWCInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
        $terminalNOPAT = $terminalOperatingIncome * ((D '1') - $last.TaxRate)
        $terminalInvestedCapital = $last.InvestedCapital + $terminalNetInvestment
        $reinvestmentRate = if ($terminalNOPAT -ne (D '0')) { $terminalNetInvestment / $terminalNOPAT } else { D '0' }
        $impliedRONIC = if ($reinvestmentRate -ne (D '0')) { $Outcome.TerminalGrowth / $reinvestmentRate } else { D '0' }
        $balanceSheetRONIC = if ($terminalNetInvestment -ne (D '0')) { ($terminalNOPAT - $last.NOPAT) / $terminalNetInvestment } else { D '0' }
        $terminalValue = $terminalOwnerCash / ($r - $Outcome.TerminalGrowth)
        $terminal = [pscustomobject]@{
            Revenue=$terminalRevenue; EbitdaMargin=$last.EbitdaMargin; EBITDA=$terminalEbitda
            DARatio=$last.DARatio; DA=$terminalDA; OperatingIncome=$terminalOperatingIncome
            Interest=$terminalInterest; TaxRate=$last.TaxRate; Tax=$terminalTax; NetIncome=$terminalNetIncome
            CapexRatio=$last.CapexRatio; Capex=$terminalCapex; WCInvestment=$terminalWCInvestment
            OtherReinvestment=$terminalOtherReinvestment; NetInvestment=$terminalNetInvestment
            NetBorrowing=$terminalNetBorrowing; OwnerCash=$terminalOwnerCash; NOPAT=$terminalNOPAT
            InvestedCapital=$terminalInvestedCapital; ReinvestmentRate=$reinvestmentRate
            ImpliedRONIC=$impliedRONIC; BalanceSheetRONIC=$balanceSheetRONIC
        }
    }

    $pvTerminal = if ($terminalValue -ne (D '0')) { $terminalValue / $rows[9].DiscountFactor } else { D '0' }
    $assetAddition = if ($Outcome.AddExcessAssets) { $excessAssets } else { D '0' }
    $unflooredEquityValue = $sumPV + $pvTerminal + $assetAddition
    $equityValue = if ($unflooredEquityValue -gt (D '0')) { $unflooredEquityValue } else { D '0' }
    $perShare = $equityValue / $shares

    # Mechanical no-net-borrowing sensitivity: same operating and interest path,
    # but remove every net-borrowing term from owner cash and terminal cash.
    $pvWithoutBorrowing = D '0'
    foreach ($row in $rows) { $pvWithoutBorrowing += (($row.OwnerCash - $row.NetBorrowing) / $row.DiscountFactor) }
    if ($null -ne $terminal) {
        $tvWithoutBorrowing = ($terminal.OwnerCash - $terminal.NetBorrowing) / ($r - $Outcome.TerminalGrowth)
        $pvWithoutBorrowing += $tvWithoutBorrowing / $rows[9].DiscountFactor
    }
    $pvWithoutBorrowing += $assetAddition
    $flooredWithoutBorrowing = if ($pvWithoutBorrowing -gt (D '0')) { $pvWithoutBorrowing } else { D '0' }
    $perShareWithoutBorrowing = $flooredWithoutBorrowing / $shares

    function Value-At-Rate([decimal]$Rate) {
        $factor = D '1'; $value = D '0'
        foreach ($row in $rows) { $factor *= ((D '1') + $Rate); $value += $row.OwnerCash / $factor }
        if ($null -ne $terminal) { $value += ($terminal.OwnerCash / ($Rate - $Outcome.TerminalGrowth)) / $factor }
        $value += $assetAddition
        $flooredValue = if ($value -gt (D '0')) { $value } else { D '0' }
        return $flooredValue / $shares
    }

    return [pscustomobject]@{
        Outcome=$Outcome; Rows=$rows; Terminal=$terminal; TerminalValue=$terminalValue
        PVExplicit=$sumPV; PVTerminal=$pvTerminal; AssetAddition=$assetAddition
        UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue; PerShare=$perShare
        PerShareWithoutBorrowing=$perShareWithoutBorrowing
        PerShareRateMinus100=(Value-At-Rate ($r - (D '0.01')))
        PerShareRatePlus100=(Value-At-Rate ($r + (D '0.01')))
    }
}

$models = @()
foreach ($outcome in $outcomes) {
    $model = Build-Model -Outcome $outcome
    $preFade = if ($outcome.RestructuringPeriod -eq 0) { Build-Model -Outcome $outcome -HoldPreFadeRatios $true } else { $null }
    $models += [pscustomobject]@{ Base=$model; PreFade=$preFade }
}

$weightedValue = D '0'
foreach ($m in $models) { $weightedValue += $m.Base.Outcome.Probability * $m.Base.PerShare }

Write-Output ('Decimal self-test: 1.25 + 2.75 = {0:N2}' -f $decimalTest)
Write-Output ('r = Treasury {0:N4} + ERP {1:N4} = {2:N4}' -f $treasury10Year,$impliedERP,$r)
Write-Output ('P1 revenue reference = Q4 remainder {0:N1} + 2027 portion {1:N1} = {2:N1}' -f ($impliedQ42026Revenue*(D '51')/(D '92')),($prelimFY2027Revenue*(D '314')/(D '365')),$p1RevenueReference)
Write-Output ('Invested capital = debt {0:N0} + common equity {1:N0} - excess cash {2:N0} = {3:N0}; L = {4:N6}' -f $openingDebt,$openingCommonEquity,$excessAssets,$openingInvestedCapital,$L)
Write-Output ('Current book operating return proxy = TTM operating income {0:N0} x (1 - {1:N0}% tax) / IC {2:N0} = {3:N2}%' -f $ttmOperatingIncome,($currentOperatingTaxProxy*(D '100')),$openingInvestedCapital,($currentBookOperatingReturn*(D '100')))
Write-Output ('2023-2025 historical incremental check = NOPAT change {0:N1} / net investment {1:N1} = {2:N1}% signed; not meaningful because the denominator is negative from purchase amortization.' -f $historicalNOPATChange2023to2025,$historicalNetInvestment2024to2025,($historicalSignedIncrementalReturn*(D '100')))

foreach ($entry in $models) {
    $m = $entry.Base
    Write-Output "`n## $($m.Outcome.Id) $($m.Outcome.Name)"
    Write-Output '|P|End|Bank rev|CM rev|Corp rev|Revenue|EBITDA|D&A|Op inc|Interest|Tax|Net income|'
    Write-Output '|-:|---|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|'
    foreach ($row in $m.Rows) {
        Write-Output ('|{0}|{1:yyyy-MM-dd}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|' -f $row.Period,$row.EndDate,(F0 $row.BankRevenue),(F0 $row.CapitalMarketsRevenue),(F0 $row.CorporateRevenue),(F0 $row.Revenue),(F0 $row.EBITDA),(F0 $row.DA),(F0 $row.OperatingIncome),(F0 $row.Interest),(F0 $row.Tax),(F0 $row.NetIncome))
    }
    Write-Output '|P|Net income|D&A|Capex|WC inv.|Other reinv.|Portfolio receipt|Net borrowing|Owner cash|PV|'
    Write-Output '|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|'
    foreach ($row in $m.Rows) {
        Write-Output ('|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|' -f $row.Period,(F0 $row.NetIncome),(F0 $row.DA),(F0 $row.Capex),(F0 $row.WCInvestment),(F0 $row.OtherReinvestment),(F0 $row.PortfolioReceipt),(F0 $row.NetBorrowing),(F0 $row.OwnerCash),(F0 $row.PV))
    }
    Write-Output '|P|Working capital|Long-lived op. assets|Invested capital|Debt|Common op. capital|Gross leverage|'
    Write-Output '|-:|-:|-:|-:|-:|-:|-:|'
    foreach ($row in $m.Rows) {
        $lev = if ($row.EBITDA -ne (D '0')) { $row.EndingDebt / $row.EBITDA } else { D '0' }
        Write-Output ('|{0}|{1}|{2}|{3}|{4}|{5}|{6}x|' -f $row.Period,(F0 $row.WorkingCapital),(F0 $row.LongLivedAssets),(F0 $row.InvestedCapital),(F0 $row.EndingDebt),(F0 $row.CommonOperatingCapital),(F2 $lev))
    }
    if ($null -ne $m.Terminal) {
        Write-Output ('Terminal: revenue {0}; EBITDA margin {1}; D&A {2}; capex {3}; WC investment {4}; other reinvestment {5}; net investment {6}; owner cash {7}; reinvestment rate {8}; g/reinvestment {9}; balance-sheet RONIC {10}.' -f (F0 $m.Terminal.Revenue),(FP $m.Terminal.EbitdaMargin),(F0 $m.Terminal.DA),(F0 $m.Terminal.Capex),(F0 $m.Terminal.WCInvestment),(F0 $m.Terminal.OtherReinvestment),(F0 $m.Terminal.NetInvestment),(F0 $m.Terminal.OwnerCash),(FP $m.Terminal.ReinvestmentRate),(FP $m.Terminal.ImpliedRONIC),(FP $m.Terminal.BalanceSheetRONIC))
    }
    $preFadeValue = if ($null -ne $entry.PreFade) { F2 $entry.PreFade.PerShare } else { 'n.m.' }
    Write-Output ('Valuation: explicit PV {0}; terminal PV {1}; excess assets {2}; unfloored equity {3}; per share {4}; no-net-borrowing {5}; r-100bp {6}; r+100bp {7}; P5-ratios-held {8}.' -f (F0 $m.PVExplicit),(F0 $m.PVTerminal),(F0 $m.AssetAddition),(F0 $m.UnflooredEquityValue),(F2 $m.PerShare),(F2 $m.PerShareWithoutBorrowing),(F2 $m.PerShareRateMinus100),(F2 $m.PerShareRatePlus100),$preFadeValue)

    Write-Output '|P|Restructure / pass|Removed rev. % / pass|Recurring rev. / growth|3-period nonpositive / cause|P10 below peak|Cost synergy / pass|Revenue synergy / pass|Two straight >=4%|Gross leverage / pass|'
    Write-Output '|-:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    $removedRevenueShare = D '0'
    $peakRecurring = D '0'
    foreach ($row in $m.Rows) { if ($row.RecurringRevenue -gt $peakRecurring) { $peakRecurring = $row.RecurringRevenue } }
    for ($i=0; $i -lt 10; $i++) {
        $row=$m.Rows[$i]
        if ($row.PortfolioReceipt -gt (D '0')) { $removedRevenueShare = $row.CapitalMarketsRevenue / (D '13197') }
        $restructuringPass = if ($m.Outcome.RestructuringPeriod -eq $row.Period) { 1 } else { 0 }
        $separationPass = if ($removedRevenueShare -ge (D '0.15')) { 1 } else { 0 }
        $threePeriodNonPositive = if ($i -ge 2 -and $row.RecurringRevenue -le $m.Rows[$i-2].RecurringRevenue) { 1 } else { 0 }
        $causePass = if ($m.Outcome.ErosionCauseFlag -eq 1 -and $row.Period -ge 1) { 1 } else { 0 }
        $belowPeakAtP10 = if ($row.Period -eq 10 -and $row.RecurringRevenue -lt $peakRecurring) { 1 } else { 0 }
        $costPass = if ($row.CostSynergy -ge (D '125')) { 1 } else { 0 }
        $revenuePass = if ($row.RevenueSynergy -ge (D '45')) { 1 } else { 0 }
        $growthPass = if ($row.RecurringGrowth -ge (D '0.04')) { 1 } else { 0 }
        $twoStraight = if ($row.Period -ge 3 -and $row.Period -le 4 -and $growthPass -eq 1 -and $m.Rows[$i-1].RecurringGrowth -ge (D '0.04')) { 1 } else { 0 }
        $leverage = if ($row.EBITDA -gt (D '0')) { $row.EndingDebt / $row.EBITDA } else { D '0' }
        $leveragePass = if ($row.EBITDA -gt (D '0') -and $leverage -le (D '2.8')) { 1 } else { 0 }
        Write-Output ('|{0}|{1} / {1}|{2} / {3}|{4} / {5}|{6} / {7}|{8}|{9} / {10}|{11} / {12}|{13}|{14}x / {15}|' -f $row.Period,$restructuringPass,(FP $removedRevenueShare),$separationPass,(F0 $row.RecurringRevenue),(FP $row.RecurringGrowth),$threePeriodNonPositive,$causePass,$belowPeakAtP10,(F0 $row.CostSynergy),$costPass,(F0 $row.RevenueSynergy),$revenuePass,$twoStraight,(F2 $leverage),$leveragePass)
    }
}

Write-Output "`nOutcome values"
Write-Output '|ID|Probability|Per-share value|Weighted contribution|'
Write-Output '|---|---:|---:|---:|'
foreach ($entry in $models) {
    $m=$entry.Base
    Write-Output ('|{0}|{1}|{2}|{3}|' -f $m.Outcome.Id,(FP $m.Outcome.Probability),(F2 $m.PerShare),(F2 ($m.Outcome.Probability*$m.PerShare)))
}
Write-Output ('Weighted scenario value: {0}' -f (F2 $weightedValue))
