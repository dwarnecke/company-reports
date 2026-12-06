# Veeva Systems model-stage DCF
# All monetary inputs and outputs are USD millions except per-share values.
# Decimal arithmetic is used throughout; discount factors are built by repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$Inv = [Globalization.CultureInfo]::InvariantCulture

function DA([string]$Text) {
    return [decimal[]]($Text.Split(',') | ForEach-Object { [decimal]::Parse($_.Trim(), $Inv) })
}

function F([decimal]$Value, [int]$Places = 3) {
    return $Value.ToString("N$Places", $Inv)
}

function Pct([decimal]$Value, [int]$Places = 2) {
    return ($Value * [decimal]100).ToString("N$Places", $Inv) + '%'
}

# Common constants: sourced values are stated in the accompanying report.
[decimal]$Treasury10Y = [decimal]'0.0515'
[decimal]$ImpliedErp = [decimal]'0.0441'
[decimal]$Rate = $Treasury10Y + $ImpliedErp
[decimal]$Shares = [decimal]'164.621850'
[decimal]$ExcessAssets = [decimal]'6492.947'
[decimal]$Debt0 = [decimal]'0'
[decimal]$OperatingCash = [decimal]'750.000'

# Latest balance sheet at July 31, 2026.
[decimal]$CashAndInvestments = [decimal]'7242.947'
[decimal]$LatestNwc = [decimal]'496.677' + [decimal]'68.970' + [decimal]'137.633' - [decimal]'35.977' - [decimal]'42.188' - [decimal]'49.634' - [decimal]'1310.498'
[decimal]$FixedAndIntangibles0 = [decimal]'79.483' + [decimal]'55.647'
[decimal]$DeferredCosts0 = [decimal]'27.835'
[decimal]$Goodwill0 = [decimal]'492.991'
[decimal]$OtherOperatingNet0 = [decimal]'60.470' - [decimal]'33.708'
[decimal]$LatestInvestedCapital = $OperatingCash + $LatestNwc + $FixedAndIntangibles0 + $DeferredCosts0 + $Goodwill0 + $OtherOperatingNet0
[decimal]$L = $Debt0 / $LatestInvestedCapital

# A normalized valuation-date opening NWC removes the unusually seasonal July position.
# FY2026 fiscal-year-end NWC is built from the same current operating accounts.
[decimal]$FY26Revenue = [decimal]'3195.311'
[decimal]$FY26Nwc = [decimal]'1259.737' + [decimal]'50.609' + [decimal]'126.470' - [decimal]'37.644' - [decimal]'45.857' - [decimal]'45.885' - [decimal]'1488.819'
[decimal]$NormalizedNwcRatio0 = $FY26Nwc / $FY26Revenue
[decimal]$TtmRevenue = [decimal]'3458.098'
[decimal]$OpeningNwc = $TtmRevenue * $NormalizedNwcRatio0

# Current operating-return proxy, after removing investment income.
[decimal]$TtmOperatingIncome = [decimal]'916.369' + [decimal]'548.130' - [decimal]'429.640'
[decimal]$OperatingTaxProxy = [decimal]'0.233'
[decimal]$TtmNopat = $TtmOperatingIncome * ([decimal]1 - $OperatingTaxProxy)
[decimal]$NormalizedOpeningIc = $OperatingCash + $OpeningNwc + $FixedAndIntangibles0 + $DeferredCosts0 + $Goodwill0 + $OtherOperatingNet0
[decimal]$CurrentRoicProxy = $TtmNopat / $NormalizedOpeningIc

# Period 1 comparison inputs.
[decimal]$FY27GuideRevenue = [decimal]'3684.500'
[decimal]$FY27GuideNonGaapOpIncome = [decimal]'1640.000'
[decimal]$FY27GuideNonGaapMargin = $FY27GuideNonGaapOpIncome / $FY27GuideRevenue
[decimal]$LatestQuarterRevenue = [decimal]'927.963'
[decimal]$LatestQuarterAnnualRevenue = $LatestQuarterRevenue * [decimal]4
[decimal]$LatestQuarterOperatingMargin = [decimal]'275.018' / $LatestQuarterRevenue
[decimal]$LatestQuarterDnaAnnual = ([decimal]'22.458' - [decimal]'11.587') * [decimal]4
[decimal]$LatestQuarterCapexAnnual = ([decimal]'9.773' - [decimal]'1.751') * [decimal]4
[decimal]$LatestQuarterTaxRate = [decimal]'76.101' / [decimal]'349.530'
[decimal]$ImpliedQ4FY27 = $FY27GuideRevenue - [decimal]'1810.911' - [decimal]'933.500'
[decimal]$FutureQ4GuideSlice = $ImpliedQ4FY27 * [decimal]77 / [decimal]92

