# Intel research-stage baseline. All monetary inputs and outputs are USD millions.
# TTM = FY 2025 + YTD Q3 2026 - YTD Q3 2025.
# Sources: Intel 2025 Form 10-K and Q3 2026 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function Ttm([decimal]$FiscalYear, [decimal]$CurrentYtd, [decimal]$PriorYtd) {
    return $FiscalYear + $CurrentYtd - $PriorYtd
}

# Small known check required by the common policy.
$known = (D '2') + (D '3')
if ($known -ne (D '5')) { throw "Decimal arithmetic check failed" }
Write-Output "Known decimal check: 2 + 3 = $known"

# Income statement inputs.
$revenue = @{ FY2025 = D '52853'; FY2024 = D '53101'; FY2023 = D '54228'; YTD2026 = D '46218'; YTD2025 = D '39179' }
$operatingIncome = @{ FY2025 = D '-2214'; FY2024 = D '-11678'; FY2023 = D '93'; YTD2026 = D '1182'; YTD2025 = D '-2794' }
$netIncomeIntel = @{ FY2025 = D '-267'; FY2024 = D '-18756'; FY2023 = D '1689'; YTD2026 = D '-11441'; YTD2025 = D '324' }
$researchDevelopment = @{ FY2025 = D '13774'; FY2024 = D '16546'; FY2023 = D '16046'; YTD2026 = D '10233'; YTD2025 = D '10555' }

# Cash-flow statement inputs.
$depreciation = @{ FY2025 = D '10757'; FY2024 = D '9951'; FY2023 = D '7847'; YTD2026 = D '8933'; YTD2025 = D '7971' }
$amortization = @{ FY2025 = D '949'; FY2024 = D '1428'; FY2023 = D '1755'; YTD2026 = D '659'; YTD2025 = D '708' }
$sbc = @{ FY2025 = D '2434'; FY2024 = D '3410'; FY2023 = D '3229'; YTD2026 = D '1894'; YTD2025 = D '1896' }
$capexInvesting = @{ FY2025 = D '14646'; FY2024 = D '23944'; FY2023 = D '25750'; YTD2026 = D '10216'; YTD2025 = D '11158' }
$capexFinancing = @{ FY2025 = D '3026'; FY2024 = D '1178'; FY2023 = D '0'; YTD2026 = D '1618'; YTD2025 = D '2493' }
$cashAcquisitions = @{ FY2025 = D '0'; FY2024 = D '82'; FY2023 = D '13'; YTD2026 = D '596'; YTD2025 = D '0' }
$cashFromOperations = @{ FY2025 = D '9697'; FY2024 = D '8288'; FY2023 = D '11471'; YTD2026 = D '13184'; YTD2025 = D '5409' }

# Working-capital/other operating asset-liability cash-flow lines.
# A negative sum is a cash investment; output below reverses the sign so positive = investment.
$wcCashEffect = @{
    FY2025 = (D '-449') + (D '-138') + (D '297') + (D '788') + (D '-995') + (D '-1250')
    FY2024 = (D '-75') + (D '-1105') + (D '634') + (D '-218') + (D '-356') + (D '2223')
    FY2023 = (D '731') + (D '2097') + (D '-801') + (D '-614') + (D '-1498') + (D '-484')
    YTD2026 = (D '-281') + (D '-1450') + (D '821') + (D '-207') + (D '-405') + (D '-1749')
    YTD2025 = (D '162') + (D '-9') + (D '-281') + (D '541') + (D '-1196') + (D '-1423')
}

# One-off inputs.
$restructuring = @{ FY2025 = D '2191'; FY2024 = D '6970'; FY2023 = D '-62'; YTD2026 = D '4294'; YTD2025 = D '2221' }
$escrowMarkToMarketLoss = @{ FY2025 = D '1796'; YTD2026 = D '12614'; YTD2025 = D '1687' }
$divestitureGain = @{ FY2025 = D '5323'; YTD2026 = D '-18'; YTD2025 = D '5355' }

