$ErrorActionPreference = 'Stop'

# CHTR research-stage calculations. Dollar inputs are USD millions unless noted.
# Sources: Charter 2025 Form 10-K; Charter Q3 2026 Form 10-Q; Charter Q3 2026
# debt schedule and results presentation. Each input is transcribed from those sources.

function Assert-Equal([decimal]$Actual, [decimal]$Expected, [string]$Label) {
    if ($Actual -ne $Expected) {
        throw "$Label failed: expected $Expected, got $Actual"
    }
}

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return [decimal]100 * $Numerator / $Denominator
}

function Ttm([decimal]$FiscalYear, [decimal]$CurrentYtd, [decimal]$PriorYtd) {
    return $FiscalYear + $CurrentYtd - $PriorYtd
}

# Required small known-value test before material calculations.
$known = [decimal]2 + [decimal]3
Assert-Equal $known ([decimal]5) 'Known arithmetic test'
Write-Output "KNOWN TEST: 2 + 3 = $known (PASS)"

$ttmInputs = @(
    [pscustomobject]@{ Line='Revenue'; FY2025=[decimal]54774; YTD2026=[decimal]42045; YTD2025=[decimal]41173 }
    [pscustomobject]@{ Line='Net income attributable to Charter shareholders'; FY2025=[decimal]4987; YTD2026=[decimal]58; YTD2025=[decimal]3655 }
    [pscustomobject]@{ Line='Depreciation and amortization'; FY2025=[decimal]8711; YTD2026=[decimal]7029; YTD2025=[decimal]6517 }
    [pscustomobject]@{ Line='Capital expenditures'; FY2025=[decimal]11659; YTD2026=[decimal]8753; YTD2025=[decimal]8324 }
    [pscustomobject]@{ Line='Stock compensation expense'; FY2025=[decimal]673; YTD2026=[decimal]518; YTD2025=[decimal]530 }
)

Write-Output "`nTTM (FY2025 + 9M2026 - 9M2025):"
foreach ($row in $ttmInputs) {
    $result = Ttm $row.FY2025 $row.YTD2026 $row.YTD2025
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $row.Line,$row.FY2025,$row.YTD2026,$row.YTD2025,$result)
}

# Working-capital investment is the cash use from the three operating-asset/liability
# cash-flow lines, net of acquisitions: -(AR change + prepaid/other change + AP/accrued/other change).
$wc2025 = -([decimal]-416 + [decimal]-517 + [decimal]280)
$wcYtd2026 = -([decimal]-216 + [decimal]-284 + [decimal]706)
$wcYtd2025 = -([decimal]-334 + [decimal]-355 + [decimal]446)
$wcTtm = Ttm $wc2025 $wcYtd2026 $wcYtd2025
Write-Output "`nWORKING CAPITAL INVESTMENT:"
Write-Output "FY2025 = -(-416 - 517 + 280) = $wc2025"
Write-Output "9M2026 = -(-216 - 284 + 706) = $wcYtd2026"
Write-Output "9M2025 = -(-334 - 355 + 446) = $wcYtd2025"
Write-Output "TTM = $wc2025 + ($wcYtd2026) - $wcYtd2025 = $wcTtm"

$history = @(
    [pscustomobject]@{ Year=2025; Revenue=[decimal]54774; OperatingIncome=[decimal]12908; NetIncome=[decimal]4987; DA=[decimal]8711; Capex=[decimal]11659; WC=[decimal]653; SBC=[decimal]673 }
    [pscustomobject]@{ Year=2024; Revenue=[decimal]55085; OperatingIncome=[decimal]13118; NetIncome=[decimal]5083; DA=[decimal]8673; Capex=[decimal]11269; WC=[decimal]1048; SBC=[decimal]651 }
    [pscustomobject]@{ Year=2023; Revenue=[decimal]54607; OperatingIncome=[decimal]12559; NetIncome=[decimal]4557; DA=[decimal]8696; Capex=[decimal]11115; WC=[decimal]447; SBC=[decimal]692 }
    [pscustomobject]@{ Year=2022; Revenue=[decimal]54022; OperatingIncome=[decimal]11962; NetIncome=[decimal]5055; DA=[decimal]8903; Capex=[decimal]9376; WC=[decimal]396; SBC=[decimal]470 }
    [pscustomobject]@{ Year=2021; Revenue=[decimal]51682; OperatingIncome=[decimal]10526; NetIncome=[decimal]4654; DA=[decimal]9345; Capex=[decimal]7635; WC=[decimal]-160; SBC=[decimal]430 }
)