$Dates = @('2027-11-15','2028-11-15','2029-11-15','2030-11-15','2031-11-15','2032-11-15','2033-11-15','2034-11-15','2035-11-15','2036-11-15')

$Outcomes = @(
    [ordered]@{
        Id='O1'; Name='Agentic platform'; Probability=[decimal]'0.25'; G=[decimal]'0.0300'
        Commercial=(DA '1600,1860,2160,2500,2730,2930,3080,3200,3300,3400')
        Rdq=(DA '1900,2300,2700,3300,3800,4270,4700,5100,5480,5800')
        Services=(DA '700,790,960,1000,1120,1220,1320,1360,1340,1300')
        CommercialPrice=(DA '0.020,0.020,0.020,0.020,0.018,0.016,0.015,0.014,0.013,0.012')
        RdqPrice=(DA '0.022,0.022,0.022,0.022,0.020,0.018,0.016,0.015,0.014,0.013')
        ServicesPrice=(DA '0.030,0.030,0.030,0.030,0.028,0.025,0.022,0.020,0.018,0.015')
        OwnerCashMargin=(DA '0.240,0.250,0.270,0.290,0.295,0.300,0.303,0.306,0.308,0.310')
        DnaRatio=(DA '0.0110,0.0105,0.0100,0.0095,0.0090,0.0085,0.0080,0.0075,0.0072,0.0070')
        CapexRatio=(DA '0.0100,0.0110,0.0120,0.0140,0.0150,0.0160,0.0170,0.0175,0.0180,0.0180')
        NwcRatio=(DA '-0.055,-0.055,-0.055,-0.055,-0.055,-0.055,-0.055,-0.055,-0.055,-0.055')
        OtherReinvestmentRatio=(DA '0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001')
        TaxRate=(DA '0.233,0.235,0.238,0.240,0.242,0.244,0.246,0.248,0.249,0.250')
        SbcRatio=(DA '0.130,0.120,0.105,0.090,0.080,0.070,0.060,0.052,0.045,0.040')
    },
    [ordered]@{
        Id='O2'; Name='Core compounding'; Probability=[decimal]'0.50'; G=[decimal]'0.0275'
        Commercial=(DA '1550,1700,1850,2000,2140,2250,2350,2420,2480,2530')
        Rdq=(DA '1870,2180,2500,2950,3350,3730,4080,4400,4680,4920')
        Services=(DA '680,770,870,850,860,870,870,850,820,750')
        CommercialPrice=(DA '0.020,0.020,0.020,0.020,0.018,0.016,0.015,0.014,0.012,0.010')
        RdqPrice=(DA '0.020,0.020,0.020,0.020,0.018,0.016,0.015,0.014,0.012,0.010')
        ServicesPrice=(DA '0.030,0.030,0.030,0.030,0.025,0.022,0.020,0.018,0.015,0.010')
        OwnerCashMargin=(DA '0.235,0.240,0.250,0.260,0.264,0.268,0.271,0.274,0.277,0.280')
        DnaRatio=(DA '0.0110,0.0105,0.0100,0.0095,0.0090,0.0085,0.0080,0.0075,0.0072,0.0070')
        CapexRatio=(DA '0.0090,0.0100,0.0110,0.0120,0.0130,0.0140,0.0150,0.0155,0.0160,0.0160')
        NwcRatio=(DA '-0.050,-0.050,-0.050,-0.050,-0.050,-0.050,-0.050,-0.050,-0.050,-0.050')
        OtherReinvestmentRatio=(DA '0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001')
        TaxRate=(DA '0.233,0.235,0.238,0.240,0.242,0.244,0.246,0.248,0.249,0.250')
        SbcRatio=(DA '0.132,0.122,0.112,0.100,0.090,0.082,0.073,0.065,0.057,0.050')
    },
    [ordered]@{
        Id='O3'; Name='CRM displacement'; Probability=[decimal]'0.20'; G=[decimal]'0.0250'
        Commercial=(DA '1430,1320,1200,1180,1200,1230,1260,1290,1320,1350')
        Rdq=(DA '1880,2100,2350,2700,2950,3200,3430,3650,3850,4050')
        Services=(DA '640,680,750,720,700,650,610,580,550,500')
        CommercialPrice=(DA '-0.020,-0.030,-0.030,-0.020,0.000,0.005,0.008,0.010,0.010,0.010')
        RdqPrice=(DA '0.015,0.015,0.015,0.015,0.015,0.014,0.013,0.012,0.011,0.010')
        ServicesPrice=(DA '0.020,0.020,0.020,0.020,0.015,0.010,0.010,0.010,0.010,0.010')
        OwnerCashMargin=(DA '0.220,0.200,0.190,0.200,0.203,0.207,0.210,0.214,0.217,0.220')
        DnaRatio=(DA '0.0110,0.0105,0.0100,0.0095,0.0090,0.0090,0.0085,0.0085,0.0080,0.0080')
        CapexRatio=(DA '0.0100,0.0120,0.0140,0.0180,0.0180,0.0170,0.0165,0.0160,0.0160,0.0160')
        NwcRatio=(DA '-0.045,-0.040,-0.035,-0.030,-0.025,-0.020,-0.020,-0.020,-0.020,-0.020')
        OtherReinvestmentRatio=(DA '0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001')
        TaxRate=(DA '0.233,0.235,0.238,0.240,0.242,0.244,0.246,0.248,0.249,0.250')
        SbcRatio=(DA '0.140,0.138,0.130,0.120,0.112,0.105,0.098,0.092,0.085,0.080')
    },
    [ordered]@{
        Id='O4'; Name='Trust fracture'; Probability=[decimal]'0.05'; G=[decimal]'0.0150'
        Commercial=(DA '1300,1100,920,850,860,880,900,930,960,1000')
        Rdq=(DA '1700,1650,1650,1850,1950,2050,2160,2260,2350,2400')
        Services=(DA '600,600,630,600,610,620,620,610,600,600')
        CommercialPrice=(DA '-0.050,-0.050,-0.040,-0.020,0.000,0.000,0.005,0.005,0.008,0.010')
        RdqPrice=(DA '-0.020,-0.020,-0.010,0.000,0.005,0.005,0.008,0.008,0.010,0.010')
        ServicesPrice=(DA '0.000,0.000,0.000,0.000,0.000,0.000,0.000,0.000,0.000,0.000')
        OwnerCashMargin=(DA '0.180,0.100,0.120,0.150,0.155,0.160,0.165,0.170,0.175,0.180')
        DnaRatio=(DA '0.0120,0.0120,0.0115,0.0110,0.0105,0.0105,0.0100,0.0100,0.0100,0.0100')
        CapexRatio=(DA '0.0250,0.0350,0.0400,0.0420,0.0410,0.0400,0.0390,0.0385,0.0380,0.0380')
        NwcRatio=(DA '-0.020,0.000,0.020,0.030,0.040,0.045,0.050,0.050,0.050,0.050')
        OtherReinvestmentRatio=(DA '0.008,0.010,0.010,0.008,0.007,0.006,0.0055,0.005,0.005,0.005')
        TaxRate=(DA '0.233,0.235,0.238,0.240,0.242,0.244,0.246,0.248,0.249,0.250')
        SbcRatio=(DA '0.150,0.155,0.160,0.160,0.155,0.145,0.135,0.125,0.112,0.100')
    }
)

