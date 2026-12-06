# Aurora Innovation (AUR) - Stage 06 Review
# Independent recomputation of O1, the only outcome whose value changed after Model.
# Currency: USD millions except per-mile pricing and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function MinD([decimal]$A, [decimal]$B) { if ($A -lt $B) { $A } else { $B } }
function MaxD([decimal]$A, [decimal]$B) { if ($A -gt $B) { $A } else { $B } }

# Required known-value test of decimal arithmetic.
[decimal]$test = (D '2.5') * (D '4') + (D '1.25')
if ($test -ne (D '11.25')) { throw "Decimal arithmetic test failed: $test" }

# Import the disclosed scenario driver arrays only. The review calculation below
# does not call either the Model or Refute valuation function.
$null = . "$PSScriptRoot\03-model-dcf.ps1"
$o1 = $scenarios | Where-Object Id -eq 'O1'
if ($null -eq $o1) { throw 'O1 driver set was not found.' }

# Inputs fixed by Research, Model and Refute.
[datetime]$reviewValuationDate = [datetime]'2026-11-11'
[decimal]$treasury10Y = D '0.0498'
[decimal]$erp = D '0.0441'
[decimal]$correctRate = $treasury10Y + $erp
[decimal]$oldRate = D '0.0930'
[decimal]$shares = D '2211.447857'
[decimal]$reviewExcessAssets = (D '141') + (D '893') - (D '300') - ((D '250') * (D '42') / (D '92'))
[decimal]$openingFederalNol = D '2688'
[decimal]$federalCredit = D '248'
[decimal]$federalRate = D '0.21'
[decimal]$nolOffsetLimit = D '0.80'
[decimal]$wcRate = D '0.01'
[decimal]$baselineRevenueReview = D '7'

