param([switch]$WriteFiles)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# All money in USD millions, physical lithium volume in kt LCE, price in USD/kg.
$Treasury = [decimal]'0.0508'
$Premium = [decimal]'0.0462'
$Rate = $Treasury + $Premium
$ValuationDate = [datetime]'2026-12-04'
$ShareCount = [decimal]'137.816'
$Growth = [decimal]'0.030'
$Inflation = [decimal]'0.020'
$TerminalReturn = [decimal]'0.120'

# Latest quarter balance sheet, and mid-quarter cash bridge.
$ReportedCash = [decimal]'1845.999'
$ReportedDebt = [decimal]'1881.352'
$ReportedEquity = [decimal]'10820.029'
$OperatingCash = [decimal]600
$TrappedCash = [decimal]250
$PublicInvestments = [decimal]'22.209'
$OpeningReceivables = [decimal]'751.440'
$OpeningInventory = [decimal]'1392.595'
$OpeningPrepaids = [decimal]'242.729'
$OpeningPayables = [decimal]'1014.156'
$OpeningAccrued = [decimal]'434.530'
$OpeningDeferredRevenue = [decimal]'371.275'
$OpeningPPE = [decimal]'8383.981'
$OpeningProductive = $OpeningPPE + [decimal]'198.105'
$OpeningOperatingStakes = [decimal]'1023.600'
$Q3FYTDRevenue = [decimal]'4725.141'
$Q3FYTDSpend = [decimal]'250.781'
$FY2026Spend = [decimal]325
$Q4DA = [decimal]188
$Q4CFO = [decimal]320
$CommonDividend = [decimal]'48.384'
$PreferredDividend = [decimal]'41.683'
$StubBefore = [decimal]65 / [decimal]92
$StubAfter = [decimal]27 / [decimal]92
$FY2027Portion = [decimal]338 / [decimal]365
$CreditUseP1 = [decimal]20
$DebtCost = [decimal]'0.056'
$ChileFiscalTaxRates = @([decimal]'.27',[decimal]'.255',[decimal]'.24',[decimal]'.23')
$OtherTax = [decimal]'0.25'
$WindfieldTax = [decimal]'0.30'
$WindfieldPriceCapture = [decimal]'0.67'
$WindfieldCost = [decimal]'4.50'
$WindfieldPayout = [decimal]'0.80'
$FeedCost = [decimal]'7.55'
$ChileCost = [decimal]'5.65'
$PriceLinkedFeed = [decimal]'0.36'
$BromineCost = [decimal]'0.61'
$SpecLiCost = [decimal]'0.69'
$PCSCost = [decimal]'0.76'
$SpecMinority = [decimal]'0.038'
$SustainingFixed = [decimal]280
$SustainingPerKt = [decimal]'0.57'
$DepreciationRate = [decimal]'0.0645'
$InventoryDays = [decimal]109
$PayablesDays = [decimal]82
$ARate = [decimal]'0.123'
$AccruedRate = [decimal]'0.071'
$OtherCurrentAssetRate = [decimal]'0.038'
$DeferredMatureRate = [decimal]'0.014'
$FadeStart = 8
$LagBlend = [decimal]'0.30'