$ttmRevenue = Ttm $revenue.FY2025 $revenue.YTD2026 $revenue.YTD2025
$ttmOperatingIncome = Ttm $operatingIncome.FY2025 $operatingIncome.YTD2026 $operatingIncome.YTD2025
$ttmNetIncomeIntel = Ttm $netIncomeIntel.FY2025 $netIncomeIntel.YTD2026 $netIncomeIntel.YTD2025
$ttmDA = Ttm ($depreciation.FY2025 + $amortization.FY2025) ($depreciation.YTD2026 + $amortization.YTD2026) ($depreciation.YTD2025 + $amortization.YTD2025)
$ttmCapex = Ttm ($capexInvesting.FY2025 + $capexFinancing.FY2025) ($capexInvesting.YTD2026 + $capexFinancing.YTD2026) ($capexInvesting.YTD2025 + $capexFinancing.YTD2025)
$ttmWcInvestment = -(Ttm $wcCashEffect.FY2025 $wcCashEffect.YTD2026 $wcCashEffect.YTD2025)
$ttmSbc = Ttm $sbc.FY2025 $sbc.YTD2026 $sbc.YTD2025
$ttmAcquisitions = Ttm $cashAcquisitions.FY2025 $cashAcquisitions.YTD2026 $cashAcquisitions.YTD2025
$ttmCfo = Ttm $cashFromOperations.FY2025 $cashFromOperations.YTD2026 $cashFromOperations.YTD2025
$ttmRd = Ttm $researchDevelopment.FY2025 $researchDevelopment.YTD2026 $researchDevelopment.YTD2025
$ttmRestructuring = Ttm $restructuring.FY2025 $restructuring.YTD2026 $restructuring.YTD2025
$ttmEscrowLoss = Ttm $escrowMarkToMarketLoss.FY2025 $escrowMarkToMarketLoss.YTD2026 $escrowMarkToMarketLoss.YTD2025
$ttmDivestitureGain = Ttm $divestitureGain.FY2025 $divestitureGain.YTD2026 $divestitureGain.YTD2025

$rows = @(
    [pscustomobject]@{ Line = 'Revenue'; TTM = $ttmRevenue; FY2025 = $revenue.FY2025; FY2024 = $revenue.FY2024; FY2023 = $revenue.FY2023 }
    [pscustomobject]@{ Line = 'Operating income (loss)'; TTM = $ttmOperatingIncome; FY2025 = $operatingIncome.FY2025; FY2024 = $operatingIncome.FY2024; FY2023 = $operatingIncome.FY2023 }
    [pscustomobject]@{ Line = 'Net income (loss) attributable to Intel'; TTM = $ttmNetIncomeIntel; FY2025 = $netIncomeIntel.FY2025; FY2024 = $netIncomeIntel.FY2024; FY2023 = $netIncomeIntel.FY2023 }
    [pscustomobject]@{ Line = 'D&A'; TTM = $ttmDA; FY2025 = $depreciation.FY2025 + $amortization.FY2025; FY2024 = $depreciation.FY2024 + $amortization.FY2024; FY2023 = $depreciation.FY2023 + $amortization.FY2023 }
    [pscustomobject]@{ Line = 'Gross cash capex'; TTM = $ttmCapex; FY2025 = $capexInvesting.FY2025 + $capexFinancing.FY2025; FY2024 = $capexInvesting.FY2024 + $capexFinancing.FY2024; FY2023 = $capexInvesting.FY2023 + $capexFinancing.FY2023 }
    [pscustomobject]@{ Line = 'Working-capital/other operating investment'; TTM = $ttmWcInvestment; FY2025 = -$wcCashEffect.FY2025; FY2024 = -$wcCashEffect.FY2024; FY2023 = -$wcCashEffect.FY2023 }
    [pscustomobject]@{ Line = 'Share-based compensation'; TTM = $ttmSbc; FY2025 = $sbc.FY2025; FY2024 = $sbc.FY2024; FY2023 = $sbc.FY2023 }
    [pscustomobject]@{ Line = 'Cash acquisitions'; TTM = $ttmAcquisitions; FY2025 = $cashAcquisitions.FY2025; FY2024 = $cashAcquisitions.FY2024; FY2023 = $cashAcquisitions.FY2023 }
    [pscustomobject]@{ Line = 'R&D expense (not capitalized)'; TTM = $ttmRd; FY2025 = $researchDevelopment.FY2025; FY2024 = $researchDevelopment.FY2024; FY2023 = $researchDevelopment.FY2023 }
    [pscustomobject]@{ Line = 'Cash from operations'; TTM = $ttmCfo; FY2025 = $cashFromOperations.FY2025; FY2024 = $cashFromOperations.FY2024; FY2023 = $cashFromOperations.FY2023 }
)

