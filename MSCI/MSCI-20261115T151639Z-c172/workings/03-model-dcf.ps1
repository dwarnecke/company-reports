# MSCI model-stage DCF. All monetary amounts are USD millions except per-share values.
# Inputs are stated here so later stages can change one assumption and rerun the model.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function F([decimal]$x, [int]$n = 1) { [math]::Round($x, $n, [MidpointRounding]::AwayFromZero).ToString("N$n") }
function P([decimal]$x, [int]$n = 2) { F ($x * (D '100')) $n }

# Required arithmetic check.
$decimalTest = (D '2') + (D '3')
if ($decimalTest -ne (D '5')) { throw 'Decimal arithmetic test failed.' }

# Common constants.
$treasury10Y = D '0.0515'       # U.S. Treasury, 2026-11-13 nominal 10-year par yield
$impliedErp = D '0.0441'        # Damodaran, 2026-11-01 TTM adjusted-payout implied ERP
$r = $treasury10Y + $impliedErp # no intermediate rounding
$shares = D '71.7'
$excessAssets = D '7.4'

# September 30, 2026 operating balance-sheet reconciliation.
$totalAssets = D '5595.3'
$currentOperatingLiabilities = D '1574.9'
$longTermLeaseLiabilities = D '149.2'
$deferredTaxLiabilities = D '29.7'
$otherNoncurrentLiabilities = D '141.0'
$operatingLiabilities = $currentOperatingLiabilities + $longTermLeaseLiabilities + $deferredTaxLiabilities + $otherNoncurrentLiabilities
$openingInvestedCapital = $totalAssets - $excessAssets - $operatingLiabilities
$openingDebt = D '6716.9'
$L = $openingDebt / $openingInvestedCapital

# Latest-quarter annualized segment revenue and adjusted EBITDA margin.
$baseSegmentRevenue = [ordered]@{
    Index = D '2130.4'       # 532.6 * 4
    Analytics = D '764.0'    # 191.0 * 4
    SC = D '374.8'           # 93.7 * 4
    Private = D '298.8'      # 74.7 * 4
}

# Period 1 comprises 46/365 of the Q3 annualized exit rate and 319/365 of the
# following calendar year's outcome run rate. Period ends are valuation-date anniversaries.
$stubDays = D '46'
$nextYearDays = D '319'
$daysInYear = D '365'
$periodEnds = @('2027-11-15','2028-11-15','2029-11-15','2030-11-15','2031-11-15','2032-11-15','2033-11-15','2034-11-15','2035-11-15','2036-11-15')

# Interest is charged on opening debt. The path moves from 2026 guidance/current coupons
# to the 5.15%-5.30% rates on MSCI's newest note and revolver as maturities refinance.
[decimal[]]$interestRates = @('0.0430','0.0435','0.0445','0.0465','0.0490','0.0495','0.0500','0.0505','0.0510','0.0515') | ForEach-Object { D $_ }
$terminalInterestRate = D '0.0525'

function A([string[]]$values) { [decimal[]]($values | ForEach-Object { D $_ }) }

