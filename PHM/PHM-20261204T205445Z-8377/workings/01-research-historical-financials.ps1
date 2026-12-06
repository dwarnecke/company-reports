# Dollar inputs are millions. The four working-capital inputs are cash uses.
$data = @(
    @{ Year=2005; Revenue=14694.535; OpSales=14694.535; CoreCost=12302.018; FinanceCost=93.574; Pretax=2277.014; Net=1491.913; DA=61.512; Capex=88.887; Inv=1699.373; Loans=341.429; Other=154.531; AP=-477.372; SBC=45.724; JV=161.926; JVReturn=107.978; Acquisitions=31.172 }
    @{ Year=2006; Revenue=14274.408; OpSales=14274.408; CoreCost=12969.636; FinanceCost=111.468; Pretax=1082.728; Net=687.471; DA=83.675; Capex=98.629; Inv=1151.972; Loans=-167.156; Other=-98.776; AP=380.985; SBC=78.166; JV=58.229; JVReturn=67.444; Acquisitions=65.779 }
    @{ Year=2007; Revenue=9256.499; OpSales=9263.094; CoreCost=11440.839; FinanceCost=92.150; Pretax=-2496.903; Net=-2255.755; DA=83.852; Capex=70.116; Inv=-622.359; Loans=-395.425; Other=4.936; AP=396.541; SBC=70.695; JV=217.541; JVReturn=60.201; Acquisitions=0 }
    @{ Year=2008; Revenue=6263.054; OpSales=6289.458; CoreCost=7793.825; FinanceCost=123.082; Pretax=-1682.599; Net=-1473.113; DA=73.980; Capex=18.878; Inv=-1114.686; Loans=-165.035; Other=-116.631; AP=463.872; SBC=39.107; JV=54.619; JVReturn=6.777; Acquisitions=0 }
    @{ Year=2009; Revenue=4084.389; OpSales=4084.389; CoreCost=4485.644; FinanceCost=172.854; SGA=672.434; Pretax=-1975.119; Net=-1182.567; DA=54.246; Capex=39.252; Inv=-494.026; Loans=-263.167; Other=-211.561; AP=300.073; SBC=46.343; JV=35.144; JVReturn=8.612; Acquisitions=-1748.742 }
    @{ Year=2010; Revenue=4569.290; OpSales=4569.290; CoreCost=4059.940; FinanceCost=116.122; SGA=895.102; Pretax=-1234.546; Net=-1096.729; DA=45.660; Capex=15.179; Inv=28.754; Loans=7.991; Other=-102.103; AP=188.779; SBC=32.081; JV=22.890; JVReturn=4.231; Acquisitions=0 }
    @{ Year=2011; Revenue=4136.690; OpSales=4136.690; CoreCost=3503.677; FinanceCost=137.666; SGA=519.583; Pretax=-310.300; Net=-210.388; DA=32.098; Capex=21.238; Inv=-54.891; Loans=82.113; Other=-133.788; AP=188.981; SBC=16.459; JV=4.603; JVReturn=4.531; Acquisitions=0 }
    @{ Year=2020; Revenue=11036.082; Operating=1766.710; Pretax=1728.694; Net=1406.839; DA=66.081; Capex=58.354; Inv=-2.988; Loans=56.732; Other=46.307; AP=-201.649; SBC=32.843; JV=0.753; JVReturn=27.939; Acquisitions=83.251 }
    @{ Year=2021; Revenue=13736.995; Operating=2573.724; Pretax=2509.845; Net=1946.320; DA=69.953; Capex=72.781; Inv=1266.398; Loans=382.813; Other=159.906; AP=-640.685; SBC=36.745; JV=101.591; JVReturn=53.927; Acquisitions=10.400 }
    @{ Year=2022; Revenue=16002.979; Operating=3453.276; Pretax=3439.558; Net=2617.317; DA=70.918; Capex=112.661; Inv=2256.690; Loans=-266.310; Other=140.761; AP=104.759; SBC=42.989; JV=64.701; JVReturn=21.704; Acquisitions=10.400 }
)
foreach ($row in $data) {
    $operating = $row.Operating
    if ($row.ContainsKey("OpSales")) { $operating = [decimal]$row.OpSales - [decimal]$row.CoreCost - [decimal]$row.FinanceCost - [decimal]$row.SGA }
    $marginSales = $row.Revenue
    if ($row.ContainsKey("OpSales")) { $marginSales = $row.OpSales }
    [pscustomobject]@{
        Year=$row.Year; Revenue=$row.Revenue; Operating=$operating; OpMargin=[decimal]::Round((100 * $operating / [decimal]$marginSales),2); Pretax=$row.Pretax
        Net=$row.Net; DA=$row.DA; Capex=$row.Capex
        WC=[decimal]$row.Inv + [decimal]$row.Loans + [decimal]$row.Other + [decimal]$row.AP
        SBC=$row.SBC; JV=$row.JV; JVReturn=$row.JVReturn; Acquisitions=$row.Acquisitions
    }
}


[decimal]$crisisMarginSum = 0
foreach ($row in $data | Where-Object { $_.Year -lt 2020 }) {
    $crisisMarginSum += 100 * ([decimal]$row.OpSales - [decimal]$row.CoreCost - [decimal]$row.FinanceCost - [decimal]$row.SGA) / [decimal]$row.OpSales
}
Write-Host "Mean 2005-2011 operating proxy margin: $([decimal]::Round(($crisisMarginSum / 7), 2))%"
