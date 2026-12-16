$ErrorActionPreference = 'Stop'
# Monthly Census NAICS 4238 merchant sales excluding manufacturers' branches,
# unadjusted USD millions, FRED S4238SM144NCEN. Sum whole calendar years.
$monthlySales = @{
    2007 = @(25258, 23201, 28581, 27343, 28650, 28094, 27079, 29485, 27429, 29629, 26452, 27619)
    2008 = @(27009, 27000, 29814, 31242, 30461, 32333, 29667, 29973, 30746, 31388, 24414, 28303)
    2009 = @(21749, 21415, 26251, 24473, 22442, 24281, 22760, 22705, 23990, 22018, 19778, 24616)
    2010 = @(19789, 20633, 26655, 24942, 23758, 26782, 25364, 27882, 27210, 26631, 25705, 29920)
    2011 = @(24115, 24148, 30382, 28968, 28797, 31177, 28582, 33462, 32047, 30762, 28909, 35255)
    2012 = @(30046, 30360, 36268, 33721, 35292, 33784, 31895, 35166, 31071, 33679, 30187, 32949)
    2013 = @(31784, 29707, 34090, 36869, 35714, 33287, 33322, 35606, 33824, 36741, 30177, 36673)
    2014 = @(32079, 30787, 36071, 37750, 36490, 37103, 35855, 36946, 37179, 38191, 30346, 39834)
    2015 = @(32187, 29811, 36775, 36299, 34123, 35972, 34998, 34048, 34460, 34432, 29627, 36622)
    2016 = @(29390, 30213, 35803, 34340, 34088, 36022, 31488, 34861, 33206, 32033, 30306, 35498)
    2017 = @(30735, 30513, 38636, 34597, 37595, 37071, 32889, 37378, 35070, 37146, 34313, 38849)
    2018 = @(33548, 32714, 39560, 39012, 40723, 39949, 38343, 41718, 37045, 41643, 35982, 40135)
    2019 = @(36114, 33727, 39465, 41674, 41439, 37892, 38152, 39013, 37253, 40032, 33130, 39096)
    2020 = @(35281, 33800, 37482, 34617, 34208, 39159, 36450, 36754, 37848, 39138, 33150, 40591)
    2021 = @(34170, 32319, 42525, 42061, 39697, 42808, 41389, 42306, 42604, 42588, 40208, 45476)
    2022 = @(38400, 39738, 49344, 47034, 48240, 50727, 45667, 51702, 50292, 49831, 46161, 51763)
    2023 = @(45511, 45437, 54296, 47261, 51408, 52283, 46724, 52134, 48992, 51098, 45702, 50161)
    2024 = @(46004, 46334, 50000, 52235, 51864, 48270, 50184, 51920, 50726, 54217, 46809, 55324)
    2025 = @(45631, 46282, 53538, 54851, 53041, 53658, 52437, 52681, 53114, 53056, 43464, 58949)
}
# BLS NAICS 4238 current-dollar sectoral output, USD millions, and real
# output, 2017=100. BEA measures customer investment in chained 2017 dollars.
$cycleInputs = @(
    @{ Peak = 2008; Trough = 2009; NominalPeak = 394251.237d; NominalTrough = 308885.629d; RealPeak = 99.257d; RealTrough = 75.775d; CapexPeak = 210.504d; CapexTrough = 164.391d; InventoryPeak = 72.457d; InventoryTrough = 60.718d; FirstMSC = 2008; LastMSC = 2011 }
    @{ Peak = 2014; Trough = 2016; NominalPeak = 462798.066d; NominalTrough = 425182.644d; RealPeak = 103.296d; RealTrough = 94.524d; CapexPeak = 223.506d; CapexTrough = 224.929d; InventoryPeak = 97.102d; InventoryTrough = 91.247d; FirstMSC = 2014; LastMSC = 2018 }
    @{ Peak = 2019; Trough = 2020; NominalPeak = 498466.431d; NominalTrough = 465352.444d; RealPeak = 105.038d; RealTrough = 97.085d; CapexPeak = 253.167d; CapexTrough = 231.744d; InventoryPeak = 107.227d; InventoryTrough = 99.097d; FirstMSC = 2019; LastMSC = 2022 }
    @{ Peak = 2022; Trough = 2023; NominalPeak = 611572.724d; NominalTrough = 609525.614d; RealPeak = 109.704d; RealTrough = 103.395d; CapexPeak = 249.780d; CapexTrough = 259.990d; InventoryPeak = 159.336d; InventoryTrough = 155.125d; FirstMSC = 2023; LastMSC = 2026 }
)
# MSC 10-K statements of income. USD millions over full peak-to-recovery windows.
$msc = @{
    2008 = @(1779.841d, 319.528d); 2009 = @(1489.518d, 204.718d)
    2010 = @(1692.041d, 241.819d); 2011 = @(2021.792d, 349.765d)
    2014 = @(2787.122d, 383.184d); 2015 = @(2910.379d, 379.529d)
    2016 = @(2863.505d, 375.960d); 2017 = @(2887.744d, 379.000d)
    2018 = @(3203.878d, 420.553d); 2019 = @(3363.817d, 399.996d)
    2020 = @(3192.399d, 350.740d); 2021 = @(3243.224d, 301.769d)
    2022 = @(3691.893d, 468.713d); 2023 = @(4009.282d, 483.733d)
    2024 = @(3820.951d, 390.387d); 2025 = @(3769.521d, 301.563d)
    2026 = @(4009.703d, 320.566d)
}
$merchants = @{}
foreach ($year in ($monthlySales.Keys | Sort-Object)) {
    [decimal]$total = 0
    foreach ($value in $monthlySales[$year]) { $total += [decimal]$value }
    $merchants[$year] = $total
    '{0} merchant sales ($bn): {1:F3}' -f $year, ($total / 1000)
}
foreach ($cycle in $cycleInputs) {
    [decimal]$nominal = $cycle.NominalTrough / $cycle.NominalPeak
    [decimal]$real = $cycle.RealTrough / $cycle.RealPeak
    [decimal]$capex = $cycle.CapexTrough / $cycle.CapexPeak
    [decimal]$inventory = $cycle.InventoryTrough / $cycle.InventoryPeak
    [decimal]$salesTotal = 0
    [decimal]$ebitTotal = 0
    foreach ($year in ($cycle.FirstMSC..$cycle.LastMSC)) {
        $salesTotal += $msc[$year][0]
        $ebitTotal += $msc[$year][1]
    }
    '{0}-{1}: merchant sales {2:P2}; nominal sectoral output {3:P2}; real output {4:P2}; implied price/mix {5:P2}; real equipment capex {6:P2}; inventory {7:P2}; MSC cycle EBIT margin {8:P2}' -f $cycle.Peak, $cycle.Trough, ($merchants[$cycle.Trough] / $merchants[$cycle.Peak] - 1), ($nominal - 1), ($real - 1), ($nominal / $real - 1), ($capex - 1), ($inventory - 1), ($ebitTotal / $salesTotal)
}
# Census AIES employer merchant-only gross profit and sales, USD thousands.
'Industry FY24 gross margin: {0:P2}' -f (195367258d / 603887334d)
'Industry FY23 gross margin: {0:P2}; FY20 gross margin: {1:P2}' -f (201825726d / 591006701d), (123691377d / 438478186d)
'2018 to 2020 merchant peak-to-trough: {0:P2}; 2008 to 2009 including manufacturers: {1:P2}' -f ($merchants[2020] / $merchants[2018] - 1), (361.415d / 455.562d - 1)
'End of industrial destocking 2015 to 2016 investment change: {0:P2}' -f (224.929d / 225.715d - 1)
'MSC FY26 gross margin: {0:P2}; gross A/R to sales {1:P2}; payable days on end balances {2:F1}' -f (1639.253d / 4009.703d), ((451.550d + 350d) / 4009.703d), (237.978d / 2370.450d * 365d)