Write-Output "`nFIVE-YEAR HISTORY AND REVENUE RATIOS:"
foreach ($row in $history) {
    $opMargin = Pct $row.OperatingIncome $row.Revenue
    $netMargin = Pct $row.NetIncome $row.Revenue
    $daRatio = Pct $row.DA $row.Revenue
    $capexRatio = Pct $row.Capex $row.Revenue
    $wcRatio = Pct $row.WC $row.Revenue
    $sbcRatio = Pct $row.SBC $row.Revenue
    Write-Output ("{0}: revenue={1}; op margin={2:N4}%; common NI margin={3:N4}%; D&A/revenue={4:N4}%; capex/revenue={5:N4}%; WC investment/revenue={6:N4}%; SBC/revenue={7:N4}%" -f $row.Year,$row.Revenue,$opMargin,$netMargin,$daRatio,$capexRatio,$wcRatio,$sbcRatio)
}

# Net borrowing is cash borrowings of long-term debt and the EIP facility less long-term debt repayments.
$netBorrowing2025 = [decimal]15485 + [decimal]375 - [decimal]14797
$netBorrowingYtd2026 = [decimal]25010 + [decimal]247 - [decimal]21149
$netBorrowingYtd2025 = [decimal]12019 + [decimal]292 - [decimal]10921
$netBorrowingTtm = Ttm $netBorrowing2025 $netBorrowingYtd2026 $netBorrowingYtd2025
$ttmNetIncome = Ttm ([decimal]4987) ([decimal]58) ([decimal]3655)
$ttmDa = Ttm ([decimal]8711) ([decimal]7029) ([decimal]6517)
$ttmCapex = Ttm ([decimal]11659) ([decimal]8753) ([decimal]8324)
$reportedOwnerCash = $ttmNetIncome + $ttmDa - $ttmCapex - $wcTtm + $netBorrowingTtm
$coxAcquisitionNetCash = [decimal]4158
$allInOwnerCash = $reportedOwnerCash - $coxAcquisitionNetCash
Write-Output "`nOWNER CASH FLOW BRIDGE (reported, not normalized):"
Write-Output "Net borrowing FY2025 = 15,485 + 375 - 14,797 = $netBorrowing2025"
Write-Output "Net borrowing 9M2026 = 25,010 + 247 - 21,149 = $netBorrowingYtd2026"
Write-Output "Net borrowing 9M2025 = 12,019 + 292 - 10,921 = $netBorrowingYtd2025"
Write-Output "TTM net borrowing = $netBorrowingTtm"
Write-Output "TTM reported owner cash flow before identified acquisition reinvestment = $ttmNetIncome + $ttmDa - $ttmCapex - $wcTtm + $netBorrowingTtm = $reportedOwnerCash"
Write-Output "Cox acquisition, cash paid net of acquired cash = $coxAcquisitionNetCash"
Write-Output "TTM all-in owner cash flow after identified acquisition reinvestment = $reportedOwnerCash - $coxAcquisitionNetCash = $allInOwnerCash"

$oneOffs = @(
    [pscustomobject]@{ Line='Franchise impairment expense'; FY2025=[decimal]0; YTD2026=[decimal]6326; YTD2025=[decimal]0 }
    [pscustomobject]@{ Line='Restructuring and special charges expense, net'; FY2025=[decimal]157; YTD2026=[decimal]221; YTD2025=[decimal]139 }
    [pscustomobject]@{ Line='Merger and acquisition expense'; FY2025=[decimal]129; YTD2026=[decimal]181; YTD2025=[decimal]65 }
    [pscustomobject]@{ Line='Loss on sale or retirement of assets, net'; FY2025=[decimal]130; YTD2026=[decimal]9; YTD2025=[decimal]119 }
    [pscustomobject]@{ Line='Transition expense'; FY2025=[decimal]19; YTD2026=[decimal]165; YTD2025=[decimal]4 }
    [pscustomobject]@{ Line='Gain on debt extinguishment (positive=gain)'; FY2025=[decimal]-28; YTD2026=[decimal]1630; YTD2025=[decimal]-28 }
)
Write-Output "`nTTM IDENTIFIED ONE-OFFS:"
foreach ($row in $oneOffs) {
    $result = Ttm $row.FY2025 $row.YTD2026 $row.YTD2025
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $row.Line,$row.FY2025,$row.YTD2026,$row.YTD2025,$result)
}