# Each case has separate physical, mix, non-lithium and expansion inputs.
# Specialty and PCS units use index bases of 100. Prices and the capital inputs are in constant 2026 dollars.
$Cases = @(
    @{
        ID = 'A'; Name = 'Brownfield Growth'; Probability = [decimal]'0.60'; Size = @(6840,9000)
        Volume = @(238,247,262,285,315,343,365,382,394,400)
        Price = @(19.3,12.2,6.75,12.7,16,17.5,17.7,17.7,17.0,17.0)
        Brine = @(62,62,64,66,69,71,73,75,76,77)
        SaltMix = @(.82,.82,.81,.83,.85,.86,.86,.87,.87,.87)
        WindfieldVol = @(110,115,120,126,131,135,139,142,144,146)
        BromineUnits = @(103,104,103,107,112,116,120,125,129,132)
        SpecLiUnits = @(103,104,105,110,115,121,126,132,137,140)
        PCSUnits = @(101,102,100,103,106,109,111,113,115,116)
        SpecPrice = @(1.01,1.00,.99,1.00,1.01,1.03,1.05,1.06,1.06,1.065)
        GrowthCapex = @(140,205,70,250,380,315,280,190,135,105)
        RenewalCapex = @(0,0,0,0,0,0,0,80,145,205)
    },
    @{
        ID = 'B'; Name = 'Contracted Expansion'; Probability = [decimal]'0.20'; Size = @(8430,12380)
        Volume = @(238,251,262,316,390,435,490,515,530,540)
        Price = @(19.3,12.3,6.75,13.4,17,18.0,18.8,18.8,18.25,18.0)
        Brine = @(62,63,65,77,89,100,112,124,128,130)
        SaltMix = @(.82,.83,.81,.84,.88,.90,.91,.92,.92,.92)
        WindfieldVol = @(110,116,121,129,136,143,150,156,161,164)
        BromineUnits = @(103,104,103,107,112,118,123,128,132,135)
        SpecLiUnits = @(103,104,105,110,115,122,129,137,143,147)
        PCSUnits = @(101,102,100,103,106,110,113,116,119,120)
        SpecPrice = @(1.01,1.00,.99,1.00,1.01,1.03,1.05,1.06,1.065,1.07)
        GrowthCapex = @(140,440,580,850,1100,990,780,570,385,242)
        RenewalCapex = @(0,0,0,0,0,0,0,100,210,340)
    },
    @{
        ID = 'C'; Name = 'Sodium Substitution'; Probability = [decimal]'0.10'; Size = @(4950,5770)
        Volume = @(238,248,262,259,260,263,269,278,285,290)
        Price = @(19.3,11.8,6.75,10.4,12.5,13.3,13.5,13.5,13.05,13.0)
        Brine = @(62,63,65,68,68,69,70,71,72,72)
        SaltMix = @(.82,.81,.80,.81,.81,.82,.82,.83,.83,.83)
        WindfieldVol = @(110,114,118,120,122,124,127,130,132,134)
        BromineUnits = @(103,103,102,104,108,111,115,119,121,124)
        SpecLiUnits = @(103,102,101,103,106,108,110,113,116,118)
        PCSUnits = @(101,101,99,100,103,104,106,107,108,109)
        SpecPrice = @(1.01,1.00,.98,.99,1.00,1.01,1.025,1.04,1.05,1.055)
        GrowthCapex = @(140,117,40,98,118,106,132,114,98,80)
        RenewalCapex = @(0,0,0,0,0,0,0,0,0,0)
    },
    @{
        ID = 'D'; Name = 'Chile Curtailment'; Probability = [decimal]'0.07'; Size = @(5625,7590)
        Volume = @(211,221,232,240,255,281,300,320,330,340)
        Price = @(19.0,12.0,6.65,11.8,15.0,16.2,16.9,16.75,16.2,16.0)
        Brine = @(34,19,10,9,9,9,9,9,9,9)
        SaltMix = @(.79,.77,.76,.77,.78,.79,.79,.80,.80,.80)
        WindfieldVol = @(110,115,120,128,132,137,140,143,145,147)
        BromineUnits = @(103,104,103,107,111,115,119,123,126,129)
        SpecLiUnits = @(103,104,104,108,112,117,122,127,132,135)
        PCSUnits = @(101,102,100,103,105,108,110,112,114,115)
        SpecPrice = @(1.01,1.00,.99,1.00,1.01,1.03,1.05,1.06,1.06,1.06)
        GrowthCapex = @(145,201,170,385,455,425,360,280,210,160)
        RenewalCapex = @(0,0,0,0,0,0,0,30,65,80)
    }
)
$Distress = @{
    ID = 'E'; Name = 'Financial Restructuring'; Probability = [decimal]'0.03'; Period = 4
    PPERate = [decimal]'.24'; WindfieldRate = [decimal]'.62'; RefiningRate = [decimal]'.25'
    WorkingCapitalProceeds = [decimal]255; NetCashAfterBurn = [decimal]220
    RevolverDraw = [decimal]1200; LeaseOtherSeniorAndCleanup = [decimal]480
    TransactionCost = [decimal]225; NCIClaim = [decimal]160
}
# Initial source-bounded screening endpoints. Absolute levels, not percentage bands.
$Screen = @(
    @{ Key = 'PriceShift'; Low = -2.50; High = 3.00; Base = 0; Name = 'P4 onward realized lithium price, absolute USD/kg shift' },
    @{ Key = 'FeedCost'; Low = 6.60; High = 9.25; Base = $FeedCost; Name = 'Non-brine base operating cost per kg LCE' },
    @{ Key = 'VolumeCoverage'; Low = .84; High = 1.20; Base = 1; Name = 'P4 onward saleable tonnes, ramp attainment' },
    @{ Key = 'SustainingFixed'; Low = 225; High = 430; Base = $SustainingFixed; Name = 'Sustaining capex fixed component, real USDm' },
    @{ Key = 'WindfieldCapture'; Low = .58; High = .72; Base = $WindfieldPriceCapture; Name = 'Spodumene realization relative to ALB LCE price' },
    @{ Key = 'TerminalGrowth'; Low = .020; High = .038; Base = $Growth; Name = 'Nominal perpetual growth' },
    @{ Key = 'TerminalReturn'; Low = .097; High = .1304; Base = $TerminalReturn; Name = 'Return on terminal new capital' },
    @{ Key = 'InventoryDays'; Low = 82; High = 140; Base = $InventoryDays; Name = 'Inventory days on eligible costs' },
    @{ Key = 'OtherTax'; Low = .21; High = .30; Base = $OtherTax; Name = 'Ordinary cash tax outside Chile and Windfield' },
    @{ Key = 'Q4CFO'; Low = 210; High = 406; Base = $Q4CFO; Name = 'Q4 operating cash estimate for valuation-date bridge' },
    @{ Key = 'TroughPrice'; Low = 5.75; High = 8.25; Base = 6.75; Name = 'P3 realized lithium price per kg, A to C' },
    @{ Key = 'Payout'; Low = .60; High = .90; Base = $WindfieldPayout; Name = 'Mature Windfield dividend payout' },
    @{ Key = 'DepreciationRate'; Low = .054; High = .075; Base = $DepreciationRate; Name = 'D&A relative to opening productive assets' },
    @{ Key = 'BorrowingCost'; Low = .043; High = .066; Base = $DebtCost; Name = 'Blended opening debt cost' },
    @{ Key = 'LiPriceShare'; Low = .29; High = .43; Base = $PriceLinkedFeed; Name = 'Price-linked feed cost passthrough' },
    @{ Key = 'BromineCost'; Low = .56; High = .67; Base = $BromineCost; Name = 'Bromine cash variable cost / revenue-indexed 2026 base' }
)
$Settings = @{}
foreach ($Assumption in $Screen) { $Settings[$Assumption.Key] = [decimal]$Assumption.Base }