function Invoke-ReviewO1 {
    param(
        [decimal]$DiscountRate,
        [bool]$UseFederalCredit
    )

    [decimal]$nol = $openingFederalNol
    [decimal]$credit = if ($UseFederalCredit) { $federalCredit } else { D '0' }
    [decimal]$nwc = D '-69'
    [decimal]$netPpe = D '189'
    [decimal]$otherOperatingAssetsNet = D '659'
    [decimal]$operatingCash = D '300'
    [decimal]$previousRevenue = $baselineRevenueReview
    [decimal]$factor = D '1'
    [decimal]$pvExplicit = D '0'
    [decimal]$maximumBalanceError = D '0'
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [int]$t = $i + 1
        [decimal]$taasRevenue = $o1.TaaSTrucks[$i] * $o1.TaaSMiles[$i] * $o1.TaaSPrice[$i] / (D '1000000')
        [decimal]$daasRevenue = $o1.DaaSTrucks[$i] * $o1.DaaSMiles[$i] * $o1.DaaSPrice[$i] / (D '1000000')
        [decimal]$revenue = $taasRevenue + $daasRevenue
        [decimal]$operatingIncome = $revenue * $o1.GrossMargin[$i] - $o1.RandD[$i] - $o1.SgAndA[$i]
        [decimal]$pretaxIncome = $operatingIncome # no debt and therefore no interest
        [decimal]$nolUsed = D '0'
        [decimal]$taxBeforeCredit = D '0'
        [decimal]$creditUsed = D '0'
        [decimal]$tax = D '0'

        if ($pretaxIncome -gt 0) {
            $nolUsed = MinD $nol ($pretaxIncome * $nolOffsetLimit)
            $nol -= $nolUsed
            $taxBeforeCredit = ($pretaxIncome - $nolUsed) * $federalRate
            $tax = $taxBeforeCredit
            if ($credit -gt 0) {
                # Form 3800 corporate limitation used by Refute: tax cannot be
                # reduced below 25% of tax above $25,000 ($0.025m).
                [decimal]$minimumTax = if ($tax -gt (D '0.025')) { ($tax - (D '0.025')) * (D '0.25') } else { D '0' }
                [decimal]$creditLimit = $tax - $minimumTax
                $creditUsed = MinD $credit $creditLimit
                $credit -= $creditUsed
                $tax -= $creditUsed
            }
        }

        [decimal]$netIncome = $pretaxIncome - $tax
        [decimal]$wcInvestment = ($revenue - $previousRevenue) * $wcRate
        [decimal]$netInvestment = $o1.Capex[$i] - $o1.DandA[$i] + $wcInvestment + $o1.OtherReinvestment[$i]
        [decimal]$netBorrowing = D '0'
        [decimal]$ownerCash = $netIncome + $o1.DandA[$i] - $o1.Capex[$i] - $wcInvestment - $o1.OtherReinvestment[$i] + $netBorrowing

        [decimal]$openingInvestedCapital = $operatingCash + $nwc + $netPpe + $otherOperatingAssetsNet
        $nwc += $wcInvestment
        $netPpe += ($o1.Capex[$i] - $o1.DandA[$i])
        $otherOperatingAssetsNet += $o1.OtherReinvestment[$i]
        [decimal]$endingInvestedCapital = $operatingCash + $nwc + $netPpe + $otherOperatingAssetsNet
        [decimal]$balanceError = $endingInvestedCapital - ($openingInvestedCapital + $netInvestment)
        [decimal]$absoluteBalanceError = if ($balanceError -lt 0) { -$balanceError } else { $balanceError }
        if ($absoluteBalanceError -gt $maximumBalanceError) { $maximumBalanceError = $absoluteBalanceError }

        $factor *= ((D '1') + $DiscountRate)
        [decimal]$pv = $ownerCash / $factor
        $pvExplicit += $pv
        $rows += [pscustomobject]@{
            T=$t; EndDate=$reviewValuationDate.AddYears($t).ToString('yyyy-MM-dd');
            Revenue=$revenue; OperatingIncome=$operatingIncome;
            NolUsed=$nolUsed; TaxBeforeCredit=$taxBeforeCredit; CreditUsed=$creditUsed;
            EndingNol=$nol; EndingFederalCredit=$credit; Tax=$tax; NetIncome=$netIncome;
            DandA=$o1.DandA[$i]; Capex=$o1.Capex[$i]; WCInvestment=$wcInvestment;
            OtherReinvestment=$o1.OtherReinvestment[$i]; NetBorrowing=$netBorrowing;
            OwnerCash=$ownerCash; InvestedCapital=$endingInvestedCapital;
            DiscountFactor=$factor; PV=$pv
        }
        $previousRevenue = $revenue
    }

    $last = $rows[-1]
    [decimal]$g = $o1.TerminalGrowth
    [decimal]$terminalRevenue = $last.Revenue * ((D '1') + $g)
    [decimal]$terminalRandD = $terminalRevenue * ($o1.RandD[9] / $last.Revenue)
    [decimal]$terminalSgAndA = $terminalRevenue * ($o1.SgAndA[9] / $last.Revenue)
    [decimal]$terminalDandA = $terminalRevenue * ($o1.DandA[9] / $last.Revenue)
    [decimal]$terminalCapex = $terminalRevenue * ($o1.Capex[9] / $last.Revenue)
    [decimal]$terminalOperatingIncome = $terminalRevenue * $o1.GrossMargin[9] - $terminalRandD - $terminalSgAndA
    # O1 exhausts its NOL and federal credit in P6, so the terminal tax is full federal tax.
    [decimal]$terminalTax = MaxD ($terminalOperatingIncome * $federalRate) (D '0')
    [decimal]$terminalNetIncome = $terminalOperatingIncome - $terminalTax
    [decimal]$terminalWcInvestment = ($terminalRevenue - $last.Revenue) * $wcRate
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDandA + $terminalWcInvestment
    [decimal]$terminalOwnerCash = $terminalNetIncome + $terminalDandA - $terminalCapex - $terminalWcInvestment
    [decimal]$terminalValue = $terminalOwnerCash / ($DiscountRate - $g)
    [decimal]$pvTerminal = $terminalValue / $last.DiscountFactor
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminal + $reviewExcessAssets
    [decimal]$equity = MaxD $unflooredEquity (D '0')

    [pscustomobject]@{
        Rows=$rows; PVExplicit=$pvExplicit; TerminalRevenue=$terminalRevenue;
        TerminalOperatingIncome=$terminalOperatingIncome; TerminalTax=$terminalTax;
        TerminalNetIncome=$terminalNetIncome; TerminalDandA=$terminalDandA;
        TerminalCapex=$terminalCapex; TerminalWCInvestment=$terminalWcInvestment;
        TerminalNetInvestment=$terminalNetInvestment; TerminalOwnerCash=$terminalOwnerCash;
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal;
        UnflooredEquity=$unflooredEquity; Equity=$equity; PerShare=$equity/$shares;
        EndingNol=$last.EndingNol; EndingFederalCredit=$last.EndingFederalCredit;
        MaximumBalanceError=$maximumBalanceError
    }
}