$scenarios = @(
    [pscustomobject]@{
        ID='O1'; Name='Integrated Platform'; Probability=D '0.24'; TerminalGrowth=D '0.035'; EventYear=0
        Growth=@{
            Index=(A @('0.08','0.08','0.08','0.08','0.08','0.07','0.06','0.0525','0.045','0.04'))
            Analytics=(A @('0.10','0.10','0.10','0.10','0.10','0.09','0.08','0.07','0.06','0.05'))
            SC=(A @('0.07','0.07','0.07','0.07','0.07','0.065','0.06','0.05','0.045','0.04'))
            Private=(A @('0.13','0.13','0.13','0.13','0.13','0.11','0.09','0.075','0.06','0.05'))
        }
        Margin=@{
            Index=(A @('0.775','0.776','0.777','0.778','0.779','0.780','0.780','0.780','0.780','0.780'))
            Analytics=(A @('0.450','0.458','0.466','0.474','0.482','0.488','0.492','0.496','0.500','0.500'))
            SC=(A @('0.410','0.413','0.416','0.419','0.422','0.425','0.428','0.430','0.430','0.430'))
            Private=(A @('0.250','0.265','0.280','0.295','0.310','0.325','0.338','0.350','0.360','0.370'))
        }
        DARatio=(A @('0.057','0.0565','0.056','0.055','0.054','0.053','0.052','0.051','0.050','0.050'))
        PropertyCapexRatio=(A @('0.0115','0.0115','0.0115','0.0115','0.0115','0.0115','0.0115','0.011','0.011','0.011'))
        SoftwareRatio=(A @('0.045','0.045','0.045','0.045','0.045','0.045','0.045','0.045','0.045','0.045'))
        TaxRate=(A @('0.1875','0.190','0.193','0.196','0.199','0.201','0.202','0.203','0.204','0.205'))
    },
    [pscustomobject]@{
        ID='O2'; Name='Index Compounding'; Probability=D '0.50'; TerminalGrowth=D '0.030'; EventYear=0
        Growth=@{
            Index=(A @('0.06','0.06','0.06','0.06','0.06','0.05','0.045','0.04','0.035','0.035'))
            Analytics=(A @('0.05','0.05','0.05','0.05','0.05','0.045','0.04','0.035','0.03','0.03'))
            SC=(A @('0.02','0.02','0.02','0.02','0.02','0.03','0.03','0.03','0.03','0.03'))
            Private=(A @('0.07','0.07','0.07','0.07','0.07','0.06','0.05','0.04','0.035','0.035'))
        }
        Margin=@{
            Index=(A @('0.774','0.772','0.770','0.768','0.766','0.764','0.762','0.760','0.760','0.760'))
            Analytics=(A @('0.448','0.448','0.449','0.449','0.450','0.450','0.450','0.450','0.450','0.450'))
            SC=(A @('0.405','0.400','0.395','0.390','0.385','0.380','0.375','0.370','0.370','0.370'))
            Private=(A @('0.250','0.252','0.254','0.256','0.258','0.260','0.260','0.260','0.260','0.260'))
        }
        DARatio=(A @('0.057','0.0565','0.056','0.055','0.054','0.053','0.052','0.051','0.050','0.050'))
        PropertyCapexRatio=(A @('0.0115','0.0115','0.011','0.011','0.011','0.0105','0.0105','0.010','0.010','0.010'))
        SoftwareRatio=(A @('0.044','0.044','0.044','0.044','0.044','0.044','0.044','0.045','0.045','0.045'))
        TaxRate=(A @('0.1875','0.190','0.193','0.196','0.199','0.201','0.202','0.203','0.204','0.205'))
    },
    [pscustomobject]@{
        ID='O3'; Name='Workflow Squeeze'; Probability=D '0.20'; TerminalGrowth=D '0.010'; EventYear=0
        Growth=@{
            Index=(A @('0.04','0.04','0.04','0.04','0.04','0.03','0.025','0.020','0.015','0.010'))
            Analytics=(A @('0.00','0.00','0.00','0.00','0.00','-0.01','-0.01','-0.005','0.00','0.00'))
            SC=(A @('-0.02','-0.02','-0.02','-0.02','-0.02','-0.01','-0.01','-0.005','0.00','0.00'))
            Private=(A @('0.03','0.03','0.03','0.03','0.03','0.02','0.02','0.015','0.01','0.01'))
        }
        Margin=@{
            Index=(A @('0.770','0.765','0.760','0.752','0.745','0.740','0.735','0.730','0.725','0.720'))
            Analytics=(A @('0.440','0.390','0.340','0.290','0.250','0.230','0.210','0.200','0.190','0.180'))
            SC=(A @('0.390','0.320','0.250','0.190','0.150','0.140','0.130','0.120','0.110','0.100'))
            Private=(A @('0.235','0.200','0.170','0.140','0.100','0.100','0.090','0.090','0.080','0.080'))
        }
        DARatio=(A @('0.058','0.056','0.053','0.050','0.047','0.044','0.041','0.038','0.035','0.032'))
        PropertyCapexRatio=(A @('0.011','0.011','0.0105','0.0105','0.010','0.010','0.0095','0.0095','0.009','0.009'))
        SoftwareRatio=(A @('0.043','0.042','0.041','0.040','0.038','0.036','0.034','0.032','0.030','0.028'))
        TaxRate=(A @('0.1875','0.190','0.193','0.196','0.199','0.201','0.202','0.203','0.204','0.205'))
    },
    [pscustomobject]@{
        ID='O4'; Name='Benchmark Break'; Probability=D '0.05'; TerminalGrowth=D '-0.0095'; EventYear=0
        Growth=@{
            Index=(A @('0.03','0.03','0.03','0.03','0.03','0.02','0.02','0.015','-0.15','-0.02'))
            Analytics=(A @('0.01','0.01','0.01','0.01','0.01','0.00','0.00','0.00','-0.05','-0.015'))
            SC=(A @('-0.02','-0.02','-0.02','-0.02','-0.02','-0.01','-0.01','-0.01','-0.05','-0.015'))
            Private=(A @('0.02','0.02','0.02','0.02','0.02','0.01','0.01','0.01','-0.03','-0.015'))
        }
        Margin=@{
            Index=(A @('0.760','0.740','0.720','0.700','0.680','0.670','0.660','0.640','0.600','0.490'))
            Analytics=(A @('0.430','0.390','0.360','0.330','0.300','0.280','0.260','0.240','0.220','0.250'))
            SC=(A @('0.380','0.320','0.260','0.200','0.150','0.140','0.130','0.120','0.100','0.150'))
            Private=(A @('0.230','0.200','0.170','0.140','0.100','0.100','0.090','0.080','0.070','0.120'))
        }
        DARatio=(A @('0.058','0.057','0.056','0.055','0.054','0.053','0.052','0.052','0.065','0.060'))
        PropertyCapexRatio=(A @('0.0105','0.010','0.010','0.0095','0.0095','0.009','0.009','0.0085','0.0075','0.007'))
        SoftwareRatio=(A @('0.040','0.039','0.038','0.037','0.036','0.034','0.032','0.030','0.026','0.024'))
        TaxRate=(A @('0.1875','0.190','0.193','0.196','0.199','0.201','0.202','0.203','0.204','0.205'))
    },
    [pscustomobject]@{
        ID='O5'; Name='Capital Distress'; Probability=D '0.01'; TerminalGrowth=D '0'; EventYear=4
        Growth=@{
            Index=(A @('0.06','0.06','0.06','-0.20','-0.10','0.02','0.02','0.02','0.02','0.02'))
            Analytics=(A @('0.05','0.05','0.05','-0.20','-0.10','0.02','0.02','0.02','0.02','0.02'))
            SC=(A @('0.02','0.02','0.02','-0.20','-0.10','0.02','0.02','0.02','0.02','0.02'))
            Private=(A @('0.07','0.07','0.07','-0.20','-0.10','0.02','0.02','0.02','0.02','0.02'))
        }
        Margin=@{
            Index=(A @('0.774','0.775','0.776','0.250','0.300','0.350','0.380','0.400','0.420','0.440'))
            Analytics=(A @('0.448','0.450','0.453','0.250','0.300','0.350','0.380','0.400','0.420','0.440'))
            SC=(A @('0.405','0.402','0.400','0.250','0.300','0.350','0.380','0.400','0.420','0.440'))
            Private=(A @('0.250','0.255','0.260','0.250','0.300','0.350','0.380','0.400','0.420','0.440'))
        }
        DARatio=(A @('0.057','0.055','0.053','0.060','0.060','0.058','0.056','0.054','0.052','0.050'))
        PropertyCapexRatio=(A @('0.0115','0.0115','0.011','0.008','0.008','0.009','0.009','0.010','0.010','0.010'))
        SoftwareRatio=(A @('0.044','0.043','0.042','0.010','0.010','0.015','0.017','0.018','0.019','0.020'))
        TaxRate=(A @('0.1875','0.190','0.193','0.00','0.10','0.15','0.17','0.18','0.19','0.20'))
    }
)

