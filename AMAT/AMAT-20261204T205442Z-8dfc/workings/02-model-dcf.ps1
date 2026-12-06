[CmdletBinding()]
param(
    [ValidateSet('Initial','Final')][string]$Edition = 'Final',
    [switch]$Export
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs. Dollar amounts and shares are in billions; ratios are decimals.
[decimal]$Treasury = 0.0508
[decimal]$ERP = 0.0462
[decimal]$BaseRate = $Treasury + $ERP
[datetime]$ValuationDate = '2026-12-04'
[datetime]$LatestBalanceSheet = '2026-10-25'
[datetime]$FirstQuarterEnd = '2027-01-31'
[datetime]$FiscalYearEnd = '2027-10-31'
[datetime]$NextFirstQuarterEnd = '2028-01-30'
[decimal]$Shares = 0.798
[decimal]$OpeningRevenue = 34.446
[decimal]$OpeningSystems = 26.142
[decimal]$OpeningService = 6.901
[decimal]$OpeningDebt = 6.532
[decimal]$CashAndInvestments = 14.095
[decimal]$DividendPayable = 0.421
[decimal]$OpeningAR = 8.998
[decimal]$OpeningInventory = 6.889
[decimal]$OpeningOtherCurrent = 1.913
[decimal]$OpeningAP = [decimal]6.696 - $DividendPayable
[decimal]$OpeningDeposits = 3.585
[decimal]$OpeningPPE = 5.854
[decimal]$OpeningGoodwillAndIntangibles = 4.214
[decimal]$OtherNoncurrentAssets = 2.237
[decimal]$OtherNoncurrentLiabilities = 2.481
[decimal]$OpeningCredit = 1.200
[decimal]$AmortizationShare = 0.10
[decimal]$BaseRefinancingRate = 0.058
[decimal]$QuarterlyStubDandA = 0.157
[decimal]$QuarterlyStubCapex = 0.740
[decimal]$QuarterlyStubWCI = 0.550
[decimal]$QuarterlyStubInterest = 0.068
[decimal]$QuarterlyStubAcquisitions = 0.045
[decimal]$QuarterlyStubTax = 0.135

# FY27 Q1–Q4, then FY28 Q1. Q1 FY27 sums to the $11.1bn issuer guide.
$QuarterlySystems = [decimal[]]@(8.65, 9.10, 9.45, 9.80, 10.30)
$QuarterlyService = [decimal[]]@(1.95, 2.00, 2.13, 2.20, 2.30)
$QuarterlyOther = [decimal[]]@(0.50, 0.50, 0.47, 0.45, 0.50)

# Assumptions tested across the portfolio. Range endpoints are distinct operating or economic cases.
$Initial = @{
    Growth = [decimal]0.035
    Market = [decimal]300
    SystemsShare = [decimal]0.175
    SystemsGross = [decimal]0.535
    ServiceSpend = [decimal]1.085
    Research = [decimal]0.115
    SGA = [decimal]0.043
    Capex = [decimal]0.035
    WorkingDays = [decimal]76
    Tax = [decimal]0.15
    MoatReturn = [decimal]0.19
    OperatingCash = [decimal]2.00
    Credit = [decimal]1.20
    Refinancing = $BaseRefinancingRate
    Acquisitions = [decimal]0.0045
    StubWorkingCapital = $QuarterlyStubWCI
    Depreciation = [decimal]0.093
    InstalledChambers = [decimal]0.0042
    NormalCycleLoss = [decimal]0.073
    TaiwanTrough = [decimal]90
    DenialShare = [decimal]0.10
    ChinaFinalShare = [decimal]0.14
    IntegrationShare = [decimal]0.205
    ErosionShare = [decimal]0.12
    ResetMarket = [decimal]225
}
$Ranges = [ordered]@{
    Growth = [decimal[]]@(0.027, 0.040)
    Market = [decimal[]]@(257, 343)
    SystemsShare = [decimal[]]@(0.157, 0.187)
    SystemsGross = [decimal[]]@(0.498, 0.559)
    ServiceSpend = [decimal[]]@(0.86, 1.255)
    Research = [decimal[]]@(0.100, 0.135)
    SGA = [decimal[]]@(0.037, 0.054)
    Capex = [decimal[]]@(0.026, 0.060)
    WorkingDays = [decimal[]]@(62, 91)
    Tax = [decimal[]]@(0.125, 0.195)
    MoatReturn = [decimal[]]@(0.13, 0.25)
    OperatingCash = [decimal[]]@(1.2, 3.5)
    Credit = [decimal[]]@(0.60, 1.20)
    Refinancing = [decimal[]]@(0.051, 0.072)
    Acquisitions = [decimal[]]@(0.001, 0.012)
    StubWorkingCapital = [decimal[]]@(0, 1.20)
    Depreciation = [decimal[]]@(0.075, 0.115)
    InstalledChambers = [decimal[]]@(0.0030, 0.0052)
    NormalCycleLoss = [decimal[]]@(0.012, 0.12)
    TaiwanTrough = [decimal[]]@(75, 130)
    DenialShare = [decimal[]]@(0.055, 0.125)
    ChinaFinalShare = [decimal[]]@(0.125, 0.156)
    IntegrationShare = [decimal[]]@(0.186, 0.217)
    ErosionShare = [decimal[]]@(0.100, 0.146)
    ResetMarket = [decimal[]]@(190, 255)
}
$Final = $Initial.Clone()
$Final.TaxTiming = [decimal[]]@(0,0,0.15,0.60,1,1,1,1,1,1)
$Initial.TaxTiming = [decimal[]]@(0,0.1111111111111111111111111111,0.2222222222222222222222222222,0.3333333333333333333333333333,0.4444444444444444444444444444,0.5555555555555555555555555556,0.6666666666666666666666666667,0.7777777777777777777777777778,0.8888888888888888888888888889,1)

# All series run P1 through P10. Market includes front-end plus assembly & packaging excluding test.
# New active chamber equivalents from prior Systems sales: 0.0042 index points per $1bn.
# Spend is price, attach, mix and utilization per active chamber relative to FY26. Coverage is active fleet still accessible.
[decimal]$Retirement = 0.045
$Scenarios = [ordered]@{
    A = @{
        Name='Qualified Incumbency'; Prob=0.40; Moat=$true; ReturnSpread=0.00; Fade=7
        Market=@(195,222,240,222.5,230,245,259,273,289,300)
        Share=@(0,0.179,0.170,0.170,0.170,0.172,0.174,0.175,0.175,0.175)
        Spend=@(0,1.12,1.11,1.04,1.10,1.10,1.10,1.09,1.09,1.085)
        Coverage=@(1,1,1,1,1,1,1,1,1,1)
        Other=@(0,1.3,1.3,1.25,1.5,1.6,1.7,1.8,1.9,2.0)
        ToolGM=@(.554,.554,.552,.517,.540,.548,.550,.543,.538,.535)
        ServiceGM=@(.353,.362,.363,.346,.354,.358,.360,.357,.354,.353)
        RD=@(.109,.109,.111,.121,.114,.112,.110,.112,.114,.115)
        SG=@(.046,.044,.043,.048,.045,.043,.041,.042,.043,.043)
        Capex=@(.070,.068,.058,.045,.048,.043,.040,.038,.036,.035)
        WC=@(0,0,-.004,.013,.004,0,-.002,-.003,-.004,-.004)
    }
    B = @{
        Name='Integrated Process Wins'; Prob=0.25; Moat=$true; ReturnSpread=.04; Fade=7
        Market=@(195,222,240,222.5,230,245,259,273,289,300)
        Share=@(0,.187,.190,.190,.190,.196,.199,.201,.204,.205)
        Spend=@(0,1.18,1.23,1.16,1.25,1.29,1.32,1.34,1.36,1.37)
        Coverage=@(1,1,1,1,1,1,1,1,1,1)
        Other=@(0,1.4,1.4,1.3,1.5,1.6,1.7,1.8,1.9,2.0)
        ToolGM=@(.554,.562,.571,.539,.563,.568,.572,.570,.567,.565)
        ServiceGM=@(.353,.369,.377,.356,.369,.377,.384,.384,.382,.380)
        RD=@(.109,.112,.114,.123,.114,.110,.106,.107,.108,.109)
        SG=@(.046,.043,.042,.045,.041,.040,.038,.039,.040,.040)
        Capex=@(.070,.079,.072,.052,.054,.053,.047,.045,.043,.041)
        WC=@(0,.003,.001,.013,.003,-.001,-.004,-.004,-.005,-.005)
    }
    C = @{
        Name='Qualification Erosion'; Prob=0.15; Moat=$false; ReturnSpread=0; Fade=7
        Market=@(195,222,240,222.5,230,245,259,273,289,300)
        Share=@(0,.164,.153,.147,.143,.135,.129,.125,.122,.120)
        Spend=@(0,1.08,1.04,.975,.99,.99,.98,.97,.968,.965)
        Coverage=@(1,1,.984,.970,.955,.947,.942,.941,.940,.940)
        Other=@(0,1.3,1.3,1.2,1.2,1.3,1.35,1.4,1.45,1.5)
        ToolGM=@(.554,.534,.513,.468,.483,.483,.480,.473,.469,.466)
        ServiceGM=@(.353,.347,.334,.316,.320,.320,.318,.314,.313,.312)
        RD=@(.109,.117,.122,.134,.130,.125,.123,.122,.121,.120)
        SG=@(.046,.047,.050,.057,.053,.051,.049,.049,.048,.048)
        Capex=@(.070,.058,.047,.035,.034,.033,.032,.031,.030,.029)
        WC=@(0,.005,.012,.025,.013,.010,.008,.007,.006,.005)
    }
    D = @{
        Name='China Market Closure'; Prob=0.07; Moat=$true; ReturnSpread=0; Fade=7
        Market=@(195,222,240,222.5,230,245,259,273,289,300)
        Share=@(0,.151,.140,.133,.133,.136,.138,.139,.140,.140)
        Spend=@(0,1.12,1.10,1.055,1.10,1.11,1.12,1.14,1.15,1.16)
        Coverage=@(1,.94,.879,.860,.870,.890,.912,.934,.952,.966)
        Other=@(0,1.3,1.3,1.2,1.3,1.35,1.4,1.45,1.48,1.5)
        ToolGM=@(.554,.532,.512,.480,.507,.520,.529,.527,.525,.523)
        ServiceGM=@(.353,.340,.330,.316,.335,.343,.348,.348,.347,.345)
        RD=@(.109,.120,.123,.132,.125,.118,.113,.113,.114,.115)
        SG=@(.046,.050,.053,.060,.053,.049,.046,.046,.046,.045)
        Capex=@(.070,.065,.049,.039,.042,.040,.037,.036,.035,.034)
        WC=@(0,.007,.012,.023,.013,.008,.002,0,0,-.002)
    }
    E = @{
        Name='Compute Spending Reset'; Prob=0.05; Moat=$true; ReturnSpread=0; Fade=7
        Market=@(195,199,185,171.5,175,185,196,206,216,225)
        Share=@(0,.175,.170,.170,.170,.172,.173,.174,.175,.175)
        Spend=@(0,1.08,1.04,.990,.993,1.01,1.04,1.06,1.08,1.095)
        Coverage=@(1,1,1,1,1,1,1,1,1,1)
        Other=@(0,1.3,1.2,1.1,1.2,1.25,1.30,1.38,1.44,1.50)
        ToolGM=@(.554,.530,.505,.470,.486,.505,.521,.523,.524,.525)
        ServiceGM=@(.353,.349,.335,.318,.324,.336,.346,.348,.349,.350)
        RD=@(.109,.118,.127,.137,.130,.122,.116,.116,.115,.115)
        SG=@(.046,.047,.053,.059,.055,.049,.046,.046,.045,.044)
        Capex=@(.070,.060,.050,.035,.034,.035,.035,.034,.034,.033)
        WC=@(0,.009,.016,.022,.016,.009,.005,.002,0,-.002)
    }
    F = @{
        Name='Taiwan Capacity Loss'; Prob=0.05; Moat=$true; ReturnSpread=-.02; Fade=8
        Market=@(195,222,240,90,175,202,224,239,257,265)
        Share=@(0,.179,.170,.150,.155,.157,.161,.164,.166,.168)
        Spend=@(0,1.12,1.11,.775,.95,.99,1.03,1.055,1.08,1.105)
        Coverage=@(1,1,1,.78,.85,.90,.94,.95,.96,.97)
        Other=@(0,1.3,1.3,1.0,1.0,1.12,1.22,1.32,1.42,1.50)
        ToolGM=@(.554,.554,.552,.245,.405,.468,.500,.521,.524,.522)
        ServiceGM=@(.353,.362,.363,.250,.296,.322,.338,.345,.346,.345)
        RD=@(.109,.109,.111,.201,.164,.139,.126,.117,.116,.115)
        SG=@(.046,.044,.043,.086,.070,.060,.053,.047,.046,.046)
        Capex=@(.070,.068,.058,.034,.047,.051,.045,.040,.037,.035)
        WC=@(0,0,-.004,.080,.043,.026,.012,.004,0,-.002)
    }
    H = @{
        Name='Export Privilege Denial'; Prob=0.02; Moat=$true; ReturnSpread=0; Fade=8
        Market=@(195,222,240,222.5,230,245,259,273,289,300)
        Share=@(0,.116,.100,.100,.157,.162,.164,.165,.166,.167)
        Spend=@(0,.91,.825,.835,1.015,1.06,1.09,1.105,1.13,1.15)
        Coverage=@(1,.85,.78,.79,.89,.92,.95,.97,.98,.98)
        Other=@(0,1.2,1.2,1.1,1.4,1.5,1.6,1.68,1.75,1.8)
        ToolGM=@(.554,.444,.371,.356,.484,.511,.529,.535,.533,.530)
        ServiceGM=@(.353,.292,.263,.258,.331,.342,.349,.353,.352,.351)
        RD=@(.109,.146,.158,.168,.131,.120,.113,.112,.114,.115)
        SG=@(.046,.061,.069,.073,.054,.048,.045,.044,.044,.044)
        Capex=@(.070,.044,.032,.031,.046,.049,.042,.039,.036,.035)
        WC=@(0,.032,.058,.063,.022,.013,.005,.001,0,-.002)
    }
}
$Default = @{ Id='G'; Name='Creditor Restructuring'; Prob=[decimal]0.01; Year=4
    Cash=3.4; Receivables=1.50; Inventories=.80; FixedAssetsAndIP=2.25
    SecuredAndPriority=1.10; TradeAndLease=2.00; FinancialDebt=6.00; Fees=.35
}

$NoteSchedule = @(
    @{ Year=1; Amount=1.20; Coupon=.0330 }, @{ Year=3; Amount=.70; Coupon=.0480 }
    @{ Year=4; Amount=.75; Coupon=.0175 }, @{ Year=5; Amount=.55; Coupon=.0400 }
    @{ Year=9; Amount=.50; Coupon=.0510 }, @{ Year=10; Amount=.45; Coupon=.0460 }
    @{ Year=15; Amount=.60; Coupon=.0585 }, @{ Year=21; Amount=1.00; Coupon=.0435 }
    @{ Year=24; Amount=.75; Coupon=.0275 }
)

function Get-Interest([decimal]$Debt, [decimal]$RefinancingRate, [int]$Year) {
    [decimal]$Legacy = 0
    [decimal]$LegacyInterest = 0
    foreach ($Note in $NoteSchedule) {
        if ($Note.Year -ge $Year) {
            $Legacy += [decimal]$Note.Amount
            $LegacyInterest += [decimal]$Note.Amount * [decimal]$Note.Coupon
        }
    }
    if ($Debt -lt $Legacy -and $Legacy -gt 0) {
        return $LegacyInterest * $Debt / $Legacy
    }
    return $LegacyInterest + ($Debt - $Legacy) * $RefinancingRate
}

function Get-Opening([hashtable]$Settings) {
    [decimal]$QuarterDays = ($FirstQuarterEnd - $LatestBalanceSheet).Days
    [decimal]$StubDays = ($ValuationDate - $LatestBalanceSheet).Days
    [decimal]$FirstDays = ($FirstQuarterEnd - $ValuationDate).Days
    [decimal]$NextDays = ($ValuationDate.AddYears(1) - $FiscalYearEnd).Days
    [decimal]$NextQuarterDays = ($NextFirstQuarterEnd - $FiscalYearEnd).Days
    $Weights = [decimal[]]@(($FirstDays/$QuarterDays),1,1,1,($NextDays/$NextQuarterDays))
    [decimal]$Systems = 0
    [decimal]$Services = 0
    [decimal]$Other = 0
    for ($i=0; $i -lt $Weights.Count; $i++) {
        $Systems += $QuarterlySystems[$i] * $Weights[$i]
        $Services += $QuarterlyService[$i] * $Weights[$i]
        $Other += $QuarterlyOther[$i] * $Weights[$i]
    }
    [decimal]$Q1Sales = $QuarterlySystems[0]+$QuarterlyService[0]+$QuarterlyOther[0]
    if ($FirstDays + $NextDays + 273 -ne ($ValuationDate.AddYears(1)-$ValuationDate).Days) {
        throw 'Operating periods do not cover the entire first forecast year.'
    }
    [decimal]$Q1EBIT = $QuarterlySystems[0]*[decimal]0.554+$QuarterlyService[0]*[decimal]0.353+
        $QuarterlyOther[0]*[decimal]0.30-$Q1Sales*[decimal]0.155
    [decimal]$Stub = (($Q1EBIT-$QuarterlyStubInterest)*(1-$QuarterlyStubTax)+$QuarterlyStubDandA-
        $QuarterlyStubCapex-$Settings.StubWorkingCapital-$QuarterlyStubAcquisitions)*$StubDays/$QuarterDays

    [decimal]$WC = $OpeningAR+$OpeningInventory+$OpeningOtherCurrent-$OpeningAP-$OpeningDeposits
    [decimal]$GrossExcess = $CashAndInvestments-$Settings.OperatingCash
    [decimal]$Capital = $Settings.OperatingCash+$WC+$OpeningPPE+$OpeningGoodwillAndIntangibles+
        $OtherNoncurrentAssets+$OpeningCredit-$OtherNoncurrentLiabilities
    if ($Capital -ne [decimal]26.106 + $OpeningDebt + $DividendPayable - $GrossExcess) {
        throw 'Opening capital does not reconcile to the published balance sheet.'
    }
    [pscustomobject]@{
        Systems=$Systems; Service=$Services; Other=$Other; StubDays=$StubDays
        FirstDays=$FirstDays; NextDays=$NextDays; Stub=$Stub
        GrossExcess=$GrossExcess
        Excess=$GrossExcess-$DividendPayable+$Stub
        WC=$WC; Capital=$Capital; Equity=$Capital-$OpeningDebt; L=$OpeningDebt/$Capital
    }
}

function Get-Forecast(
    [string]$Id, [hashtable]$Settings, [decimal]$Rate,
    [switch]$NoBorrow, [object]$Lock
) {
    $Path = $Scenarios[$Id]
    $Opening = Get-Opening $Settings
    [decimal]$L = $Opening.L
    if ($NoBorrow) { $L = 0 }
    [decimal]$Debt = $OpeningDebt
    [decimal]$WC = $Opening.WC
    [decimal]$PPE = $OpeningPPE
    [decimal]$Intangibles = $OpeningGoodwillAndIntangibles
    [decimal]$CreditAsset = $OpeningCredit
    [decimal]$PrevEquity = $Opening.Equity
    [decimal]$PrevSystems = $OpeningSystems
    [decimal]$PrevRevenue = $OpeningRevenue
    [decimal]$Fleet = 1
    [decimal]$Discount = 1
    [decimal]$PVFlows = 0
    [decimal]$NewNOL = 0

    $Rows = for ($Year=1; $Year -le 10; $Year++) {
        $Index = $Year-1
        [decimal]$Phase = [decimal]$Index / 9
        [decimal]$Market = [decimal]$Path.Market[$Index] * (1+($Settings.Market/$Initial.Market-1)*$Phase)
        [decimal]$Share = [decimal]$Path.Share[$Index]+($Settings.SystemsShare-$Initial.SystemsShare)*$Phase
        if ($Year -eq 4) {
            if ($Id -eq 'F') {
                $Market += $Settings.TaiwanTrough-$Initial.TaiwanTrough
            } else {
                $Market += ($Initial.NormalCycleLoss-$Settings.NormalCycleLoss)*[decimal]$Path.Market[$Index-1]
            }
        }
        switch ($Id) {
            B { $Share += ($Settings.IntegrationShare-$Initial.IntegrationShare)*$Phase }
            C { $Share += ($Settings.ErosionShare-$Initial.ErosionShare)*$Phase }
            D { $Share += ($Settings.ChinaFinalShare-$Initial.ChinaFinalShare)*$Phase }
            E { $Market += ($Settings.ResetMarket-$Initial.ResetMarket)*$Phase }
            H {
                if ($Year -ge 2 -and $Year -le 4) {
                    $Share += $Settings.DenialShare-$Initial.DenialShare
                }
            }
        }
        [decimal]$Systems = $Market*$Share
        [decimal]$NextFleet = $Fleet*(1-$Retirement)+$Settings.InstalledChambers*$PrevSystems
        [decimal]$AverageFleet = ($Fleet+$NextFleet)/2
        [decimal]$Spend = [decimal]$Path.Spend[$Index]+($Settings.ServiceSpend-$Initial.ServiceSpend)*$Phase
        [decimal]$Services = $OpeningService*$AverageFleet*$Spend*[decimal]$Path.Coverage[$Index]
        [decimal]$Other = $Path.Other[$Index]
        if ($Year -eq 1) {
            $Systems = $Opening.Systems
            $Share = $Systems/$Market
            $Services = $Opening.Service
            $Spend = $Services / ($OpeningService*$AverageFleet)
            $Other = $Opening.Other
        }
        [decimal]$Revenue = $Systems+$Services+$Other
        [decimal]$ToolGM = [decimal]$Path.ToolGM[$Index]+($Settings.SystemsGross-$Initial.SystemsGross)*$Phase
        [decimal]$ServiceGM = $Path.ServiceGM[$Index]
        [decimal]$OtherGM = .30
        if (($Id -eq 'F' -and $Year -eq 4) -or ($Id -eq 'H' -and $Year -ge 2 -and $Year -le 4)) {
            $OtherGM = .20
        }
        [decimal]$RDRate = [decimal]$Path.RD[$Index]+($Settings.Research-$Initial.Research)*$Phase
        [decimal]$SGRate = [decimal]$Path.SG[$Index]+($Settings.SGA-$Initial.SGA)*$Phase
        [decimal]$GrossProfit = $Systems*$ToolGM+$Services*$ServiceGM+$Other*$OtherGM
        [decimal]$ResearchCost = $Revenue*$RDRate
        [decimal]$SellingCost = $Revenue*$SGRate
        [decimal]$EBIT = $GrossProfit-$ResearchCost-$SellingCost
        [decimal]$CapexRate = [decimal]$Path.Capex[$Index]+($Settings.Capex-$Initial.Capex)*$Phase
        [decimal]$WorkingRisk = $Path.WC[$Index]
        [decimal]$ReceivableDays = (84-8*$Phase)+365*$WorkingRisk+($Settings.WorkingDays-$Initial.WorkingDays)*$Phase
        [decimal]$InventoryRate = .176-.041*$Phase+$WorkingRisk*[decimal]0.65
        [decimal]$APRate = .170-.028*$Phase-$WorkingRisk*[decimal]0.25
        [decimal]$DepositRate = .101-.014*$Phase-$WorkingRisk*[decimal]0.30
        if ($null -ne $Lock -and $Year -gt $Path.Fade) {
            $EBIT = $Revenue*$Lock.Margin
            $CapexRate = $Lock.CapexRate
            $ReceivableDays = $Lock.ARDays
            $InventoryRate = $Lock.InventoryRate
            $APRate = $Lock.APRate
            $DepositRate = $Lock.DepositRate
        }
        [decimal]$Capex = $Revenue*$CapexRate
        [decimal]$DandA = ($PPE+$Capex/2)*$Settings.Depreciation/(1-$AmortizationShare)
        if ($null -ne $Lock -and $Year -gt $Path.Fade) {
            $DandA = $Revenue*$Lock.DandARate
        }
        [decimal]$NewAcquisitions = $Revenue*($Settings.Acquisitions+[decimal]0.0015*(($Id -eq 'B') -as [int]))
        [decimal]$CreditUse = 0
        if ($Year -le 2) { $CreditUse = $Settings.Credit / 2 }
        $CreditAsset -= $CreditUse
        [decimal]$OtherInvestment = $NewAcquisitions-$CreditUse
        $PPE += $Capex-$DandA*(1-$AmortizationShare)
        $Intangibles += $NewAcquisitions-$DandA*$AmortizationShare

        [decimal]$AR = $Revenue*$ReceivableDays/365
        [decimal]$Inventory = $Revenue*$InventoryRate
        [decimal]$OtherCurrent = $Revenue*[decimal]0.044
        [decimal]$AP = $Revenue*$APRate
        [decimal]$Deposits = $Revenue*$DepositRate
        [decimal]$NextWC = $AR+$Inventory+$OtherCurrent-$AP-$Deposits
        [decimal]$WCI = $NextWC-$WC
        [decimal]$Investment = $Capex-$DandA+$WCI+$OtherInvestment

        [decimal]$OpeningYearDebt = $Debt
        [decimal]$Interest = Get-Interest $OpeningYearDebt $Settings.Refinancing $Year
        [decimal]$EBT = $EBIT-$Interest
        [decimal]$TaxRate = $Settings.Tax-[decimal]0.015*(1-$Settings.TaxTiming[$Index])
        [decimal]$Taxable = [math]::Max([decimal]0,$EBT)
        [decimal]$UsedNOL = [math]::Min($NewNOL,$Taxable*[decimal]0.80)
        $NewNOL = $NewNOL-$UsedNOL+[math]::Max([decimal]0,-$EBT)
        [decimal]$Tax = ($Taxable-$UsedNOL)*$TaxRate
        [decimal]$Income = $EBT-$Tax
        [decimal]$Borrow = [math]::Max(-$Debt,$L*$Investment)
        $Debt += $Borrow
        [decimal]$Owner = $Income-$Investment+$Borrow
        $Discount *= 1+$Rate
        [decimal]$PV = $Owner/$Discount
        $PVFlows += $PV

        [decimal]$Assets = $Settings.OperatingCash+$AR+$Inventory+$OtherCurrent+$PPE+$Intangibles+
            $OtherNoncurrentAssets+$CreditAsset
        [decimal]$OpLiabilities = $AP+$Deposits+$OtherNoncurrentLiabilities
        [decimal]$Equity = $PrevEquity+$Income-$Owner
        [decimal]$BalanceCheck = $Assets-$OpLiabilities-$Debt-$Equity
        if ([math]::Abs($BalanceCheck) -gt [decimal]0.0000001) { throw "Balance check failed for $Id year $Year" }
        if ($PPE -lt 0 -or $Intangibles -lt 0 -or $Debt -lt 0) { throw "Invalid book balances in $Id year $Year" }
        [pscustomobject]@{
            Id=$Id; Year=$Year; End=$ValuationDate.AddYears($Year).ToString('yyyy-MM-dd')
            Market=$Market; Share=$Share; Fleet=$AverageFleet; Spend=$Spend; Coverage=$Path.Coverage[$Index]
            Systems=$Systems; Service=$Services; Other=$Other; Revenue=$Revenue; Growth=$Revenue/$PrevRevenue-1
            ToolGM=$ToolGM; ServiceGM=$ServiceGM; OtherGM=$OtherGM; COGS=$Revenue-$GrossProfit
            Research=$ResearchCost; SGandA=$SellingCost; SBCEmbedded=$Revenue*[decimal]0.021
            EBIT=$EBIT; Margin=$EBIT/$Revenue; Interest=$Interest; Tax=$Tax; TaxRate=$TaxRate; UsedNOL=$UsedNOL
            CashTax=$Tax-$CreditUse; NetIncome=$Income; DandA=$DandA; DandARate=$DandA/$Revenue
            Capex=$Capex; CapexRate=$CapexRate; WCI=$WCI; OtherInvestment=$OtherInvestment
            Acquisitions=$NewAcquisitions; CreditUsed=$CreditUse; NetInvestment=$Investment
            NetBorrow=$Borrow; Owner=$Owner; PV=$PV; DiscountFactor=1/$Discount
            AR=$AR; ARDays=$ReceivableDays; Inventory=$Inventory; InventoryRate=$InventoryRate
            OtherCurrent=$OtherCurrent; AP=$AP; APRate=$APRate; Deposits=$Deposits; DepositRate=$DepositRate
            WC=$NextWC; PPE=$PPE; Intangibles=$Intangibles; CreditAsset=$CreditAsset
            OpAssets=$Assets; OpLiabilities=$OpLiabilities; InvestedCapital=$Assets-$OpLiabilities
            Debt=$Debt; Equity=$Equity; BalanceCheck=$BalanceCheck
        }
        $WC = $NextWC
        $Fleet = $NextFleet
        $PrevSystems = $Systems
        $PrevRevenue = $Revenue
        $PrevEquity = $Equity
    }

    $Last = $Rows[-1]
    [decimal]$TerminalGrowth = $Settings.Growth
    [decimal]$Return = $Rate
    if ($Path.Moat) { $Return = $Settings.MoatReturn+[decimal]$Path.ReturnSpread }
    if ($Return -le $TerminalGrowth -or $Rate -le $TerminalGrowth) { throw 'Invalid terminal assumptions.' }
    [decimal]$TerminalRevenue = $Last.Revenue*(1+$TerminalGrowth)
    [decimal]$TerminalEBIT = $TerminalRevenue*$Last.Margin
    [decimal]$TerminalInterest = Get-Interest $Debt $Settings.Refinancing 11
    [decimal]$TerminalNOPAT = $TerminalEBIT*(1-$Settings.Tax)
    [decimal]$TerminalNI = ($TerminalEBIT-$TerminalInterest)*(1-$Settings.Tax)
    [decimal]$TerminalReinvestment = ($TerminalGrowth/$Return)*$TerminalNOPAT
    [decimal]$TerminalBorrow = $L*$TerminalReinvestment
    [decimal]$TerminalOwner = $TerminalNI-$TerminalReinvestment+$TerminalBorrow
    [decimal]$TerminalValue = $TerminalOwner/($Rate-$TerminalGrowth)
    [decimal]$PVTerminal = $TerminalValue/$Discount
    [decimal]$Raw = ($PVFlows+$PVTerminal+$Opening.Excess)/$Shares
    [pscustomobject]@{
        Id=$Id; Name=$Path.Name; Probability=[decimal]$Path.Prob; Rows=$Rows; Rate=$Rate; R=$Return
        ReinvestRate=$TerminalGrowth/$Return; TerminalRevenue=$TerminalRevenue
        TerminalEBIT=$TerminalEBIT; TerminalInterest=$TerminalInterest
        TerminalNOPAT=$TerminalNOPAT; TerminalNetIncome=$TerminalNI; TerminalInvestment=$TerminalReinvestment
        TerminalBorrow=$TerminalBorrow; TerminalOwner=$TerminalOwner; TerminalValue=$TerminalValue
        PVFlows=$PVFlows; PVTerminal=$PVTerminal; Excess=$Opening.Excess
        Unfloored=$Raw; Value=[math]::Max([decimal]0,$Raw); Fade=$Path.Fade
    }
}

function Get-Default([decimal]$Rate) {
    [decimal]$Proceeds = [decimal]$Default.Cash+[decimal]$Default.Receivables+
        [decimal]$Default.Inventories+[decimal]$Default.FixedAssetsAndIP
    [decimal]$Claims = [decimal]$Default.SecuredAndPriority+[decimal]$Default.TradeAndLease+
        [decimal]$Default.FinancialDebt+[decimal]$Default.Fees
    [decimal]$Discount = 1
    for ($Year=1; $Year -le $Default.Year; $Year++) { $Discount *= 1+$Rate }
    [decimal]$Raw = ($Proceeds-$Claims)/$Discount/$Shares
    [pscustomobject]@{
        Id=$Default.Id; Name=$Default.Name; Probability=$Default.Prob; Proceeds=$Proceeds; Claims=$Claims
        Unfloored=$Raw; Value=[math]::Max([decimal]0,$Raw)
    }
}

function Get-Weighted([hashtable]$Settings) {
    [decimal]$Total = 0
    foreach ($Id in $Scenarios.Keys) {
        $Case = Get-Forecast $Id $Settings $BaseRate
        $Total += $Case.Probability*$Case.Value
    }
    $Failure = Get-Default $BaseRate
    return $Total+$Failure.Probability*$Failure.Value
}

[decimal]$Check = [decimal]100/([decimal]1.1*[decimal]1.1)
if ([math]::Round($Check,4) -ne [decimal]82.6446) { throw 'Known discount-factor check failed.' }
$Settings = $Final
if ($Edition -eq 'Initial') { $Settings = $Initial }
$Opening = Get-Opening $Settings
$Cases = foreach ($Id in $Scenarios.Keys) { Get-Forecast $Id $Settings $BaseRate }
$Failure = Get-Default $BaseRate
[decimal]$Prob = $Failure.Probability
[decimal]$Weighted = 0
foreach ($Case in $Cases) { $Prob += $Case.Probability; $Weighted += $Case.Probability*$Case.Value }
if ($Prob -ne 1) { throw 'Probabilities must sum to one.' }
$Weighted += $Failure.Probability*$Failure.Value
"Sourced rate {0:P2}; terminal growth {1:P2}; L {2:P6}; stub {3:N6}; excess {4:N6}; weighted value {5:N6}" -f $BaseRate,$Settings.Growth,$Opening.L,$Opening.Stub,$Opening.Excess,$Weighted
"Opening stub days {0}; P1 FY27 Q1 days {1}; P1 FY28 Q1 days {2}; opening capital {3:N4}; opening operating equity {4:N4}" -f $Opening.StubDays,$Opening.FirstDays,$Opening.NextDays,$Opening.Capital,$Opening.Equity
$Cases | Format-Table Id,Probability,Unfloored,Value,PVFlows,PVTerminal,TerminalOwner,R,ReinvestRate -AutoSize
$Failure | Format-List

$Sensitivities = foreach ($Case in $Cases) {
    $Id = $Case.Id
    $PreFade = $Case.Rows[$Case.Fade-1]
    [pscustomobject]@{
        Id=$Id
        Minus100=(Get-Forecast $Id $Settings ($BaseRate-[decimal]0.01)).Value
        Plus100=(Get-Forecast $Id $Settings ($BaseRate+[decimal]0.01)).Value
        NoBorrow=(Get-Forecast $Id $Settings $BaseRate -NoBorrow).Value
        Frozen=(Get-Forecast $Id $Settings $BaseRate -Lock $PreFade).Value
    }
}
$Sensitivities += [pscustomobject]@{ Id='G'; Minus100=0; Plus100=0; NoBorrow=0; Frozen=0 }
$Sensitivities | Format-Table -AutoSize

$Tests = foreach ($Key in $Ranges.Keys) {
    $LowInput = $Settings.Clone()
    $HighInput = $Settings.Clone()
    $LowInput[$Key],$HighInput[$Key] = $Ranges[$Key]
    [decimal]$LowValue = Get-Weighted $LowInput
    [decimal]$HighValue = Get-Weighted $HighInput
    [pscustomobject]@{
        Assumption=$Key; Base=$Settings[$Key]; Low=$LowInput[$Key]; High=$HighInput[$Key]
        LowWeighted=$LowValue; HighWeighted=$HighValue; Span=[math]::Abs($HighValue-$LowValue)
    }
}
$Tests = $Tests | Sort-Object Span -Descending
$Tests | Format-Table -AutoSize

if ($Export) {
    $Rows = foreach ($Case in $Cases) { $Case.Rows }
    $Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$Edition-schedules.csv") -NoTypeInformation -Encoding UTF8
    $Tests | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$Edition-ranges.csv") -NoTypeInformation -Encoding UTF8
    $Sensitivities | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$Edition-sensitivities.csv") -NoTypeInformation -Encoding UTF8
    $Cases | Select-Object -Property * -ExcludeProperty Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$Edition-terminal.csv") -NoTypeInformation -Encoding UTF8
}
