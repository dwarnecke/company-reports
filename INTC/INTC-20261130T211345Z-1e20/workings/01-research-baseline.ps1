# USD millions. Expenses and cash investments are positive unless indicated.
# Sources: Intel FY2025 Form 10-K pp. 60, 63 and Q3 2026 Form 10-Q pp. 3, 6-7.
# The first two fiscal years use Intel FY2022 Form 10-K pp. 76, 79 and FY2023 Form 10-K cash flows.
$inputs = [ordered]@{
    '9M26' = @{Revenue=46218; OperatingIncome=1182; NetIncome=-11609; ParentIncome=-11441; Dep=8933; Amort=659; InvestingCapex=10216; FinancingCapex=1618; Receivables=-281; Inventory=-1450; Payables=821; Compensation=-207; OtherWorking=-1749; IncomeTaxes=-405; SBC=1894; RD=10233; CFO=13184; CapitalGrants=215; PartnerFunds=5032; Restructuring=4294; EscrowLoss=12614}
    '9M25' = @{Revenue=39179; OperatingIncome=-2794; NetIncome=359; ParentIncome=324; Dep=7971; Amort=708; InvestingCapex=11158; FinancingCapex=2493; Receivables=162; Inventory=-9; Payables=-281; Compensation=541; OtherWorking=-1423; IncomeTaxes=-1196; SBC=1896; RD=10555; CFO=5409; CapitalGrants=1018; PartnerFunds=3652; Restructuring=2221; EscrowLoss=1687}
    'FY25' = @{Revenue=52853; OperatingIncome=-2214; NetIncome=26; ParentIncome=-267; Dep=10757; Amort=949; InvestingCapex=14646; FinancingCapex=3026; Receivables=-449; Inventory=-138; Payables=297; Compensation=788; OtherWorking=-1250; IncomeTaxes=-995; SBC=2434; RD=13774; CFO=9697; CapitalGrants=1577; PartnerFunds=5108; Restructuring=2191; EscrowLoss=1796}
    'FY24' = @{Revenue=53101; OperatingIncome=-11678; NetIncome=-19233; ParentIncome=-18756; Dep=9951; Amort=1428; InvestingCapex=23944; FinancingCapex=1178; Receivables=-75; Inventory=-1105; Payables=634; Compensation=-218; OtherWorking=2223; IncomeTaxes=-356; SBC=3410; RD=16546; CFO=8288; CapitalGrants=1936; PartnerFunds=12714; Restructuring=6970; EscrowLoss=0}
    'FY23' = @{Revenue=54228; OperatingIncome=93; NetIncome=1675; ParentIncome=1689; Dep=7847; Amort=1755; InvestingCapex=25750; FinancingCapex=0; Receivables=731; Inventory=2097; Payables=-801; Compensation=-614; OtherWorking=-484; IncomeTaxes=-1498; SBC=3229; RD=16046; CFO=11471; CapitalGrants=1011; PartnerFunds=1511; Restructuring=-62; EscrowLoss=0}
    'FY22' = @{Revenue=63054; OperatingIncome=2334; NetIncome=8017; ParentIncome=8014; Dep=11128; Amort=1907; InvestingCapex=24844; FinancingCapex=0; HeldForSaleCapex=206; Receivables=5327; Inventory=-2436; Payables=-29; Compensation=-1533; OtherWorking=-1278; IncomeTaxes=-4535; SBC=3128; RD=17528; CFO=15433; CapitalGrants=246; PartnerFunds=874; Restructuring=2; EscrowLoss=0}
    'FY21' = @{Revenue=79024; OperatingIncome=19456; NetIncome=19868; ParentIncome=19868; Dep=9953; Amort=1839; InvestingCapex=18733; FinancingCapex=0; HeldForSaleCapex=1596; Receivables=-2674; Inventory=-2339; Payables=1190; Compensation=515; OtherWorking=-76; IncomeTaxes=-441; SBC=2036; RD=15190; CFO=29456; CapitalGrants=166; PartnerFunds=0; Restructuring=2626; EscrowLoss=0}
}

[decimal]$knownFactor = 1
$knownFactor *= [decimal]'1.10'
$knownFactor *= [decimal]'1.10'
if ([decimal]121 / $knownFactor -ne 100) { throw 'Decimal calculation check failed.' }
Write-Output ('Decimal check: 121 / {0} = {1}' -f $knownFactor, ([decimal]121 / $knownFactor))

$ttm = @{}
foreach ($line in $inputs.FY25.Keys) {
    $ttm[$line] = [decimal]$inputs.FY25[$line] + [decimal]$inputs['9M26'][$line] - [decimal]$inputs['9M25'][$line]
}
$inputs.Insert(0, 'TTM', $ttm)

foreach ($period in $inputs.Keys) {
    $v = $inputs[$period]
    [decimal]$coreWorkingInvestment = -([decimal]$v.Receivables + $v.Inventory + $v.Payables + $v.Compensation)
    [decimal]$grossCapex = [decimal]$v.InvestingCapex + $v.FinancingCapex + $v.HeldForSaleCapex
    [pscustomobject][ordered]@{
        Period = $period
        Revenue = $v.Revenue
        OperatingIncome = $v.OperatingIncome
        ConsolidatedNetIncome = $v.NetIncome
        IntelNetIncome = $v.ParentIncome
        Depreciation = $v.Dep
        IntangibleAmortization = $v.Amort
        DA = [decimal]$v.Dep + $v.Amort
        CashCapexInvesting = $v.InvestingCapex
        CashCapexFinancing = $v.FinancingCapex
        HeldForSaleNANDCapex = $v.HeldForSaleCapex
        CashCapexGross = $grossCapex
        CoreWorkingCapitalInvestment = $coreWorkingInvestment
        OtherAssetsLiabilitiesInvestment = -[decimal]$v.OtherWorking
        CorePlusOtherWorkingInvestment = $coreWorkingInvestment - [decimal]$v.OtherWorking
        IncomeTaxInvestment = -[decimal]$v.IncomeTaxes
        SBC = $v.SBC
        ExpensedRD = $v.RD
        CFO = $v.CFO
        CFOlessGrossCapex = [decimal]$v.CFO - $grossCapex
        CapitalGrantCash = $v.CapitalGrants
        PartnerContributions = $v.PartnerFunds
        RestructuringAndOther = $v.Restructuring
        EscrowMarkToMarketLoss = $v.EscrowLoss
    } | Format-List
}
