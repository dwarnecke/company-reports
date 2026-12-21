# Market return judgment set before accessing the December 16 close.
$operatingAssetReturn=[decimal]0.070
$parentDebtRate=[decimal]0.056
$cashTax=[decimal]0.235
$financingDebt=[decimal]26.422
$investedCapital=[decimal]47.397
function Get-EquityReturn([decimal]$operatingReturn,[decimal]$afterTaxDebtCost,[decimal]$debtShare){
    ($operatingReturn-$afterTaxDebtCost*$debtShare)/(1-$debtShare)
}
if((Get-EquityReturn 0.07 0.04 0.5) -ne [decimal]0.10){throw 'Capital-weighting check failed'}
$afterTaxDebt=$parentDebtRate*(1-$cashTax)
$debtShare=$financingDebt/$investedCapital
$requiredEquityReturn=Get-EquityReturn $operatingAssetReturn $afterTaxDebt $debtShare
$marketRate=[decimal]::Round($requiredEquityReturn*200,0,[MidpointRounding]::AwayFromZero)/200
"Operating-asset return judgment: $operatingAssetReturn. After-tax debt cost: $afterTaxDebt. Debt share: $debtShare. Implied equity return: $requiredEquityReturn. Rounded market rate: $marketRate."
