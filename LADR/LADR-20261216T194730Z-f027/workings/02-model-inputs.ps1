# All amounts are USD millions, all rates are decimals, and area is million sq. ft.
$Treasury = [decimal]'0.0484'
$Premium = [decimal]'0.0462'
$Shares = [decimal]'124.167346'
$Excess = [decimal]0
$ForecastDate = [datetime]'2026-12-16'
$LastFilingDate = [datetime]'2026-09-30'
$PrefadeYear = 6
$Historical = @(
    @{Year='FY2024'; StartEquity=[decimal]'1533.148'; EndEquity=[decimal]'1535.030'; StartDebt=[decimal]'1563.861'; EndDebt=[decimal]'2025.053'; OpIncome=[decimal]'80.842'; CorporateInterest=[decimal]'97.192'; Tax=[decimal]'3.448'; CashTax=[decimal]'1.864'; Pretax=[decimal]'110.895'}
    @{Year='FY2025'; StartEquity=[decimal]'1535.030'; EndEquity=[decimal]'1483.926'; StartDebt=[decimal]'2025.053'; EndDebt=[decimal]'2495.195'; OpIncome=[decimal]'58.249'; CorporateInterest=[decimal]'123.153'; Tax=[decimal]'3.493'; CashTax=[decimal]'3.521'; Pretax=[decimal]'67.188'}
)

$Filed = @{
    Loan=[decimal]'2907.960'; Warehouse=[decimal]'26.847'; Securities=[decimal]'2276.280'
    Property=[decimal]'658.607'; JV=[decimal]'40.606'; Cash=[decimal]'41.776'; Restricted=[decimal]'21.432'
    OtherAssets=[decimal]'71.170'; OtherLiabilities=[decimal]'206.185'; Dividend=[decimal]'31.447'
    LoanRepo=[decimal]'107.508'; SecurityRepo=[decimal]'874.839'; PropertyDebt=[decimal]'374.677'
    Debt=[decimal]'2989.414'; Common=[decimal]'1463.135'; NCI=[decimal]'-2.527'
}
$Bridge = @{
    LoanGrowth=[decimal]110; PropertyMovement=[decimal](-5); LoanRepoDraws=[decimal]17; SecRepoDraws=[decimal]45
    SecuritySettlement=[decimal]'109.981'; DividendPaid=[decimal]'29.002'; RetainedEarnings=[decimal]12
}
$OpeningNotes = @(
    @{Balance=[decimal]'586.995'; Rate=[decimal]'.0425'; Maturity=[datetime]'2027-02-01'}
    @{Balance=[decimal]'633.909'; Rate=[decimal]'.0475'; Maturity=[datetime]'2029-06-15'}
    @{Balance=[decimal]'500'; Rate=[decimal]'.055'; Maturity=[datetime]'2030-08-01'}
    @{Balance=[decimal]'500'; Rate=[decimal]'.07'; Maturity=[datetime]'2031-07-15'}
)
$RevolverBalance = [decimal]508 + $Bridge.DividendPaid + $Bridge.SecuritySettlement - $Bridge.SecRepoDraws
$RevolverMaturity = [datetime]'2029-12-20'
$TermBalance = [decimal]275
$TermMaturity = [datetime]'2030-02-20'
$MinCash = $Filed.Cash
$StartingNol = [decimal]'.9'
$Quarter4Days = [decimal]15
$YearOneDays = [decimal]365
$Quarter4Pace = @{
    HeldFunding=[decimal]800; ConduitSold=[decimal]34; LoanYield=[decimal]'.076'
    SecurityYield=[decimal]'.055'; PropertyRevenue=[decimal]104
}