$oldBasis = Invoke-ReviewO1 -DiscountRate $oldRate -UseFederalCredit $false
$rateOnly = Invoke-ReviewO1 -DiscountRate $correctRate -UseFederalCredit $false
$corrected = Invoke-ReviewO1 -DiscountRate $correctRate -UseFederalCredit $true

[decimal]$refuteValue = D '1.709138364334232'
[decimal]$valueDifference = $corrected.PerShare - $refuteValue
if ($valueDifference -lt 0) { $valueDifference = -$valueDifference }
if ($valueDifference -gt (D '0.000000000000001')) { throw "O1 differs from Refute by $valueDifference" }
if ($corrected.MaximumBalanceError -ne 0) { throw "Operating balance sheet error: $($corrected.MaximumBalanceError)" }

$outcomes = @(
    [pscustomobject]@{id='O1';name='DaaS Flywheel';description='Aurora converts carrier commitments into binding DaaS demand, industrializes reliable hardware at scale, and sustains high utilization while fading to sub-hurdle terminal returns.';probability=D '0.28';fair_value=D '1.71';precise_value=$corrected.PerShare},
    [pscustomobject]@{id='O2';name='Shared Platform';description='Driverless trucking scales across multiple competing stacks, leaving Aurora viable but with limited distribution control, pricing power, and owner-cash margins.';probability=D '0.24';fair_value=D '0.00';precise_value=D '0'},
    [pscustomobject]@{id='O3';name='Corridor Niche';description='Aurora remains viable on selected high-utilization corridors, but endpoint, support, insurance, or route economics prevent broad DaaS replication.';probability=D '0.28';fair_value=D '0.00';precise_value=D '0'},
    [pscustomobject]@{id='O4';name='Safety Reset';description='A severe safety, cyber, recall, insurance, or enforcement event causes a multiyear deployment suspension and destroys common-equity value.';probability=D '0.10';fair_value=D '0.00';precise_value=D '0'},
    [pscustomobject]@{id='O5';name='Funding Failure';description='Ordinary delays and cash burn exhaust workable financing before self-funding, leading to a distressed sale, restructuring, or liquidation.';probability=D '0.10';fair_value=D '0.00';precise_value=D '0'}
)

[decimal]$probabilityTotal = D '0'
[decimal]$weightedPrecise = D '0'
[decimal]$weightedRoundedInputs = D '0'
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.probability
    $weightedPrecise += $outcome.probability * $outcome.precise_value
    $weightedRoundedInputs += $outcome.probability * $outcome.fair_value
}
if ($probabilityTotal -ne (D '1')) { throw "Probability sum is $probabilityTotal" }
if (([math]::Round($weightedPrecise,2,[MidpointRounding]::AwayFromZero)) -ne (D '0.48')) { throw "Weighted fair value does not round to 0.48: $weightedPrecise" }
if (([math]::Round($weightedRoundedInputs,2,[MidpointRounding]::AwayFromZero)) -ne (D '0.48')) { throw "Rounded-table weighted value does not round to 0.48: $weightedRoundedInputs" }

$jsonText = @'
[
  {"id": "O1", "name": "DaaS Flywheel", "description": "Aurora converts carrier commitments into binding DaaS demand, industrializes reliable hardware at scale, and sustains high utilization while fading to sub-hurdle terminal returns.", "probability": 0.28, "fair_value": 1.71},
  {"id": "O2", "name": "Shared Platform", "description": "Driverless trucking scales across multiple competing stacks, leaving Aurora viable but with limited distribution control, pricing power, and owner-cash margins.", "probability": 0.24, "fair_value": 0.00},
  {"id": "O3", "name": "Corridor Niche", "description": "Aurora remains viable on selected high-utilization corridors, but endpoint, support, insurance, or route economics prevent broad DaaS replication.", "probability": 0.28, "fair_value": 0.00},
  {"id": "O4", "name": "Safety Reset", "description": "A severe safety, cyber, recall, insurance, or enforcement event causes a multiyear deployment suspension and destroys common-equity value.", "probability": 0.10, "fair_value": 0.00},
  {"id": "O5", "name": "Funding Failure", "description": "Ordinary delays and cash burn exhaust workable financing before self-funding, leading to a distressed sale, restructuring, or liquidation.", "probability": 0.10, "fair_value": 0.00}
]
'@
$json = $jsonText | ConvertFrom-Json
if ($json.Count -ne 5) { throw "JSON outcome count is $($json.Count), expected 5." }
if (($json.id | Sort-Object -Unique).Count -ne 5) { throw 'JSON IDs are not unique.' }
for ($i = 0; $i -lt $json.Count; $i++) {
    $propertyNames = @($json[$i].PSObject.Properties.Name)
    if (($propertyNames -join ',') -ne 'id,name,description,probability,fair_value') { throw "JSON fields differ at index ${i}: $($propertyNames -join ',')" }
    $table = $outcomes[$i]
    if ($json[$i].id -ne $table.id -or $json[$i].name -ne $table.name -or $json[$i].description -ne $table.description) { throw "JSON text mismatch at index $i" }
    if ([decimal]$json[$i].probability -ne $table.probability -or [decimal]$json[$i].fair_value -ne $table.fair_value) { throw "JSON numeric mismatch at index $i" }
}

