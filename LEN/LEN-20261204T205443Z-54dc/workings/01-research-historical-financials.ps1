# Lennar FY2005, FY2008, FY2011 and FY2022 Forms 10-K. USD thousands.
# Working-capital changes exclude restricted cash. Deposits are included in inventories where not disclosed separately.
$years = 2005,2006,2007,2008,2009,2010,2011,2020,2021,2022
$revenue = 13866971,16266662,10186781,4575417,3119387,3074022,3095385,22488854,27130676,33671010
$costs = 11822668,15364691,12812688,5015002,3579599,2949655,2991451,19373164,22052243,26949763
$netIncome = 1355155,593869,-1941081,-1109085,-417147,95261,92199,2465036,4430111,4614125
$da = 65169,45431,54303,32399,19905,13520,21500,94553,85954,87075
$capex = 21747,26783,-81,-1390,-329,5062,9936,72752,65172,57214
$sbc = $null,36632,35478,29871,30392,28075,24047,107131,134621,184086
$receivables = -221275,47843,-542400,828646,-117874,340444,-132258,25868,-289776,-422398
$inventory = -1687491,-371268,666228,292264,428964,-115247,-38903,781362,-1960614,-2383821
$otherAssets = -30150,9253,48509,7166,-5125,28269,-113522,90534,-121036,-13330
$mortgageInventory = -114657,78922,190254,83622,4497,-64130,-61444,176617,-160785,-202920
$payables = 741690,-386211,-683722,-346200,-95896,-120862,-106841,266488,881309,701113
$acquisition = 416049,33213,0,0,$null,183442,$null,$null,$null,$null
$ventures = 919817,729304,607957,403709,325994,273584,162830,486217,408183,447401
$rows = for ($i = 0; $i -lt $years.Count; $i++) {
    $workingCapital = -([decimal]$receivables[$i] + $inventory[$i] + $otherAssets[$i] +
        $mortgageInventory[$i] + $payables[$i])
    [pscustomobject]@{
        FY = $years[$i]
        Revenue = [decimal]$revenue[$i] / 1000
        Operating = ([decimal]$revenue[$i] - $costs[$i]) / 1000
        NetAttributable = [decimal]$netIncome[$i] / 1000
        DA = [decimal]$da[$i] / 1000
        Capex = [decimal]$capex[$i] / 1000
        WorkingCapital = $workingCapital / 1000
        SBC = $(if ($null -ne $sbc[$i]) { [decimal]$sbc[$i] / 1000 })
        Acquisition = $(if ($null -ne $acquisition[$i]) { [decimal]$acquisition[$i] / 1000 })
        Contributions = [decimal]$ventures[$i] / 1000
    }
}
$rows | Format-Table -AutoSize
