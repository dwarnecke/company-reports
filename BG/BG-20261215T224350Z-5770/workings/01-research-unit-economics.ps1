$ErrorActionPreference = 'Stop'
# Fiscal 2025 external sales, segment COGS, and the operating volume proxy in million tonnes.
$unitInputs = [ordered]@{
    'Soybeans' = [decimal[]](36313,34548,41.013,20.489)
    'Softseeds' = [decimal[]](11252,10575,10.751,2.763)
    'Tropical oils and specialty ingredients' = [decimal[]](4633,4256,2.467,0)
    'Grain and milling' = [decimal[]](18128,17520,67.166,0)
}
$ldcSales = [decimal[]](50.6,50.6,53.2)
$ldcVolumeMultipliers = [decimal[]](1.174,1.106)
$ltDebtFairValue = [decimal]16687
$cash = [decimal]524
$covenantCommitment = [decimal]8515
$commercialPaper = [decimal]2073
$debtDueWithinYear = [decimal]7802
$viterra = [decimal[]](5340,1880,3554,-157,1143)
$ttmInventoriesCash = [decimal]700+3559-799
$recentIncome = [decimal]2411
$recentSales = [decimal]93468

if ([decimal]::Round(([decimal]110 / 100 - 1), 5) -ne [decimal]0.1) { throw 'Known calculation failed.' }
foreach ($name in $unitInputs.Keys) {
    $item = $unitInputs[$name]
    $volume = $item[2]+$item[3]
    '{0} sales/tonne = {1:N0}; COGS/tonne = {2:N0}; gross profit/tonne = {3:N0}' -f $name, ($item[0]/$volume), ($item[1]/$volume), (($item[0]-$item[1])/$volume)
}
'LDC implied price-mix 2024/2025 = {0:P1}/{1:P1}' -f ($ldcSales[1]/$ldcSales[0]/$ldcVolumeMultipliers[0]-1), ($ldcSales[2]/$ldcSales[1]/$ldcVolumeMultipliers[1]-1)
'Reported debt fair value less cash = {0:N0}; commitments net of same-day CP reserve = {1:N0}' -f ($ltDebtFairValue-$cash), ($covenantCommitment-$commercialPaper)
'Cash and unused revolvers above all debt due within one year = {0:N0}' -f ($cash+$covenantCommitment-$debtDueWithinYear)
'Purchase accounting total = {0:N0}' -f ($viterra[0]+$viterra[1]+$viterra[2]+$viterra[3])
'TTM inventory WC use = {0:N0}; core operating margin = {1:P2}' -f $ttmInventoriesCash, ($recentIncome/$recentSales)