function Get-ScenarioValue($map, [string]$key, [int]$index, [bool]$preFade) {
    $useIndex = $index
    if ($preFade -and $index -ge 5) { $useIndex = 4 }
    return [decimal]$map[$key][$useIndex]
}

function Get-ArrayValue([decimal[]]$array, [int]$index, [bool]$preFade) {
    $useIndex = $index
    if ($preFade -and $index -ge 5) { $useIndex = 4 }
    return [decimal]$array[$useIndex]
}

function Build-Schedule($scenario, [bool]$useBorrowing, [bool]$preFade) {
    $rows = [System.Collections.Generic.List[object]]::new()
    $priorSegmentRevenue = @{}
    $baseSegmentRevenue.Keys | ForEach-Object { $priorSegmentRevenue[$_] = [decimal]$baseSegmentRevenue[$_] }
    $openingIC = $openingInvestedCapital
    $debtOpen = $openingDebt

    for ($i = 0; $i -lt 10; $i++) {
        $segmentRevenue = @{}
        $segmentEbitda = @{}
        $revenue = D '0'
        $adjEbitda = D '0'

        foreach ($segment in $baseSegmentRevenue.Keys) {
            $growth = Get-ScenarioValue $scenario.Growth $segment $i $preFade
            if ($i -eq 0) {
                $segmentRevenue[$segment] = [decimal]$baseSegmentRevenue[$segment] * (($stubDays / $daysInYear) + (($nextYearDays / $daysInYear) * ((D '1') + $growth)))
            } else {
                $segmentRevenue[$segment] = [decimal]$priorSegmentRevenue[$segment] * ((D '1') + $growth)
            }
            $margin = Get-ScenarioValue $scenario.Margin $segment $i $preFade
            $segmentEbitda[$segment] = [decimal]$segmentRevenue[$segment] * $margin
            $revenue += [decimal]$segmentRevenue[$segment]
            $adjEbitda += [decimal]$segmentEbitda[$segment]
        }

        $daRatio = Get-ArrayValue $scenario.DARatio $i $preFade
        $propertyRatio = Get-ArrayValue $scenario.PropertyCapexRatio $i $preFade
        $softwareRatio = Get-ArrayValue $scenario.SoftwareRatio $i $preFade
        $taxRate = Get-ArrayValue $scenario.TaxRate $i $preFade
        $da = $revenue * $daRatio
        $propertyCapex = $revenue * $propertyRatio
        $software = $revenue * $softwareRatio
        $wcInvestment = D '0' # central judgment: no systematic cash use; history is volatile and usually a cash source
        $otherReinvestment = D '0' # acquisitions are not a separate forecast item under model policy
        $netInvestment = $propertyCapex + $software - $da + $wcInvestment + $otherReinvestment

        $financingShare = if ($useBorrowing) { $L } else { D '0' }
        if ($scenario.ID -eq 'O5' -and $i -ge 3) { $financingShare = D '0' }
        $netBorrowing = $financingShare * $netInvestment
        $debtEnd = $debtOpen + $netBorrowing
        $interest = $debtOpen * $interestRates[$i]
        $ebit = $adjEbitda - $da
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt (D '0')) { $pretax * $taxRate } else { D '0' }
        $netIncome = $pretax - $tax
        $ownerCash = $netIncome + $da - $propertyCapex - $wcInvestment - $software - $otherReinvestment + $netBorrowing
        $nopat = $ebit * ((D '1') - $taxRate)
        $icEnd = $openingIC + $netInvestment
        $operatingEquityEnd = $icEnd - $debtEnd

        $rows.Add([pscustomobject]@{
            Period=$i+1; EndDate=$periodEnds[$i]
            IndexRevenue=[decimal]$segmentRevenue.Index; AnalyticsRevenue=[decimal]$segmentRevenue.Analytics
            SCRevenue=[decimal]$segmentRevenue.SC; PrivateRevenue=[decimal]$segmentRevenue.Private
            Revenue=$revenue; AdjustedEBITDA=$adjEbitda; AdjustedEBITDAMargin=$adjEbitda/$revenue
            DA=$da; EBIT=$ebit; OperatingMargin=$ebit/$revenue
            DebtOpen=$debtOpen; InterestRate=$interestRates[$i]; Interest=$interest
            Pretax=$pretax; TaxRate=$taxRate; Tax=$tax; NetIncome=$netIncome
            PropertyCapex=$propertyCapex; Software=$software; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; FinancingShare=$financingShare; NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash; OwnerCashMargin=$ownerCash/$revenue; NOPAT=$nopat
            InvestedCapitalOpen=$openingIC; InvestedCapitalEnd=$icEnd; DebtEnd=$debtEnd; OperatingEquityEnd=$operatingEquityEnd
        })

        foreach ($segment in $baseSegmentRevenue.Keys) { $priorSegmentRevenue[$segment] = [decimal]$segmentRevenue[$segment] }
        $openingIC = $icEnd
        $debtOpen = $debtEnd
    }
    return $rows
}