function Get-Bridge($Inputs) {
    $InvestedCapital = $ReportedDebt + $ReportedEquity - ($ReportedCash - $OperatingCash - $TrappedCash) - $PublicInvestments
    $PreCapex = ($FY2026Spend - $Q3FYTDSpend) * $StubBefore
    $CashAtDate = $ReportedCash + $Inputs.Q4CFO * $StubBefore - $PreCapex - $CommonDividend - $PreferredDividend
    $Securities = $PublicInvestments
    $WC = $OpeningReceivables + $OpeningInventory + $OpeningPrepaids - $OpeningPayables - $OpeningAccrued - $OpeningDeferredRevenue
    $PreValWC = [decimal](-35)
    $PreValStake = [decimal]25
    $PreValDA = $Q4DA * $StubBefore
    $PreValDeferred = [decimal]'21.9' * $StubBefore
    return @{
        L = $ReportedDebt / $InvestedCapital
        SepIC = $InvestedCapital
        Cash = $CashAtDate
        Excess = $CashAtDate - $OperatingCash - $TrappedCash + $Securities
        Productive = $OpeningProductive + $PreCapex - $PreValDA
        Stakes = $OpeningOperatingStakes + $PreValStake
        OtherNet = $InvestedCapital - $WC - $OpeningProductive - $OpeningOperatingStakes
        WC = $WC + $PreValWC
        Deferred = $OpeningDeferredRevenue - $PreValDeferred
    }
}

$CorfoBrackets = @(
    @{ Limit = [decimal]4; Rate = [decimal]'.068' }, @{ Limit = [decimal]5; Rate = [decimal]'.08' }
    @{ Limit = [decimal]6; Rate = [decimal]'.10' }, @{ Limit = [decimal]7; Rate = [decimal]'.17' }
    @{ Limit = [decimal]10; Rate = [decimal]'.25' }
)

function Get-CorfoUnitCommission([decimal]$CommercialPrice) {
    $Start = [decimal]0
    $Commission = [decimal]0
    foreach ($Bracket in $CorfoBrackets) {
        $End = [math]::Min($CommercialPrice, $Bracket.Limit)
        if ($End -le $Start) { break }
        $Commission += ($End - $Start) * $Bracket.Rate
        $Start = $End
    }
    if ($CommercialPrice -gt 10) { $Commission += ($CommercialPrice - 10) * [decimal]'.40' }
    return $Commission
}

