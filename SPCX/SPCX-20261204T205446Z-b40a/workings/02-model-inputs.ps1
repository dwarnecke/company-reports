# All currency amounts are USD billions, except per-customer prices.
$ValuationDate = [datetime]'2026-12-04'
$Treasury = [decimal]'0.0508'  # Treasury, December 3 nominal 10-year daily par yield
$ERP = [decimal]'0.0462'       # Damodaran, December 1, TTM adjusted payout
$ShareCount = [decimal]'14.231063709'
$BookEquitySep = [decimal]'176.768'
$DebtSep = [decimal]'38.844'
$LiquidSep = [decimal]'89.855'
$DigitalSep = [decimal]'1.573'
$OperatingCash = [decimal]6
$RestrictedCash = [decimal]'2.092'
$FixedAssetsSep = [decimal]'90.523' # PP&E plus finance-lease ROU
$IntangiblesSep = [decimal]'6.354'
$GoodwillSep = [decimal]'48.423'
$CapitalPayableSep = [decimal]'11.827'
$WorkingCapitalSep = [decimal]'11.120' - [decimal]'.555' - ([decimal]'19.256' - $CapitalPayableSep) - [decimal]'17.520'
$ApolloPrincipal = [decimal]40
$ApolloLife = [decimal]5
$ApolloRate = [decimal]'.075'
$InitialDebtRate = [decimal]'.063'
$UsableNol = [decimal]6
$UsableCredits = [decimal]'1.5'
$TaxRate = [decimal]'.24'
$TaxMinimum = [decimal]'.08'
$EarlyBonusEligibleShare = [decimal]'.26'
$BonusReversalYears = 5
$SpectrumAdvance2026 = [decimal]'.385'
$SpectrumCashAtClose = [decimal]'8.5'
$SpectrumEquityConsideration = [decimal]'11.1'
$SpectrumCarry2027 = [decimal]'.828'
$SpectrumAlreadyPaid = [decimal]'.856'
$Quarter = @{
    Space = @(1.85,-.40,.23,2.0,.30)
    Network = @(5.70,2.15,1.05,2.65,.24)
    SI = @(13.35,2.20,3.8,32.85,1.70)
    CashInterestIncome = [decimal]'.8'; OpeningDebtInterest = [decimal]'.7'
    CashTaxes = [decimal]'.2'; WorkingCapitalInvestment = [decimal]'-5'
}
$Q4Costs = @{Space=@(.52,1.0,.20); Network=@(1.97,.15,.14); SI=@(2.10,2.85,.70)}
$Paths = [ordered]@{
    A = @{Name='Dual Expansion'; Weight=[decimal]'.30'; Network='Edge'; Compute='Renew'; Years=10; Size=@(86,148); Moat=$true}
    B = @{Name='Connectivity Leads'; Weight=[decimal]'.20'; Network='Edge'; Compute='Reset'; Years=10; Size=@(50,80); Moat=$true}
    C = @{Name='Compute Diversifies'; Weight=[decimal]'.10'; Network='Parity'; Compute='Renew'; Years=10; Size=@(72,120); Moat=$false}
    D = @{Name='Competitive Reset'; Weight=[decimal]'.10'; Network='Parity'; Compute='Reset'; Years=10; Size=@(36,52); Moat=$false}
    E = @{Name='Integrated Combination'; Weight=[decimal]'.20'; Network='Edge'; Compute='Middle'; Years=10; Size=@(207,307); Moat=$false; Tesla=$true}
    F = @{Name='Contested Combination'; Weight=[decimal]'.05'; Network='Parity'; Compute='Middle'; Years=10; Size=@(193,279); Moat=$false; Tesla=$true}
    G = @{Name='Orbital Compute'; Weight=[decimal]'.04'; Network='Orbital'; Compute='Orbit'; Years=20; Size=@(71,201); Moat=$true}
    H = @{Name='Financial Restructuring'; Weight=[decimal]'.01'}
}