function Get-Terminal($scenario, $schedule, [bool]$useBorrowing, [bool]$preFade) {
    if ($scenario.ID -eq 'O5') { return $null }
    $last = $schedule[9]
    $g = [decimal]$scenario.TerminalGrowth
    $terminalRevenue = $last.Revenue * ((D '1') + $g)
    $terminalEbitda = D '0'
    foreach ($segment in $baseSegmentRevenue.Keys) {
        $terminalSegmentRevenue = [decimal]$last.("${segment}Revenue") * ((D '1') + $g)
        $terminalMargin = Get-ScenarioValue $scenario.Margin $segment 9 $preFade
        $terminalEbitda += $terminalSegmentRevenue * $terminalMargin
    }
    $daRatio = Get-ArrayValue $scenario.DARatio 9 $preFade
    $propertyRatio = Get-ArrayValue $scenario.PropertyCapexRatio 9 $preFade
    $softwareRatio = Get-ArrayValue $scenario.SoftwareRatio 9 $preFade
    $taxRate = Get-ArrayValue $scenario.TaxRate 9 $preFade
    $da = $terminalRevenue * $daRatio
    $propertyCapex = $terminalRevenue * $propertyRatio
    $software = $terminalRevenue * $softwareRatio
    $wcInvestment = D '0'
    $netInvestment = $propertyCapex + $software - $da + $wcInvestment
    $financingShare = if ($useBorrowing) { $L } else { D '0' }
    $netBorrowing = $financingShare * $netInvestment
    $interest = $last.DebtEnd * $terminalInterestRate
    $ebit = $terminalEbitda - $da
    $pretax = $ebit - $interest
    $tax = if ($pretax -gt (D '0')) { $pretax * $taxRate } else { D '0' }
    $netIncome = $pretax - $tax
    $ownerCash = $netIncome + $da - $propertyCapex - $software - $wcInvestment + $netBorrowing
    $nopat = $ebit * ((D '1') - $taxRate)
    $reinvestmentRate = if ($nopat -ne (D '0')) { $netInvestment / $nopat } else { D '0' }
    $impliedReturn = if ($reinvestmentRate -ne (D '0')) { $g / $reinvestmentRate } else { D '0' }
    $balanceSheetReturn = if ($netInvestment -ne (D '0')) { ($nopat - $last.NOPAT) / $netInvestment } else { D '0' }
    return [pscustomobject]@{
        Revenue=$terminalRevenue; AdjustedEBITDA=$terminalEbitda; AdjustedEBITDAMargin=$terminalEbitda/$terminalRevenue
        DA=$da; EBIT=$ebit; OperatingMargin=$ebit/$terminalRevenue; Interest=$interest; TaxRate=$taxRate
        NetIncome=$netIncome; PropertyCapex=$propertyCapex; Software=$software; WCInvestment=$wcInvestment
        NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
        ReinvestmentRate=$reinvestmentRate; ImpliedReturn=$impliedReturn; BalanceSheetReturn=$balanceSheetReturn
    }
}

