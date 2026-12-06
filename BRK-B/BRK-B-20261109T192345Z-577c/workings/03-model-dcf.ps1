# Berkshire Hathaway (BRK.B) model-stage DCF calculations.
# Currency inputs and outputs are USD millions except per-share amounts.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { return [decimal]$Value }
function Sum-Decimal($Values) {
    [decimal]$s = 0
    foreach ($v in $Values) { $s += [decimal]$v }
    return $s
}
function Discount-Factor([decimal]$Rate, [int]$Periods) {
    [decimal]$f = 1
    for ($i = 1; $i -le $Periods; $i++) { $f *= (1 + $Rate) }
    return $f
}
function Pct([decimal]$x) { return ('{0:N2}%' -f ($x * 100)) }
function M([decimal]$x) { return ('{0:N0}' -f $x) }

# Exact-decimal sanity check required by the common policy.
[decimal]$sanity = (D '100') * ((D '1') + (D '0.10'))
if ($sanity -ne (D '110')) { throw "Decimal sanity check failed: $sanity" }

# Hurdle rate: newest Treasury observation available on the valuation date plus
# the newest Damodaran monthly trailing-12-month adjusted-payout implied ERP.
[decimal]$treasury10Y = D '0.0486'  # 2026-11-06
[decimal]$impliedERP = D '0.0420'   # 2026-10-01
[decimal]$r = $treasury10Y + $impliedERP

$valuationDate = [datetime]'2026-11-09'
[decimal]$shares = D '2124.519594' # millions of Class B-equivalent shares
[decimal]$excessAssets = D '206935'
[decimal]$equity = D '761368'
[decimal]$reportedDebt = D '130783'
[decimal]$bhfcAssetFunding = (D '14479') + (D '2289') + (D '1413')
[decimal]$financialDebt = $reportedDebt - $bhfcAssetFunding
[decimal]$investedCapital = $equity + $financialDebt - $excessAssets
[decimal]$L = $financialDebt / $investedCapital

# BHFC borrowing is operating funding under the policy because Berkshire says
# it funds manufactured-home loans and equipment held for lease.
[decimal]$loansAndLeaseAssets = (D '30880') + (D '19063')
[decimal]$assetFundedShare = $bhfcAssetFunding / $loansAndLeaseAssets
[decimal]$ownerFundedAssetShare = 1 - $assetFundedShare

# Q3 2026 annualized segment revenue. Insurance is reduced by the income on the
# separately valued excess-liquid assets: $206,935m * 4.19% Treasury bill yield.
[decimal]$excessPretaxIncome = $excessAssets * (D '0.0419')
[decimal]$excessAfterTaxIncome = $excessPretaxIncome * (1 - (D '0.21'))
$segments = @('Insurance','BNSF','BHE','Manufacturing','Service','McLane','Pilot','Corporate')
$q3AnnualizedGAAP = [ordered]@{
    Insurance     = D '103040'
    BNSF          = D '27668'
    BHE           = D '31080'
    Manufacturing = D '96004'
    Service       = D '47916'
    McLane        = D '49308'
    Pilot         = D '64580'
    Corporate     = D '2992'
}
$q3Operating = [ordered]@{}
foreach ($s in $segments) { $q3Operating[$s] = [decimal]$q3AnnualizedGAAP[$s] }
$q3Operating['Insurance'] -= $excessPretaxIncome
[decimal]$q3GAAPRevenueRunRate = Sum-Decimal $q3AnnualizedGAAP.Values
[decimal]$q3OperatingRevenueRunRate = Sum-Decimal $q3Operating.Values
[decimal]$q3CapexRunRate = (D '5506') * 4
[decimal]$q3DARunRate = (D '3577') * 4
[decimal]$q3NormalizedTaxRate = ((D '4960') - ((D '11946') - (D '9407'))) / ((D '27146') - (D '11946'))
[decimal]$q3NormalizedPretax = (D '27146') - (D '11946') + (D '459') # exclude gains and FX loss
[decimal]$q3QuarterFinancialInterest = $financialDebt * (D '0.0403') / 4
[decimal]$runRateEBITMargin = ($q3NormalizedPretax - ($excessPretaxIncome / 4) + $q3QuarterFinancialInterest) / ($q3GAAPRevenueRunRate / 4 - $excessPretaxIncome / 4)