Write-Output ("DECIMAL TEST: {0}" -f $test)
Write-Output ("CONSTANTS: r={0:P2}=Treasury {1:P2}+ERP {2:P2}; shares={3:N6}; excess assets={4:N6}" -f $correctRate,$treasury10Y,$erp,$shares,$reviewExcessAssets)
Write-Output ''
Write-Output 'O1 RECOMPUTED SCHEDULE'
Write-Output ('{0,2} {1,10} {2,11} {3,11} {4,10} {5,10} {6,10} {7,10} {8,10} {9,11} {10,9} {11,9} {12,9} {13,9} {14,11} {15,11}' -f 'T','End','Revenue','OpIncome','NOL used','Tax pre','Credit','Tax','NetIncome','OwnerCash','D&A','Capex','WC Inv','Net debt','DiscFactor','PV OCF')
foreach ($row in $corrected.Rows) {
    Write-Output ('{0,2} {1,10} {2,11:N4} {3,11:N4} {4,10:N4} {5,10:N4} {6,10:N4} {7,10:N4} {8,10:N4} {9,11:N4} {10,9:N4} {11,9:N4} {12,9:N4} {13,9:N4} {14,11:N6} {15,11:N4}' -f $row.T,$row.EndDate,$row.Revenue,$row.OperatingIncome,$row.NolUsed,$row.TaxBeforeCredit,$row.CreditUsed,$row.Tax,$row.NetIncome,$row.OwnerCash,$row.DandA,$row.Capex,$row.WCInvestment,$row.NetBorrowing,$row.DiscountFactor,$row.PV)
}
Write-Output ("TERMINAL: revenue={0:N6}; op income={1:N6}; tax={2:N6}; net income={3:N6}; D&A={4:N6}; capex={5:N6}; WC investment={6:N6}; net investment={7:N6}; owner cash={8:N6}; TV={9:N6}; PV TV={10:N6}" -f $corrected.TerminalRevenue,$corrected.TerminalOperatingIncome,$corrected.TerminalTax,$corrected.TerminalNetIncome,$corrected.TerminalDandA,$corrected.TerminalCapex,$corrected.TerminalWCInvestment,$corrected.TerminalNetInvestment,$corrected.TerminalOwnerCash,$corrected.TerminalValue,$corrected.PVTerminal)
Write-Output ("VALUATION: PV explicit={0:N12}; PV terminal={1:N12}; excess assets={2:N12}; unfloored={3:N12}; per share={4:N15}; Refute={5:N15}; absolute difference={6}" -f $corrected.PVExplicit,$corrected.PVTerminal,$reviewExcessAssets,$corrected.UnflooredEquity,$corrected.PerShare,$refuteValue,$valueDifference)
Write-Output ("APPLIED EFFECTS: R1 rate={0:N15}; R2 federal credit={1:N15}; weighted R1={2:N15}; weighted R2={3:N15}" -f ($rateOnly.PerShare-$oldBasis.PerShare),($corrected.PerShare-$rateOnly.PerShare),(($rateOnly.PerShare-$oldBasis.PerShare)*(D '0.28')),(($corrected.PerShare-$rateOnly.PerShare)*(D '0.28')))
Write-Output ("CHECKS: ending NOL={0}; ending credit={1}; max balance error={2}; probability total={3:N9}; weighted precise={4:N15}; weighted rounded-table inputs={5:N6}; JSON rows={6}; JSON IDs unique=yes; JSON fields exact=yes; JSON matches table=yes" -f $corrected.EndingNol,$corrected.EndingFederalCredit,$corrected.MaximumBalanceError,$probabilityTotal,$weightedPrecise,$weightedRoundedInputs,$json.Count)
