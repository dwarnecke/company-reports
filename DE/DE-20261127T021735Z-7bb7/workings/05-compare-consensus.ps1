# Deere & Company outside-consensus comparison
# All monetary figures are USD millions except per-share amounts.
# All calculations use [decimal]. The prior model is reused rather than retyped.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D {
    param([Parameter(Mandatory = $true)][string]$Value)
    return [decimal]::Parse($Value, [System.Globalization.CultureInfo]::InvariantCulture)
}

function Fmt {
    param([decimal]$Value, [int]$Places = 1)
    return [decimal]::Round($Value, $Places).ToString("N$Places", [System.Globalization.CultureInfo]::InvariantCulture)
}

# -------------------- Inputs --------------------
$modelScript = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$runShares = D '270.6'
$daysCurrentFiscalYear = D '340'
$daysNextFiscalYear = D '25'
$daysInYear = D '365'

# MarketScreener consensus snapshot retrieved 2026-11-26.
# Revenue is equipment-operations net sales, not consolidated net sales and revenues.
$consensusFy2027NetSales = D '43938'
$consensusFy2028NetSales = D '48152'
$consensusFy2027NetIncome = D '5341'
$consensusFy2028NetIncome = D '6956'

# The source does not publish FY2029 net sales or net income. For the first
# 25 days of FY2029 in period 2, hold the FY2028 daily run rate unchanged.
$consensusFy2029NetSalesRunRate = $consensusFy2028NetSales
$consensusFy2029NetIncomeRunRate = $consensusFy2028NetIncome

# Deere's FY2027 pension-settlement charge is $250m-$400m pretax. Use its
# midpoint only for the basis bridge; the range is printed as a limitation.
$pensionChargePretaxLow = D '250'
$pensionChargePretaxHigh = D '400'
$pensionChargePretaxMid = D '325'
$modelTaxRate = D '0.24'

# -------------------- Known calculation --------------------
# A 50/50 blend of 100 and 200 must equal 150.
$knownBlend = ((D '100') * (D '0.5')) + ((D '200') * (D '0.5'))
if ($knownBlend -ne (D '150')) {
    throw 'Known decimal blend calculation failed.'
}

# Dot-source the corrected model while suppressing its printed schedules.
# This leaves $results and the scenario rows available in this script scope.
$null = . $modelScript

function Get-ModelPeriod {
    param([int]$PeriodIndex)

    $rows = @()
    foreach ($result in $results) {
        $row = $result.Model.Rows[$PeriodIndex]
        $equipmentNetSales = $row.PPARevenue + $row.SATRevenue + $row.CFRevenue
        $rows += [pscustomobject]@{
            ID = $result.Scenario.ID
            Probability = $result.Scenario.Probability
            EquipmentNetSales = $equipmentNetSales
            TotalRevenue = $row.TotalRevenue
            NetIncome = $row.NetIncome
            EPS = $row.NetIncome / $runShares
        }
    }
    return $rows
}

function Get-WeightedModelPeriod {
    param([object[]]$Rows)

    $equipmentNetSales = D '0'
    $totalRevenue = D '0'
    $netIncome = D '0'
    foreach ($row in $Rows) {
        $equipmentNetSales += $row.Probability * $row.EquipmentNetSales
        $totalRevenue += $row.Probability * $row.TotalRevenue
        $netIncome += $row.Probability * $row.NetIncome
    }
    # O5 has a 2% probability and zero going-concern revenue/net income.
    return [pscustomobject]@{
        EquipmentNetSales = $equipmentNetSales
        TotalRevenue = $totalRevenue
        NetIncome = $netIncome
        EPS = $netIncome / $runShares
    }
}

function Get-RebasedConsensus {
    param(
        [decimal]$CurrentNetSales,
        [decimal]$NextNetSales,
        [decimal]$CurrentNetIncome,
        [decimal]$NextNetIncome
    )

    $netSales = (($CurrentNetSales * $daysCurrentFiscalYear) + ($NextNetSales * $daysNextFiscalYear)) / $daysInYear
    $netIncome = (($CurrentNetIncome * $daysCurrentFiscalYear) + ($NextNetIncome * $daysNextFiscalYear)) / $daysInYear
    return [pscustomobject]@{
        EquipmentNetSales = $netSales
        NetIncome = $netIncome
        EPS = $netIncome / $runShares
    }
}

$modelP1Rows = Get-ModelPeriod -PeriodIndex 0
$modelP2Rows = Get-ModelPeriod -PeriodIndex 1
$weightedP1 = Get-WeightedModelPeriod -Rows $modelP1Rows
$weightedP2 = Get-WeightedModelPeriod -Rows $modelP2Rows
$o2P1 = $modelP1Rows | Where-Object ID -eq 'O2'
$o2P2 = $modelP2Rows | Where-Object ID -eq 'O2'

$consensusP1 = Get-RebasedConsensus `
    -CurrentNetSales $consensusFy2027NetSales `
    -NextNetSales $consensusFy2028NetSales `
    -CurrentNetIncome $consensusFy2027NetIncome `
    -NextNetIncome $consensusFy2028NetIncome
