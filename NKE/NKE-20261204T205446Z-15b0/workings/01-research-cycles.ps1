$ErrorActionPreference = 'Stop'

# Fiscal statement inputs in USD millions: FY2021, FY2023 and FY2026 Forms 10-K.
$cases = [ordered]@{
    'Pandemic closures' = @{
        Revenue = @(39117, 37403, 44538)
        GrossProfit = @(17474, 16241, 19962)
        SellingAndAdmin = @(12702, 13126, 13025)
        Capex = @(1119, 1086, 695)
        Inventory = @(5622, 7367, 6854)
    }
    'Inventory correction' = @{
        Revenue = @(46710, 51217, 51362)
        GrossProfit = @(21479, 22292, 22887)
        SellingAndAdmin = @(14804, 16377, 16576)
        Capex = @(758, 969, 812)
        Inventory = @(8420, 8454, 7519)
    }
}

if (([decimal]110 / [decimal]1.1) -ne [decimal]100) {
    throw 'Decimal arithmetic check failed.'
}

foreach ($cycle in $cases.Keys) {
    $values = $cases[$cycle]
    $margins = for ($i = 0; $i -lt $values.Revenue.Count; $i++) {
        [decimal]100 * ([decimal]$values.GrossProfit[$i] - [decimal]$values.SellingAndAdmin[$i]) / [decimal]$values.Revenue[$i]
    }
    [pscustomobject]@{
        Cycle = $cycle
        NikeRevenueChangePct = [decimal]::Round(100 * ([decimal]$values.Revenue[1] / [decimal]$values.Revenue[0] - 1), 2)
        PeakOperatingMarginPct = [decimal]::Round($margins[0], 2)
        TroughOperatingMarginPct = [decimal]::Round($margins[1], 2)
        OperatingMarginDeclinePoints = [decimal]::Round($margins[0] - $margins[1], 2)
        AverageThroughFirstMarketRecoveryPct = [decimal]::Round(($margins[0] + $margins[1] + $margins[2]) / 3, 2)
        NikeCapexChangePct = [decimal]::Round(100 * ([decimal]$values.Capex[1] / [decimal]$values.Capex[0] - 1), 2)
        NikeInventoryChangePct = [decimal]::Round(100 * ([decimal]$values.Inventory[1] / [decimal]$values.Inventory[0] - 1), 2)
    }
}