# Net owner-funded growth in loans and lease assets. The base is the disclosed
# balance less its disclosed BHFC funding, divided by Q3 operating revenue.
[decimal]$ownerFundedAssetBase = $loansAndLeaseAssets - $bhfcAssetFunding
[decimal]$assetReinvestmentPerRevenueGrowth = $ownerFundedAssetBase / $q3OperatingRevenueRunRate
[decimal]$workingCapitalPerRevenueGrowth = D '0.06'

# Weighted financial-debt cash-rate proxy from Note 16. BHFC is excluded because
# its cost remains in operating margin. Later years rise toward disclosed 4.8%-5.0%
# railroad/utility and subsidiary borrowing rates as low-coupon debt refinances.
[decimal[]]$interestRates = @(
    (D '0.0403'),(D '0.0410'),(D '0.0420'),(D '0.0430'),(D '0.0440'),
    (D '0.0450'),(D '0.0460'),(D '0.0470'),(D '0.0475'),(D '0.0480')
)

[decimal]$transformThreshold = $excessAssets / 2

function A([string]$csv) {
    [decimal[]]($csv.Split(',') | ForEach-Object { D $_.Trim() })
}

$outcomes = @(
    [pscustomobject]@{ID='O0';Name='Group fracture';Probability=D '0.005';G=A '-0.24,-0.15,-0.10,-0.05,0,0,0,0,0,0';Margin=A '0.06,-0.02,-0.05,-0.04,-0.03,-0.02,-0.01,0,0.01,0.02';Tax=A '0,0,0,0,0,0,0,0,0,0';DA=A '0.034,0.032,0.030,0.028,0.027,0.027,0.027,0.027,0.027,0.027';Capex=A '0.030,0.025,0.020,0.018,0.018,0.018,0.018,0.018,0.018,0.018';TerminalG=D '0';EventPeriod=2;AcqSpend=A '0,0,0,0,0,0,0,0,0,0'}
    [pscustomobject]@{ID='O1';Name='Insurance contraction';Probability=D '0.065';G=A '0.020,0.015,0.015,0.020,0.020,0.022,0.024,0.025,0.025,0.020';Margin=A '0.125,0.115,0.105,0.095,0.095,0.098,0.100,0.102,0.104,0.105';Tax=A '0.185,0.185,0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19';DA=A '0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035';Capex=A '0.050,0.050,0.050,0.051,0.052,0.053,0.054,0.055,0.055,0.055';TerminalG=D '0.020';EventPeriod=0;AcqSpend=A '0,0,0,0,0,0,0,0,0,0'}
    [pscustomobject]@{ID='O2';Name='Utility retrenchment';Probability=D '0.075';G=A '0.030,0.025,0.025,0.025,0.025,0.027,0.028,0.030,0.030,0.025';Margin=A '0.132,0.125,0.118,0.110,0.108,0.110,0.112,0.114,0.115,0.116';Tax=A '0.20,0.20,0.205,0.21,0.21,0.21,0.21,0.21,0.21,0.21';DA=A '0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035';Capex=A '0.050,0.045,0.040,0.035,0.034,0.040,0.045,0.050,0.055,0.058';TerminalG=D '0.025';EventPeriod=0;AcqSpend=A '0,0,0,0,0,0,0,0,0,0'}
    [pscustomobject]@{ID='O3';Name='Acquisition overreach';Probability=D '0.060';G=A '0.045,0.050,0.050,0.050,0.050,0.050,0.048,0.045,0.042,0.040';Margin=A '0.135,0.130,0.120,0.108,0.100,0.095,0.098,0.102,0.107,0.110';Tax=A '0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20';DA=A '0.036,0.036,0.036,0.036,0.035,0.035,0.035,0.035,0.035,0.035';Capex=A '0.060,0.062,0.060,0.052,0.045,0.042,0.045,0.050,0.055,0.058';TerminalG=D '0.030';EventPeriod=0;AcqSpend=A '22000,22000,22000,20000,18000,0,0,0,0,0'}
    [pscustomobject]@{ID='O4';Name='Acquisition expansion';Probability=D '0.110';G=A '0.060,0.060,0.060,0.060,0.060,0.060,0.060,0.058,0.055,0.052';Margin=A '0.145,0.155,0.165,0.175,0.182,0.195,0.195,0.193,0.191,0.190';Tax=A '0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18';DA=A '0.036,0.036,0.036,0.036,0.036,0.036,0.036,0.036,0.036,0.036';Capex=A '0.060,0.062,0.064,0.064,0.063,0.068,0.070,0.070,0.070,0.070';TerminalG=D '0.038';EventPeriod=0;AcqSpend=A '22000,22000,22000,20000,18000,0,0,0,0,0'}
    [pscustomobject]@{ID='O5';Name='Share retirement';Probability=D '0.110';G=A '0.035,0.040,0.040,0.038,0.036,0.035,0.035,0.035,0.035,0.035';Margin=A '0.143,0.150,0.155,0.160,0.163,0.170,0.173,0.175,0.175,0.175';Tax=A '0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18';DA=A '0.036,0.036,0.036,0.036,0.036,0.036,0.036,0.036,0.036,0.036';Capex=A '0.056,0.057,0.058,0.058,0.058,0.062,0.064,0.065,0.065,0.065';TerminalG=D '0.035';EventPeriod=0;AcqSpend=A '0,0,0,0,0,0,0,0,0,0'}
    [pscustomobject]@{ID='O6';Name='Operating modernization';Probability=D '0.120';G=A '0.045,0.050,0.050,0.048,0.045,0.042,0.040,0.038,0.036,0.035';Margin=A '0.150,0.160,0.170,0.180,0.190,0.205,0.210,0.212,0.211,0.210';Tax=A '0.17,0.17,0.17,0.17,0.17,0.17,0.17,0.17,0.17,0.17';DA=A '0.036,0.036,0.036,0.036,0.036,0.036,0.036,0.036,0.036,0.036';Capex=A '0.058,0.060,0.061,0.061,0.060,0.070,0.072,0.074,0.075,0.075';TerminalG=D '0.040';EventPeriod=0;AcqSpend=A '0,0,0,0,0,0,0,0,0,0'}
    [pscustomobject]@{ID='O7';Name='Liquidity reserve';Probability=D '0.180';G=A '0.020,0.025,0.025,0.027,0.028,0.030,0.030,0.030,0.030,0.030';Margin=A '0.138,0.136,0.135,0.134,0.134,0.135,0.136,0.137,0.138,0.139';Tax=A '0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18';DA=A '0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035';Capex=A '0.052,0.052,0.053,0.054,0.055,0.056,0.057,0.058,0.058,0.058';TerminalG=D '0.030';EventPeriod=0;AcqSpend=A '0,0,0,0,0,0,0,0,0,0'}
    [pscustomobject]@{ID='O8';Name='Decentralized continuity';Probability=D '0.275';G=A '0.035,0.045,0.045,0.042,0.040,0.038,0.037,0.036,0.035,0.035';Margin=A '0.145,0.150,0.155,0.160,0.164,0.170,0.173,0.175,0.175,0.175';Tax=A '0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18';DA=A '0.036,0.036,0.036,0.036,0.036,0.036,0.036,0.036,0.036,0.036';Capex=A '0.056,0.057,0.058,0.058,0.058,0.062,0.064,0.065,0.065,0.065';TerminalG=D '0.035';EventPeriod=0;AcqSpend=A '0,0,0,0,0,0,0,0,0,0'}
)

