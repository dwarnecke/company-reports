# Anthropic ANT owner cash flow model. USD billions and billions of shares.
# Inputs use decimal arithmetic. Base is the first published yield as of the intraday valuation cut-off.
$cfg = [ordered]@{
    Treasury=[decimal]0.0484; ERP=[decimal]0.0462; Growth=[decimal]0.040
    BaseShares=[decimal]17.500920360; BenefitShares=[decimal]0.846840960; BenefitRelease=[decimal]0; OptionProceeds=[decimal]5.16333723663
    CashProForma=[decimal]244.552; AssetReserve=[decimal]17.675; SettlemReserve=[decimal]0.450
    Federal=[decimal]0.21; OtherTax=[decimal]0.04; ForeignFloor=[decimal]0.004
    FedNOL=[decimal]8.2; StateNOL=[decimal]4.2; FedCredit=[decimal]0.656; StateCredit=[decimal]0.343
    InitialNOLUse=[decimal]0.80; AnnualTaxShield=[decimal]1.60; NOLOffset=[decimal]0.80
    DebtCoupon=[decimal]0.068; DepRate=[decimal]0.25; HalfDepRate=[decimal]0.125
    MeterRelativeCloudPrice=[decimal]0.92; PartnerTake=[decimal]0.18; InitialPartnerTake=[decimal]0.20
    OpeningDebt=[decimal]1.674; OpeningPPE=[decimal]3.061
    OpeningAR=[decimal]7.892; OpeningTradePrepaid=[decimal]1.233; OpeningAdjustedAP=[decimal]6.596
    OpeningDeferred=[decimal]1.971; OperatingLeaseAsset=[decimal]2.839; OperatingLeaseDebt=[decimal]2.810
    OtherLongAssets=[decimal]3.371; Goodwill=[decimal]0.595; Restricted=[decimal]2.590
    OtherOpLiab=[decimal]0.649
    Q4RevenueOct=[decimal]6.75; Q4RevenueNov=[decimal]7.30; Q4RevenueDec=[decimal]7.70
    Q4UsageMix=[decimal]0.80; Q4ComputeCash=[decimal]12.80; Q4PersonnelCash=[decimal]1.00
    Q4SBC=[decimal]1.35; Q4PartnerSales=[decimal]2.95; Q4Admin=[decimal]2.05
    Q4Capex=[decimal]1.85; Q4Dep=[decimal]0.24; Q4Other=[decimal]2.25; Q4Working=[decimal]1.60
    Q4Tax=[decimal]0.36; Q4IntOnDebt=[decimal]0.029; StubTreasuryInterest=[decimal]1.45
    # Quarterly 2026 remainder, followed by calendar 2027–2045. Terms remain live where included.
    Contract= [decimal[]]@(15.6,76,106,128,126,77,62,55,45,38,36,23,20,16,15,13,13,12,12,12.3)
    Q4CapacityCapCredit=[decimal]0.65; CapacityOtherCredit=[decimal]0.65
    # Parameterized research tests. These alter the inputs one at a time.
    CommonPaidVolume=[decimal]1; RapidPaidVolume=[decimal]1; PortablePaidVolume=[decimal]1
    MatureInferenceCost=[decimal]1; NetMeterPrice=[decimal]1
    CapitalIntensity=[decimal]1; TakeOrPay=[decimal]1; LateReinvestment=[decimal]1
    DaysShift=[decimal]0; OwnerSBC=([decimal]0.047/[decimal]0.042); ExitRecovery=[decimal]1
}
# Account equivalents in millions, job equivalents per account in thousands, realized direct USD/job,
# paid seats in millions and average USD/seat/month. Values are modeled, not company disclosures.
# Cost ratios are to revenue except inference (API job value before marketplace price discount).
$paths = [ordered]@{
A = @{
    Name='Embedded Claude'; Prob=[decimal]0.35; Fade=6; CloudStart=.55; CloudEnd=.36; PayablesDays=41
    Accounts=@(2.0,2.8,3.7,4.5,5.5,6.6,7.9,9.0,10.0,10.7)
    Jobs=@(135,164,188,203,219,237,254,264,272,278)
    Prices=@(.320,.282,.248,.211,.175,.160,.145,.137,.132,.128)
    Seats=@(43,58,72,91,116,143,172,191,207,216)
    SeatPrice=@(38,37,36,34,32,31,30,29,29,29)
    Inference=@(.43,.42,.39,.37,.35,.33,.32,.31,.31,.31)
    SeatServe=@(.42,.41,.40,.38,.37,.36,.35,.34,.34,.34)
    Training=@(.145,.142,.132,.12,.115,.105,.097,.09,.085,.08)
    Idle=@(.045,.05,.04,.033,.032,.03,.025,.024,.024,.024)
    Personnel=@(.048,.048,.047,.045,.043,.043,.042,.041,.040,.040)
    SBC=@(.052,.052,.051,.049,.047,.046,.044,.043,.042,.042)
    Sales=@(.05,.049,.047,.045,.043,.042,.041,.040,.039,.039)
    Admin=@(.10,.091,.088,.082,.079,.075,.071,.069,.067,.067)
    Capex=@(.055,.083,.104,.119,.131,.14,.145,.145,.143,.141)
    Other=@(.030,.035,.042,.044,.045,.045,.046,.045,.045,.044)
    DSO=@(42,41,40,39,38,37,36,35,35,35)
    Honor=@(1,1,1,1,1,1,1,1,1,1)
}
B = @{
    Name='Portable Models'; Prob=[decimal]0.25; Fade=6; CloudStart=.56; CloudEnd=.66; PayablesDays=45
    Accounts=@(1.8,2.4,3.15,3.85,4.55,5.25,6.0,6.6,7.08,7.35)
    Jobs=@(135,153,167,184,196,208,217,227,233,240)
    Prices=@(.300,.241,.192,.157,.130,.119,.110,.103,.100,.099)
    Seats=@(40,48,58,65,72,76,84,90,98,101)
    SeatPrice=@(34,33,32,29,27,26,25,24,24,23)
    Inference=@(.43,.46,.50,.51,.49,.46,.43,.40,.39,.39)
    SeatServe=@(.44,.43,.42,.40,.39,.37,.36,.35,.35,.35)
    Training=@(.142,.135,.116,.093,.083,.072,.063,.059,.056,.056)
    Idle=@(.052,.055,.06,.055,.047,.039,.032,.027,.023,.022)
    Personnel=@(.049,.048,.046,.043,.041,.041,.04,.04,.04,.04)
    SBC=@(.055,.056,.055,.05,.045,.042,.039,.038,.037,.037)
    Sales=@(.055,.052,.047,.043,.04,.038,.035,.033,.032,.032)
    Admin=@(.106,.104,.100,.095,.088,.084,.08,.076,.072,.072)
    Capex=@(.05,.068,.083,.09,.092,.094,.095,.097,.098,.098)
    Other=@(.031,.034,.043,.045,.041,.032,.027,.026,.025,.025)
    DSO=@(43,45,47,47,46,45,45,44,44,44)
    Honor=@(1,.97,.94,.90,.90,.93,.95,.96,.98,1)
}
C = @{
    Name='Autonomous Work'; Prob=[decimal]0.20; Fade=12; CloudStart=.55; CloudEnd=.30; PayablesDays=39
    Accounts=@(2.4,3.6,5.1,7.1,9.4,12.0,14.8,17.8,20.4,22.8,25.2,27.8,30.5,33.1,35.6,38,40.3,42.6,45,46.8)
    Jobs=@(144,177,214,242,271,290,310,329,347,364,379,394,409,424,438,451,464,477,491,498)
    Prices=@(.34,.32,.286,.23,.174,.155,.141,.133,.123,.115,.111,.108,.106,.104,.103,.102,.101,.100,.098,.098)
    Seats=@(50,80,110,146,190,235,285,336,379,410,439,470,502,536,570,604,640,675,710,742)
    SeatPrice=@(42,43,43,42,41,40,36,33,31,30,29,28,28,27,27,26,26,25,25,25)
    Inference=@(.42,.39,.36,.34,.32,.30,.29,.28,.27,.26,.255,.252,.25,.249,.248,.247,.246,.245,.245,.245)
    SeatServe=@(.41,.40,.38,.37,.36,.35,.34,.33,.32,.31,.31,.31,.31,.31,.31,.31,.31,.31,.31,.31)
    Training=@(.18,.17,.163,.157,.151,.145,.139,.134,.129,.124,.122,.118,.114,.110,.107,.104,.101,.098,.096,.095)
    Idle=@(.05,.048,.046,.043,.04,.038,.035,.033,.031,.029,.028,.027,.027,.027,.027,.027,.027,.027,.027,.027)
    Personnel=@(.051,.05,.049,.048,.047,.046,.045,.044,.043,.042,.041,.04,.039,.038,.037,.036,.035,.035,.035,.035)
    SBC=@(.064,.061,.058,.055,.052,.05,.048,.046,.044,.042,.04,.039,.038,.037,.036,.035,.035,.035,.035,.035)
    Sales=@(.051,.049,.047,.045,.043,.042,.041,.04,.039,.038,.037,.036,.035,.035,.035,.035,.035,.035,.035,.035)
    Admin=@(.103,.095,.089,.085,.082,.08,.078,.076,.074,.073,.071,.069,.067,.065,.064,.063,.062,.061,.06,.06)
    Capex=@(.08,.118,.147,.164,.177,.182,.185,.188,.189,.188,.188,.188,.188,.188,.187,.186,.185,.184,.183,.182)
    Other=@(.041,.048,.055,.058,.061,.064,.065,.066,.067,.068,.068,.068,.068,.067,.067,.066,.064,.060,.056,.052)
    DSO=@(42,41,40,39,38,37,36,35,34,33,33,33,33,33,32,32,32,32,32,32)
    Honor=@(1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1)
}
S = @{
    Name='Supplier Squeeze'; Prob=[decimal]0.10; Fade=6; CloudStart=.57; CloudEnd=.67; PayablesDays=34
    Accounts=@(1.86,2.45,3.03,3.55,4.15,4.68,5.33,5.95,6.52,6.83)
    Jobs=@(135,157,176,197,211,224,234,243,249,252)
    Prices=@(.315,.278,.241,.204,.164,.153,.142,.133,.130,.130)
    Seats=@(40,50,62,75,87,100,115,127,138,147)
    SeatPrice=@(36,35,34,33,31,30,29,28,28,28)
    Inference=@(.46,.45,.45,.44,.43,.42,.40,.39,.38,.38)
    SeatServe=@(.46,.45,.44,.43,.42,.41,.40,.39,.38,.38)
    Training=@(.144,.138,.131,.124,.116,.105,.096,.091,.086,.085)
    Idle=@(.056,.060,.060,.055,.051,.046,.042,.039,.036,.035)
    Personnel=@(.048,.047,.046,.045,.044,.043,.043,.042,.042,.042)
    SBC=@(.054,.054,.053,.050,.047,.045,.043,.042,.041,.041)
    Sales=@(.052,.050,.048,.046,.044,.042,.040,.039,.038,.038)
    Admin=@(.105,.098,.093,.088,.083,.080,.078,.075,.073,.073)
    Capex=@(.05,.064,.078,.091,.103,.111,.115,.116,.114,.112)
    Other=@(.034,.04,.047,.050,.047,.043,.037,.032,.027,.023)
    DSO=@(44,46,48,50,51,51,50,50,49,49)
    Honor=@(.98,.92,.91,.92,.95,.96,.97,.98,.99,1)
}
R = @{
    Name='Restricted Frontier'; Prob=[decimal]0.06; Fade=6; CloudStart=.55; CloudEnd=.49; PayablesDays=41
    Accounts=@(1.66,1.93,2.22,2.67,3.10,3.80,4.57,5.25,5.75,6.03)
    Jobs=@(125,139,157,178,192,207,219,227,233,238)
    Prices=@(.322,.290,.263,.216,.164,.152,.143,.140,.134,.133)
    Seats=@(35,41,49,60,69,80,98,113,124,131)
    SeatPrice=@(36,35,34,33,32,31,30,29,29,29)
    Inference=@(.43,.45,.46,.45,.42,.39,.37,.36,.35,.34)
    SeatServe=@(.43,.43,.42,.41,.39,.38,.37,.36,.36,.36)
    Training=@(.142,.128,.119,.114,.103,.096,.09,.086,.082,.08)
    Idle=@(.049,.055,.053,.048,.042,.038,.033,.028,.026,.025)
    Personnel=@(.053,.052,.051,.05,.048,.047,.046,.044,.043,.043)
    SBC=@(.057,.056,.055,.052,.05,.047,.045,.044,.043,.043)
    Sales=@(.05,.049,.047,.045,.043,.041,.04,.038,.037,.037)
    Admin=@(.123,.126,.127,.122,.117,.111,.106,.103,.101,.101)
    Capex=@(.047,.057,.066,.077,.087,.097,.106,.113,.117,.115)
    Other=@(.036,.040,.044,.043,.041,.038,.035,.031,.027,.025)
    DSO=@(45,47,49,49,48,47,46,45,45,45)
    Honor=@(1,.95,.88,.84,.87,.92,.94,.96,.98,1)
}
}
$distress = [ordered]@{
    Prob=[decimal]0.04; Years=4
    CashCollections=[decimal[]]@(65,58,50,43); CashUses=[decimal[]]@(95,125,140,115)
    Secured=[decimal]12; FinanceLeaseAndPriority=[decimal]12; Administrative=[decimal]7
    Trade=[decimal]15; AmazonUnconvertedCash=[decimal]5.4; RejectionClaims=[decimal]64
    CashRealized=[decimal]12; GrossAR=[decimal]6; ARRecover=[decimal]0.60
    GrossEquipment=[decimal]30; EquipmentRecover=[decimal]0.25; IPAndBusiness=[decimal]15
}
foreach ($path in $paths.Values) {
    foreach ($key in @('Accounts','Jobs','Prices','Seats','SeatPrice','Inference','SeatServe','Training','Idle','Personnel','SBC','Sales','Admin','Capex','Other','DSO','Honor')) {
        $path[$key] = [decimal[]]$path[$key]
    }
    foreach ($key in @('CloudStart','CloudEnd','PayablesDays')) { $path[$key] = [decimal]$path[$key] }
}