function Get-OperatingYear($Case, [int]$Index, [decimal]$Inflator, $Inputs) {
    $Volume = [decimal]$Case.Volume[$Index]
    $Price = [decimal]$Case.Price[$Index]
    $BrineVolume = [decimal]$Case.Brine[$Index]
    if ($Index -ge 3) {
        $Volume *= 1 + ($Inputs.VolumeCoverage - 1) * [decimal]($Index - 2) / 7
        $Price += $Inputs.PriceShift
    }
    if ($Index -eq 2) { $Price += $Inputs.TroughPrice - [decimal]'6.75' }
    $SaltMix = [decimal]$Case.SaltMix[$Index]
    $SaltPrice = $Price / ($SaltMix + (1 - $SaltMix) * [decimal]'0.68') * $Inflator
    $ConcentratePrice = $SaltPrice * [decimal]'0.68'
    $SaltSales = $Volume * $SaltMix * $SaltPrice
    $ConcSales = $Volume * (1 - $SaltMix) * $ConcentratePrice
    $EnergySales = $SaltSales + $ConcSales
    $Offset = [decimal]'0.70' * [decimal]$Index / 9
    $FeedCostPerKg = $Inputs.FeedCost - $Offset + ($SaltMix - [decimal]'0.82') * [decimal]'1.8'
    # As prices collapse, input prices clear with a lag. No permanent discount on bought feed.
    $LaggedPrice = $Price
    $PriorPrice = [decimal]'16.50'
    if ($Index -gt 0) {
        $PriorPrice = [decimal]$Case.Price[$Index - 1]
        if ($Index -gt 3) { $PriorPrice += $Inputs.PriceShift }
        if ($Index -eq 3) { $PriorPrice += $Inputs.TroughPrice - [decimal]'6.75' }
        $LaggedPrice = $Price * [decimal]'.82' + $PriorPrice * [decimal]'.18'
    }
    $ChileSellingPrice = $SaltPrice
    $ExemptBrine = [math]::Min([decimal]24, $BrineVolume)
    $ChileRoyalty = ($BrineVolume - $ExemptBrine) * (Get-CorfoUnitCommission $ChileSellingPrice)
    $BrineVariable = $ChileCost * $BrineVolume * $Inflator + $ChileRoyalty
    $OtherFeedVariable = ($FeedCostPerKg + $Inputs.LiPriceShare * $LaggedPrice) * ($Volume - $BrineVolume) * $Inflator
    $EnergyCOGS = $BrineVariable + $OtherFeedVariable + ([decimal]120 + [decimal]'.12' * $Volume) * $Inflator
    $EnergyOverhead = ([decimal]105 + [decimal]'.17' * $Volume) * $Inflator

    $Bromine = [decimal]'1200' * [decimal]$Case.BromineUnits[$Index] / 100 * [decimal]$Case.SpecPrice[$Index] * $Inflator
    $SpecLi = [decimal]'300' * [decimal]$Case.SpecLiUnits[$Index] / 100 * [decimal]$Case.SpecPrice[$Index] * $Inflator
    $SpecSales = $Bromine + $SpecLi
    $SpecCOGS = ($Bromine * $Inputs.BromineCost + $SpecLi * $SpecLiCost) / [decimal]$Case.SpecPrice[$Index] + [decimal]56 * $Inflator
    $SpecOverhead = ([decimal]86 + [decimal]'.014' * $SpecSales / $Inflator) * $Inflator
    $PCSSales = [decimal]182 * [decimal]$Case.PCSUnits[$Index] / 100 * ([decimal]1 + [decimal]'.004' * $Index) * $Inflator
    $PCSCOGS = $PCSSales * $PCSCost
    $PCSOverhead = [decimal]17 * $Inflator
    $CorpOverhead = [decimal]115 * $Inflator
    $SBC = [decimal]35 * $Inflator
    $RAndD = ([decimal]34 + [decimal]'.015' * $Volume) * $Inflator

    $JVRealized = (1 - [decimal]'.20') * $Price + [decimal]'.20' * $PriorPrice
    $MineSpread = $JVRealized * $Inputs.WindfieldCapture - $WindfieldCost
    # Equity income includes ALB share after Australian tax and inventory-profit timing.
    $WindfieldNet = $MineSpread * [decimal]$Case.WindfieldVol[$Index] * (1 - $WindfieldTax) * $Inflator
    $WindfieldDividend = [decimal]0
    if ($WindfieldNet -gt 0) {
        $Distribution = $Inputs.Payout
        if ($Index -lt 5) { $Distribution -= [decimal]'.08' }
        $WindfieldDividend = $WindfieldNet * $Distribution
    }
    $RefiningNet = [decimal]6 * $Inflator
    $RefiningDividend = [decimal]0
    if ($Index -ge 5) { $RefiningDividend = [decimal]4 * $Inflator }
    $JVNet = $WindfieldNet + $RefiningNet
    $JVCash = $WindfieldDividend + $RefiningDividend
    $Sustaining = ($Inputs.SustainingFixed + $SustainingPerKt * $Volume + [decimal]$Case.RenewalCapex[$Index]) * $Inflator
    $GrowthSpend = [decimal]$Case.GrowthCapex[$Index] * $Inflator
    $Unavoidable = [decimal]0
    if ($Index -eq 0) { $Unavoidable = [decimal]55 }
    if ($Case.ID -eq 'D' -and $Index -lt 4) { $Unavoidable += [decimal]55 * $Inflator }
    $ChileEBIT = $BrineVolume * ($ChileSellingPrice - ($ChileCost + [decimal]'2.5') * $Inflator) - $ChileRoyalty

    return @{
        Volume = $Volume; Price = $Price * $Inflator; SaltPrice = $SaltPrice; ConcPrice = $ConcentratePrice
        Brine = $BrineVolume; ChileRoyalty = $ChileRoyalty; SaltSales = $SaltSales; ConcSales = $ConcSales; EnergySales = $EnergySales
        EnergyCOGS = $EnergyCOGS; EnergyOverhead = $EnergyOverhead
        Bromine = $Bromine; SpecLi = $SpecLi; SpecSales = $SpecSales; SpecCOGS = $SpecCOGS; SpecOverhead = $SpecOverhead
        PCSSales = $PCSSales; PCSCOGS = $PCSCOGS; PCSOverhead = $PCSOverhead; CorpOverhead = $CorpOverhead
        SBC = $SBC; RAndD = $RAndD; WindfieldNet = $WindfieldNet
        JVNet = $JVNet; JVCash = $JVCash; Sustaining = $Sustaining; GrowthSpend = $GrowthSpend; OneTime = $Unavoidable
        ChileEBIT = $ChileEBIT
    }
}

function Add-FirstPeriodStub($Annualized) {
    $Quarter = @{
        Volume = 55; Brine = 15; ChileRoyalty = 34; SaltSales = 796.5; ConcSales = 111; EnergySales = 907.5
        EnergyCOGS = 765; EnergyOverhead = 41
        Bromine = 304; SpecLi = 76; SpecSales = 380; SpecCOGS = 247; SpecOverhead = 27
        PCSSales = 47; PCSCOGS = 36; PCSOverhead = 4; CorpOverhead = 32
        SBC = 9; RAndD = 8; WindfieldNet = 109; JVNet = 110; JVCash = 75
        Sustaining = 58; GrowthSpend = 16.219; OneTime = 15; ChileEBIT = 92
    }
    foreach ($Line in $Quarter.Keys) {
        $Annualized[$Line] = [decimal]$Annualized[$Line] * $FY2027Portion + [decimal]$Quarter[$Line] * $StubAfter
    }
    $Annualized.Price = $Annualized.EnergySales / $Annualized.Volume
    $Annualized.SaltPrice = $Annualized.Price / [decimal]'.9424'
    $Annualized.ConcPrice = $Annualized.SaltPrice * [decimal]'.68'
    return $Annualized
}