function Get-Segment-Growth($Outcome, [string]$Segment, [int]$Index, [bool]$PreFade) {
    $i = if ($PreFade -and $Index -ge 5) { 4 } else { $Index }
    [decimal]$g = [decimal]$Outcome.G[$i]
    [decimal]$fade = (D '1') - ((D '0.08') * [decimal]$Index)
    if ($fade -lt (D '0.20')) { $fade = D '0.20' }
    $spread = switch ($Segment) {
        'Insurance'     { D '0.004' }
        'BNSF'          { D '0.000' }
        'BHE'           { D '0.006' }
        'Manufacturing' { D '0.006' }
        'Service'       { D '0.004' }
        'McLane'        { D '-0.012' }
        'Pilot'         { D '-0.018' }
        default         { D '0.000' }
    }
    $g += $spread * $fade
    if ($Outcome.ID -eq 'O1' -and $Segment -eq 'Insurance') {
        return (A '-0.10,-0.08,-0.06,-0.03,-0.01,0,0.005,0.01,0.015,0.02')[$i]
    }
    if ($Outcome.ID -eq 'O2' -and $Segment -eq 'BHE') {
        return (A '-0.10,-0.08,-0.05,-0.03,0,0.01,0.015,0.02,0.025,0.025')[$i]
    }
    if (($Outcome.ID -eq 'O3' -or $Outcome.ID -eq 'O4') -and ($Segment -eq 'Manufacturing' -or $Segment -eq 'Service')) {
        [decimal[]]$boost = if ($Segment -eq 'Manufacturing') { A '0.04,0.04,0.035,0.03,0.02,0.01,0,0,0,0' } else { A '0.03,0.03,0.025,0.02,0.015,0.005,0,0,0,0' }
        $g += $boost[$i]
    }
    if ($Outcome.ID -eq 'O6') {
        if ($Segment -eq 'Insurance') { $g += (D '0.01') * $fade }
        if ($Segment -eq 'BNSF') { $g += (D '0.008') * $fade }
    }
    return $g
}

