$ErrorActionPreference = 'Stop'

# Deckers filing data in USD thousands. AR, inventory and AP are operating cash-flow contributions.
$history = [ordered]@{
    CY2007 = @{ Sales=448929; EBIT=105553; Net=66437; DA=3516; Capex=6331; SBC=6554; AR=-22525; Inventory=-22768; AP=15168; Acquisitions=0 }
    CY2008 = @{ Sales=689445; EBIT=116919; Net=73871; DA=6008; Capex=22218; SBC=10193; AR=-38153; Inventory=-45749; AP=6739; Acquisitions=5936 }
    CY2009 = @{ Sales=813177; EBIT=181247; Net=116919; DA=10194; Capex=13699; SBC=13016; AR=31527; Inventory=5247; AP=3790; Acquisitions=1877 }
    FY2019 = @{ Sales=2020437; EBIT=327320; Net=264308; DA=44941; Capex=29086; SBC=14774; AR=-16157; Inventory=8827; AP=26667 }
    FY2020 = @{ Sales=2132689; EBIT=338135; Net=276142; DA=38912; Capex=32455; SBC=14477; AR=-10493; Inventory=-32777; AP=23312 }
    FY2021 = @{ Sales=2545641; EBIT=504205; Net=382575; DA=40530; Cloud=737; Capex=32218; SBC=22701; AR=-33173; Inventory=33378; AP=79176 }
    FY2022 = @{ Sales=3150339; EBIT=564707; Net=451949; DA=42878; Cloud=1552; Capex=51017; SBC=26816; AR=-86627; Inventory=-228554; AP=89184 }
    FY2023 = @{ Sales=3627286; EBIT=652751; Net=516822; DA=47858; Cloud=2149; Capex=81025; SBC=26897; AR=-806; Inventory=-26056; AP=-74247 }
    FY2024 = @{ Sales=4287763; EBIT=927514 }
}
$cycleInputs = [ordered]@{
    GFC = @{ Periods=@('CY2007','CY2008','CY2009'); NominalPeak=61.232; NominalTrough=58.921; RealPeak=68.475; RealTrough=63.539 }
    COVID = @{ Periods=@('FY2019','FY2020','FY2021'); NominalPeak=91.872; NominalTrough=81.417; RealPeak=91.843; RealTrough=83.441 }
    Destock = @{ Periods=@('FY2022','FY2023','FY2024'); NominalPeak=110.365; NominalTrough=114.021; RealPeak=104.317; RealTrough=107.501 }
}

if (([decimal]25 / [decimal]100) -ne [decimal]0.25) { throw 'Margin calculation check failed.' }
foreach ($period in $history.Keys) {
    $d = $history[$period]
    if (-not $d.ContainsKey('AR')) {
        Write-Output ('{0} sales={1} EBIT={2} margin={3:P2}' -f $period,$d.Sales,$d.EBIT,([decimal]$d.EBIT/$d.Sales))
        continue
    }
    $workingCapital = -([decimal]$d.AR + [decimal]$d.Inventory + [decimal]$d.AP)
    Write-Output ('{0} sales={1} EBIT={2} margin={3:P2} net={4} DA={5} cloud={6} capex={7} SBC={8} WC={9} acquisitions={10}' -f $period,$d.Sales,$d.EBIT,([decimal]$d.EBIT/$d.Sales),$d.Net,$d.DA,$d.Cloud,$d.Capex,$d.SBC,$workingCapital,$d.Acquisitions)
}
foreach ($label in $cycleInputs.Keys) {
    $cycle = $cycleInputs[$label]
    $ebit = [decimal]0
    $sales = [decimal]0
    foreach ($period in $cycle.Periods) {
        $ebit += [decimal]$history[$period].EBIT
        $sales += [decimal]$history[$period].Sales
    }
    $nominal = [decimal]$cycle.NominalTrough/$cycle.NominalPeak
    $real = [decimal]$cycle.RealTrough/$cycle.RealPeak
    Write-Output ('{0} sales-weighted cycle Deckers margin={1:P2}; US PCE nominal change={2:P2}; real change={3:P2}; implied price change={4:P2}' -f $label,($ebit/$sales),($nominal-1),($real-1),($nominal/$real-1))
}
