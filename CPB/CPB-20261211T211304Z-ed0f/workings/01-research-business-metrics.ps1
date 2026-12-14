Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# FY26 reportable segments, in USD millions.
$segments = @(
    [pscustomobject]@{ Segment = 'Meals & Beverages'; Sales = 5928; CostOfSales = 4163; Earnings = 943 }
    [pscustomobject]@{ Segment = 'Snacks'; Sales = 3816; CostOfSales = 2795; Earnings = 386 }
)
# BEA real and nominal personal consumption expenditures, USD billions.
$realFood = @{ y2007 = [decimal]'869.689'; y2009 = [decimal]'849.254'; y2021 = [decimal]'1194.051'; y2023 = [decimal]'1147.588' }
$nominalFood = @{ y2008 = [decimal]'769.085'; y2009 = [decimal]'772.930'; y2019 = [decimal]'1083.239'; y2020 = [decimal]'1201.722' }
# BLS food manufacturing nominal sectoral output, USD millions.
$nominalFactory = @{ y2008 = [decimal]'539894.724'; y2009 = [decimal]'520511.024' }
$adjustedEbit = @{ y2024 = [decimal]1454; y2026 = [decimal]1181 }

function Get-PercentChange([decimal]$Start, [decimal]$End) {
    [decimal]::Round((($End / $Start) - [decimal]1) * [decimal]100, 2)
}

if ((Get-PercentChange 100 110) -ne [decimal]10) { throw 'Percent change check failed' }
foreach ($segment in $segments) {
    [pscustomobject]@{
        Segment = $segment.Segment
        GrossProfitCentsPerRevenueDollar = [decimal]::Round((1 - [decimal]$segment.CostOfSales / [decimal]$segment.Sales) * 100, 1)
        OperatingProfitCentsPerRevenueDollar = [decimal]::Round(([decimal]$segment.Earnings / [decimal]$segment.Sales) * 100, 1)
    }
}
[pscustomobject]@{
    RealHomeFood2007to2009 = Get-PercentChange $realFood.y2007 $realFood.y2009
    RealHomeFood2021to2023 = Get-PercentChange $realFood.y2021 $realFood.y2023
    NominalHomeFood2008to2009 = Get-PercentChange $nominalFood.y2008 $nominalFood.y2009
    NominalHomeFood2019to2020 = Get-PercentChange $nominalFood.y2019 $nominalFood.y2020
    NominalFactoryFood2008to2009 = Get-PercentChange $nominalFactory.y2008 $nominalFactory.y2009
    AdjustedEbitChangeFY24toFY26 = Get-PercentChange $adjustedEbit.y2024 $adjustedEbit.y2026
} | Format-List