function Invoke-DCF($Outcome, [decimal]$Rate, [bool]$UseBorrowing, [bool]$PreFade) {
    $segmentRevenue = [ordered]@{}
    foreach ($s in $segments) { $segmentRevenue[$s] = [decimal]$q3Operating[$s] }
    [decimal]$previousRevenue = $q3OperatingRevenueRunRate
    [decimal]$openingDebt = $financialDebt
    [decimal]$openingIC = $investedCapital
    [decimal]$pvExplicit = 0
    $rows = @()
    $segmentRows = @()

    for ($t = 1; $t -le 10; $t++) {
        $idx = $t - 1
        $newSegments = [ordered]@{}
        foreach ($s in $segments) {
            [decimal]$sg = Get-Segment-Growth $Outcome $s $idx $PreFade
            if ($t -eq 1) {
                # 53 days remaining in 2026 plus 312 days of the 2027 run-rate.
                [decimal]$remainder2026 = [decimal]$segmentRevenue[$s] * (D '53') / (D '365')
                [decimal]$part2027 = [decimal]$segmentRevenue[$s] * (1 + $sg) * (D '312') / (D '365')
                $newSegments[$s] = $remainder2026 + $part2027
            } else {
                $newSegments[$s] = [decimal]$segmentRevenue[$s] * (1 + $sg)
            }
        }
        $segmentRevenue = $newSegments
        [decimal]$revenue = Sum-Decimal $segmentRevenue.Values
        [decimal]$margin = if ($PreFade -and $t -ge 6) { [decimal]$Outcome.Margin[4] } else { [decimal]$Outcome.Margin[$idx] }
        [decimal]$taxRate = if ($PreFade -and $t -ge 6) { [decimal]$Outcome.Tax[4] } else { [decimal]$Outcome.Tax[$idx] }
        [decimal]$daRatio = if ($PreFade -and $t -ge 6) { [decimal]$Outcome.DA[4] } else { [decimal]$Outcome.DA[$idx] }
        [decimal]$capexRatio = if ($PreFade -and $t -ge 6) { [decimal]$Outcome.Capex[4] } else { [decimal]$Outcome.Capex[$idx] }
        [decimal]$ebit = $revenue * $margin
        [decimal]$interest = $openingDebt * [decimal]$interestRates[$idx]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $taxRate } else { D '0' }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$revenueGrowth = $revenue - $previousRevenue
        [decimal]$wcInvestment = $revenueGrowth * $workingCapitalPerRevenueGrowth
        [decimal]$assetReinvestment = $revenueGrowth * $assetReinvestmentPerRevenueGrowth
        [decimal]$acqReinvestment = if ($PreFade -and $t -ge 6) { D '0' } else { [decimal]$Outcome.AcqSpend[$idx] }
        [decimal]$otherReinvestment = $assetReinvestment + $acqReinvestment
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($UseBorrowing) { $L * $netInvestment } else { D '0' }
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$factor = Discount-Factor $Rate $t
        [decimal]$pv = $ownerCash / $factor
        $pvExplicit += $pv
        [decimal]$closingIC = $openingIC + $netInvestment
        [decimal]$closingDebt = $openingDebt + $netBorrowing
        [decimal]$closingOperatingEquity = $closingIC - $closingDebt
        $endDate = $valuationDate.AddYears($t).ToString('yyyy-MM-dd')
        $rows += [pscustomobject]@{
            Period="P$t";End=$endDate;Revenue=$revenue;EBITMargin=$margin;EBIT=$ebit;Interest=$interest;
            TaxRate=$taxRate;Tax=$tax;NetIncome=$netIncome;DA=$da;Capex=$capex;WC=$wcInvestment;
            OtherReinvestment=$otherReinvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;
            InvestedCapital=$closingIC;Debt=$closingDebt;OperatingEquity=$closingOperatingEquity;PV=$pv
        }
        $segmentRows += [pscustomobject]@{Period="P$t";End=$endDate;Insurance=$segmentRevenue.Insurance;BNSF=$segmentRevenue.BNSF;BHE=$segmentRevenue.BHE;Manufacturing=$segmentRevenue.Manufacturing;Service=$segmentRevenue.Service;McLane=$segmentRevenue.McLane;Pilot=$segmentRevenue.Pilot;Corporate=$segmentRevenue.Corporate;Total=$revenue}
        $openingIC = $closingIC
        $openingDebt = $closingDebt
        $previousRevenue = $revenue
    }

    $last = $rows[-1]
    [decimal]$terminalG = if ($PreFade) { [decimal]$Outcome.G[4] } else { [decimal]$Outcome.TerminalG }
    [decimal]$terminalMargin = if ($PreFade) { [decimal]$Outcome.Margin[4] } else { [decimal]$Outcome.Margin[9] }
    [decimal]$terminalTaxRate = if ($PreFade) { [decimal]$Outcome.Tax[4] } else { [decimal]$Outcome.Tax[9] }
    [decimal]$terminalDARatio = if ($PreFade) { [decimal]$Outcome.DA[4] } else { [decimal]$Outcome.DA[9] }
    [decimal]$terminalCapexRatio = if ($PreFade) { [decimal]$Outcome.Capex[4] } else { [decimal]$Outcome.Capex[9] }
    [decimal]$terminalRevenue = [decimal]$last.Revenue * (1 + $terminalG)
    [decimal]$terminalEBIT = $terminalRevenue * $terminalMargin
    [decimal]$terminalInterest = [decimal]$last.Debt * [decimal]$interestRates[9]
    [decimal]$terminalPretax = $terminalEBIT - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $terminalTaxRate } else { D '0' }
    [decimal]$terminalNI = $terminalPretax - $terminalTax
    [decimal]$terminalDA = $terminalRevenue * $terminalDARatio
    [decimal]$terminalCapex = $terminalRevenue * $terminalCapexRatio
    [decimal]$terminalWC = ($terminalRevenue - [decimal]$last.Revenue) * $workingCapitalPerRevenueGrowth
    [decimal]$terminalOther = ($terminalRevenue - [decimal]$last.Revenue) * $assetReinvestmentPerRevenueGrowth
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
    [decimal]$terminalBorrowing = if ($UseBorrowing) { $L * $terminalNetInvestment } else { D '0' }
    [decimal]$terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalBorrowing
    [decimal]$terminalNOPAT = $terminalEBIT * (1 - $terminalTaxRate)
    [decimal]$reinvestmentRate = if ($terminalNOPAT -ne 0) { $terminalNetInvestment / $terminalNOPAT } else { D '0' }
    [decimal]$impliedRONIC = if ($reinvestmentRate -ne 0) { $terminalG / $reinvestmentRate } else { D '0' }
    [decimal]$terminalIC = [decimal]$last.InvestedCapital + $terminalNetInvestment
    [decimal]$balanceSheetReturn = if ($terminalIC -ne 0) { $terminalNOPAT / $terminalIC } else { D '0' }
    [decimal]$incrementalNOPAT = $terminalNOPAT - ([decimal]$last.EBIT * (1 - [decimal]$last.TaxRate))
    [decimal]$incrementalReturn = if ($terminalNetInvestment -ne 0) { $incrementalNOPAT / $terminalNetInvestment } else { D '0' }

    [decimal]$terminalValue = 0
    [decimal]$pvTerminal = 0
    [decimal]$unfloored = 0
    if ($Outcome.ID -eq 'O0') {
        # Representative path: formal intervention at P2, no distribution before
        # intervention and zero common recovery. The operating cash generated
        # before the event is retained inside the estate rather than received by
        # common; the unfloored recovery is therefore zero.
        $unfloored = D '0'
    } else {
        $terminalValue = $terminalOwnerCash / ($Rate - $terminalG)
        $pvTerminal = $terminalValue / (Discount-Factor $Rate 10)
        $unfloored = $pvExplicit + $pvTerminal + $excessAssets
    }
    [decimal]$equityValue = if ($unfloored -gt 0) { $unfloored } else { D '0' }
    [decimal]$perShare = $equityValue / $shares
    return [pscustomobject]@{
        Rows=$rows;Segments=$segmentRows;PVExplicit=$pvExplicit;TerminalRevenue=$terminalRevenue;
        TerminalMargin=$terminalMargin;TerminalDA=$terminalDA;TerminalCapex=$terminalCapex;TerminalWC=$terminalWC;
        TerminalOther=$terminalOther;TerminalNetInvestment=$terminalNetInvestment;TerminalBorrowing=$terminalBorrowing;
        TerminalOwnerCash=$terminalOwnerCash;TerminalValue=$terminalValue;PVTerminal=$pvTerminal;
        ReinvestmentRate=$reinvestmentRate;ImpliedRONIC=$impliedRONIC;BalanceSheetReturn=$balanceSheetReturn;
        IncrementalReturn=$incrementalReturn;Unfloored=$unfloored;EquityValue=$equityValue;PerShare=$perShare
    }
}