function Get-Valuation($Case, $Inputs, [decimal]$Discount, [bool]$NoNewDebt, [bool]$Freeze) {
    $Bridge = Get-Bridge $Inputs
    $BorrowShare = $Bridge.L
    if ($NoNewDebt) { $BorrowShare = [decimal]0 }
    $Debt = $ReportedDebt
    $OperatingWC = $Bridge.WC
    $Productive = $Bridge.Productive
    $OperatingStakes = $Bridge.Stakes
    $OtherNet = $Bridge.OtherNet
    $Book = $OperatingWC + $Productive + $OperatingStakes + $OtherNet - $Debt
    $Prepay = $Bridge.Deferred - ($Q3FYTDRevenue + [decimal]'1334.5') * $DeferredMatureRate
    $PrevCOGS = [decimal]4550
    $PreviousRevenue = $Q3FYTDRevenue + [decimal]'1334.5'
    $Inflator = [decimal]1
    $Factor = [decimal]1
    $PeriodPV = [decimal]0
    $UsableNewLoss = [decimal]0
    $Rows = [System.Collections.Generic.List[object]]::new()
    $PreFade = $null
    for ($Index = 0; $Index -lt 10; $Index++) {
        $Year = $Index + 1
        $Inflator *= 1 + $Inflation
        $O = Get-OperatingYear $Case $Index $Inflator $Inputs
        if ($Year -eq 1) { $O = Add-FirstPeriodStub $O }
        $Revenue = $O.EnergySales + $O.SpecSales + $O.PCSSales
        $COGS = $O.EnergyCOGS + $O.SpecCOGS + $O.PCSCOGS
        $DA = $Productive * $Inputs.DepreciationRate
        if ($Year -eq 1) { $DA = $DA * $FY2027Portion + $Q4DA * $StubAfter }
        $EnergyDA = $DA * [decimal]'.758'
        $SpecDA = $DA * [decimal]'.191'
        $PCSDA = $DA * [decimal]'.033'
        $CorpDA = $DA - $EnergyDA - $SpecDA - $PCSDA
        $EnergyEBIT = $O.EnergySales - $O.EnergyCOGS - $O.EnergyOverhead - $EnergyDA - $O.RAndD * [decimal]'.42'
        $SpecEBIT = $O.SpecSales - $O.SpecCOGS - $O.SpecOverhead - $SpecDA - $O.RAndD * [decimal]'.38'
        $PCSEBIT = $O.PCSSales - $O.PCSCOGS - $O.PCSOverhead - $PCSDA - $O.RAndD * [decimal]'.20'
        $CorpEBIT = -($O.CorpOverhead + $O.SBC + $CorpDA)
        $EBIT = $EnergyEBIT + $SpecEBIT + $PCSEBIT + $CorpEBIT
        $Capex = $O.Sustaining + $O.GrowthSpend
        $AR = $ARate * $Revenue
        $Inventory = $Inputs.InventoryDays / 365 * (($COGS * (1 - $LagBlend)) + ($PrevCOGS * $LagBlend))
        $OtherCA = $OtherCurrentAssetRate * $Revenue
        $AP = $PayablesDays / 365 * $COGS
        $Accrued = $AccruedRate * $Revenue
        $Prepay -= [decimal]'87.5'
        if ($Prepay -lt 0) { $Prepay = [decimal]0 }
        $Deferred = $Prepay + $DeferredMatureRate * $Revenue
        $WC = $AR + $Inventory + $OtherCA - $AP - $Accrued - $Deferred
        if ($Freeze -and $Year -ge $FadeStart) {
            $DA = $PreFade.DARatio * $Revenue
            $Capex = $PreFade.CapexRatio * $Revenue
            $AR = $PreFade.ARRatio * $Revenue
            $Inventory = $PreFade.InventoryRatio * $Revenue
            $OtherCA = $PreFade.OtherCARatio * $Revenue
            $AP = $PreFade.APRatio * $Revenue
            $Accrued = $PreFade.AccruedRatio * $Revenue
            $Deferred = $PreFade.DeferralRatio * $Revenue
            $WC = $AR + $Inventory + $OtherCA - $AP - $Accrued - $Deferred
            $EnergyEBIT = $PreFade.EnergyMargin * $O.EnergySales
            $SpecEBIT = $PreFade.SpecMargin * $O.SpecSales
            $PCSEBIT = $PreFade.PCSMargin * $O.PCSSales
            $EBIT = $PreFade.EBITRatio * $Revenue
            $CorpEBIT = $EBIT - $EnergyEBIT - $SpecEBIT - $PCSEBIT
        }
        $Interest = $Debt * $Inputs.BorrowingCost
        $ChileIncome = [decimal]0
        if ($O.ChileEBIT -gt 0) { $ChileIncome = $O.ChileEBIT }
        $Others = $EBIT - $Interest - $ChileIncome
        $OtherTaxable = [decimal]0
        if ($Others -gt 0) { $OtherTaxable = $Others }
        $NOLUsed = [decimal]0
        if ($OtherTaxable -gt 0 -and $UsableNewLoss -gt 0) {
            $NOLUsed = [math]::Min($UsableNewLoss, $OtherTaxable * [decimal]'.45')
            $UsableNewLoss -= $NOLUsed
        } elseif ($Others -lt 0) {
            $UsableNewLoss += -$Others * [decimal]'.30'
        }
        $TaxYear1 = [math]::Min($Index, 3)
        $TaxYear2 = [math]::Min($Index + 1, 3)
        $ChileTax = $ChileFiscalTaxRates[$TaxYear1] * (1 - $FY2027Portion) + $ChileFiscalTaxRates[$TaxYear2] * $FY2027Portion
        $Tax = $ChileIncome * $ChileTax + ($OtherTaxable - $NOLUsed) * $Inputs.OtherTax
        if ($Year -eq 1) { $Tax = [math]::Max([decimal]0, $Tax - $CreditUseP1) }
        $Minority = $O.SpecSales * $SpecMinority
        $Preferred = [decimal]0
        if ($Year -eq 1) { $Preferred = $PreferredDividend }
        $CommonNI = $EBIT - $Interest - $Tax + $O.JVNet - $Minority - $Preferred
        $AdjustedNOPAT = $EBIT * (1 - $Inputs.OtherTax) + $O.JVNet - $Minority
        $WCInvestment = $WC - $OperatingWC
        $OtherInvestment = $O.JVNet - $O.JVCash
        $Investment = $Capex - $DA + $WCInvestment + $OtherInvestment
        $Borrowing = $BorrowShare * $Investment
        $OwnerFromNormalized = $CommonNI - $Investment + $Borrowing
        $OwnerCash = $OwnerFromNormalized - $O.OneTime
        $PeriodDiscount = [decimal]1 / (1 + $Discount)
        $Factor *= $PeriodDiscount
        $PV = $OwnerCash * $Factor
        $PeriodPV += $PV
        $OpeningDebt = $Debt
        $Debt += $Borrowing
        $Productive += $Capex - $DA
        $OperatingStakes += $OtherInvestment
        $OperatingWC = $WC
        # One-time cash payments reduce the amount distributable and current-year earnings equally.
        $Book += ($CommonNI - $O.OneTime) - $OwnerCash
        $Capital = $WC + $Productive + $OperatingStakes + $OtherNet
        $Check = $Capital - $Debt - $Book
        if ([math]::Abs($Check) -gt [decimal]'.000000001') { throw 'The operating balance sheet does not reconcile.' }
        $YearEnd = $ValuationDate.AddYears($Year).ToString('yyyy-MM-dd')
        $Row = [pscustomobject][ordered]@{
            Case = $Case.ID; P = $Year; End = $YearEnd; ChileRoyalty = $O.ChileRoyalty; InflationFactor = $Inflator; Volume = $O.Volume; Brine = $O.Brine; Realized = $O.Price
            SaltSales = $O.SaltSales; ConcentrateSales = $O.ConcSales; EnergySales = $O.EnergySales
            BromineSales = $O.Bromine; SpecLiSales = $O.SpecLi; SpecSales = $O.SpecSales; PCSSales = $O.PCSSales
            Revenue = $Revenue; Growth = $Revenue / $PreviousRevenue - 1
            EnergyCOGS = $O.EnergyCOGS; SpecCOGS = $O.SpecCOGS; PCSCOGS = $O.PCSCOGS
            EnergyOverhead = $O.EnergyOverhead; SpecOverhead = $O.SpecOverhead; PCSOverhead = $O.PCSOverhead; CorporateOverhead = $O.CorpOverhead
            SBC = $O.SBC; RAndD = $O.RAndD; EnergyEBIT = $EnergyEBIT; SpecEBIT = $SpecEBIT; PCSEBIT = $PCSEBIT; CorpEBIT = $CorpEBIT
            EBIT = $EBIT; Margin = $EBIT / $Revenue; DA = $DA
            OpeningDebt = $OpeningDebt; Interest = $Interest; CashTax = $Tax; ChileTaxable = $ChileIncome; UsedNOL = $NOLUsed
            Windfield = $O.WindfieldNet; JVNetIncome = $O.JVNet; JVCash = $O.JVCash; NCI = $Minority; PreferredCash = $Preferred
            NetIncomeToCommon = $CommonNI; NOPAT = $AdjustedNOPAT
            Sustaining = $O.Sustaining; Expansion = $Capex - $O.Sustaining; Capex = $Capex; WCInvest = $WCInvestment; OtherReinvest = $OtherInvestment
            NetInvest = $Investment; NetBorrowing = $Borrowing; NormalizedOCF = $OwnerFromNormalized; DiscreteCash = $O.OneTime; CashFlow = $OwnerCash
            DiscountFactor = $Factor; PV = $PV
            Receivables = $AR; Inventory = $Inventory; OtherCurrentA = $OtherCA; Payables = $AP; Accrued = $Accrued; Deferred = $Deferred
            WC = $WC; ProductiveAssets = $Productive; OperatingStakes = $OperatingStakes; OtherNet = $OtherNet
            InvestedCapital = $Capital; ClosingDebt = $Debt; BookEquity = $Book; BalanceCheck = $Check
        }
        $Rows.Add($Row)
        if ($Year -eq $FadeStart - 1) {
            $PreFade = @{
                DARatio = $DA/$Revenue; CapexRatio = $Capex/$Revenue; EBITRatio = $EBIT/$Revenue
                ARRatio = $AR/$Revenue; InventoryRatio = $Inventory/$Revenue; OtherCARatio = $OtherCA/$Revenue
                APRatio = $AP/$Revenue; AccruedRatio = $Accrued/$Revenue; DeferralRatio = $Deferred/$Revenue
                EnergyMargin = $EnergyEBIT/$O.EnergySales; SpecMargin = $SpecEBIT/$O.SpecSales
                PCSMargin = $PCSEBIT/$O.PCSSales
            }
        }
        $PreviousRevenue = $Revenue
        $PrevCOGS = $COGS
    }
    $Last = $Rows[9]
    $G = $Inputs.TerminalGrowth
    $Return = $Inputs.TerminalReturn
    $Scale = 1 + $G
    $TerminalEBIT = $Last.EBIT * $Scale
    $TerminalInterest = $Last.ClosingDebt * $Inputs.BorrowingCost
    $TerminalChile = $Last.ChileTaxable * $Scale
    $TerminalJV = $Last.JVNetIncome * $Scale
    $TerminalNCI = $Last.NCI * $Scale
    $ChileTax = $ChileFiscalTaxRates[-1]
    $TerminalOperatingTax = $TerminalChile * $ChileTax + [math]::Max([decimal]0, $TerminalEBIT - $TerminalChile) * $Inputs.OtherTax
    $TerminalTax = $TerminalChile * $ChileTax + [math]::Max([decimal]0, $TerminalEBIT - $TerminalInterest - $TerminalChile) * $Inputs.OtherTax
    $TerminalNOPAT = $TerminalEBIT - $TerminalOperatingTax + $TerminalJV - $TerminalNCI
    $TerminalNI = $TerminalEBIT - $TerminalInterest - $TerminalTax + $TerminalJV - $TerminalNCI
    $TerminalInvestment = $G / $Return * $TerminalNOPAT
    $TerminalBorrow = $BorrowShare * $TerminalInvestment
    $TerminalCash = $TerminalNI - $TerminalInvestment + $TerminalBorrow
    $TerminalValue = $TerminalCash / ($Discount - $G)
    $PVOfTerminal = $TerminalValue * $Last.DiscountFactor
    $Value = $PeriodPV + $PVOfTerminal + $Bridge.Excess
    # Match the mandated return-based terminal net investment while rolling the D&A and WC ratios.
    $TerminalDA = $Last.DA * $Scale
    $TerminalWCInvest = $Last.WC * $G
    $TerminalOtherInvestment = $Last.OtherReinvest * $Scale
    $TerminalCapex = $TerminalDA + $TerminalInvestment - $TerminalWCInvest - $TerminalOtherInvestment
    $Terminal = [pscustomobject][ordered]@{
        Case = $Case.ID; P = 11; End = $ValuationDate.AddYears(11).ToString('yyyy-MM-dd')
        Revenue = $Last.Revenue * $Scale; EBIT = $TerminalEBIT; Margin = $Last.Margin; Interest = $TerminalInterest
        Tax = $TerminalTax; JVNet = $TerminalJV; NCI = $TerminalNCI; NI = $TerminalNI
        NOPAT = $TerminalNOPAT; Return = $Return; ReinvestmentRatio = $G / $Return; NetInvest = $TerminalInvestment
        DA = $TerminalDA; Capex = $TerminalCapex; WCInvest = $TerminalWCInvest; OtherInvestment = $TerminalOtherInvestment
        Borrowing = $TerminalBorrow; CashFlow = $TerminalCash; TerminalValue = $TerminalValue
        LastDiscountFactor = $Last.DiscountFactor; PV = $PVOfTerminal
    }
    $RealP5 = $Rows[4].Revenue / $Rows[4].InflationFactor
    $RealP10 = $Last.Revenue / $Last.InflationFactor
    return [pscustomobject]@{
        ID = $Case.ID; Name = $Case.Name; Probability = $Case.Probability
        Rows = $Rows; Terminal = $Terminal; PVExplicit = $PeriodPV; PVTerminal = $PVOfTerminal; Excess = $Bridge.Excess
        Unfloored = $Value / $ShareCount; PerShare = [math]::Max([decimal]0, $Value / $ShareCount)
        RealP5 = $RealP5; GapP5 = $RealP5 / [decimal]$Case.Size[0] - 1
        RealP10 = $RealP10; GapP10 = $RealP10 / [decimal]$Case.Size[1] - 1
    }
}