$fixed = [decimal[]]@(0,2000,5874,6903,6550,73557)
$variable = [decimal[]]@(75,305,642,280,10038,2350)
$labels = @('2026','2027','2028','2029','2030','Thereafter')
$maturityTotal = [decimal]0
Write-Output "`nDEBT PRINCIPAL MATURITIES:"
for ($i=0; $i -lt $labels.Count; $i++) {
    $amount = $fixed[$i] + $variable[$i]
    $maturityTotal += $amount
    Write-Output ("{0}: fixed {1} + variable {2} = {3}" -f $labels[$i],$fixed[$i],$variable[$i],$amount)
}
Assert-Equal $maturityTotal ([decimal]108574) 'Debt maturity total'
Write-Output "Total debt principal = $maturityTotal"
Write-Output "EIP financing facility (separate) = 1,696"
Write-Output "Deferred-payment short-term borrowing (separate from debt table) = 1,180"

$cash = [decimal]573
$minimumCash = [decimal]500
$excessCash = $cash - $minimumCash
Write-Output "`nEXCESS ASSETS JUDGMENT: cash $cash - minimum operating cash $minimumCash = excess cash $excessCash; restricted cash 43 excluded; strategic/illiquid investments not credited."

$classA = [decimal]114433916
$classB = [decimal]1
$classC = [decimal]1
$restrictedStock = [decimal]20304
$partnershipUnits = [decimal]61665168
$rsus = [decimal]1262745
$options = [decimal]25
$outstanding = $classA + $classB + $classC + $restrictedStock
$asConverted = $outstanding + $partnershipUnits
$fullyDiluted = $asConverted + $rsus + $options
Assert-Equal $outstanding ([decimal]114454222) 'Outstanding common shares'
Assert-Equal $asConverted ([decimal]176119390) 'As-converted shares'
Assert-Equal $fullyDiluted ([decimal]177382160) 'Fully diluted shares'
Write-Output "`nSHARE COUNT:"
Write-Output "Outstanding common = $outstanding"
Write-Output "As-converted/as-exchanged = $asConverted"
Write-Output "Fully diluted = $fullyDiluted"

$coxUnits = [decimal]33586045 + [decimal]12567840
$anUnitsAndShares = [decimal]15511283 + [decimal]3100000
$otherShares = [decimal]176119390 - $coxUnits - $anUnitsAndShares
Write-Output "`nECONOMIC OWNERSHIP (presentation uses rounded A/N public-share input):"
Write-Output ("Cox = {0:N4}%" -f (Pct $coxUnits ([decimal]176119390)) )
Write-Output ("A/N = {0:N4}%" -f (Pct $anUnitsAndShares ([decimal]176119390)) )
Write-Output ("Other Charter holders = {0:N4}%" -f (Pct $otherShares ([decimal]176119390)) )

$relationships = [decimal]36.7
$passings = [decimal]70.7
$internet = [decimal]34.3
$monthlyArpu = [decimal]117.85
$q3ProFormaRevenue = [decimal]16505
$q3ProFormaEbitda = [decimal]6587
Write-Output "`nUNIT-ECONOMICS PROXIES:"
Write-Output ("Relationships/passings = {0:N4}%" -f (Pct $relationships $passings))
Write-Output ("Internet customers/passings = {0:N4}%" -f (Pct $internet $passings))
Write-Output ("Legacy Charter annualized residential revenue/relationship = 117.85 x 12 = {0:N2}" -f ($monthlyArpu * [decimal]12))
Write-Output ("Q3 2026 pro forma adjusted EBITDA margin proxy = 6,587 / 16,505 = {0:N4}%" -f (Pct $q3ProFormaEbitda $q3ProFormaRevenue))

$buybacks2021to2025 = [decimal]15431 + [decimal]10277 + [decimal]3215 + [decimal]1213 + [decimal]5132
Write-Output "`nCAPITAL ALLOCATION: 2021-2025 treasury-stock purchases = 15,431 + 10,277 + 3,215 + 1,213 + 5,132 = $buybacks2021to2025"

Write-Output "`nALL ASSERTIONS PASSED"