function Get-Tests($Outcome, $Result) {
    $rows = @()
    [decimal]$deploy = 0; [decimal]$repurchases = 0
    [int]$bheLowCapexStreak = 0; [int]$acqPositiveStreak = 0
    for ($t=1; $t -le 10; $t++) {
        $i=$t-1
        $deploy += [decimal]$Outcome.AcqSpend[$i]
        if ($Outcome.ID -eq 'O5' -and $t -le 5) { $repurchases += D '22000' }
        elseif ($Outcome.ID -ne 'O7' -and $Outcome.ID -ne 'O8' -and $t -le 5) { $repurchases += D '5000' }
        elseif ($Outcome.ID -eq 'O7' -and $t -le 5) { $repurchases += D '7000' }
        elseif ($Outcome.ID -eq 'O8' -and $t -le 5) { $repurchases += D '10000' }

        [decimal]$floatIdx = D '100'
        [decimal]$pifIdx = D '100'
        [decimal]$bhrgIdx = D '100'
        [decimal]$geicoCR = D '96'
        [decimal]$bnsfOR = D '64'
        [int]$insRestrict=0;[int]$utilityAction=0;[int]$distress=0;[int]$modern=0
        [decimal]$insUW=D '3000';[int]$insLossStreak=0
        [decimal]$bheCapex= D '0'; [decimal]$bheDA=D '0'
        [int]$bheFundingDisclosure=0
        [decimal]$acqOCF=0;[decimal]$acqRatio=0;[int]$acqLossStreak=0;[decimal]$impairmentCostPct=0
        [int]$noParentAcqDebt=1;[int]$opAttribution=0;[int]$persistCount=0
        [decimal]$excessTest = D '195000'

        if ($Outcome.ID -eq 'O0' -and $t -ge 2) { $distress=1; $insUW=-(D '5000')*$t; $insLossStreak=$t-1 }
        if ($Outcome.ID -eq 'O1') {
            $insRestrict = if ($t -ge 4) {1}else{0}
            $floatIdx = (D '100') - (D '3')*$t
            $pifIdx = (D '100') - (D '4')*$t
            $bhrgIdx = (D '100') - (D '5')*$t
            $geicoCR = (D '98') + (D '0.5')*$t
            $insUW=(A '2000,0,-2000,-3000,-3000,-2000,-1000,0,1000,2000')[$i]
            $insLossStreak=if($t -ge 3 -and $t -le 7){$t-2}else{0}
        } else {
            $floatIdx = (D '100') + (D '2')*$t
            $pifIdx = (D '100') + (D '1')*$t
            $bhrgIdx = (D '100') + (D '1')*$t
        }
        if ($Outcome.ID -eq 'O2') { $utilityAction=if($t -ge 4){1}else{0}; $bheFundingDisclosure=if($t -ge 3 -and $t -le 5){1}else{0} }
        [decimal]$bheRev = [decimal]$Result.Segments[$i].BHE
        $bheDA = $bheRev * (D '0.16')
        $bheCapex = if ($Outcome.ID -eq 'O2' -and $t -ge 3 -and $t -le 5) { $bheRev * (D '0.145') } else { $bheRev * (D '0.34') }
        if($bheCapex -le $bheDA){$bheLowCapexStreak++}else{$bheLowCapexStreak=0}

        if ($Outcome.ID -eq 'O3') {
            $acqOCF=(A '500,0,-500,-1000,-1500,-2000,-2500,-2200,-1500,0')[$i]
            $acqLossStreak = if($t -ge 3){[math]::Min(6,$t-2)}else{0}
            $impairmentCostPct=(A '0,0,0.05,0.10,0.15,0.20,0.25,0.30,0.30,0.30')[$i]
        } elseif ($Outcome.ID -eq 'O4') {
            $acqOCF=(A '1000,2500,4500,6500,8500,10000,12000,14000,16000,18000')[$i]
        }
        if ([decimal]$Result.Rows[$i].OwnerCash -ne 0) { $acqRatio=$acqOCF/[decimal]$Result.Rows[$i].OwnerCash }
        if($acqOCF -gt 0 -and $acqRatio -ge (D '0.10')){$acqPositiveStreak++}else{$acqPositiveStreak=0}

        if ($Outcome.ID -eq 'O6') {
            $pifIdx=(A '103,107,111,116,121,126,131,136,141,146')[$i]
            $geicoCR=(A '94,93,92,91.5,91,91,91.5,92,92,92.5')[$i]
            $bnsfOR=(A '64,63.5,63,62.5,61.8,61.5,61.7,62,62.2,62.4')[$i]
            $opAttribution=if($t -ge 3){1}else{0}
            $persistCount=if($t -ge 6){$t-5}else{0}
            $modern=if($t -ge 8){1}else{0}
        }
        if ($Outcome.ID -eq 'O7') { $excessTest=(D '206935')+(D '2500')*$t }
        if ($Outcome.ID -eq 'O8') { $excessTest=(D '210000')-(D '4000')*$t }

        [int]$pass=0
        switch ($Outcome.ID) {
            'O0' { if($distress -eq 1){$pass=1} }
            'O1' { if($insRestrict -eq 1){$pass=1} }
            'O2' { if($utilityAction -eq 1 -or ($bheLowCapexStreak -ge 2 -and $bheFundingDisclosure -eq 1)){$pass=1} }
            'O3' { if($deploy -ge $transformThreshold -and $acqLossStreak -ge 3){$pass=1} }
            'O4' { if($t -ge 5 -and $deploy -ge $transformThreshold -and $acqPositiveStreak -ge 2 -and $noParentAcqDebt -eq 1){$pass=1} }
            'O5' { if($repurchases -ge $transformThreshold){$pass=1} }
            'O6' { if($modern -eq 1){$pass=1} }
            'O7' { if($t -eq 10 -and $deploy -lt $transformThreshold -and $repurchases -lt $transformThreshold -and $modern -eq 0 -and $excessTest -ge $excessAssets){$pass=1} }
            'O8' { if($t -eq 10){$pass=1} }
        }
        $rows += [pscustomobject]@{Period="P$t";End=$valuationDate.AddYears($t).ToString('yyyy-MM-dd');Distress=$distress;InsRestrict=$insRestrict;InsUW=$insUW;InsLossStreak=$insLossStreak;FloatIdx=$floatIdx;PIFIdx=$pifIdx;BHRGIdx=$bhrgIdx;UtilityAction=$utilityAction;BHECapex=$bheCapex;BHEDA=$bheDA;BHELowCapexStreak=$bheLowCapexStreak;BHEFundingDisclosure=$bheFundingDisclosure;DeployCum=$deploy;AcqOCF=$acqOCF;AcqLossStreak=$acqLossStreak;ImpairmentCostPct=$impairmentCostPct;AcqOCFShare=$acqRatio;AcqPositiveStreak=$acqPositiveStreak;NoParentAcqDebt=$noParentAcqDebt;RepurchaseCum=$repurchases;GEICOCR=$geicoCR;BNSFOR=$bnsfOR;OpAttribution=$opAttribution;PersistCount=$persistCount;Modern=$modern;ExcessAssets=$excessTest;Pass=$pass}
    }
    return $rows
}