# Revenue drivers, P1 through P10. P1 entries represent full calendar 2027 before stub weighting.
$StrongLaunchUnits = @(49,53,57,60,63,69,75,80,82,84)
$WeakLaunchUnits = @(49,47,45,44,42,46,51,54,56,57)
$StrongLaunchPrice = @(.082,.082,.081,.080,.079365,.081,.082,.082,.083,.083333)
$WeakLaunchPrice = @(.081,.078,.076,.074,.071429,.071,.071,.070,.070,.070175)
$StrongDevelopment = @(2.0,2.0,2.1,2.15,2.0,2.3,2.55,2.8,2.9,3.0)
$WeakDevelopment = @(2.0,2.0,2.0,2.0,2.0,2.0,2.0,2.0,2.0,2.0)
$StrongLines = @(18.6,22.5,25.8,29,32,36,40,44.5,48,50)
$WeakLines = @(18.4,20.3,21.7,22.4,23,24.5,26,27.5,29,30)
$StrongPrice = @(66,63,61,59,58,57,56,55,55,55)
$WeakPrice = @(64,59,54,50,47,46,45,45,45,45)
$StrongEnterpriseSites = @(830,830,830,820,850,1000,1240,1440,1650,1750)
$WeakEnterpriseSites = @(800,755,670,560,535,600,715,810,920,1020)
$StrongGovernment = @(3.75,3.7,3.75,3.6,3.25,4.1,4.3,4.65,4.9,5.0)
$WeakGovernment = @(3.40,3.3,3.15,2.9,2.6,3.1,3.6,3.95,4.25,4.5)
$StrongMobileUsers = @(13,25,42,54,64,94,136,164,183,196)
$WeakMobileUsers = @(11,17,22,26,30,44,58,77,91,102)
$EnterpriseAnnualPrice = [decimal]5500
$MobileAnnualPrice = [decimal]18
$KitPrice = [decimal]120
$AnnualLineChurnProxy = [decimal]'.08'
$SpaceShock = [decimal]'4.9' / [decimal]'6.2'

# Rent is delivered nameplate * billable use * price per equivalent occupied GW-year.
$Compute = @{
    Renew = @{
        Gw=@(6.3,6.85,5.9,5.1,5.0,5.8,6.75,7.75,8.5,8.75); Use=@(.875,.85,.80,.77,.80,.80,.80,.80,.80,.80)
        Price=@(16.5,14,11.8,10.6,10,10,10,10,10,10); Software=@(8,9,9,9,9,10,11.5,13,14.5,16)
        Investment=@(87,60,29,22,24,33,38,41,39,37); Frontier=@(13,14,12,10,8,8.5,9,9.5,10,10.2)
    }
    Reset = @{
        Gw=@(6.25,5.6,3.25,1.9,1.43,1.42,1.42,1.42,1.42,1.43); Use=@(.87,.76,.62,.60,.70,.70,.70,.70,.70,.70)
        Price=@(16.35,12.8,9.5,7.1,7,7,7,7,7,7); Software=@(7.5,8,7,6.3,6,7,8.2,9.4,10.4,11)
        Investment=@(83,38,11,5.5,5,5.25,5.5,5.75,5.9,6.1); Frontier=@(13,12,8,5,3.2,3.0,2.9,2.8,2.75,2.75)
    }
    Middle = @{
        Gw=@(6.3,6.45,4.7,3.05,2.63,3.0,3.55,4.1,4.55,4.73684); Use=@(.875,.83,.73,.72,.76,.76,.76,.76,.76,.76)
        Price=@(16.5,13.5,11,10,10,10,10,10,10,10); Software=@(8,9,9,9.5,10,11,12,12.7,13.4,14)
        Investment=@(87,51,21,13,13,16,19,21,22,20); Frontier=@(13,13,10,7,5,5.3,5.7,6,6.3,6.55)
    }
    Orbit = @{
        Gw=@(6.3,6.5,4.9,4.15,3.85,4.6,5.4,6.35,7.15,7.5); Use=@(.875,.83,.76,.74,.78,.78,.79,.79,.80,.80)
        Price=@(16.5,13.5,10.5,9.7,9,9.2,9.45,9.6,9.8,10); Software=@(8,8.6,8.1,7.6,7,8,9,11,13.5,15)
        Investment=@(87,55,26,20,21,25,31,34,35,36); Frontier=@(13,13,11,9,7.5,7.8,8.2,8.7,9.3,10)
    }
}
$OrbitalUse = @(0,0,0,0,0,.08,.4,1.4,3.4,6,7.9,9.8,11.7,13.6,15.5,17.3,19.0,20.5,21.8,22.9)
$OrbitalCapex = @(0,.3,.7,1.2,2,4,7,15,28,44,54,66,77,87,98,105,109,108,106,105)
$OrbitalPrice = [decimal]10
$OrbitalDandAPerGw = [decimal]'3.65'
$OrbitalVariablePerGw = [decimal]'1.6'
$OrbitalEquippedServiceGw = [decimal]'.85'
$TeslaStart = @{Cash=[decimal]6; Excess=[decimal]35; Debt=[decimal]14; Fixed=[decimal]73; Intangibles=[decimal]2; BaseOther=[decimal]8; WC=[decimal]'-4.5'; Payable=[decimal]3}
$TeslaVehicles = @(0,1.97,2.22,2.57,2.65,2.95,3.14,3.34,3.54,3.60)
$TeslaVehiclePrice = @(0,41.0,41.0,41.5,41.5,41.6,41.75,41.85,42.0,42.0)
$TeslaStorageGwh = @(0,58,69,83,94,110,121,132,142,149)
$TeslaStoragePrice = [decimal]'.167'
$TeslaServices = @(0,15.5,17,18.2,14.3,16.5,17,18.1,18.6,19.1)
$TeslaCapacityOutlayPerMillionVehicles = @(0,1,1,1,1,.9,.78,.65,.49,.38)
$TeslaCapacityOutlayPerGwh = @(0,.016,.016,.016,.016,.015,.013,.011,.009,.008)
$TeslaFactoryAndComputeRamp = @(0,8,4.5,1.5,0,0,0,0,0,0)
$TeslaSbcRate = [decimal]'.027'
$TeslaCredit = [decimal]'.65'
$TeslaBaseShareTransfer = [decimal]1
$MergerExpenses = @([decimal]1.2,[decimal]'.5')