function Value-Schedule($scenario, $schedule, $terminal, [decimal]$discountRate) {
    $factor = D '1'
    $pvCash = D '0'
    $limit = if ($scenario.ID -eq 'O5') { 3 } else { 10 }
    for ($i=0; $i -lt $limit; $i++) {
        $factor = $factor * ((D '1') + $discountRate)
        $pvCash += [decimal]$schedule[$i].OwnerCash / $factor
    }
    $pvTerminal = D '0'
    $terminalValue = D '0'
    if ($scenario.ID -ne 'O5') {
        $terminalValue = [decimal]$terminal.OwnerCash / ($discountRate - [decimal]$scenario.TerminalGrowth)
        $pvTerminal = $terminalValue / $factor
    }
    # O5 has zero common recovery at the period-4 restructuring event; only periods 1-3 are receipts.
    $equityValue = $pvCash + $pvTerminal + $excessAssets
    $unfloored = $equityValue / $shares
    $reported = if ($unfloored -lt (D '0')) { D '0' } else { $unfloored }
    return [pscustomobject]@{ PVCash=$pvCash; TerminalValue=$terminalValue; PVTerminal=$pvTerminal; EquityValue=$equityValue; UnflooredPerShare=$unfloored; PerShare=$reported }
}

$results = @{}
$probabilitySum = D '0'
foreach ($scenario in $scenarios) {
    $probabilitySum += [decimal]$scenario.Probability
    $schedule = Build-Schedule $scenario $true $false
    $terminal = Get-Terminal $scenario $schedule $true $false
    $value = Value-Schedule $scenario $schedule $terminal $r
    $noBorrowSchedule = Build-Schedule $scenario $false $false
    $noBorrowTerminal = Get-Terminal $scenario $noBorrowSchedule $false $false
    $noBorrowValue = Value-Schedule $scenario $noBorrowSchedule $noBorrowTerminal $r
    $preFadeSchedule = Build-Schedule $scenario $true $true
    $preFadeTerminal = Get-Terminal $scenario $preFadeSchedule $true $true
    $preFadeValue = Value-Schedule $scenario $preFadeSchedule $preFadeTerminal $r
    $lowRateValue = Value-Schedule $scenario $schedule $terminal ($r - (D '0.01'))
    $highRateValue = Value-Schedule $scenario $schedule $terminal ($r + (D '0.01'))
    $results[$scenario.ID] = [pscustomobject]@{
        Scenario=$scenario; Schedule=$schedule; Terminal=$terminal; Value=$value
        NoBorrowSchedule=$noBorrowSchedule; NoBorrowValue=$noBorrowValue
        PreFadeValue=$preFadeValue; LowRateValue=$lowRateValue; HighRateValue=$highRateValue
    }
}
if ($probabilitySum -ne (D '1')) { throw "Outcome probabilities sum to $probabilitySum, not 1." }

