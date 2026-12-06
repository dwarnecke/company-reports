# Editable assumptions. Currency inputs below are RMB millions unless marked USD billions.
$valuationDate = [datetime]'2026-12-04'
$treasury = [decimal]'0.0508'
$premium = [decimal]'0.0462'
$fx = [decimal]'6.6710'
$shares = [decimal]'2.43747499525'
$alternateShares = [decimal]'2.504'
$data = @{
    September = @{TotalEquity=1231072; Mezzanine=7643; Debt=267209; Cash=192143; Short=168017; OtherTreasury=133973; Liquid=487929; Investments=470330; Listed=170246; Associates=192558; PPE=338907; Intangibles=15873; Goodwill=242415; Escrow=40635; CurrentOther=350307; Accruals=412610; Merchant=231; Advances=90805}
    March26 = @{TotalEquity=1118425; Mezzanine=7845; Debt=259996; Cash=131530; Short=155310; OtherTreasury=238075; Liquid=520824; Investments=479996; Listed=100594; Associates=206803}
    March25 = @{TotalEquity=1078393; Mezzanine=11713; Debt=230703; Cash=145487; Short=228826; Investments=410598; Associates=210169}
    EBIT = @(113350,140905,50150,54074)
    Revenue = @(941168,996347,1023670,1068695)
}
$policy = [ordered]@{
    G=0.035; Tax=0.24; TaxShieldPool=1.2; Interest=0.043
    MinCash=8; TrappedCash=10; ListedRecovery=0.90; PrivateRecovery=0.45; AssociateRecovery=0.65
    StubQuarterCFO=5.5; StubQuarterCapex=8.5; StubQuarterDA=2.65
    CloudPPEFraction=0.64; CloudLife=5.0; OtherLife=9; IntangibleLife=8
    CloudCapIntensity=1.35; CommerceCashCost=0.39; CloudCashInfra=0.43
    CommerceVolume=1.0; CloudVolume=1.0; AiVolume=1.0
    EndR_B=0.12; Claim=0.50; ClaimAssets=30
    MinorityShare=0.02; OtherSpend=0.003
}
# FY27 Q3/Q4, FY28 Q1/Q2/Q3. External USD bn, six segments in output order.
$quarterRevenue = @(
    @(21,9.1,6.2,7.2,0.65,3.4),
    @(15.2,8.5,5.8,8.35,0.73,3.1),
    @(16.2,9.2,6.1,9.1,0.8,3.2),
    @(16.6,9.4,6.2,10.2,0.95,3.3),
    @(21.9,9.6,6.7,11.5,1.05,3.4)
)
# Segment order: China marketplace, quick/1P, other commerce, cloud, Labs, other.
# Unit inputs: China GMV $bn; order/delivery equivalents bn; other commerce transaction value $bn;
# cloud billable capacity equivalents; Labs paid equivalents million; other activity equivalents.
# Unit yield converts each to external USD bn. Revenue anchors are products of both inputs.
$stable5U = @(1140,25,200,138,100,17)
$stable5P = @(.066,1.48,.15,.50,.07,1)
$stable10U = @(1330,27,270,205,130,22)
$stable10P = @(.0675,1.67,.152,.45,.10,1)
$paths = [ordered]@{
    A = @{Name='Scaled Utility'; P=.35; Y=10; U5=$stable5U; P5=$stable5P; U10=$stable10U; P10=$stable10P; Op='A'; CloseUtil=.73; NearCap=24; Spread=0}
    B = @{Name='Integrated Leader'; P=.25; Y=20; U5=@(1165,25,215,192,120,17); P5=@(.0665,1.54,.15,.51,.07,1); U10=@(1470,28,300,390,250,22); P10=@(.068,1.72,.15,.50,.10,1); U20=@(2100,36,440,800,500,32); P20=@(.070,1.78,.154,.465,.10,1); Op='B'; CloseUtil=.79; NearCap=27; Spread=0}
    C = @{Name='Compute Bottleneck'; P=.10; Y=10; U5=@(1140,25,190,75,50,16); P5=@(.066,1.48,.1475,.42,.05,1); U10=@(1330,27,250,90,60,20); P10=@(.0675,1.67,.148,.40,.05,1); Op='C'; CloseUtil=.63; NearCap=19; Spread=.004}
    D = @{Name='Commerce Displacement'; P=.10; Y=10; U5=@(1030,13,180,138,100,16); P5=@(.055,1.65,.145,.50,.07,1); U10=@(670,11,245,205,130,20); P10=@(.063,1.70,.147,.45,.10,1); Op='D'; CloseUtil=.73; NearCap=24; Spread=.004}
    E = @{Name='Portable Cloud'; P=.10; Y=10; U5=@(1140,25,195,138,100,17); P5=@(.066,1.48,.149,.41,.055,1); U10=@(1330,27,260,215,140,21); P10=@(.0675,1.67,.150,.32,.060,1); Op='E'; CloseUtil=.68; NearCap=23; Spread=.002}
    F = @{Name='Dual Displacement'; P=.05; Y=10; U5=@(1030,13,180,82,63,16); P5=@(.055,1.65,.145,.425,.05,1); U10=@(600,11,245,89,63,20); P10=@(.062,1.8,.147,.39,.05,1); Op='F'; CloseUtil=.62; NearCap=19; Spread=.015}
    G = @{Name='Offshore Severance'; P=.04; Y=10; U5=$stable5U; P5=$stable5P; U10=$stable10U; P10=$stable10P; Op='A'; CloseUtil=.73; NearCap=24; Spread=0}
    H = @{Name='Capital Restructuring'; P=.01; Y=0}
}
# Operating costs before plant/intangible D&A. Columns: direct cost, selling/incentives, tech/admin, SBC.
$costNear = @(
    @(.39,.146,.080,.017), @(.69,.135,.165,.011), @(.67,.15,.135,.013),
    @(.43,.095,.105,.015), @(.92,.52,1.15,.05), @(.68,.17,.15,.018)
)
# Early competitive stress/peak expansion (P5, or P10 in B), then mature costs.
$costMid = @{
    A=@(@(.38,.135,.079,.014),@(.685,.107,.138,.010),@(.65,.144,.123,.013),@(.415,.080,.096,.012),@(.52,.25,.52,.025),@(.68,.15,.132,.015))
    B=@(@(.37,.125,.074,.014),@(.677,.095,.130,.010),@(.65,.133,.112,.013),@(.370,.071,.092,.014),@(.46,.20,.27,.022),@(.67,.16,.133,.015))
    C=@(@(.38,.137,.079,.014),@(.69,.105,.143,.010),@(.665,.148,.124,.013),@(.49,.090,.127,.014),@(.59,.21,.58,.023),@(.69,.15,.134,.015))
    D=@(@(.43,.197,.093,.015),@(.717,.125,.143,.011),@(.675,.148,.124,.013),@(.415,.080,.096,.012),@(.52,.25,.52,.025),@(.685,.15,.133,.015))
    E=@(@(.38,.137,.079,.014),@(.69,.106,.142,.010),@(.66,.146,.124,.013),@(.49,.09,.102,.014),@(.59,.23,.44,.023),@(.68,.15,.134,.015))
    F=@(@(.47,.198,.095,.015),@(.729,.122,.14,.011),@(.675,.150,.126,.014),@(.53,.098,.128,.014),@(.60,.21,.52,.023),@(.69,.15,.14,.015))
}
$costEnd = @{
    A=@(@(.38,.133,.077,.014),@(.685,.095,.140,.009),@(.65,.143,.121,.012),@(.43,.077,.108,.013),@(.49,.18,.225,.020),@(.68,.143,.133,.015))
    B=@(@(.375,.130,.075,.014),@(.68,.092,.133,.009),@(.655,.131,.111,.012),@(.419,.073,.100,.014),@(.47,.175,.217,.020),@(.67,.146,.135,.015))
    C=@(@(.38,.133,.077,.014),@(.69,.098,.140,.009),@(.66,.147,.123,.012),@(.50,.092,.130,.013),@(.57,.16,.29,.020),@(.69,.147,.132,.015))
    D=@(@(.46,.164,.096,.014),@(.712,.112,.140,.010),@(.672,.148,.121,.012),@(.43,.077,.108,.013),@(.49,.18,.225,.020),@(.68,.149,.136,.015))
    E=@(@(.38,.133,.077,.014),@(.689,.097,.14,.009),@(.657,.144,.122,.012),@(.545,.092,.116,.013),@(.56,.18,.225,.020),@(.68,.145,.133,.015))
    F=@(@(.480,.131,.101,.014),@(.70,.100,.143,.010),@(.68,.146,.124,.012),@(.54,.095,.125,.014),@(.59,.17,.24,.020),@(.69,.15,.138,.015))
}
# Peak/early capex, paid usable capacity, working-capital capital tied per revenue and liable inventory mix.
$quarterFraction = [decimal]65 / 92
$startingCloudUnits = [decimal]58
$startingUtilization = [decimal]'.61'
$wcWeights = @(-.018,.135,-.030,.075,.035,.06)
$nearRevenueFactor = @{A=@(1,1,1,1,1,1); B=@(1,1,1,1.045,1.10,1); C=@(1,1,1,.94,.94,1); D=@(.97,.99,1,1,1,1); E=@(1,1,1,.99,1,1); F=@(.97,.99,1,.94,.94,1)}
$stress = @{3=@(.98,.98,.99,.95,.96,1);7=@(.99,.99,.99,.965,.97,1);14=@(.99,.99,1,.96,.96,1)}
$distress = @{Year=3; LiquidRecovery=.40; ListedRecovery=.35; PrivateRecovery=.10; AssociateRecovery=.20; PPERecovery=.20; OtherRecoveries=17; Debt=51; WorkingAndLeaseClaims=30; WindDown=8}
# Ex ante evidence intervals. The evidence step tests one change per rerun.
$ranges = [ordered]@{
    CommerceCashCost=@(.345,.435); CloudCashInfra=@(.375,.49); CloudVolume=@(.82,1.20)
    CommerceVolume=@(.88,1.13); CloudCapIntensity=@(1.0,1.85); Tax=@(.19,.275)
    G=@(.025,.0425); CloudLife=@(4.5,6.5); ListedRecovery=@(.80,.97)
    PrivateRecovery=@(.25,.65); AssociateRecovery=@(.45,.80); Claim=@(.30,.70)
    Interest=@(.037,.058); EndR_B=@(.102,.145); AiVolume=@(.65,1.4)
    TrappedCash=@(5,18); MinorityShare=@(.01,.04); OtherSpend=@(.0015,.005)
}