function Get-DiscountFactor([decimal]$DiscountRate, [int]$Periods) {
    [decimal]$Factor = [decimal]1
    for ($i = 1; $i -le $Periods; $i++) { $Factor = $Factor * ([decimal]1 + $DiscountRate) }
    return $Factor
}

function Get-PerShareAtRate($Model, [decimal]$DiscountRate) {
    [decimal]$Factor = [decimal]1
    [decimal]$Pv = [decimal]0
    for ($i = 0; $i -lt 10; $i++) {
        $Factor = $Factor * ([decimal]1 + $DiscountRate)
        $Pv = $Pv + $Model.Rows[$i].OwnerCash / $Factor
    }
    [decimal]$Tv = $Model.Terminal.OwnerCash / ($DiscountRate - $Model.G)
    [decimal]$Equity = $Pv + $Tv / $Factor + $ExcessAssets
    return $Equity / $Shares
}

function Build-Model($O) {
    $Rows = @()
    [decimal]$PrevNwc = $OpeningNwc
    [decimal]$PrevFixed = $FixedAndIntangibles0
    [decimal]$PrevDeferred = $DeferredCosts0
    [decimal]$PrevCommercial = [decimal]'1405.000'
    [decimal]$PrevRdq = [decimal]'1675.000'
    [decimal]$PrevServices = [decimal]'604.500'
    [decimal]$Factor = [decimal]1
    [decimal]$PvCash = [decimal]0

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$Revenue = $O.Commercial[$i] + $O.Rdq[$i] + $O.Services[$i]
        [decimal]$Nwc = $Revenue * $O.NwcRatio[$i]
        [decimal]$WcInvestment = $Nwc - $PrevNwc
        [decimal]$Dna = $Revenue * $O.DnaRatio[$i]
        [decimal]$Capex = $Revenue * $O.CapexRatio[$i]
        [decimal]$OtherReinvestment = $Revenue * $O.OtherReinvestmentRatio[$i]
        [decimal]$NetInvestment = $Capex - $Dna + $WcInvestment + $OtherReinvestment
        [decimal]$OwnerCash = $Revenue * $O.OwnerCashMargin[$i]
        [decimal]$NetIncome = $OwnerCash + $NetInvestment
        [decimal]$OperatingIncome = $NetIncome / ([decimal]1 - $O.TaxRate[$i])
        [decimal]$Tax = $OperatingIncome - $NetIncome
        [decimal]$Fixed = $PrevFixed + $Capex - $Dna
        [decimal]$Deferred = $PrevDeferred + $OtherReinvestment
        [decimal]$InvestedCapital = $OperatingCash + $Nwc + $Fixed + $Deferred + $Goodwill0 + $OtherOperatingNet0
        [decimal]$CommercialVolume = $O.Commercial[$i] / ($PrevCommercial * ([decimal]1 + $O.CommercialPrice[$i])) - [decimal]1
        [decimal]$RdqVolume = $O.Rdq[$i] / ($PrevRdq * ([decimal]1 + $O.RdqPrice[$i])) - [decimal]1
        [decimal]$ServicesVolume = $O.Services[$i] / ($PrevServices * ([decimal]1 + $O.ServicesPrice[$i])) - [decimal]1
        $Factor = $Factor * ([decimal]1 + $Rate)
        [decimal]$Pv = $OwnerCash / $Factor
        $PvCash = $PvCash + $Pv

        $Rows += [pscustomobject]@{
            Period=$i+1; Date=$Dates[$i]; Revenue=$Revenue
            Commercial=$O.Commercial[$i]; Rdq=$O.Rdq[$i]; Services=$O.Services[$i]
            CommercialPrice=$O.CommercialPrice[$i]; CommercialVolume=$CommercialVolume
            RdqPrice=$O.RdqPrice[$i]; RdqVolume=$RdqVolume
            ServicesPrice=$O.ServicesPrice[$i]; ServicesVolume=$ServicesVolume
            OperatingIncome=$OperatingIncome; OperatingMargin=$OperatingIncome/$Revenue
            Interest=[decimal]0; OtherIncome=[decimal]0; Pretax=$OperatingIncome
            Tax=$Tax; TaxRate=$O.TaxRate[$i]; NetIncome=$NetIncome
            Sbc=$Revenue*$O.SbcRatio[$i]; SbcRatio=$O.SbcRatio[$i]
            Dna=$Dna; DnaRatio=$O.DnaRatio[$i]; Capex=$Capex; CapexRatio=$O.CapexRatio[$i]
            Nwc=$Nwc; NwcRatio=$O.NwcRatio[$i]; WcInvestment=$WcInvestment
            OtherReinvestment=$OtherReinvestment; NetInvestment=$NetInvestment
            NetBorrowing=[decimal]0; OwnerCash=$OwnerCash; OwnerCashMargin=$OwnerCash/$Revenue
            OperatingCash=$OperatingCash; FixedAssets=$Fixed; DeferredCosts=$Deferred
            Goodwill=$Goodwill0; OtherOperatingNet=$OtherOperatingNet0
            InvestedCapital=$InvestedCapital; Debt=[decimal]0
            DiscountFactor=$Factor; PvOwnerCash=$Pv
        }

        $PrevNwc = $Nwc; $PrevFixed = $Fixed; $PrevDeferred = $Deferred
        $PrevCommercial = $O.Commercial[$i]; $PrevRdq = $O.Rdq[$i]; $PrevServices = $O.Services[$i]
    }

    $R10 = $Rows[9]
    [decimal]$TerminalRevenue = $R10.Revenue * ([decimal]1 + $O.G)
    [decimal]$TerminalNwc = $TerminalRevenue * $O.NwcRatio[9]
    [decimal]$TerminalWcInvestment = $TerminalNwc - $R10.Nwc
    [decimal]$TerminalDna = $TerminalRevenue * $O.DnaRatio[9]
    [decimal]$TerminalCapex = $TerminalRevenue * $O.CapexRatio[9]
    [decimal]$TerminalOtherReinvestment = $TerminalRevenue * $O.OtherReinvestmentRatio[9]
    [decimal]$TerminalOperatingIncome = $TerminalRevenue * $R10.OperatingMargin
    [decimal]$TerminalNetIncome = $TerminalOperatingIncome * ([decimal]1 - $O.TaxRate[9])
    [decimal]$TerminalNetInvestment = $TerminalCapex - $TerminalDna + $TerminalWcInvestment + $TerminalOtherReinvestment
    [decimal]$TerminalOwnerCash = $TerminalNetIncome - $TerminalNetInvestment
    [decimal]$TerminalFixed = $R10.FixedAssets + $TerminalCapex - $TerminalDna
    [decimal]$TerminalDeferred = $R10.DeferredCosts + $TerminalOtherReinvestment
    [decimal]$TerminalIc = $OperatingCash + $TerminalNwc + $TerminalFixed + $TerminalDeferred + $Goodwill0 + $OtherOperatingNet0
    [decimal]$TerminalReinvestmentRate = $TerminalNetInvestment / $TerminalNetIncome
    [decimal]$ImpliedRonic = $O.G / $TerminalReinvestmentRate
    [decimal]$BalanceSheetRonic = ($TerminalNetIncome - $R10.NetIncome) / ($TerminalIc - $R10.InvestedCapital)
    [decimal]$TerminalValue = $TerminalOwnerCash / ($Rate - $O.G)
    [decimal]$PvTerminal = $TerminalValue / $Rows[9].DiscountFactor
    [decimal]$OperatingValue = $PvCash + $PvTerminal
    [decimal]$EquityValue = $OperatingValue + $ExcessAssets
    [decimal]$PerShare = $EquityValue / $Shares

    $Model = [pscustomobject]@{
        Id=$O.Id; Name=$O.Name; Probability=$O.Probability; G=$O.G; Rows=$Rows
        Terminal=[pscustomobject]@{
            Revenue=$TerminalRevenue; OperatingIncome=$TerminalOperatingIncome; OperatingMargin=$R10.OperatingMargin
            NetIncome=$TerminalNetIncome; Dna=$TerminalDna; Capex=$TerminalCapex
            Nwc=$TerminalNwc; WcInvestment=$TerminalWcInvestment; OtherReinvestment=$TerminalOtherReinvestment
            NetInvestment=$TerminalNetInvestment; OwnerCash=$TerminalOwnerCash; OwnerCashMargin=$TerminalOwnerCash/$TerminalRevenue
            InvestedCapital=$TerminalIc; ReinvestmentRate=$TerminalReinvestmentRate
            ImpliedRonic=$ImpliedRonic; BalanceSheetRonic=$BalanceSheetRonic
        }
        PvExplicit=$PvCash; TerminalValue=$TerminalValue; PvTerminal=$PvTerminal
        OperatingValue=$OperatingValue; EquityValue=$EquityValue; PerShare=$PerShare
    }
    $Model | Add-Member -NotePropertyName PerShareMinus100bp -NotePropertyValue (Get-PerShareAtRate $Model ($Rate-[decimal]'0.01'))
    $Model | Add-Member -NotePropertyName PerSharePlus100bp -NotePropertyValue (Get-PerShareAtRate $Model ($Rate+[decimal]'0.01'))
    return $Model
}