Write-Output "`nBaseline (USD millions):"
$rows | Format-Table -AutoSize

Write-Output "`nTTM one-off bridge inputs (USD millions):"
[pscustomobject]@{
    RestructuringAndOther = $ttmRestructuring
    EscrowShareMarkToMarketLoss = $ttmEscrowLoss
    DivestitureGain = $ttmDivestitureGain
    OperatingIncomeBeforeRestructuring = $ttmOperatingIncome + $ttmRestructuring
} | Format-List

# Debt principal roll-forward: FY 2025 contractual principal less 2026 maturities paid plus new notes.
$principalFY2025 = D '47235'
$principalPaid2026 = D '2500'
$newNotes2026 = D '6500'
$principalSep2026Derived = $principalFY2025 - $principalPaid2026 + $newNotes2026
Write-Output "Derived Sep-2026 debt principal: $principalSep2026Derived (carrying debt reported: 50134)"

# Derived maturity buckets at September 2026: roll the filed FY 2025 schedule forward
# for the two 2026 repayments and add the new 2026 notes to 2031 and thereafter.
$maturity2027 = D '3826'
$maturity2028 = D '3173'
$maturity2029 = D '3288'
$maturity2030 = D '2750'
$maturity2031Plus = (D '31698') + $newNotes2026
if (($maturity2027 + $maturity2028 + $maturity2029 + $maturity2030 + $maturity2031Plus) -ne $principalSep2026Derived) {
    throw "Debt maturity roll-forward does not reconcile"
}
[pscustomobject]@{
    Due2027 = $maturity2027
    Due2028 = $maturity2028
    Due2029 = $maturity2029
    Due2030 = $maturity2030
    Due2031AndAfter = $maturity2031Plus
    Total = $principalSep2026Derived
} | Format-List

$cash = D '21846'
$shortTermInvestments = D '32159'
$carryingDebt = D '50134'
$netCash = $cash + $shortTermInvestments - $carryingDebt
Write-Output "Derived cash plus short-term investments less carrying debt: $netCash"

# Illustrative latest diluted denominator: latest GAAP diluted weighted average, not a quarter-end count.
$dilutedWeightedAverageQ3 = D '5307'
$basicWeightedAverageQ3 = D '5244'
$quarterEndOutstanding = D '5310'
$currentDilutedProxy = $quarterEndOutstanding + ($dilutedWeightedAverageQ3 - $basicWeightedAverageQ3)
Write-Output "Q3 diluted weighted-average shares: $dilutedWeightedAverageQ3 million"
Write-Output "Quarter-end issued and outstanding shares: $quarterEndOutstanding million"
Write-Output "Derived point-in-time diluted proxy (quarter-end outstanding plus Q3 incremental dilution): $currentDilutedProxy million"

# Mechanical operating-income bridges. These are not forecasts or estimates of recurring earnings.
$fy2025ManufacturingCharges = D '950'
$fy2024ManufacturingCharges = D '3300'
Write-Output "`nMechanical operating-income bridges (USD millions):"
[pscustomobject]@{
    Period = 'TTM'
    ReportedOI = $ttmOperatingIncome
    RestructuringAndOther = $ttmRestructuring
    SeparatelyIdentifiedManufacturingCharges = 'not fully disclosed for TTM'
    MechanicalSubtotal = $ttmOperatingIncome + $ttmRestructuring
} | Format-List
[pscustomobject]@{
    Period = 'FY2025'
    ReportedOI = $operatingIncome.FY2025
    RestructuringAndOther = $restructuring.FY2025
    SeparatelyIdentifiedManufacturingCharges = $fy2025ManufacturingCharges
    MechanicalSubtotal = $operatingIncome.FY2025 + $restructuring.FY2025 + $fy2025ManufacturingCharges
} | Format-List
[pscustomobject]@{
    Period = 'FY2024'
    ReportedOI = $operatingIncome.FY2024
    RestructuringAndOther = $restructuring.FY2024
    SeparatelyIdentifiedManufacturingCharges = $fy2024ManufacturingCharges
    MechanicalSubtotal = $operatingIncome.FY2024 + $restructuring.FY2024 + $fy2024ManufacturingCharges
} | Format-List
