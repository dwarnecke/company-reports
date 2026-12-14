# USD thousands; the 2008 Form 10-K source values in dollars are scaled to thousands.
# Legacy working capital includes AR, inventory, prepays, trade payables, accruals and other current liabilities.
$history = @(
    [pscustomobject]@{FY=2007; Sales=269942; EBIT=51551; Net=30842; DA=8291; SBC=5947; Capex=29126; Acq=5559; Other=0; WC=@(412.848,-2379.731,-11217.151,540.457,-423.221,6751.958)}
    [pscustomobject]@{FY=2008; Sales=353488; EBIT=56564; Net=39363; DA=15823; SBC=6532; Capex=40530; Acq=3402; Other=2863; WC=@(-1173,-1858,-19782,832,14174,5981)}
    [pscustomobject]@{FY=2009; Sales=452898; EBIT=86546; Net=58281; DA=20832; SBC=5616; Capex=15497; Acq=0; Other=810; WC=@(-3796,-225,11296,6025,-3780,14887)}
    [pscustomobject]@{FY=2010; Sales=711704; EBIT=180391; Net=122197; DA=24614; SBC=7273; Capex=30357; Acq=12482; Other=0; WC=@(-587,-2902,-7954,-5167,7400,16105)}
    [pscustomobject]@{FY=2019; Sales=3979296; EBIT=889110; Net=645596; DA=161933; SBC=45593; Capex=283048; Acq=0; Other=-4293; WC=@(-117591,-53754,-14810,-9598,14276,25326,33289)}
    [pscustomobject]@{FY=2020; Sales=4401879; EBIT=819986; Net=588913; DA=185478; SBC=50797; Capex=229226; Acq=452581; Other=-882; WC=@(-96548,-70999,82663,99161,-6692,47962)}
    [pscustomobject]@{FY=2021; Sales=6256617; EBIT=1333355; Net=975322; DA=224206; SBC=69137; Capex=394502; Acq=0; Other=10000; WC=@(-323609,-82404,117655,103878,75273,71441)}
    [pscustomobject]@{FY=2022; Sales=8110518; EBIT=1328408; Net=854800; DA=291791; SBC=78075; Capex=638657; Acq=0; Other=-20916; WC=@(-510510,-113820,-107280,65364,47254,68266)}
)
$cycles = @(@(2007,2008,2009),@(2019,2020),@(2021,2022))
$marketPairs = @(@(29.6,28.1),@(20.487,20.222),@(20.5,19.2),@(25.9,24.9))
if (([decimal]18 / 20 - 1) -ne [decimal]-0.1) { throw 'Known arithmetic check failed' }
foreach ($entry in $history) {
    [decimal]$investment = 0
    foreach ($cashChange in $entry.WC) { $investment -= [decimal]$cashChange }
    'FY {0} revenue {1} EBIT {2} net {3} DA {4} SBC {5} capex {6} WC {7:N0} acquisitions {8} other {9} margin {10:P2}' -f $entry.FY,$entry.Sales,$entry.EBIT,$entry.Net,$entry.DA,$entry.SBC,$entry.Capex,$investment,$entry.Acq,$entry.Other,([decimal]$entry.EBIT/$entry.Sales)
}
foreach ($cycle in $cycles) {
    [decimal]$marginTotal = 0
    foreach ($entry in $history) {
        if ($entry.FY -in $cycle) { $marginTotal += [decimal]$entry.EBIT / $entry.Sales }
    }
    'Average {0}-{1}: {2:P2}' -f $cycle[0],$cycle[-1],($marginTotal/$cycle.Count)
}
foreach ($pair in $marketPairs) { 'Industry sales drawdown: {0:P2}' -f ([decimal]$pair[1]/[decimal]$pair[0]-1) }
'FY22 EBIT margin adding back net unusual Studio charges: {0:P2}' -f (([decimal]1328408+62928+407913-10180)/8110518)
'FY20 EBIT margin adding back MIRROR transaction costs: {0:P2}' -f (([decimal]819986+29842)/4401879)
'FY21 EBIT margin adding back MIRROR transaction costs: {0:P2}' -f (([decimal]1333355+41394)/6256617)