function Get-NoFadePerShare($Model) {
    # P4 is the pre-fade year. P1-P4 stay as modeled; P5-P10 and terminal hold P4 ratios.
    $Base = $Model.Rows[3]
    [decimal]$PrevNwc = $Base.Nwc
    [decimal]$Factor = [decimal]1
    [decimal]$Pv = [decimal]0
    $NoFadeCash = @()
    for ($i=0; $i -lt 10; $i++) {
        if ($i -le 3) {
            [decimal]$Cash = $Model.Rows[$i].OwnerCash
            [decimal]$Nwc = $Model.Rows[$i].Nwc
        } else {
            [decimal]$Revenue = $Model.Rows[$i].Revenue
            [decimal]$Nwc = $Revenue * $Base.NwcRatio
            [decimal]$WcInvestment = $Nwc - $PrevNwc
            [decimal]$Dna = $Revenue * $Base.DnaRatio
            [decimal]$Capex = $Revenue * $Base.CapexRatio
            [decimal]$Other = $Revenue * ($Base.OtherReinvestment / $Base.Revenue)
            [decimal]$NetIncome = $Revenue * $Base.OperatingMargin * ([decimal]1 - $Base.TaxRate)
            [decimal]$Cash = $NetIncome + $Dna - $Capex - $WcInvestment - $Other
        }
        $Factor = $Factor * ([decimal]1 + $Rate)
        $Pv = $Pv + $Cash / $Factor
        $NoFadeCash += $Cash
        $PrevNwc = $Nwc
    }
    [decimal]$Rev11 = $Model.Rows[9].Revenue * ([decimal]1 + $Model.G)
    [decimal]$Nwc11 = $Rev11 * $Base.NwcRatio
    [decimal]$Wc11 = $Nwc11 - $PrevNwc
    [decimal]$Ni11 = $Rev11 * $Base.OperatingMargin * ([decimal]1 - $Base.TaxRate)
    [decimal]$Dna11 = $Rev11 * $Base.DnaRatio
    [decimal]$Capex11 = $Rev11 * $Base.CapexRatio
    [decimal]$Other11 = $Rev11 * ($Base.OtherReinvestment / $Base.Revenue)
    [decimal]$Cash11 = $Ni11 + $Dna11 - $Capex11 - $Wc11 - $Other11
    [decimal]$Tv = $Cash11 / ($Rate - $Model.G)
    [decimal]$Equity = $Pv + $Tv/$Factor + $ExcessAssets
    return $Equity/$Shares
}

