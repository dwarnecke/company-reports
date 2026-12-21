[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$FY26ProForma = [decimal]42.105341159161668747542758202
$TTM = [decimal]38.523
$RetailMarket10 = [decimal]2440
$OperatingOpeningIC = [decimal]9.401081887644048236429091105
$FieldTolerance = [decimal]0.00000001
$Targets = [ordered]@{ A = @(75,125); B = @(89,158); C = @(63,87); D = @(68,108) }
$History = @(
    @{Year=2023; CashTax=651; EBT=1553},
    @{Year=2024; CashTax=1052; EBT=2432},
    @{Year=2025; CashTax=1013; EBT=2842}
)

function Assert-Close([decimal]$actual,[decimal]$expected,[string]$label) {
    if ([Math]::Abs($actual - $expected) -gt $FieldTolerance) {
        throw "$label is $actual, expected $expected."
    }
}

function Get-Cagr([decimal]$end,[decimal]$start,[int]$periods) {
    $lower = [decimal]0
    $upper = [decimal]1
    for ($iteration = 0; $iteration -lt 40; $iteration++) {
        $middle = ($lower + $upper) / 2
        $ending = $start
        for ($period = 0; $period -lt $periods; $period++) {
            $ending *= 1 + $middle
        }
        if ($ending -lt $end) { $lower = $middle } else { $upper = $middle }
    }
    ($lower + $upper) / 2
}

Assert-Close (Get-Cagr 121 100 2) ([decimal]0.10) 'Known two-year CAGR'
Get-Date -Format yyyy-MM-dd
$SizeChecks = foreach ($id in $Targets.Keys) {
    $rows = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$id-schedule.csv"))
    if ($rows.Count -ne 10) { throw "$id has $($rows.Count) periods." }
    $priorIC = $OperatingOpeningIC
    foreach ($row in $rows) {
        Assert-Close ([decimal]$row.BalanceAssets) ([decimal]$row.BalanceLiabs + [decimal]$row.BalanceEquity) "$id balances"
        $expectedFCF = [decimal]$row.NI + [decimal]$row.DandA - [decimal]$row.Capex -
            [decimal]$row.WorkingInvestment - [decimal]$row.CreditInvestment - [decimal]$row.OtherInvestment +
            [decimal]$row.NetBorrowing - [decimal]$row.Claims
        Assert-Close ([decimal]$row.OwnerCF) $expectedFCF "$id owner cash flow"
        $closingIC = [decimal]$row.BalanceIC
        Assert-Close ($closingIC - $priorIC) ([decimal]$row.NetInvestment + [decimal]$row.Claims) "$id capital roll"
        $priorIC = $closingIC
        foreach ($stream in @('Commerce','Fintech','Revenue')) {
            $total = [decimal]0
            foreach ($country in @('BR','MX','AR','Other')) {
                $total += [decimal]$row."$country$stream"
            }
            Assert-Close ([decimal]$row.$stream) $total "$id country $stream"
        }
    }
    $p5 = $rows[4]
    $p10 = $rows[9]
    $gap5 = [decimal]$p5.Revenue / $Targets[$id][0] - 1
    $gap10 = [decimal]$p10.Revenue / $Targets[$id][1] - 1
    if ([Math]::Abs($gap5) -gt [decimal]0.25 -or [Math]::Abs($gap10) -gt [decimal]0.25) {
        throw "$id falls outside the research size tolerance."
    }
    [pscustomobject]@{
        ID=$id; Sales5='{0:F2}' -f [decimal]$p5.Revenue; Sales10='{0:F2}' -f [decimal]$p10.Revenue
        AnchorGap5='{0:P2}' -f $gap5; AnchorGap10='{0:P2}' -f $gap10
        CAGR5='{0:P2}' -f (Get-Cagr ([decimal]$p5.Revenue) $FY26ProForma 5)
        CAGR10='{0:P2}' -f (Get-Cagr ([decimal]$p10.Revenue) $FY26ProForma 10)
        TTMto10='{0:P2}' -f (Get-Cagr ([decimal]$p10.Revenue) $TTM 10)
        MarketShare10='{0:P2}' -f ([decimal]$p10.GMV / $RetailMarket10)
        CommerceGMV10='{0:P2}' -f ([decimal]$p10.Commerce / [decimal]$p10.GMV)
        CapexSales10='{0:P2}' -f ([decimal]$p10.Capex / [decimal]$p10.Revenue)
        ParcelCost10='{0:F2}' -f ([decimal]$p10.ShippingCost / [decimal]$p10.Parcels)
        CashInterestCover10='{0:F1}' -f ([decimal]$p10.EBIT / [decimal]$p10.Interest)
    }
}
$SizeChecks | Format-Table -AutoSize
$CashTax = foreach ($year in $History) {
    '{0} cash tax / accounting pretax income = {1:P2}' -f $year.Year, ([decimal]$year.CashTax/$year.EBT)
}
$CashTax
'40 annual balance, geography and owner cash flow reconciliations passed.'
