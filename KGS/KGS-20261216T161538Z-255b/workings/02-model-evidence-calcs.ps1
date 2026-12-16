$ErrorActionPreference = 'Stop'

# USD millions unless shown otherwise. Source locations are in the model evidence table.
$q3 = @{ KgsReportedSales=401.792; KgsEbit=138.490; KgsCompCost=95.614; KgsHP=4.515584; KgsPowerCost=10.404; KgsPowerMW=382 }
$contract = @{ PropEquipment=1106; PropEquipmentMW=1500; SolarisTurbines=163; SolarisTurbineMWLowerBound=200; KodiakCompCost=24; KodiakPurchasedHPLowerBound=20000; KodiakCompRevenueLowerBound=7 }
$peer = @{ ArCompRevenue=331.155; ArCompCost=92.433; ArHP=4.528; NgsCost=22.283; NgsHP=0.673924; NgsGrowth=109.8; NgsFleetNew=662542; NgsFleetOld=598840; FlatrockCost=120; FlatrockHP=86000; JWCost=911.6; JWInstalledHP=1000000; PropRevenue=22.287; PropCost=11.0; FlowcoCost=71; FlowcoHP=47000 }
$starter = @{ Treasury=.0484; ERP=.0462; Growth=.03; OpeningNol=1700; FY26AdjustedEBITDA=850 }

"Kodiak Q3 EBIT margin: $([decimal]$q3.KgsEbit / [decimal]$q3.KgsReportedSales)"
"Kodiak unit annualized comp costs USD/HP and power costs USD thousand/MW: $([decimal]$q3.KgsCompCost*4/[decimal]$q3.KgsHP), $([decimal]$q3.KgsPowerCost*4000/[decimal]$q3.KgsPowerMW)"
"Archrock implied monthly rate and annual comp costs USD/HP: $([decimal]$peer.ArCompRevenue/([decimal]$peer.ArHP*3)), $([decimal]$peer.ArCompCost*4/[decimal]$peer.ArHP)"
"NGS annual direct rental cost USD/HP: $([decimal]$peer.NgsCost*4/[decimal]$peer.NgsHP)"
"Power equipment only, USD m/MW: ProPetro $([decimal]$contract.PropEquipment/$contract.PropEquipmentMW), Solaris at most $([decimal]$contract.SolarisTurbines/$contract.SolarisTurbineMWLowerBound)"
"Direct power costs as % of revenue, ProPetro: $([decimal]$peer.PropCost/[decimal]$peer.PropRevenue)"
"Compression reference cost USD/HP: Kodiak upper bound $([decimal]$contract.KodiakCompCost*1000000/$contract.KodiakPurchasedHPLowerBound); Flatrock active $([decimal]$peer.FlatrockCost*1000000/$peer.FlatrockHP); J-W installed $([decimal]$peer.JWCost*1000000/$peer.JWInstalledHP); NGS capex/net additions $([decimal]$peer.NgsGrowth*1000000/($peer.NgsFleetNew-$peer.NgsFleetOld)); Flowco transaction $([decimal]$peer.FlowcoCost*1000000/$peer.FlowcoHP)"
"Approximate signed Kodiak deal implied fee at the cited thresholds, USD/HP-month: $([decimal]$contract.KodiakCompRevenueLowerBound*1000000/($contract.KodiakPurchasedHPLowerBound*12))"
"Terminal reinvestment share of NOPAT: $([decimal]$starter.Growth/([decimal]$starter.Treasury+[decimal]$starter.ERP))"
