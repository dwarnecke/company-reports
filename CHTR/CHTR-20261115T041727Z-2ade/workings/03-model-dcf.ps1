param(
    [switch]$SummaryOnly
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# All monetary values are USD millions except per-share values and customer ARPUs.
# Rates are decimals. Customer and line counts are millions.
[datetime]$ValuationDate = '2026-11-14'
[decimal]$Treasury10Y = 0.0515
[decimal]$ImpliedERP = 0.0441
[decimal]$R = $Treasury10Y + $ImpliedERP
[decimal]$Shares = 177.382160
[decimal]$ExcessAssets = 73

# September 30, 2026 operating balance-sheet construction.
[decimal]$Debt = 1990 + 105062 + 1180       # Current debt + long-term debt + vendor/deferred-payment borrowing
[decimal]$TotalEquity = 29820
[decimal]$InvestedCapital = $Debt + $TotalEquity - $ExcessAssets
[decimal]$L = $Debt / $InvestedCapital
[decimal]$OpeningDepreciableAssets = 62786 + 6091
[decimal]$OpeningNWC = (4396 + 1249) - (1337 + 667 + 1825 + 1734 + 2768)
[decimal]$OpeningOtherCapital = $InvestedCapital - $OpeningDepreciableAssets - $OpeningNWC
[decimal]$PreferredCashDividend = 6000 * 0.06875
# The mandated 177.382160 million diluted count includes the preferred's 12.6 million
# if-converted shares.  The preferred cash dividend is therefore added back under the
# if-converted method; the net deduction in common-equivalent income is zero.
[decimal]$PreferredDistribution = 0
[decimal]$PreValuationFraction = 45 / 365
[decimal]$Q4RemainingFraction = 47 / 365
[decimal]$NextYearFraction = 318 / 365

# Test decimal arithmetic before using it in the schedules.
[decimal]$Known = 100 / (1 + $R)
if ([math]::Abs([double]($Known - [decimal]91.2742) ) -gt 0.0001) {
    throw "Decimal arithmetic test failed: $Known"
}

function A([string]$Text) {
    [decimal[]]($Text -split ',' | ForEach-Object { [decimal]$_.Trim() })
}

function New-Outcome {
    param(
        [string]$ID, [string]$Name, [decimal]$Probability, [decimal]$G,
        [decimal[]]$InternetCust, [decimal[]]$InternetArpu,
        [decimal[]]$MobileLines, [decimal[]]$MobileArpu,
        [decimal[]]$VideoCust, [decimal[]]$VideoArpu,
        [decimal[]]$Voice, [decimal[]]$Commercial, [decimal[]]$Advertising, [decimal[]]$Other,
        [decimal[]]$Margin, [decimal[]]$DaRatio, [decimal[]]$CapexRatio,
        [decimal[]]$WcRatio, [decimal[]]$OtherReinvestRatio,
        [decimal[]]$SbcRatio, [decimal[]]$TaxRate, [decimal[]]$InterestRate,
        [decimal[]]$OtherExpenseRatio, [decimal]$P1Capex, [decimal]$P1DA,
        [decimal[]]$Maturities = @(), [int]$RestructureYear = 0
    )
    [pscustomobject]@{
        ID=$ID; Name=$Name; Probability=$Probability; G=$G
        InternetCust=$InternetCust; InternetArpu=$InternetArpu
        MobileLines=$MobileLines; MobileArpu=$MobileArpu
        VideoCust=$VideoCust; VideoArpu=$VideoArpu
        Voice=$Voice; Commercial=$Commercial; Advertising=$Advertising; Other=$Other
        Margin=$Margin; DaRatio=$DaRatio; CapexRatio=$CapexRatio
        WcRatio=$WcRatio; OtherReinvestRatio=$OtherReinvestRatio
        SbcRatio=$SbcRatio; TaxRate=$TaxRate; InterestRate=$InterestRate
        OtherExpenseRatio=$OtherExpenseRatio; P1Capex=$P1Capex; P1DA=$P1DA
        Maturities=$Maturities; RestructureYear=$RestructureYear
    }
}

# Q3 2026 pro forma annualized operating bases.
$Base = [pscustomobject]@{
    InternetCustomers = [decimal]34.314
    InternetRevenue = [decimal]28388
    MobileLines = [decimal]13.452
    MobileRevenue = [decimal]4632
    VideoCustomers = [decimal]13.801
    VideoRevenue = [decimal]14436
    VoiceRevenue = [decimal]1464
    CommercialRevenue = [decimal]10764
    AdvertisingRevenue = [decimal]1948
    OtherRevenue = [decimal]4388
}
$BaseInternetArpu = $Base.InternetRevenue / $Base.InternetCustomers / 12
$BaseMobileArpu = $Base.MobileRevenue / $Base.MobileLines / 12
$BaseVideoArpu = $Base.VideoRevenue / $Base.VideoCustomers / 12
[decimal]$Q3AnnualizedRevenue = 16505 * 4
[decimal]$Q3ExTransitionMargin = [decimal]6663 / 16505
[decimal]$EIPAnnualFundingCost = [decimal]1696 * [decimal]0.0486
[decimal]$Q3CashEbitdaMargin = ([decimal](6663 * 4) - $EIPAnnualFundingCost) / $Q3AnnualizedRevenue
[decimal]$Q3ExTransitionCapexAnnualized = (3235 - 33) * 4
[decimal]$Q3DAAnnualized = 3044 * 4
[decimal]$FY2025TaxRate = [decimal]1692 / 7458
[decimal]$P1WeightedCapexGuide = $Q4RemainingFraction * 13000 + $NextYearFraction * 11000
[decimal]$CurrentProFormaNOPAT = (27299 - $EIPAnnualFundingCost - 661 - 12035) * (1 - [decimal]0.23)
[decimal]$CurrentProFormaROIC = $CurrentProFormaNOPAT / $InvestedCapital

$Outcomes = @(
    New-Outcome -ID 'O1' -Name 'Convergence recovery' -Probability 0.23 -G 0.0225 `
      -InternetCust (A '-.010,0,.010,.015,.015,.015,.013,.012,.011,.010') -InternetArpu (A '0,.005,.007,.007,.007,.007,.008,.009,.010,.012') `
      -MobileLines (A '.140,.120,.100,.080,.060,.050,.040,.030,.025,.020') -MobileArpu (A '.010,.010,.010,.010,.010,.005,.005,.005,.005,.005') `
      -VideoCust (A '-.040,-.030,-.020,-.010,0,0,.005,.007,.008,.010') -VideoArpu (A '-.020,-.010,0,.005,.005,.005,.005,.005,.005,.005') `
      -Voice (A '-.060,-.050,-.040,-.030,-.020,-.010,0,.005,.010,.015') -Commercial (A '.020,.025,.030,.030,.028,.026,.025,.024,.023,.022') `
      -Advertising (A '0,.020,.025,.025,.025,.024,.023,.022,.022,.022') -Other (A '.100,.080,.060,.050,.040,.035,.030,.027,.025,.023') `
      -Margin (A '.410,.420,.430,.440,.440,.440,.440,.440,.440,.440') -DaRatio (A '.181,.174,.165,.155,.147,.140,.135,.130,.127,.125') `
      -CapexRatio (A '.168,.165,.162,.160,.158,.157,.157,.158,.159,.160') -WcRatio (A '.0045,.0040,.0035,.0030,.0025,.0022,.0020,.0020,.0020,.0020') `
      -OtherReinvestRatio (A '.0015,.0015,.0015,.0015,.0015,.0015,.0015,.0015,.0015,.0015') -SbcRatio (A '.010,.010,.010,.010,.010,.010,.010,.010,.010,.010') `
      -TaxRate (A '.230,.230,.230,.230,.230,.230,.230,.230,.230,.230') -InterestRate (A '.057,.058,.059,.060,.060,.060,.060,.060,.060,.060') `
      -OtherExpenseRatio (A '.0045,.0040,.0035,.0030,.0027,.0025,.0023,.0022,.0021,.0020') -P1Capex 11100 -P1DA 12000

    New-Outcome -ID 'O2' -Name 'Managed runoff' -Probability 0.42 -G 0.015 `
      -InternetCust (A '-.020,-.015,-.010,-.008,-.006,-.005,-.003,-.002,0,.002') -InternetArpu (A '0,.003,.004,.005,.005,.005,.006,.007,.008,.008') `
      -MobileLines (A '.120,.100,.080,.060,.050,.040,.030,.020,.015,.010') -MobileArpu (A '.005,.005,.005,.005,.005,.005,.005,.005,.005,.005') `
      -VideoCust (A '-.050,-.040,-.030,-.020,-.015,-.010,-.005,0,.002,.004') -VideoArpu (A '-.020,-.010,-.010,-.005,0,0,0,.002,.003,.004') `
      -Voice (A '-.070,-.060,-.050,-.040,-.030,-.020,-.010,-.005,0,.005') -Commercial (A '.015,.020,.020,.020,.020,.018,.017,.016,.015,.015') `
      -Advertising (A '-.010,0,.010,.015,.015,.015,.015,.015,.015,.015') -Other (A '.080,.060,.050,.040,.030,.025,.020,.018,.016,.015') `
      -Margin (A '.400,.405,.410,.410,.410,.410,.410,.410,.410,.410') -DaRatio (A '.183,.180,.176,.172,.168,.165,.162,.160,.159,.158') `
      -CapexRatio (A '.172,.170,.168,.167,.168,.170,.173,.176,.178,.180') -WcRatio (A '.0030,.0025,.0020,.0015,.0010,.0010,.0010,.0010,.0010,.0010') `
      -OtherReinvestRatio (A '.0015,.0015,.0015,.0015,.0015,.0015,.0015,.0015,.0015,.0015') -SbcRatio (A '.010,.010,.010,.010,.010,.010,.010,.010,.010,.010') `
      -TaxRate (A '.230,.230,.230,.230,.230,.230,.230,.230,.230,.230') -InterestRate (A '.058,.060,.062,.063,.063,.063,.063,.063,.063,.063') `
      -OtherExpenseRatio (A '.0045,.0042,.0040,.0038,.0035,.0033,.0030,.0028,.0026,.0025') -P1Capex 11300 -P1DA 12000

    New-Outcome -ID 'O3' -Name 'Costly defense' -Probability 0.20 -G 0.005 `
      -InternetCust (A '-.010,-.007,-.005,-.003,-.002,0,0,0,.001,.002') -InternetArpu (A '-.015,-.013,-.010,-.008,-.005,-.003,0,.001,.002,.003') `
      -MobileLines (A '.090,.070,.050,.030,.020,.010,.005,.005,.005,.002') -MobileArpu (A '0,-.005,-.005,-.005,-.003,0,0,0,0,.001') `
      -VideoCust (A '-.060,-.050,-.040,-.030,-.020,-.015,-.010,-.005,0,0') -VideoArpu (A '-.020,-.020,-.015,-.010,-.005,0,0,.002,.003,.005') `
      -Voice (A '-.080,-.070,-.060,-.050,-.040,-.030,-.020,-.010,-.005,0') -Commercial (A '.010,.010,.010,.010,.008,.007,.006,.005,.005,.005') `
      -Advertising (A '-.010,-.005,0,0,.002,.003,.004,.005,.005,.005') -Other (A '.060,.040,.030,.020,.015,.010,.008,.006,.005,.005') `
      -Margin (A '.385,.380,.375,.370,.365,.360,.360,.360,.360,.360') -DaRatio (A '.183,.185,.187,.188,.190,.190,.190,.190,.190,.190') `
      -CapexRatio (A '.182,.185,.188,.190,.192,.194,.195,.195,.195,.195') -WcRatio (A '.0020,.0015,.0010,.0005,0,0,0,0,0,0') `
      -OtherReinvestRatio (A '.0030,.0030,.0030,.0028,.0025,.0025,.0025,.0025,.0025,.0025') -SbcRatio (A '.010,.010,.010,.010,.010,.010,.010,.010,.010,.010') `
      -TaxRate (A '.230,.230,.230,.230,.230,.230,.230,.230,.230,.230') -InterestRate (A '.060,.064,.068,.070,.070,.070,.070,.070,.070,.070') `
      -OtherExpenseRatio (A '.0050,.0050,.0048,.0045,.0042,.0040,.0038,.0035,.0033,.0030') -P1Capex 12000 -P1DA 12000

    New-Outcome -ID 'O4' -Name 'Network displacement' -Probability 0.12 -G -0.010 `
      -InternetCust (A '-.035,-.035,-.032,-.030,-.028,-.025,-.022,-.018,-.014,-.010') -InternetArpu (A '-.005,-.005,-.005,-.005,-.004,-.004,-.003,-.002,0,0') `
      -MobileLines (A '.060,.040,.020,0,-.010,-.010,-.010,-.010,-.010,-.010') -MobileArpu (A '0,0,0,0,0,0,0,0,0,0') `
      -VideoCust (A '-.080,-.080,-.070,-.060,-.050,-.040,-.030,-.020,-.015,-.010') -VideoArpu (A '-.020,-.010,-.010,-.010,-.010,-.010,-.010,0,0,0') `
      -Voice (A '-.100,-.100,-.090,-.080,-.070,-.060,-.050,-.040,-.030,-.010') -Commercial (A '0,-.005,-.010,-.012,-.015,-.015,-.015,-.013,-.012,-.010') `
      -Advertising (A '-.020,-.020,-.020,-.020,-.015,-.015,-.012,-.010,-.010,-.010') -Other (A '.050,.030,.010,0,-.010,-.010,-.010,-.010,-.010,-.010') `
      -Margin (A '.365,.350,.335,.320,.310,.300,.300,.300,.300,.300') -DaRatio (A '.182,.190,.195,.200,.205,.210,.210,.210,.210,.210') `
      -CapexRatio (A '.185,.190,.192,.193,.192,.190,.188,.185,.182,.180') -WcRatio (A '-.0030,-.0030,-.0025,-.0025,-.0020,-.0020,-.0020,-.0020,-.0020,-.0020') `
      -OtherReinvestRatio (A '.0010,.0010,.0010,.0010,.0010,.0010,.0010,.0010,.0010,.0010') -SbcRatio (A '.010,.010,.010,.009,.009,.009,.008,.008,.008,.008') `
      -TaxRate (A '.230,.230,.200,.180,.170,.160,.150,.150,.150,.150') -InterestRate (A '.065,.072,.080,.085,.090,.090,.090,.090,.090,.090') `
      -OtherExpenseRatio (A '.0050,.0050,.0050,.0048,.0045,.0042,.0040,.0038,.0035,.0030') -P1Capex 12000 -P1DA 11800

    New-Outcome -ID 'O5' -Name 'Debt restructuring' -Probability 0.03 -G 0 `
      -InternetCust (A '-.050,-.060,-.070,-.080') -InternetArpu (A '-.010,-.015,-.020,-.025') `
      -MobileLines (A '.040,0,-.050,-.100') -MobileArpu (A '-.010,-.020,-.030,-.040') `
      -VideoCust (A '-.100,-.120,-.140,-.160') -VideoArpu (A '-.030,-.040,-.050,-.060') `
      -Voice (A '-.120,-.140,-.160,-.180') -Commercial (A '-.020,-.040,-.060,-.080') `
      -Advertising (A '-.050,-.080,-.100,-.120') -Other (A '0,-.050,-.100,-.150') `
      -Margin (A '.330,.300,.270,.240') -DaRatio (A '.180,.180,.180,.180') `
      -CapexRatio (A '.164,.165,.160,.155') -WcRatio (A '-.005,-.008,-.010,-.012') `
      -OtherReinvestRatio (A '.001,.001,.001,.001') -SbcRatio (A '.007,.006,.005,.004') `
      -TaxRate (A '0,0,0,0') -InterestRate (A '.075,.085,.100,.120') `
      -OtherExpenseRatio (A '.005,.005,.005,.005') -P1Capex 10500 -P1DA 11500 `
      -Maturities (A '2305,6516,7183,16588') -RestructureYear 4
)

function Get-P1ProductFactor([decimal]$VolumeGrowth, [decimal]$ArpuGrowth) {
    $q4 = (1 + $VolumeGrowth / 4) * (1 + $ArpuGrowth / 4)
    $next = (1 + $VolumeGrowth) * (1 + $ArpuGrowth)
    return $Q4RemainingFraction * $q4 + $NextYearFraction * $next
}

function Get-P1DirectFactor([decimal]$Growth) {
    return $Q4RemainingFraction * (1 + $Growth / 4) + $NextYearFraction * (1 + $Growth)
}

function Get-RevenueRows($Cfg) {
    $years = $Cfg.Margin.Count
    $rows = @()
    [decimal]$internetCustomers = $Base.InternetCustomers
    [decimal]$internetArpu = $BaseInternetArpu
    [decimal]$mobileLines = $Base.MobileLines
    [decimal]$mobileArpu = $BaseMobileArpu
    [decimal]$videoCustomers = $Base.VideoCustomers
    [decimal]$videoArpu = $BaseVideoArpu
    [decimal]$internetRevenue = $Base.InternetRevenue
    [decimal]$mobileRevenue = $Base.MobileRevenue
    [decimal]$videoRevenue = $Base.VideoRevenue
    [decimal]$voiceRevenue = $Base.VoiceRevenue
    [decimal]$commercialRevenue = $Base.CommercialRevenue
    [decimal]$advertisingRevenue = $Base.AdvertisingRevenue
    [decimal]$otherRevenue = $Base.OtherRevenue

    for ($i=0; $i -lt $years; $i++) {
        if ($i -eq 0) {
            $internetRevenue = $Base.InternetRevenue * (Get-P1ProductFactor $Cfg.InternetCust[$i] $Cfg.InternetArpu[$i])
            $mobileRevenue = $Base.MobileRevenue * (Get-P1ProductFactor $Cfg.MobileLines[$i] $Cfg.MobileArpu[$i])
            $videoRevenue = $Base.VideoRevenue * (Get-P1ProductFactor $Cfg.VideoCust[$i] $Cfg.VideoArpu[$i])
            $voiceRevenue = $Base.VoiceRevenue * (Get-P1DirectFactor $Cfg.Voice[$i])
            $commercialRevenue = $Base.CommercialRevenue * (Get-P1DirectFactor $Cfg.Commercial[$i])
            $advertisingRevenue = $Base.AdvertisingRevenue * (Get-P1DirectFactor $Cfg.Advertising[$i])
            $otherRevenue = $Base.OtherRevenue * (Get-P1DirectFactor $Cfg.Other[$i])
        } else {
            $internetRevenue *= (1 + $Cfg.InternetCust[$i]) * (1 + $Cfg.InternetArpu[$i])
            $mobileRevenue *= (1 + $Cfg.MobileLines[$i]) * (1 + $Cfg.MobileArpu[$i])
            $videoRevenue *= (1 + $Cfg.VideoCust[$i]) * (1 + $Cfg.VideoArpu[$i])
            $voiceRevenue *= 1 + $Cfg.Voice[$i]
            $commercialRevenue *= 1 + $Cfg.Commercial[$i]
            $advertisingRevenue *= 1 + $Cfg.Advertising[$i]
            $otherRevenue *= 1 + $Cfg.Other[$i]
        }
        $internetCustomers *= 1 + $Cfg.InternetCust[$i]
        $internetArpu *= 1 + $Cfg.InternetArpu[$i]
        $mobileLines *= 1 + $Cfg.MobileLines[$i]
        $mobileArpu *= 1 + $Cfg.MobileArpu[$i]
        $videoCustomers *= 1 + $Cfg.VideoCust[$i]
        $videoArpu *= 1 + $Cfg.VideoArpu[$i]
        $total = $internetRevenue + $mobileRevenue + $videoRevenue + $voiceRevenue + $commercialRevenue + $advertisingRevenue + $otherRevenue
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$ValuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            InternetCustomers=$internetCustomers; InternetArpu=$internetArpu; InternetRevenue=$internetRevenue
            MobileLines=$mobileLines; MobileArpu=$mobileArpu; MobileRevenue=$mobileRevenue
            VideoCustomers=$videoCustomers; VideoArpu=$videoArpu; VideoRevenue=$videoRevenue
            VoiceRevenue=$voiceRevenue; CommercialRevenue=$commercialRevenue
            AdvertisingRevenue=$advertisingRevenue; OtherRevenue=$otherRevenue; Revenue=$total
        }
    }
    return $rows
}

function Run-Outcome($Cfg, [decimal]$DiscountRate, [bool]$ZeroNetBorrowing) {
    $revenues = Get-RevenueRows $Cfg
    $years = $Cfg.Margin.Count
    [decimal]$p1Revenue = $revenues[0].Revenue
    [decimal]$p1DA = $Cfg.P1DA
    [decimal]$p1Capex = $Cfg.P1Capex
    [decimal]$p1WC = $p1Revenue * $Cfg.WcRatio[0]
    [decimal]$p1OtherReinvest = $p1Revenue * $Cfg.OtherReinvestRatio[0]
    [decimal]$p1NetInvestment = $p1Capex - $p1DA + $p1WC + $p1OtherReinvest
    [decimal]$preEbitda = $p1Revenue * $Cfg.Margin[0]
    [decimal]$preSbc = $p1Revenue * $Cfg.SbcRatio[0]
    [decimal]$preEbit = $preEbitda - $preSbc - $p1DA
    [decimal]$preInterest = $Debt * $Cfg.InterestRate[0]
    [decimal]$preOtherExpense = $p1Revenue * $Cfg.OtherExpenseRatio[0]
    [decimal]$prePretax = $preEbit - $preInterest - $preOtherExpense
    [decimal]$preTax = if ($prePretax -gt 0) { $prePretax * $Cfg.TaxRate[0] } else { 0 }
    [decimal]$preNI = $prePretax - $preTax - $PreferredDistribution
    [decimal]$preInvestmentBorrowing = if ($Cfg.RestructureYear -gt 0) { 0 } else { $L * $p1NetInvestment }
    [decimal]$preAnnualOwnerCash = $preNI + $p1DA - $p1Capex - $p1WC - $p1OtherReinvest + $preInvestmentBorrowing
    [decimal]$preValuationOwnerCash = $PreValuationFraction * $preAnnualOwnerCash
    [decimal]$openingIC = $InvestedCapital + $PreValuationFraction * $p1NetInvestment
    # Cash available to common-equivalent owners before the valuation date is not
    # valued as a future receipt; consistent with management's Q4 debt-reduction plan,
    # it is applied to debt (a negative amount increases debt).  This avoids also
    # adding it to the September 30 excess-cash balance.
    [decimal]$openingDebt = $Debt + $PreValuationFraction * $preInvestmentBorrowing - $preValuationOwnerCash
    [decimal]$openingDepAssets = $OpeningDepreciableAssets + $PreValuationFraction * ($p1Capex - $p1DA)
    [decimal]$openingNwc = $OpeningNWC + $PreValuationFraction * $p1WC
    [decimal]$openingOther = $OpeningOtherCapital + $PreValuationFraction * $p1OtherReinvest
    $rows = @()
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    for ($i=0; $i -lt $years; $i++) {
        [decimal]$revenue = $revenues[$i].Revenue
        [decimal]$ebitda = $revenue * $Cfg.Margin[$i]
        [decimal]$sbc = $revenue * $Cfg.SbcRatio[$i]
        [decimal]$da = if ($i -eq 0) { $Cfg.P1DA } else { $revenue * $Cfg.DaRatio[$i] }
        [decimal]$ebit = $ebitda - $sbc - $da
        [decimal]$interest = $openingDebt * $Cfg.InterestRate[$i]
        [decimal]$otherExpense = $revenue * $Cfg.OtherExpenseRatio[$i]
        [decimal]$pretax = $ebit - $interest - $otherExpense
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $Cfg.TaxRate[$i] } else { 0 }
        [decimal]$netIncomeCommon = $pretax - $tax - $PreferredDistribution
        [decimal]$capex = if ($i -eq 0) { $Cfg.P1Capex } else { $revenue * $Cfg.CapexRatio[$i] }
        [decimal]$wcInvestment = $revenue * $Cfg.WcRatio[$i]
        [decimal]$otherReinvestment = $revenue * $Cfg.OtherReinvestRatio[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = 0
        if ($ZeroNetBorrowing) {
            $netBorrowing = 0
        } elseif ($Cfg.RestructureYear -gt 0) {
            $netBorrowing = -$Cfg.Maturities[$i]
        } else {
            $netBorrowing = $L * $netInvestment
        }
        [decimal]$ownerCash = $netIncomeCommon + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$closingIC = $openingIC + $netInvestment
        [decimal]$closingDebt = $openingDebt + $netBorrowing
        [decimal]$closingDepAssets = $openingDepAssets + $capex - $da
        [decimal]$closingNwc = $openingNwc + $wcInvestment
        [decimal]$closingOther = $openingOther + $otherReinvestment
        $discountFactor *= 1 + $DiscountRate
        [decimal]$pv = $ownerCash / $discountFactor
        $pvExplicit += $pv
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$revenues[$i].EndDate
            InternetCustomers=$revenues[$i].InternetCustomers; InternetArpu=$revenues[$i].InternetArpu; InternetRevenue=$revenues[$i].InternetRevenue
            MobileLines=$revenues[$i].MobileLines; MobileArpu=$revenues[$i].MobileArpu; MobileRevenue=$revenues[$i].MobileRevenue
            VideoCustomers=$revenues[$i].VideoCustomers; VideoArpu=$revenues[$i].VideoArpu; VideoRevenue=$revenues[$i].VideoRevenue
            VoiceRevenue=$revenues[$i].VoiceRevenue; CommercialRevenue=$revenues[$i].CommercialRevenue
            AdvertisingRevenue=$revenues[$i].AdvertisingRevenue; OtherRevenue=$revenues[$i].OtherRevenue
            Revenue=$revenue; Ebitda=$ebitda; Margin=$Cfg.Margin[$i]; SBC=$sbc; DA=$da; EBIT=$ebit
            Interest=$interest; OtherExpense=$otherExpense; Pretax=$pretax; Tax=$tax
            Preferred=$PreferredDistribution; NetIncomeCommon=$netIncomeCommon
            Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            DiscountFactor=$discountFactor; PV=$pv
            DepreciableAssets=$closingDepAssets; NWC=$closingNwc; OtherCapital=$closingOther
            InvestedCapital=$closingIC; Debt=$closingDebt; EquityCapital=$closingIC-$closingDebt
        }
        $openingIC=$closingIC; $openingDebt=$closingDebt; $openingDepAssets=$closingDepAssets
        $openingNwc=$closingNwc; $openingOther=$closingOther
    }

    [decimal]$terminalValue = 0
    [decimal]$pvTerminal = 0
    $terminal = $null
    if ($Cfg.RestructureYear -eq 0) {
        $last = $rows[-1]
        $lastIndex = $years-1
        [decimal]$terminalRevenue = $last.Revenue * (1 + $Cfg.G)
        [decimal]$terminalEbitda = $terminalRevenue * $Cfg.Margin[$lastIndex]
        [decimal]$terminalSbc = $terminalRevenue * $Cfg.SbcRatio[$lastIndex]
        [decimal]$terminalDA = $terminalRevenue * $Cfg.DaRatio[$lastIndex]
        [decimal]$terminalEbit = $terminalEbitda - $terminalSbc - $terminalDA
        [decimal]$terminalInterest = $last.Debt * $Cfg.InterestRate[$lastIndex]
        [decimal]$terminalOtherExpense = $terminalRevenue * $Cfg.OtherExpenseRatio[$lastIndex]
        [decimal]$terminalPretax = $terminalEbit - $terminalInterest - $terminalOtherExpense
        [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $Cfg.TaxRate[$lastIndex] } else { 0 }
        [decimal]$terminalNI = $terminalPretax - $terminalTax - $PreferredDistribution
        [decimal]$terminalCapex = $terminalRevenue * $Cfg.CapexRatio[$lastIndex]
        [decimal]$terminalWC = $terminalRevenue * $Cfg.WcRatio[$lastIndex]
        [decimal]$terminalOtherReinvest = $terminalRevenue * $Cfg.OtherReinvestRatio[$lastIndex]
        [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOtherReinvest
        [decimal]$terminalNetBorrowing = if ($ZeroNetBorrowing) { 0 } else { $L * $terminalNetInvestment }
        [decimal]$terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOtherReinvest + $terminalNetBorrowing
        $terminalValue = $terminalOwnerCash / ($DiscountRate - $Cfg.G)
        $pvTerminal = $terminalValue / $discountFactor
        [decimal]$terminalNOPAT = $terminalEbit * (1 - $Cfg.TaxRate[$lastIndex])
        [decimal]$p10NOPAT = $last.EBIT * (1 - $Cfg.TaxRate[$lastIndex])
        [decimal]$reinvestmentRate = if ($terminalNOPAT -ne 0) { $terminalNetInvestment / $terminalNOPAT } else { 0 }
        [decimal]$impliedRonic = if ($reinvestmentRate -ne 0) { $Cfg.G / $reinvestmentRate } else { 0 }
        [decimal]$balanceRonic = if ($terminalNetInvestment -ne 0) { ($terminalNOPAT - $p10NOPAT) / $terminalNetInvestment } else { 0 }
        $terminal = [pscustomobject]@{
            Revenue=$terminalRevenue; Margin=$Cfg.Margin[$lastIndex]; SBC=$terminalSbc; DA=$terminalDA
            EBIT=$terminalEbit; Interest=$terminalInterest; Tax=$terminalTax; NetIncomeCommon=$terminalNI
            Capex=$terminalCapex; WCInvestment=$terminalWC; OtherReinvestment=$terminalOtherReinvest
            NetInvestment=$terminalNetInvestment; NetBorrowing=$terminalNetBorrowing; OwnerCash=$terminalOwnerCash
            NOPAT=$terminalNOPAT; ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$impliedRonic
            BalanceRONIC=$balanceRonic; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        }
    }
    [decimal]$unfloored = $pvExplicit + $pvTerminal + $ExcessAssets
    [decimal]$equityValue = if ($unfloored -gt 0) { $unfloored } else { 0 }
    return [pscustomobject]@{
        Config=$Cfg; Rows=$rows; Terminal=$terminal; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal
        UnflooredEquityValue=$unfloored; EquityValue=$equityValue; PerShare=$equityValue/$Shares
        OpeningIC=$InvestedCapital + $PreValuationFraction * $p1NetInvestment
        OpeningDebt=$Debt + $PreValuationFraction * $preInvestmentBorrowing - $preValuationOwnerCash
        PreValuationNetInvestment=$PreValuationFraction*$p1NetInvestment
        PreValuationOwnerCash=$preValuationOwnerCash
        ZeroNetBorrowing=$ZeroNetBorrowing; DiscountRate=$DiscountRate
    }
}

function Get-PreFadeSensitivity($BaseRun) {
    if ($BaseRun.Config.RestructureYear -gt 0) { return $null }
    $cfg=$BaseRun.Config; $rows=$BaseRun.Rows; $p5=$rows[4]; $p4=$rows[3]
    [decimal]$heldGrowth=$p5.Revenue/$p4.Revenue-1
    [decimal]$heldMargin=$p5.Margin
    [decimal]$heldDaRatio=$p5.DA/$p5.Revenue
    [decimal]$heldCapexRatio=$p5.Capex/$p5.Revenue
    [decimal]$heldWcRatio=$p5.WCInvestment/$p5.Revenue
    [decimal]$heldOtherReinvestRatio=$p5.OtherReinvestment/$p5.Revenue
    [decimal]$heldSbcRatio=$p5.SBC/$p5.Revenue
    [decimal]$heldOtherExpenseRatio=$p5.OtherExpense/$p5.Revenue
    [decimal]$heldTaxRate=$cfg.TaxRate[4]
    [decimal]$heldInterestRate=$cfg.InterestRate[4]
    [decimal]$factor=1
    [decimal]$pv=0
    for ($i=0; $i -lt 5; $i++) { $factor*=1+$R; $pv += $rows[$i].OwnerCash/$factor }
    [decimal]$revenue=$p5.Revenue; [decimal]$debt=$p5.Debt
    for ($i=5; $i -lt 10; $i++) {
        $revenue*=1+$heldGrowth
        [decimal]$ebitda=$revenue*$heldMargin; [decimal]$sbc=$revenue*$heldSbcRatio; [decimal]$da=$revenue*$heldDaRatio
        [decimal]$ebit=$ebitda-$sbc-$da; [decimal]$interest=$debt*$heldInterestRate; [decimal]$otherExpense=$revenue*$heldOtherExpenseRatio
        [decimal]$pretax=$ebit-$interest-$otherExpense; [decimal]$tax=if($pretax -gt 0){$pretax*$heldTaxRate}else{0}
        [decimal]$ni=$pretax-$tax-$PreferredDistribution; [decimal]$capex=$revenue*$heldCapexRatio
        [decimal]$wc=$revenue*$heldWcRatio; [decimal]$otherReinvest=$revenue*$heldOtherReinvestRatio
        [decimal]$netInvestment=$capex-$da+$wc+$otherReinvest; [decimal]$netBorrow=$L*$netInvestment
        [decimal]$ocf=$ni+$da-$capex-$wc-$otherReinvest+$netBorrow
        $debt+=$netBorrow; $factor*=1+$R; $pv+=$ocf/$factor
    }
    [decimal]$terminalRevenue=$revenue*(1+$cfg.G); [decimal]$terminalEbitda=$terminalRevenue*$heldMargin
    [decimal]$terminalSbc=$terminalRevenue*$heldSbcRatio; [decimal]$terminalDa=$terminalRevenue*$heldDaRatio
    [decimal]$terminalEbit=$terminalEbitda-$terminalSbc-$terminalDa; [decimal]$terminalInterest=$debt*$heldInterestRate
    [decimal]$terminalOtherExpense=$terminalRevenue*$heldOtherExpenseRatio; [decimal]$terminalPretax=$terminalEbit-$terminalInterest-$terminalOtherExpense
    [decimal]$terminalTax=if($terminalPretax -gt 0){$terminalPretax*$heldTaxRate}else{0}
    [decimal]$terminalNI=$terminalPretax-$terminalTax-$PreferredDistribution; [decimal]$terminalCapex=$terminalRevenue*$heldCapexRatio
    [decimal]$terminalWC=$terminalRevenue*$heldWcRatio; [decimal]$terminalOtherReinvest=$terminalRevenue*$heldOtherReinvestRatio
    [decimal]$terminalNetInvestment=$terminalCapex-$terminalDa+$terminalWC+$terminalOtherReinvest
    [decimal]$terminalOwnerCash=$terminalNI+$terminalDa-$terminalCapex-$terminalWC-$terminalOtherReinvest+$L*$terminalNetInvestment
    [decimal]$tv=$terminalOwnerCash/($R-$cfg.G)
    $pv+=$tv/$factor+$ExcessAssets
    return [pscustomobject]@{ HeldFromPeriod=5; HeldRevenueGrowth=$heldGrowth; HeldMargin=$heldMargin; HeldDaRatio=$heldDaRatio; HeldCapexRatio=$heldCapexRatio; PerShare=$pv/$Shares }
}

function N([decimal]$Value) { return [math]::Round([double]$Value,1) }
function P([decimal]$Value) { return [math]::Round([double]($Value*100),2) }
function S([decimal]$Value) { return [math]::Round([double]$Value,2) }

$Runs=@()
foreach($cfg in $Outcomes) {
    $baseRun=Run-Outcome $cfg $R $false
    $zeroRun=Run-Outcome $cfg $R $true
    $lowRun=Run-Outcome $cfg ($R-0.01) $false
    $highRun=Run-Outcome $cfg ($R+0.01) $false
    $Runs += [pscustomobject]@{ Base=$baseRun; Zero=$zeroRun; Low=$lowRun; High=$highRun; PreFade=(Get-PreFadeSensitivity $baseRun) }
}

[decimal]$probabilityCheck=0
[decimal]$weightedValue=0
foreach($run in $Runs) { $probabilityCheck += $run.Base.Config.Probability; $weightedValue += $run.Base.Config.Probability*$run.Base.PerShare }
if ([math]::Abs([double]($probabilityCheck-1)) -gt 0.000000001) { throw "Probabilities do not sum to one: $probabilityCheck" }

Write-Output "CONSTANTS"
Write-Output ("Treasury={0:P4}|ERP={1:P4}|r={2:P4}|SharesMM={3}|ExcessAssetsMM={4}|DebtMM={5}|InvestedCapitalMM={6}|L={7:P6}|DecimalTest={8}" -f $Treasury10Y,$ImpliedERP,$R,$Shares,$ExcessAssets,$Debt,$InvestedCapital,$L,$Known)
Write-Output ("OpeningDepAssets={0}|OpeningNWC={1}|OpeningOtherCapital={2}|PreferredCashDividend={3}|IfConvertedAddBack={4}|NetPreferredDeduction={5}|EIPFundedShare={6:P4}" -f $OpeningDepreciableAssets,$OpeningNWC,$OpeningOtherCapital,$PreferredCashDividend,$PreferredCashDividend,$PreferredDistribution,([decimal]1696/2700))
Write-Output ("Q3AnnualizedRevenue={0}|Q3ExTransitionMargin={1:P6}|EIPAnnualFundingCost={2}|Q3CashEbitdaMargin={3:P6}|Q3ExTransitionCapexAnnualized={4}|Q3DAAnnualized={5}|FY2025TaxRate={6:P6}|P1WeightedCapexGuide={7}|CurrentProFormaNOPAT={8}|CurrentProFormaROIC={9:P6}" -f $Q3AnnualizedRevenue,$Q3ExTransitionMargin,$EIPAnnualFundingCost,$Q3CashEbitdaMargin,$Q3ExTransitionCapexAnnualized,$Q3DAAnnualized,$FY2025TaxRate,$P1WeightedCapexGuide,$CurrentProFormaNOPAT,$CurrentProFormaROIC)
Write-Output "SUMMARY"
foreach($run in $Runs) {
    $b=$run.Base
    Write-Output ("{0}|{1}|Prob={2:P2}|PVExplicit={3}|PVTerminal={4}|Unfloored={5}|PerShare={6}|ZeroNBPerShare={7}|r-100={8}|r+100={9}|PreFade={10}" -f $b.Config.ID,$b.Config.Name,$b.Config.Probability,(N $b.PVExplicit),(N $b.PVTerminal),(N $b.UnflooredEquityValue),(S $b.PerShare),(S $run.Zero.PerShare),(S $run.Low.PerShare),(S $run.High.PerShare),$(if($run.PreFade){S $run.PreFade.PerShare}else{'NA'}))
}
Write-Output ("WeightedPerShare={0}|Probability={1}" -f (S $weightedValue),$probabilityCheck)

if (-not $SummaryOnly) {
    foreach($run in $Runs) {
        $b=$run.Base
        Write-Output ("OUTCOME|{0}|{1}" -f $b.Config.ID,$b.Config.Name)
        Write-Output "REVENUE|Period|EndDate|InternetCust|InternetARPU|InternetRev|MobileLines|MobileARPU|MobileRev|VideoCust|VideoARPU|VideoRev|Voice|Commercial|Ads|Other|Total"
        foreach($x in $b.Rows) {
            Write-Output ("R|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}" -f $x.Period,$x.EndDate,(N $x.InternetCustomers),(S $x.InternetArpu),(N $x.InternetRevenue),(N $x.MobileLines),(S $x.MobileArpu),(N $x.MobileRevenue),(N $x.VideoCustomers),(S $x.VideoArpu),(N $x.VideoRevenue),(N $x.VoiceRevenue),(N $x.CommercialRevenue),(N $x.AdvertisingRevenue),(N $x.OtherRevenue),(N $x.Revenue))
        }
        Write-Output "CASH|Period|Revenue|EBITDA|Margin|SBC|DA|EBIT|Interest|OtherExp|Pretax|Tax|Preferred|NICommon|Capex|WCInv|OtherReinv|NetInv|NetBorrow|OwnerCash|DF|PV"
        foreach($x in $b.Rows) {
            Write-Output ("C|{0}|{1}|{2}|{3}%|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}|{20}" -f $x.Period,(N $x.Revenue),(N $x.Ebitda),(P $x.Margin),(N $x.SBC),(N $x.DA),(N $x.EBIT),(N $x.Interest),(N $x.OtherExpense),(N $x.Pretax),(N $x.Tax),(N $x.Preferred),(N $x.NetIncomeCommon),(N $x.Capex),(N $x.WCInvestment),(N $x.OtherReinvestment),(N $x.NetInvestment),(N $x.NetBorrowing),(N $x.OwnerCash),(S $x.DiscountFactor),(N $x.PV))
        }
        Write-Output "BALANCE|Period|DepAssets|NWC|OtherCapital|InvestedCapital|Debt|EquityCapital"
        foreach($x in $b.Rows) {
            Write-Output ("B|{0}|{1}|{2}|{3}|{4}|{5}|{6}" -f $x.Period,(N $x.DepreciableAssets),(N $x.NWC),(N $x.OtherCapital),(N $x.InvestedCapital),(N $x.Debt),(N $x.EquityCapital))
        }
        if($b.Terminal) {
            $t=$b.Terminal
            Write-Output ("TERMINAL|Revenue={0}|Margin={1}%|DA={2}|Capex={3}|WC={4}|OtherReinv={5}|NetInv={6}|NOPAT={7}|ReinvestRate={8}%|ImpliedRONIC={9}%|BalanceRONIC={10}%|OwnerCash={11}|TV={12}|PVTV={13}" -f (N $t.Revenue),(P $t.Margin),(N $t.DA),(N $t.Capex),(N $t.WCInvestment),(N $t.OtherReinvestment),(N $t.NetInvestment),(N $t.NOPAT),(P $t.ReinvestmentRate),(P $t.ImpliedRONIC),(P $t.BalanceRONIC),(N $t.OwnerCash),(N $t.TerminalValue),(N $t.PVTerminal))
        } else {
            Write-Output "TERMINAL|Restructuring at period 4|Common recovery=0"
        }
        Write-Output ("PREVALUATION|NetInvestment45Days={0}|OwnerCashAppliedToDebt={1}|OpeningIC={2}|OpeningDebt={3}" -f (N $b.PreValuationNetInvestment),(N $b.PreValuationOwnerCash),(N $b.OpeningIC),(N $b.OpeningDebt))
    }
}