function Get-Distress([decimal]$Discount) {
    $Sale = $OpeningPPE * $Distress.PPERate + [decimal]'970.6' * $Distress.WindfieldRate +
        [decimal]53 * $Distress.RefiningRate + $Distress.WorkingCapitalProceeds + $Distress.NetCashAfterBurn
    $Claims = $ReportedDebt + $Distress.RevolverDraw + $Distress.LeaseOtherSeniorAndCleanup + $Distress.TransactionCost + $Distress.NCIClaim
    $Factor = [decimal]1
    for ($Year = 1; $Year -le $Distress.Period; $Year++) { $Factor /= 1 + $Discount }
    $Value = ($Sale - $Claims) * $Factor / $ShareCount
    return [pscustomobject]@{
        ID = $Distress.ID; Name = $Distress.Name; Probability = $Distress.Probability
        Sale = $Sale; Claims = $Claims; EventNet = $Sale - $Claims; EventPeriod = $Distress.Period
        Unfloored = $Value; PerShare = [math]::Max([decimal]0,$Value)
    }
}

function Get-AllValues($Inputs, [decimal]$Discount = $Rate, [bool]$NoNewDebt = $false, [bool]$Freeze = $false) {
    foreach ($Case in $Cases) { Get-Valuation $Case $Inputs $Discount $NoNewDebt $Freeze }
    Get-Distress $Discount
}