$consensusP2 = Get-RebasedConsensus `
    -CurrentNetSales $consensusFy2028NetSales `
    -NextNetSales $consensusFy2029NetSalesRunRate `
    -CurrentNetIncome $consensusFy2028NetIncome `
    -NextNetIncome $consensusFy2029NetIncomeRunRate

function Get-GapBridge {
    param(
        [Parameter(Mandatory = $true)]$Consensus,
        [Parameter(Mandatory = $true)]$O2,
        [Parameter(Mandatory = $true)][decimal]$Basis
    )

    $gap = $Consensus.NetIncome - $O2.NetIncome
    $o2NetMargin = $O2.NetIncome / $O2.TotalRevenue
    $scale = ($Consensus.EquipmentNetSales - $O2.EquipmentNetSales) * $o2NetMargin
    $margin = $gap - $Basis - $scale
    $sumCheck = $Basis + $scale + $margin - $gap
    if ($sumCheck -ne (D '0')) {
        throw 'Gap components do not add to the net-income gap.'
    }
    return [pscustomobject]@{
        Gap = $gap
        Basis = $Basis
        Scale = $scale
        Margin = $margin
        O2NetMargin = $o2NetMargin
    }
}

# MarketScreener labels the series net income. Treat it as reported GAAP for the
# mechanical bridge; the negative sign captures the charge included by consensus
# but excluded from the model's normalized income. The source does not disclose
# its estimate normalization, so the final report flags this classification.
$afterTaxPensionMid = $pensionChargePretaxMid * ((D '1') - $modelTaxRate)
$afterTaxPensionLow = $pensionChargePretaxLow * ((D '1') - $modelTaxRate)
$afterTaxPensionHigh = $pensionChargePretaxHigh * ((D '1') - $modelTaxRate)
$p1PensionBasis = -($afterTaxPensionMid * $daysCurrentFiscalYear / $daysInYear)
$p1PensionBasisLow = -($afterTaxPensionLow * $daysCurrentFiscalYear / $daysInYear)
$p1PensionBasisHigh = -($afterTaxPensionHigh * $daysCurrentFiscalYear / $daysInYear)

$gapP1 = Get-GapBridge -Consensus $consensusP1 -O2 $o2P1 -Basis $p1PensionBasis
$gapP2 = Get-GapBridge -Consensus $consensusP2 -O2 $o2P2 -Basis (D '0')

Write-Output "KNOWN|blend=$(Fmt $knownBlend 1)"
Write-Output "CONSENSUS|P1|netSales=$(Fmt $consensusP1.EquipmentNetSales 1)|netIncome=$(Fmt $consensusP1.NetIncome 1)|EPS=$(Fmt $consensusP1.EPS 2)"
Write-Output "MODEL|P1|O2|netSales=$(Fmt $o2P1.EquipmentNetSales 1)|totalRevenue=$(Fmt $o2P1.TotalRevenue 1)|netIncome=$(Fmt $o2P1.NetIncome 1)|EPS=$(Fmt $o2P1.EPS 2)"
Write-Output "MODEL|P1|weighted|netSales=$(Fmt $weightedP1.EquipmentNetSales 1)|totalRevenue=$(Fmt $weightedP1.TotalRevenue 1)|netIncome=$(Fmt $weightedP1.NetIncome 1)|EPS=$(Fmt $weightedP1.EPS 2)"
Write-Output "GAP|P1|gap=$(Fmt $gapP1.Gap 1)|basis=$(Fmt $gapP1.Basis 1)|scale=$(Fmt $gapP1.Scale 1)|margin=$(Fmt $gapP1.Margin 1)|o2NetMargin=$(Fmt ($gapP1.O2NetMargin*(D '100')) 2)%|basisRange=$(Fmt $p1PensionBasisHigh 1)_to_$(Fmt $p1PensionBasisLow 1)"
Write-Output "CONSENSUS|P2|netSales=$(Fmt $consensusP2.EquipmentNetSales 1)|netIncome=$(Fmt $consensusP2.NetIncome 1)|EPS=$(Fmt $consensusP2.EPS 2)"
Write-Output "MODEL|P2|O2|netSales=$(Fmt $o2P2.EquipmentNetSales 1)|totalRevenue=$(Fmt $o2P2.TotalRevenue 1)|netIncome=$(Fmt $o2P2.NetIncome 1)|EPS=$(Fmt $o2P2.EPS 2)"
Write-Output "MODEL|P2|weighted|netSales=$(Fmt $weightedP2.EquipmentNetSales 1)|totalRevenue=$(Fmt $weightedP2.TotalRevenue 1)|netIncome=$(Fmt $weightedP2.NetIncome 1)|EPS=$(Fmt $weightedP2.EPS 2)"
Write-Output "GAP|P2|gap=$(Fmt $gapP2.Gap 1)|basis=$(Fmt $gapP2.Basis 1)|scale=$(Fmt $gapP2.Scale 1)|margin=$(Fmt $gapP2.Margin 1)|o2NetMargin=$(Fmt ($gapP2.O2NetMargin*(D '100')) 2)%"