# Output all calculations in compact, reproducible tables.
"DECIMAL TEST: 2 + 3 = $decimalTest"
"CONSTANTS"
"Treasury10Y=$(P $treasury10Y 2)% ERP=$(P $impliedErp 2)% r=$(P $r 2)% Shares=$(F $shares 1)m ExcessAssets=$(F $excessAssets 1)m"
"OperatingLiabilities=$(F $operatingLiabilities 1) InvestedCapital=$(F $openingInvestedCapital 1) Debt=$(F $openingDebt 1) L=$(P $L 4)%"

foreach ($scenario in $scenarios) {
    $result = $results[$scenario.ID]
    "`n$($scenario.ID) $($scenario.Name) SCHEDULE"
    "P|End|IndexRev|AnalyticsRev|SCRev|PrivateRev|Revenue|AdjEBITDA|EBIT|OpMargin%|DebtOpen|Interest|Pretax|Tax|NetIncome|D&A|PropCapex|Software|WC|NetInvest|NetBorrow|OwnerCash|OwnerMargin%|ICEnd|DebtEnd|OpEquityEnd|DiscountFactor|PVOwnerCash"
    $discountDenominator = D '1'
    foreach ($x in $result.Schedule) {
        $discountDenominator = $discountDenominator * ((D '1') + $r)
        $discountFactor = (D '1') / $discountDenominator
        $pvOwnerCash = $x.OwnerCash * $discountFactor
        "$($x.Period)|$($x.EndDate)|$(F $x.IndexRevenue)|$(F $x.AnalyticsRevenue)|$(F $x.SCRevenue)|$(F $x.PrivateRevenue)|$(F $x.Revenue)|$(F $x.AdjustedEBITDA)|$(F $x.EBIT)|$(P $x.OperatingMargin)|$(F $x.DebtOpen)|$(F $x.Interest)|$(F $x.Pretax)|$(F $x.Tax)|$(F $x.NetIncome)|$(F $x.DA)|$(F $x.PropertyCapex)|$(F $x.Software)|$(F $x.WCInvestment)|$(F $x.NetInvestment)|$(F $x.NetBorrowing)|$(F $x.OwnerCash)|$(P $x.OwnerCashMargin)|$(F $x.InvestedCapitalEnd)|$(F $x.DebtEnd)|$(F $x.OperatingEquityEnd)|$(F $discountFactor 6)|$(F $pvOwnerCash)"
    }
    if ($scenario.ID -ne 'O5') {
        $t = $result.Terminal
        "TERMINAL|Revenue=$(F $t.Revenue)|AdjEBITDAMargin=$(P $t.AdjustedEBITDAMargin)%|OpMargin=$(P $t.OperatingMargin)%|NI=$(F $t.NetIncome)|DA=$(F $t.DA)|PropCapex=$(F $t.PropertyCapex)|Software=$(F $t.Software)|WC=$(F $t.WCInvestment)|NetInvest=$(F $t.NetInvestment)|NetBorrow=$(F $t.NetBorrowing)|OwnerCash=$(F $t.OwnerCash)|ReinvestRate=$(P $t.ReinvestmentRate)%|ImpliedReturn=$(P $t.ImpliedReturn)%|BSReturn=$(P $t.BalanceSheetReturn)%"
    } else {
        $event = $result.Schedule[3]
        "RESTRUCTURING EVENT|Period=4|Revenue=$(F $event.Revenue)|AdjEBITDA=$(F $event.AdjustedEBITDA)|DebtOpen=$(F $event.DebtOpen)|Debt/AdjEBITDA=$(F ($event.DebtOpen/$event.AdjustedEBITDA) 2)x|CommonRecovery=0.0"
    }
    $v = $result.Value
    "VALUE|PVCash=$(F $v.PVCash)|TerminalValue=$(F $v.TerminalValue)|PVTerminal=$(F $v.PVTerminal)|Excess=$(F $excessAssets)|Equity=$(F $v.EquityValue)|PerShare=$(F $v.PerShare 2)|NoBorrow=$(F $result.NoBorrowValue.PerShare 2)|PreFade=$(F $result.PreFadeValue.PerShare 2)|Rate-100bp=$(F $result.LowRateValue.PerShare 2)|Rate+100bp=$(F $result.HighRateValue.PerShare 2)"
}