function Get-Weighted($Values) {
    $Total = [decimal]0
    $Probability = [decimal]0
    foreach ($Value in $Values) {
        $Total += $Value.PerShare * $Value.Probability
        $Probability += $Value.Probability
    }
    if ($Probability -ne 1) { throw 'Scenario probabilities must sum to one.' }
    return $Total
}

if (([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'.3') { throw 'Decimal check failed.' }
$BaseValues = @(Get-AllValues $Settings)
$BaseWeighted = Get-Weighted $BaseValues
$Bridge = Get-Bridge $Settings
$rLess = @(Get-AllValues $Settings ($Rate - [decimal]'.01'))
$rMore = @(Get-AllValues $Settings ($Rate + [decimal]'.01'))
$NoDebt = @(Get-AllValues $Settings $Rate $true)
$Frozen = @(Get-AllValues $Settings $Rate $false $true)

'Valuation {0:yyyy-MM-dd} | r {1:P2} | g {2:P2} | R {3:P2} | shares {4:N3}m | excess USD {5:N3}m | L {6:P5} | Latest IC {7:N3}m | cash on valuation date {8:N3}m' -f $ValuationDate,$Rate,$Growth,$TerminalReturn,$ShareCount,$Bridge.Excess,$Bridge.L,$Bridge.SepIC,$Bridge.Cash
'ID | Prob | Unfloored | Floored | PV periods | PV terminal | P5 real sales | P10 real sales | Rate -100bp | Rate +100bp | No net borrowing | P7 ratios'
for ($Index = 0; $Index -lt $BaseValues.Count; $Index++) {
    $Value = $BaseValues[$Index]
    if ($Value.ID -eq 'E') {
        'E | {0:N2} | {1:N2} | {2:N2} | sale {3:N2} claims {4:N2} at P{5} | -- | -- | -- | {6:N2} | {7:N2} | {8:N2} | {9:N2}' -f $Value.Probability,$Value.Unfloored,$Value.PerShare,$Value.Sale,$Value.Claims,$Value.EventPeriod,$rLess[$Index].PerShare,$rMore[$Index].PerShare,$NoDebt[$Index].PerShare,$Frozen[$Index].PerShare
    } else {
        '{0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N2} | {10:N2} | {11:N2}' -f $Value.ID,$Value.Probability,$Value.Unfloored,$Value.PerShare,$Value.PVExplicit,$Value.PVTerminal,$Value.RealP5,$Value.RealP10,$rLess[$Index].PerShare,$rMore[$Index].PerShare,$NoDebt[$Index].PerShare,$Frozen[$Index].PerShare
    }
}
'Weighted per share {0:N4} | Low rate {1:N2} | High rate {2:N2} | No new borrowing {3:N2} | Ratios fixed {4:N2}' -f $BaseWeighted,(Get-Weighted $rLess),(Get-Weighted $rMore),(Get-Weighted $NoDebt),(Get-Weighted $Frozen)

$Sensitivity = foreach ($Assumption in $Screen) {
    $Inputs = $Settings.Clone()
    $Key = $Assumption.Key
    $Inputs[$Key] = [decimal]$Assumption.Low
    $Low = Get-Weighted @(Get-AllValues $Inputs)
    $Inputs[$Key] = [decimal]$Assumption.High
    $High = Get-Weighted @(Get-AllValues $Inputs)
    [pscustomobject]@{
        Key = $Key; Name = $Assumption.Name; Base = $Settings[$Key]; LowInput = $Assumption.Low; HighInput = $Assumption.High
        LowValue = $Low; HighValue = $High; Span = [math]::Abs($High - $Low)
    }
}
$Sensitivity = @($Sensitivity | Sort-Object Span -Descending)
'One-input evidence screening | Assumption | Base | Low input | High input | Low input weighted value | High input weighted value | Spread'
foreach ($Row in $Sensitivity) {
    '{0} | {1} | {2} | {3} | {4:N2} | {5:N2} | {6:N2}' -f $Row.Key,$Row.Base,$Row.LowInput,$Row.HighInput,$Row.LowValue,$Row.HighValue,$Row.Span
}
if ($WriteFiles) {
    $Output = Join-Path $PSScriptRoot '02-model-schedules'
    New-Item -ItemType Directory -Path $Output -Force | Out-Null
    foreach ($Value in $BaseValues) {
        if ($Value.ID -eq 'E') { continue }
        $Value.Rows | Export-Csv (Join-Path $Output ($Value.ID + '-annual.csv')) -NoTypeInformation -Encoding UTF8
        $Value.Terminal | Export-Csv (Join-Path $Output ($Value.ID + '-terminal.csv')) -NoTypeInformation -Encoding UTF8
    }
    $BaseValues | Select-Object ID, Name, Probability, Unfloored, PerShare, PVExplicit, PVTerminal, RealP5, GapP5, RealP10, GapP10 | Export-Csv (Join-Path $Output 'outcome-values.csv') -NoTypeInformation -Encoding UTF8
    $Sensitivity | Export-Csv (Join-Path $Output 'assumption-screen.csv') -NoTypeInformation -Encoding UTF8
}