# Candidate ranges are economic bounds, screened one at a time before focused research.
$Assumptions = [ordered]@{
    MatureComputePrice = @{Value=[decimal]10; Low=[decimal]7; High=[decimal]13; Applies='all, with reset benchmark scaled'; Start=3}
    MatureComputeUse = @{Value=[decimal]'.80'; Low=[decimal]'.64'; High=[decimal]'.90'; Applies='all, relative to signed/mothballed schedules'; Start=3}
    GpuDandAPerGw = @{Value=[decimal]'3.8'; Low=[decimal]'2.8'; High=[decimal]'4.8'; Applies='all'; Start=1}
    RefreshCapexPerGw = @{Value=[decimal]'4.65'; Low=[decimal]'3.2'; High=[decimal]'5.8'; Applies='all'; Start=3}
    EarlyComputeCapex = @{Value=[decimal]87; Low=[decimal]72; High=[decimal]110; Applies='all'; Start=1}
    EarlyComputeRent = @{Value=[decimal]'16.5'; Low=[decimal]'14.2'; High=[decimal]'18.1'; Applies='all'; Start=1}
    NetworkPrice = @{Value=[decimal]55; Low=[decimal]46; High=[decimal]64; Applies='all'; Start=3}
    NetworkScale = @{Value=[decimal]50; Low=[decimal]38; High=[decimal]61; Applies='all'; Start=4}
    NetworkCashCost = @{Value=[decimal]'15'; Low=[decimal]12; High=[decimal]20; Applies='all'; Start=3}
    MergerAllocation = @{Value=[decimal]1; Low=[decimal]'.89'; High=[decimal]'1.10'; Applies='E/F'; Start=2}
    TerminalGrowth = @{Value=[decimal]'.025'; Low=[decimal]'.02'; High=[decimal]'.035'; Applies='all'; Start=10}
    MoatReturnPremium = @{Value=[decimal]'.020'; Low=[decimal]'.01'; High=[decimal]'.04'; Applies='A/B/G'; Start=10}
    OrbitalUnitCost = @{Value=[decimal]'1.0'; Low=[decimal]'.78'; High=[decimal]'1.35'; Applies='G'; Start=5}
    DebtCost = @{Value=[decimal]'.066'; Low=[decimal]'.059'; High=[decimal]'.082'; Applies='all'; Start=2}
}