$Base = @{
    TerminalGrowth=[decimal]'.028'; LoanSpread=[decimal]'.0345'; SecSpread=[decimal]'.0168'
    BenchmarkLong=[decimal]'.034'; RefiRate=[decimal]'.059'; LoanLoss=[decimal]'.0040'
    StressLoss=[decimal]'.0105'; CycleAverage=[decimal]'.225'; LoanDeployment=[decimal]1; PropertyRetention=[decimal]1
    CashOverhead=[decimal]57; SBC=[decimal]'18.5'; CashCostGrowth=[decimal]'.025'
    ConduitGain=[decimal]'.026'; ConduitProduction=[decimal]1; ConduitHedgeCost=[decimal]'.006'
    TaxRate=[decimal]'.255'; TRSBase=[decimal]'11.5'; CapexRate=[decimal]'.0135'; DepRate=[decimal]'.0465'
    WorkingRate=[decimal]'.082'; SecAdvance=[decimal]'.385'; PropertyAdvance=[decimal]'.57'
    RecoveryLoan=[decimal]'.68'; RecoverySecurity=[decimal]'.86'; RecoveryProperty=[decimal]'.68'
    RecoveryJV=[decimal]'.45'; RecoveryOther=[decimal]'.55'; RecoveryCost=[decimal]110
}
$Bounds = [ordered]@{
    LoanSpread=@('.0295','.0385'); SecSpread=@('.0120','.0220'); BenchmarkLong=@('.030','.040')
    RefiRate=@('.055','.072'); LoanLoss=@('.0020','.0080'); StressLoss=@('.0065','.0210'); CycleAverage=@('.15','.30')
    LoanDeployment=@('.80','1.16'); PropertyRetention=@('.87','1.08'); CashOverhead=@('51','67')
    SBC=@('15','24.6'); CashCostGrowth=@('.020','.036'); ConduitGain=@('.0175','.0350')
    ConduitProduction=@('.66','1.20'); ConduitHedgeCost=@('.0030','.0130')
    TaxRate=@('.21','.29'); TRSBase=@('8','20'); CapexRate=@('.008','.020'); DepRate=@('.039','.051')
    WorkingRate=@('.04','.12'); SecAdvance=@('.30','.46'); PropertyAdvance=@('.48','.64')
    TerminalGrowth=@('.020','.035'); RecoveryLoan=@('.57','.80'); RecoverySecurity=@('.78','.94')
    RecoveryProperty=@('.55','.80'); RecoveryJV=@('.25','.65'); RecoveryOther=@('.35','.70'); RecoveryCost=@('75','160')
}

$Benchmark = [decimal[]]@('.0445','.041','.0285','.025','.033','.0355','.034','.0335','.034','.034')
$BenchmarkWeight = [decimal[]]@('0','0','.25','.5','.7','.85','1','1','1','1')
$RefiCycle = [decimal[]]@('.0045','.003','.0025','.003','.002','.0015','.0004','0','0','0')
$LossCycle = [decimal[]]@('0','.10','.55','1','.46','.14','0','0','0','0')
$LoanSpreadCycle = [decimal[]]@('0','-.0010','.0010','.0020','.0010','0','-.0005','-.0005','-.0005','-.0005')
$PropertyOccupancy = [decimal[]]@('.80','.80','.76','.72','.75','.77','.79','.80','.80','.80')

$Cases = [ordered]@{
    A = @{
        Name='Balance Sheet Lending'; Probability=[decimal]'.60'
        LoanEnd=@(3440,3650,3520,3270,3430,3560,3700,3800,3890,3985)
        Funded=@(1950,2150,1430,965,1500,1790,1990,2060,2110,2170)
        Sold=@(60,95,70,40,85,96,102,105,110,113)
        Securities=@(2180,1970,1730,1560,1550,1560,1570,1580,1600,1635)
        Property=@(650,654,640,620,630,643,657,673,683,697)
        LoanRepoShare=[decimal]'.043'; RefiPenalty=[decimal]0; CreditPenalty=[decimal]0; StaffChange=[decimal]0
        RealEstateChange=[decimal]1; SaleStaffVariable=[decimal]'.0015'
    }
    B = @{
        Name='Conduit Rebuild'; Probability=[decimal]'.15'
        LoanEnd=@(3440,3790,3880,3650,3800,3940,4080,4200,4310,4430)
        Funded=@(1950,2250,1500,1000,1700,1900,2140,2280,2300,2340)
        Sold=@(60,380,470,300,850,1050,1120,1240,1310,1360)
        Securities=@(2180,1900,1610,1470,1410,1380,1375,1385,1400,1435)
        Property=@(650,655,645,635,648,662,680,698,714,731)
        LoanRepoShare=[decimal]'.043'; RefiPenalty=[decimal]0; CreditPenalty=[decimal]0; StaffChange=[decimal]0
        RealEstateChange=[decimal]1; SaleStaffVariable=[decimal]'.0035'
    }
    C = @{
        Name='Funding Retrenchment'; Probability=[decimal]'.20'
        LoanEnd=@(3090,2640,2180,1860,1900,1945,2000,2060,2120,2185)
        Funded=@(1350,900,530,365,680,765,840,895,930,963)
        Sold=@(60,40,22,18,35,45,50,55,58,60)
        Securities=@(1850,1640,1480,1380,1390,1405,1430,1470,1505,1545)
        Property=@(628,592,543,501,495,497,505,510,521,534)
        LoanRepoShare=[decimal]'.035'; RefiPenalty=[decimal]'.014'; CreditPenalty=[decimal]'.004'; StaffChange=[decimal]'-.26'
        RealEstateChange=[decimal]'.96'; SaleStaffVariable=[decimal]'.0015'
    }
    D = @{Name='Creditor Restructuring'; Probability=[decimal]'.05'; RecoveryPeriod=4}
}
