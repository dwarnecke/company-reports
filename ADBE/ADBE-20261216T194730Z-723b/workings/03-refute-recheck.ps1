[CmdletBinding()]
param()
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$ids = @('A','B','C')
$comparisons = @{
    Creative='Creative'; Productivity='Productivity'; CXO='CXO'; Legacy='Legacy'; Sales='Revenue'
    RD='RD'; SM='Sales'; GA='GA'; Interest='Interest'; Tax='Tax'; CashTax='CashTax'; AI='AIMeter'
    Delivery='Delivery'; SeparateAmort='SeparateAmortization'; SBC='SBCIncluded'; EBIT='EBIT'; NI='NetIncome'
    DA='DA'; Capex='Capex'; WC='WCInvestment'; Other='OtherInvestment'; NetInvestment='NetInvestment'
    Borrowing='NetBorrowing'; OwnerCash='OwnerCash'; Discount='DiscountDenominator'; PV='PV'
    OperatingCash='OperatingCash'; Receivables='Receivables'; Prepaid='Prepaid'; PPE='Ppe'; Intangibles='IntangiblesAndOther'
    OtherAssets='OtherFixedAssets'; Assets='OperatingAssets'; OpLiab='OperatingLiabilities'; Debt='Debt'; Equity='OperatingEquity'
}
[decimal]$tolerance = 0.000000001
[decimal]$worst = 0
foreach ($id in $ids) {
    $old = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-final-$id.csv"))
    $audit = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-replay-$id.csv"))
    if ($old.Count -ne 10 -or $audit.Count -ne 10) { throw 'Expected 10 annual rows.' }
    foreach ($i in 0..9) {
        if ($old[$i].End -cne $audit[$i].End -or $old[$i].Period -cne $audit[$i].P) { throw "Period mismatch $id $i" }
        foreach ($field in $comparisons.GetEnumerator()) {
            [decimal]$dif = [math]::Abs([decimal]$old[$i].($field.Value) - [decimal]$audit[$i].($field.Key))
            $worst = [math]::Max($dif,$worst)
            if ($dif -gt $tolerance) { throw "Original $($field.Key) mismatch $id $i." }
        }
    }
}
"Compared $($comparisons.Count * 30) figures across original annual schedules. Maximum difference $worst USD bn or factor units."