$Models = @($Outcomes | ForEach-Object { Build-Model $_ })
foreach ($M in $Models) { $M | Add-Member -NotePropertyName NoFadePerShare -NotePropertyValue (Get-NoFadePerShare $M) }

"DECIMAL TEST: 0.0515 + 0.0441 = $(F $Rate 4)"
"CONSTANTS: r=$(Pct $Rate 2); Treasury=$(Pct $Treasury10Y 2); ERP=$(Pct $ImpliedErp 2); shares=$(F $Shares 6)m; excess assets=$(F $ExcessAssets); latest IC=$(F $LatestInvestedCapital); debt=$(F $Debt0); L=$(Pct $L 2); normalized current ROIC proxy=$(Pct $CurrentRoicProxy 2)"
"PERIOD 1: FY27 implied Q4=$(F $ImpliedQ4FY27); future 77/92 slice=$(F $FutureQ4GuideSlice); latest-quarter annual revenue=$(F $LatestQuarterAnnualRevenue); margin=$(Pct $LatestQuarterOperatingMargin); capex=$(F $LatestQuarterCapexAnnual); D&A=$(F $LatestQuarterDnaAnnual); tax=$(Pct $LatestQuarterTaxRate)"

foreach ($M in $Models) {
    ""
    "$($M.Id) $($M.Name.ToUpper()) probability=$(Pct $M.Probability) g=$(Pct $M.G)"
    "DRIVERS AND REVENUE"
    "Period|End date|Commercial|Price|Volume|R&D/Q|Price|Volume|Services|Price|Volume|Revenue"
    foreach ($R in $M.Rows) {
        "$($R.Period)|$($R.Date)|$(F $R.Commercial)|$(Pct $R.CommercialPrice)|$(Pct $R.CommercialVolume)|$(F $R.Rdq)|$(Pct $R.RdqPrice)|$(Pct $R.RdqVolume)|$(F $R.Services)|$(Pct $R.ServicesPrice)|$(Pct $R.ServicesVolume)|$(F $R.Revenue)"
    }
    "INCOME STATEMENT AND OWNER CASH BRIDGE"
    "Period|Revenue|Operating income|Op margin|Interest|Other income|Tax|Tax rate|Net income|SBC memo|D&A|Capex|WC investment|Other reinvestment|Net borrowing|Owner cash|Owner cash margin"
    foreach ($R in $M.Rows) {
        "$($R.Period)|$(F $R.Revenue)|$(F $R.OperatingIncome)|$(Pct $R.OperatingMargin)|$(F $R.Interest)|$(F $R.OtherIncome)|$(F $R.Tax)|$(Pct $R.TaxRate)|$(F $R.NetIncome)|$(F $R.Sbc)|$(F $R.Dna)|$(F $R.Capex)|$(F $R.WcInvestment)|$(F $R.OtherReinvestment)|$(F $R.NetBorrowing)|$(F $R.OwnerCash)|$(Pct $R.OwnerCashMargin)"
    }
    "OPERATING BALANCE SHEET"
    "Period|Operating cash|Operating NWC|Net fixed+intangibles|Deferred-cost asset|Goodwill|Other op net|Invested capital|Debt"
    foreach ($R in $M.Rows) {
        "$($R.Period)|$(F $R.OperatingCash)|$(F $R.Nwc)|$(F $R.FixedAssets)|$(F $R.DeferredCosts)|$(F $R.Goodwill)|$(F $R.OtherOperatingNet)|$(F $R.InvestedCapital)|$(F $R.Debt)"
    }
    "TERMINAL: revenue=$(F $M.Terminal.Revenue); op margin=$(Pct $M.Terminal.OperatingMargin); D&A=$(F $M.Terminal.Dna); capex=$(F $M.Terminal.Capex); WC investment=$(F $M.Terminal.WcInvestment); other reinvestment=$(F $M.Terminal.OtherReinvestment); net reinvestment=$(F $M.Terminal.NetInvestment); owner cash=$(F $M.Terminal.OwnerCash); reinvestment rate=$(Pct $M.Terminal.ReinvestmentRate); g/reinvestment=$(Pct $M.Terminal.ImpliedRonic); BS incremental return=$(Pct $M.Terminal.BalanceSheetRonic); IC=$(F $M.Terminal.InvestedCapital)"
    "VALUE: PV explicit=$(F $M.PvExplicit); TV=$(F $M.TerminalValue); PV TV=$(F $M.PvTerminal); operating value=$(F $M.OperatingValue); excess assets=$(F $ExcessAssets); equity=$(F $M.EquityValue); per share=$(F $M.PerShare 2); net-borrowing-zero=$(F $M.PerShare 2); r-100bp=$(F $M.PerShareMinus100bp 2); r+100bp=$(F $M.PerSharePlus100bp 2); pre-fade-ratios-held=$(F $M.NoFadePerShare 2)"
}

[decimal]$Weighted = [decimal]0
[decimal]$WeightedLowRate = [decimal]0
[decimal]$WeightedHighRate = [decimal]0
[decimal]$WeightedNoFade = [decimal]0
foreach ($M in $Models) {
    $Weighted += $M.Probability * $M.PerShare
    $WeightedLowRate += $M.Probability * $M.PerShareMinus100bp
    $WeightedHighRate += $M.Probability * $M.PerSharePlus100bp
    $WeightedNoFade += $M.Probability * $M.NoFadePerShare
}
""
"WEIGHTED: per share=$(F $Weighted 2); r-100bp=$(F $WeightedLowRate 2); r+100bp=$(F $WeightedHighRate 2); pre-fade-ratios-held=$(F $WeightedNoFade 2); probability sum=$(F (($Models | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum) 10)"