$weighted = D '0'
$weightedNoBorrow = D '0'
foreach ($scenario in $scenarios) {
    $weighted += [decimal]$scenario.Probability * [decimal]$results[$scenario.ID].Value.PerShare
    $weightedNoBorrow += [decimal]$scenario.Probability * [decimal]$results[$scenario.ID].NoBorrowValue.PerShare
}
"`nOUTCOME TABLE"
"ID|Name|Probability%|PerShare|WeightedContribution"
foreach ($scenario in $scenarios) {
    $value = [decimal]$results[$scenario.ID].Value.PerShare
    "$($scenario.ID)|$($scenario.Name)|$(P $scenario.Probability)%|$(F $value 2)|$(F ($scenario.Probability*$value) 2)"
}
"Weighted scenario value=$(F $weighted 2); weighted no-net-borrow value=$(F $weightedNoBorrow 2)"
"Probability sum=$(F $probabilitySum 9)"

"`nPERIOD 1 COMPARISON"
"ID|Revenue|RevenueVsQ3RunRate%|OpMargin%|CombinedCapex|CapexVsGuidanceMid%|CapexVsQ3RunRate%|DA|DAVsGuidanceMid%|DAVsQ3RunRate%|TaxRate%"
$q3RevenueRunRate = D '3568.0'
$q3OperatingMargin = D '0.563'
$q3CapexRunRate = D '202.8'
$q3DARunRate = D '206.8'
$capexGuidanceMid = D '165.0'
$daGuidanceMid = D '200.0'
foreach ($scenario in $scenarios) {
    $x = $results[$scenario.ID].Schedule[0]
    $combinedCapex = $x.PropertyCapex + $x.Software
    "$($scenario.ID)|$(F $x.Revenue)|$(P (($x.Revenue/$q3RevenueRunRate)-(D '1')))%|$(P $x.OperatingMargin)%|$(F $combinedCapex)|$(P (($combinedCapex/$capexGuidanceMid)-(D '1')))%|$(P (($combinedCapex/$q3CapexRunRate)-(D '1')))%|$(F $x.DA)|$(P (($x.DA/$daGuidanceMid)-(D '1')))%|$(P (($x.DA/$q3DARunRate)-(D '1')))%|$(P $x.TaxRate)%"
}

# Historical accounting ROIC comparator: normalized TTM EBIT times the terminal tax rate / opening IC.
$ttmEbit = (D '1713.567') + (D '1446.5') - (D '1249.9')
$historicalNopat = $ttmEbit * ((D '1') - (D '0.205'))
$historicalRoic = $historicalNopat / $openingInvestedCapital
"Historical comparator: TTM EBIT=$(F $ttmEbit 3), NOPAT@20.5%=$(F $historicalNopat 3), accounting ROIC=$(P $historicalRoic 2)%"
