$ErrorActionPreference = 'Stop'
# Dollar figures are USD millions. Sources: FY26 10-K and Q3 FY27 8-K Exhibit 99.1.
# Columns: FY26, FY25, FY24, nine months FY27, nine months FY26.
$series = [ordered]@{
    Revenue = @(215938,130497,60922,293681,147811)
    OperatingIncome = @(130387,81453,32972,194791,86088)
    NetIncome = @(120067,72880,29760,183297,77107)
    DA = @(2843,1864,1508,3378,2031)
    Capex = @(6042,3236,1069,8856,4758)
    CapexPrincipal = @(101,129,74,147,97)
    SBC = @(6386,4737,3549,6042,4753)
    OperatingCashFlow = @(102718,64089,28090,122675,66530)
    AcquisitionsAndQuarterlyOther = @(1535,1007,83,3031,1370)
    GroqInvestingCash = @(13000,0,0,0,0)
    GroqFinancingCash = @(0,0,0,2944,0)
    AccountsReceivable = @(-15399,-13063,-6172,-42642,-10325)
    Inventory = @(-11324,-4781,-98,-18352,-9703)
    PrepaidsAndOtherAssets = @(577,-395,-1522,-7846,857)
    Payables = @(3096,3357,1531,8550,2032)
    AccruedAndOtherCurrentLiabilities = @(5257,4278,2025,9666,4204)
    OtherLongTermLiabilities = @(1844,1221,514,3867,1311)
    EquityGains = @(8918,1030,238,25474,3426)
    ExpensedRD = @(18497,12914,8675,20829,12985)
}
if ((([decimal]12 + [decimal]9 - [decimal]7) / [decimal]2) -ne [decimal]7) { throw 'Arithmetic check failed.' }
'Known calculation: (12 + 9 - 7) / 2 = 7'
function Show-Series {
    param([string]$Name, [decimal[]]$Values)
    $trailing = $Values[0] + $Values[3] - $Values[4]
    "$Name | $trailing | $($Values -join ' | ')"
}
$workingCapital = for ($column = 0; $column -lt 5; $column++) {
    -([decimal]$series.AccountsReceivable[$column] + [decimal]$series.Inventory[$column] +
        [decimal]$series.PrepaidsAndOtherAssets[$column] + [decimal]$series.Payables[$column] +
        [decimal]$series.AccruedAndOtherCurrentLiabilities[$column])
}
'Line | TTM | FY26 | FY25 | FY24 | 9M FY27 | 9M FY26'
foreach ($name in $series.Keys) { Show-Series $name $series[$name] }
Show-Series 'WorkingCapitalInvestment' $workingCapital