Write-Output ("Sanity: 100*(1+10%)={0:N2}" -f $sanity)
Write-Output ("Rate: {0} + {1} = {2}" -f (Pct $treasury10Y),(Pct $impliedERP),(Pct $r))
Write-Output ("Financial debt={0}; IC={1}+{2}-{3}={4}; L={5}" -f (M $financialDebt),(M $equity),(M $financialDebt),(M $excessAssets),(M $investedCapital),(Pct $L))
Write-Output ("BHFC asset funding={0}; loans+lease assets={1}; funded share={2}; owner-funded growth base={3}" -f (M $bhfcAssetFunding),(M $loansAndLeaseAssets),(Pct $assetFundedShare),(M $ownerFundedAssetBase))
Write-Output ("Q3 annualized GAAP revenue={0}; excess-asset income removed={1}; operating run rate={2}; capex={3}; D&A={4}" -f (M $q3GAAPRevenueRunRate),(M $excessPretaxIncome),(M $q3OperatingRevenueRunRate),(M $q3CapexRunRate),(M $q3DARunRate))

$results = @{}
$tests = @{}
$summary = @()
foreach ($o in $outcomes) {
    $base = Invoke-DCF $o $r $true $false
    $zeroBorrow = Invoke-DCF $o $r $false $false
    $lowRate = Invoke-DCF $o ($r-(D '0.01')) $true $false
    $highRate = Invoke-DCF $o ($r+(D '0.01')) $true $false
    $prefade = Invoke-DCF $o $r $true $true
    $results[$o.ID]=$base
    $tests[$o.ID]=Get-Tests $o $base
    $summary += [pscustomobject]@{ID=$o.ID;Name=$o.Name;Probability=$o.Probability;PerShare=$base.PerShare;NoBorrowPerShare=$zeroBorrow.PerShare;RateMinus100bp=$lowRate.PerShare;RatePlus100bp=$highRate.PerShare;PreFadePerShare=$prefade.PerShare;Unfloored=$base.Unfloored;PVExplicit=$base.PVExplicit;PVTerminal=$base.PVTerminal;TerminalRONIC=$base.ImpliedRONIC;TerminalBSReturn=$base.BalanceSheetReturn;TerminalIncrementalReturn=$base.IncrementalReturn}
    Write-Output "`n=== $($o.ID) $($o.Name) ==="
    Write-Output 'Segment revenue schedule'
    $base.Segments | Format-Table Period,End,Insurance,BNSF,BHE,Manufacturing,Service,McLane,Pilot,Corporate,Total -AutoSize
    Write-Output 'Income, owner-cash and operating-balance-sheet schedule'
    $base.Rows | Format-Table Period,End,Revenue,EBITMargin,EBIT,Interest,TaxRate,Tax,NetIncome,DA,Capex,WC,OtherReinvestment,NetBorrowing,OwnerCash,InvestedCapital,Debt,OperatingEquity,PV -AutoSize
    Write-Output 'Partition-test schedule'
    $tests[$o.ID] | Format-Table Period,End,Distress,InsRestrict,InsUW,InsLossStreak,FloatIdx,PIFIdx,BHRGIdx,UtilityAction,BHECapex,BHEDA,BHELowCapexStreak,BHEFundingDisclosure,DeployCum,AcqOCF,AcqLossStreak,ImpairmentCostPct,AcqOCFShare,AcqPositiveStreak,NoParentAcqDebt,RepurchaseCum,GEICOCR,BNSFOR,OpAttribution,PersistCount,Modern,ExcessAssets,Pass -AutoSize
    Write-Output ("Terminal: revenue={0}; margin={1}; D&A={2}; capex={3}; WC={4}; other reinvestment={5}; net investment={6}; net borrowing={7}; owner cash={8}; reinvestment rate={9}; g/reinvestment={10}; NOPAT/IC={11}; incremental NOPAT/investment={12}" -f (M $base.TerminalRevenue),(Pct $base.TerminalMargin),(M $base.TerminalDA),(M $base.TerminalCapex),(M $base.TerminalWC),(M $base.TerminalOther),(M $base.TerminalNetInvestment),(M $base.TerminalBorrowing),(M $base.TerminalOwnerCash),(Pct $base.ReinvestmentRate),(Pct $base.ImpliedRONIC),(Pct $base.BalanceSheetReturn),(Pct $base.IncrementalReturn))
}

Write-Output "`nOutcome valuation summary"
$summary | Format-Table ID,Name,Probability,PerShare,NoBorrowPerShare,RateMinus100bp,RatePlus100bp,PreFadePerShare,Unfloored,PVExplicit,PVTerminal,TerminalRONIC,TerminalBSReturn,TerminalIncrementalReturn -AutoSize
[decimal]$weighted = 0
foreach($s in $summary){$weighted += [decimal]$s.Probability * [decimal]$s.PerShare}
Write-Output ("Probability sum={0:N12}; weighted per-share scenario value={1:N2}" -f (Sum-Decimal $outcomes.Probability),$weighted)
