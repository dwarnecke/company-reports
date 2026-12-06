Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# CHTR refute-stage independent recomputation.
# Monetary values are USD millions except per-share amounts and monthly ARPUs.
# The stage-3 script is imported only for its stated driver arrays and constants;
# every revenue, cash-flow, balance-sheet, discounting and terminal formula below
# is independently implemented.
. "$PSScriptRoot\03-model-dcf.ps1" -SummaryOnly | Out-Null

# Refute inputs supported by the Q3 2026 filing/release.
[decimal]$CommonDilutedSharesExPreferred = 177.382160 - 12.567840
[decimal]$AsConvertedShares = 177.382160
[decimal]$PreferredAnnualDividend = 6000 * 0.06875
[decimal]$PreferredConversionPrice = 477.41
[decimal]$EvenYearQ3AdvertisingAnnualized = 487 * 4
[decimal]$OddYearQ3AdvertisingAnnualized = 403 * 4
[decimal]$AdvertisingCycleDifference = $EvenYearQ3AdvertisingAnnualized - $OddYearQ3AdvertisingAnnualized

function Test-Close([decimal]$A, [decimal]$B, [decimal]$Tolerance, [string]$Label) {
    if ([math]::Abs([double]($A-$B)) -gt [double]$Tolerance) {
        throw "$Label failed: $A versus $B"
    }
}

function Get-RefuteP1ProductFactor([decimal]$VolumeGrowth, [decimal]$ArpuGrowth) {
    [decimal]$q4 = (1 + $VolumeGrowth / 4) * (1 + $ArpuGrowth / 4)
    [decimal]$next = (1 + $VolumeGrowth) * (1 + $ArpuGrowth)
    return $Q4RemainingFraction * $q4 + $NextYearFraction * $next
}

function Get-RefuteP1DirectFactor([decimal]$Growth) {
    return $Q4RemainingFraction * (1 + $Growth / 4) + $NextYearFraction * (1 + $Growth)
}

function Get-RefuteRevenueRows($Cfg, [bool]$AverageProductUnits, [bool]$NormalizeAdvertisingCycle) {
    $rows = @()
    [decimal]$internetCustomers = $Base.InternetCustomers
    [decimal]$internetArpu = $BaseInternetArpu
    [decimal]$mobileLines = $Base.MobileLines
    [decimal]$mobileArpu = $BaseMobileArpu
    [decimal]$videoCustomers = $Base.VideoCustomers
    [decimal]$videoArpu = $BaseVideoArpu
    [decimal]$internetStageRevenue = $Base.InternetRevenue
    [decimal]$mobileStageRevenue = $Base.MobileRevenue
    [decimal]$videoStageRevenue = $Base.VideoRevenue
    [decimal]$voiceRevenue = $Base.VoiceRevenue
    [decimal]$commercialRevenue = $Base.CommercialRevenue
    [decimal]$advertisingStageRevenue = $Base.AdvertisingRevenue
    [decimal]$otherRevenue = $Base.OtherRevenue

    for ($i=0; $i -lt $Cfg.Margin.Count; $i++) {
        [decimal]$beginInternetCustomers = $internetCustomers
        [decimal]$beginInternetArpu = $internetArpu
        [decimal]$beginMobileLines = $mobileLines
        [decimal]$beginMobileArpu = $mobileArpu
        [decimal]$beginVideoCustomers = $videoCustomers
        [decimal]$beginVideoArpu = $videoArpu

        $internetCustomers *= 1 + $Cfg.InternetCust[$i]
        $internetArpu *= 1 + $Cfg.InternetArpu[$i]
        $mobileLines *= 1 + $Cfg.MobileLines[$i]
        $mobileArpu *= 1 + $Cfg.MobileArpu[$i]
        $videoCustomers *= 1 + $Cfg.VideoCust[$i]
        $videoArpu *= 1 + $Cfg.VideoArpu[$i]

        if ($i -eq 0) {
            $internetStageRevenue = $Base.InternetRevenue * (Get-RefuteP1ProductFactor $Cfg.InternetCust[$i] $Cfg.InternetArpu[$i])
            $mobileStageRevenue = $Base.MobileRevenue * (Get-RefuteP1ProductFactor $Cfg.MobileLines[$i] $Cfg.MobileArpu[$i])
            $videoStageRevenue = $Base.VideoRevenue * (Get-RefuteP1ProductFactor $Cfg.VideoCust[$i] $Cfg.VideoArpu[$i])
            $voiceRevenue = $Base.VoiceRevenue * (Get-RefuteP1DirectFactor $Cfg.Voice[$i])
            $commercialRevenue = $Base.CommercialRevenue * (Get-RefuteP1DirectFactor $Cfg.Commercial[$i])
            $advertisingStageRevenue = $Base.AdvertisingRevenue * (Get-RefuteP1DirectFactor $Cfg.Advertising[$i])
            $otherRevenue = $Base.OtherRevenue * (Get-RefuteP1DirectFactor $Cfg.Other[$i])
        } else {
            $internetStageRevenue *= (1 + $Cfg.InternetCust[$i]) * (1 + $Cfg.InternetArpu[$i])
            $mobileStageRevenue *= (1 + $Cfg.MobileLines[$i]) * (1 + $Cfg.MobileArpu[$i])
            $videoStageRevenue *= (1 + $Cfg.VideoCust[$i]) * (1 + $Cfg.VideoArpu[$i])
            $voiceRevenue *= 1 + $Cfg.Voice[$i]
            $commercialRevenue *= 1 + $Cfg.Commercial[$i]
            $advertisingStageRevenue *= 1 + $Cfg.Advertising[$i]
            $otherRevenue *= 1 + $Cfg.Other[$i]
        }

        [decimal]$internetRevenue = $internetStageRevenue
        [decimal]$mobileRevenue = $mobileStageRevenue
        [decimal]$videoRevenue = $videoStageRevenue
        if ($AverageProductUnits) {
            # The driver arrays are ending-customer and ending-ARPU growth rates.
            # Linear intra-period realization makes revenue use average, not ending,
            # units and ARPU. Counts are millions, so 12*units*monthly ARPU is $mm.
            $internetRevenue = 12 * (($beginInternetCustomers + $internetCustomers) / 2) * (($beginInternetArpu + $internetArpu) / 2)
            $mobileRevenue = 12 * (($beginMobileLines + $mobileLines) / 2) * (($beginMobileArpu + $mobileArpu) / 2)
            $videoRevenue = 12 * (($beginVideoCustomers + $videoCustomers) / 2) * (($beginVideoArpu + $videoArpu) / 2)
        }

        [decimal]$advertisingRevenue = $advertisingStageRevenue
        if ($NormalizeAdvertisingCycle) {
            [int]$endYear = $ValuationDate.Year + $i + 1
            if (($endYear % 2) -eq 1) {
                if ($i -eq 0) {
                    $advertisingRevenue -= $NextYearFraction * $AdvertisingCycleDifference * (1 + $Cfg.Advertising[$i])
                } else {
                    $advertisingRevenue -= $AdvertisingCycleDifference * ($advertisingStageRevenue / $Base.AdvertisingRevenue)
                }
            }
        }

        [decimal]$total = $internetRevenue + $mobileRevenue + $videoRevenue + $voiceRevenue + $commercialRevenue + $advertisingRevenue + $otherRevenue
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$ValuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            InternetCustomers=$internetCustomers; InternetArpu=$internetArpu; InternetRevenue=$internetRevenue
            MobileLines=$mobileLines; MobileArpu=$mobileArpu; MobileRevenue=$mobileRevenue
            VideoCustomers=$videoCustomers; VideoArpu=$videoArpu; VideoRevenue=$videoRevenue
            VoiceRevenue=$voiceRevenue; CommercialRevenue=$commercialRevenue
            AdvertisingRevenue=$advertisingRevenue; StageAdvertisingRevenue=$advertisingStageRevenue
            OtherRevenue=$otherRevenue; Revenue=$total
        }
    }
    return $rows
}

function Invoke-RefuteOutcome(
    $Cfg,
    [bool]$AverageProductUnits,
    [bool]$NormalizeAdvertisingCycle,
    [bool]$DeductPreferred,
    [decimal]$ShareCount
) {
    $revenues = Get-RefuteRevenueRows $Cfg $AverageProductUnits $NormalizeAdvertisingCycle
    [decimal]$preferredDistribution = if ($DeductPreferred) { $PreferredAnnualDividend } else { 0 }
    [decimal]$p1Revenue = $revenues[0].Revenue
    [decimal]$p1WC = $p1Revenue * $Cfg.WcRatio[0]
    [decimal]$p1OtherReinvest = $p1Revenue * $Cfg.OtherReinvestRatio[0]
    [decimal]$p1NetInvestment = $Cfg.P1Capex - $Cfg.P1DA + $p1WC + $p1OtherReinvest
    [decimal]$preEbitda = $p1Revenue * $Cfg.Margin[0]
    [decimal]$preSbc = $p1Revenue * $Cfg.SbcRatio[0]
    [decimal]$preEbit = $preEbitda - $preSbc - $Cfg.P1DA
    [decimal]$preInterest = $Debt * $Cfg.InterestRate[0]
    [decimal]$preOtherExpense = $p1Revenue * $Cfg.OtherExpenseRatio[0]
    [decimal]$prePretax = $preEbit - $preInterest - $preOtherExpense
    [decimal]$preTax = if ($prePretax -gt 0) { $prePretax * $Cfg.TaxRate[0] } else { 0 }
    [decimal]$preNI = $prePretax - $preTax - $preferredDistribution
    [decimal]$preInvestmentBorrowing = if ($Cfg.RestructureYear -gt 0) { 0 } else { $L * $p1NetInvestment }
    [decimal]$preAnnualOwnerCash = $preNI + $Cfg.P1DA - $Cfg.P1Capex - $p1WC - $p1OtherReinvest + $preInvestmentBorrowing
    [decimal]$preValuationOwnerCash = $PreValuationFraction * $preAnnualOwnerCash

    [decimal]$openingIC = $InvestedCapital + $PreValuationFraction * $p1NetInvestment
    [decimal]$openingDebt = $Debt + $PreValuationFraction * $preInvestmentBorrowing - $preValuationOwnerCash
    [decimal]$openingDepAssets = $OpeningDepreciableAssets + $PreValuationFraction * ($Cfg.P1Capex - $Cfg.P1DA)
    [decimal]$openingNwc = $OpeningNWC + $PreValuationFraction * $p1WC
    [decimal]$openingOther = $OpeningOtherCapital + $PreValuationFraction * $p1OtherReinvest
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    $rows = @()

    for ($i=0; $i -lt $Cfg.Margin.Count; $i++) {
        [decimal]$revenue = $revenues[$i].Revenue
        [decimal]$ebitda = $revenue * $Cfg.Margin[$i]
        [decimal]$sbc = $revenue * $Cfg.SbcRatio[$i]
        [decimal]$da = if ($i -eq 0) { $Cfg.P1DA } else { $revenue * $Cfg.DaRatio[$i] }
        [decimal]$ebit = $ebitda - $sbc - $da
        [decimal]$interest = $openingDebt * $Cfg.InterestRate[$i]
        [decimal]$otherExpense = $revenue * $Cfg.OtherExpenseRatio[$i]
        [decimal]$pretax = $ebit - $interest - $otherExpense
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $Cfg.TaxRate[$i] } else { 0 }
        [decimal]$netIncomeCommon = $pretax - $tax - $preferredDistribution
        [decimal]$capex = if ($i -eq 0) { $Cfg.P1Capex } else { $revenue * $Cfg.CapexRatio[$i] }
        [decimal]$wcInvestment = $revenue * $Cfg.WcRatio[$i]
        [decimal]$otherReinvestment = $revenue * $Cfg.OtherReinvestRatio[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($Cfg.RestructureYear -gt 0) { -$Cfg.Maturities[$i] } else { $L * $netInvestment }
        [decimal]$ownerCash = $netIncomeCommon + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$closingIC = $openingIC + $netInvestment
        [decimal]$closingDebt = $openingDebt + $netBorrowing
        [decimal]$closingDepAssets = $openingDepAssets + $capex - $da
        [decimal]$closingNwc = $openingNwc + $wcInvestment
        [decimal]$closingOther = $openingOther + $otherReinvestment
        [decimal]$closingEquity = $closingIC - $closingDebt
        $discountFactor *= 1 + $R
        [decimal]$pv = $ownerCash / $discountFactor
        $pvExplicit += $pv

        Test-Close $ownerCash ($netIncomeCommon+$da-$capex-$wcInvestment-$otherReinvestment+$netBorrowing) 0.000001 "$($Cfg.ID) P$($i+1) owner bridge"
        Test-Close $closingIC ($closingDepAssets+$closingNwc+$closingOther) 0.000001 "$($Cfg.ID) P$($i+1) operating balance sheet"
        Test-Close $closingIC ($closingDebt+$closingEquity) 0.000001 "$($Cfg.ID) P$($i+1) financing balance sheet"

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$revenues[$i].EndDate; Revenue=$revenue
            InternetRevenue=$revenues[$i].InternetRevenue; MobileRevenue=$revenues[$i].MobileRevenue
            VideoRevenue=$revenues[$i].VideoRevenue; AdvertisingRevenue=$revenues[$i].AdvertisingRevenue
            EBITDA=$ebitda; SBC=$sbc; DA=$da; EBIT=$ebit; Interest=$interest
            OtherExpense=$otherExpense; Pretax=$pretax; Tax=$tax; Preferred=$preferredDistribution
            NetIncomeCommon=$netIncomeCommon; Capex=$capex; WCInvestment=$wcInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; DiscountFactor=$discountFactor; PV=$pv
            DepreciableAssets=$closingDepAssets; NWC=$closingNwc; OtherCapital=$closingOther
            InvestedCapital=$closingIC; Debt=$closingDebt; EquityCapital=$closingEquity
            StageAdvertisingRevenue=$revenues[$i].StageAdvertisingRevenue
        }
        $openingIC=$closingIC; $openingDebt=$closingDebt; $openingDepAssets=$closingDepAssets
        $openingNwc=$closingNwc; $openingOther=$closingOther
    }

    [decimal]$pvTerminal = 0
    $terminal = $null
    if ($Cfg.RestructureYear -eq 0) {
        $last = $rows[-1]
        [int]$lastIndex = $Cfg.Margin.Count-1
        [decimal]$terminalRevenue = $last.Revenue * (1 + $Cfg.G)
        if ($NormalizeAdvertisingCycle) {
            # P10 ends in even-year 2036. A perpetuity must use the even/odd cycle
            # average rather than permanently capitalizing the even-year level.
            [decimal]$halfCycle = ($AdvertisingCycleDifference/2) * ($last.StageAdvertisingRevenue/$Base.AdvertisingRevenue) * (1+$Cfg.G)
            $terminalRevenue -= $halfCycle
        }
        [decimal]$terminalEbitda = $terminalRevenue * $Cfg.Margin[$lastIndex]
        [decimal]$terminalSbc = $terminalRevenue * $Cfg.SbcRatio[$lastIndex]
        [decimal]$terminalDA = $terminalRevenue * $Cfg.DaRatio[$lastIndex]
        [decimal]$terminalEbit = $terminalEbitda - $terminalSbc - $terminalDA
        [decimal]$terminalInterest = $last.Debt * $Cfg.InterestRate[$lastIndex]
        [decimal]$terminalOtherExpense = $terminalRevenue * $Cfg.OtherExpenseRatio[$lastIndex]
        [decimal]$terminalPretax = $terminalEbit - $terminalInterest - $terminalOtherExpense
        [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $Cfg.TaxRate[$lastIndex] } else { 0 }
        [decimal]$terminalNI = $terminalPretax - $terminalTax - $preferredDistribution
        [decimal]$terminalCapex = $terminalRevenue * $Cfg.CapexRatio[$lastIndex]
        [decimal]$terminalWC = $terminalRevenue * $Cfg.WcRatio[$lastIndex]
        [decimal]$terminalOtherReinvest = $terminalRevenue * $Cfg.OtherReinvestRatio[$lastIndex]
        [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOtherReinvest
        [decimal]$terminalNetBorrowing = $L * $terminalNetInvestment
        [decimal]$terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOtherReinvest + $terminalNetBorrowing
        # Operating common cash grows at g, but the preferred coupon is fixed.
        # Capitalize the fixed claim at r rather than incorrectly growing it at g.
        [decimal]$terminalValue = if ($DeductPreferred) {
            ($terminalOwnerCash + $preferredDistribution) / ($R-$Cfg.G) - $preferredDistribution/$R
        } else {
            $terminalOwnerCash / ($R-$Cfg.G)
        }
        $pvTerminal = $terminalValue / $discountFactor
        [decimal]$terminalNopat = $terminalEbit * (1-$Cfg.TaxRate[$lastIndex])
        [decimal]$p10Nopat = $last.EBIT * (1-$Cfg.TaxRate[$lastIndex])
        [decimal]$reinvestmentRate = if ($terminalNopat -ne 0) { $terminalNetInvestment/$terminalNopat } else { 0 }
        [decimal]$impliedRonic = if ($reinvestmentRate -ne 0) { $Cfg.G/$reinvestmentRate } else { 0 }
        [decimal]$balanceRonic = if ($terminalNetInvestment -ne 0) { ($terminalNopat-$p10Nopat)/$terminalNetInvestment } else { 0 }
        $terminal = [pscustomobject]@{
            Revenue=$terminalRevenue; EBITDA=$terminalEbitda; DA=$terminalDA; Capex=$terminalCapex
            WCInvestment=$terminalWC; OtherReinvestment=$terminalOtherReinvest
            NetInvestment=$terminalNetInvestment; NetBorrowing=$terminalNetBorrowing
            NOPAT=$terminalNopat; ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$impliedRonic
            BalanceRONIC=$balanceRonic; OwnerCash=$terminalOwnerCash
            TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        }
    }

    [decimal]$unfloored = $pvExplicit + $pvTerminal + $ExcessAssets
    [decimal]$equityValue = if ($unfloored -gt 0) { $unfloored } else { 0 }
    return [pscustomobject]@{
        Config=$Cfg; Rows=$rows; Terminal=$terminal; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal
        UnflooredEquityValue=$unfloored; EquityValue=$equityValue; ShareCount=$ShareCount
        PerShare=$equityValue/$ShareCount; DeductPreferred=$DeductPreferred
        AverageProductUnits=$AverageProductUnits; NormalizeAdvertisingCycle=$NormalizeAdvertisingCycle
    }
}

function Invoke-RefutePreferredDecision($Cfg, [bool]$AverageProductUnits, [bool]$NormalizeAdvertisingCycle) {
    $unconverted = Invoke-RefuteOutcome $Cfg $AverageProductUnits $NormalizeAdvertisingCycle $true $CommonDilutedSharesExPreferred
    if ($unconverted.PerShare -gt $PreferredConversionPrice) {
        return Invoke-RefuteOutcome $Cfg $AverageProductUnits $NormalizeAdvertisingCycle $false $AsConvertedShares
    }
    return $unconverted
}

function Get-RefutePreFade($Run) {
    if ($Run.Config.RestructureYear -gt 0) { return $null }
    $cfg=$Run.Config; $rows=$Run.Rows; $p5=$rows[4]; $p4=$rows[3]
    [decimal]$heldGrowth=$p5.Revenue/$p4.Revenue-1
    [decimal]$heldMargin=$cfg.Margin[4]
    [decimal]$heldDa=$p5.DA/$p5.Revenue
    [decimal]$heldCapex=$p5.Capex/$p5.Revenue
    [decimal]$heldWc=$p5.WCInvestment/$p5.Revenue
    [decimal]$heldOtherReinvest=$p5.OtherReinvestment/$p5.Revenue
    [decimal]$heldSbc=$p5.SBC/$p5.Revenue
    [decimal]$heldOtherExpense=$p5.OtherExpense/$p5.Revenue
    [decimal]$factor=1
    [decimal]$pv=0
    for($i=0;$i -lt 5;$i++){ $factor*=1+$R; $pv+=$rows[$i].OwnerCash/$factor }
    [decimal]$revenue=$p5.Revenue
    [decimal]$debt=$p5.Debt
    for($i=5;$i -lt 10;$i++){
        $revenue*=1+$heldGrowth
        [decimal]$ebitda=$revenue*$heldMargin
        [decimal]$sbc=$revenue*$heldSbc
        [decimal]$da=$revenue*$heldDa
        [decimal]$ebit=$ebitda-$sbc-$da
        [decimal]$interest=$debt*$cfg.InterestRate[4]
        [decimal]$otherExpense=$revenue*$heldOtherExpense
        [decimal]$pretax=$ebit-$interest-$otherExpense
        [decimal]$tax=if($pretax -gt 0){$pretax*$cfg.TaxRate[4]}else{0}
        [decimal]$ni=$pretax-$tax
        [decimal]$capex=$revenue*$heldCapex
        [decimal]$wc=$revenue*$heldWc
        [decimal]$otherReinvest=$revenue*$heldOtherReinvest
        [decimal]$netInvestment=$capex-$da+$wc+$otherReinvest
        [decimal]$netBorrow=$L*$netInvestment
        [decimal]$ownerCash=$ni+$da-$capex-$wc-$otherReinvest+$netBorrow
        $debt+=$netBorrow; $factor*=1+$R; $pv+=$ownerCash/$factor
    }
    [decimal]$tr=$revenue*(1+$cfg.G)
    [decimal]$tebit=$tr*$heldMargin-$tr*$heldSbc-$tr*$heldDa
    [decimal]$tpretax=$tebit-$debt*$cfg.InterestRate[4]-$tr*$heldOtherExpense
    [decimal]$ttax=if($tpretax -gt 0){$tpretax*$cfg.TaxRate[4]}else{0}
    [decimal]$tni=$tpretax-$ttax
    [decimal]$tcapex=$tr*$heldCapex
    [decimal]$twc=$tr*$heldWc
    [decimal]$tother=$tr*$heldOtherReinvest
    [decimal]$tnet=$tcapex-$tr*$heldDa+$twc+$tother
    [decimal]$tocf=$tni+$tr*$heldDa-$tcapex-$twc-$tother+$L*$tnet
    $pv += ($tocf/($R-$cfg.G))/$factor + $ExcessAssets
    return $pv/$AsConvertedShares
}

# Independent baseline and policy checks.
[decimal]$ttmRevenue = 54774 + 42045 - 41173
[decimal]$ttmNetIncome = 4987 + 58 - 3655
[decimal]$ttmDA = 8711 + 7029 - 6517
[decimal]$ttmCapex = 11659 + 8753 - 8324
[decimal]$ttmWorkingCapital = 653 - 206 - 243
[decimal]$ttmSbc = 673 + 518 - 530
[decimal]$ttmNetBorrowing = 1063 + 4108 - 1390
[decimal]$ttmOwnerCash = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWorkingCapital + $ttmNetBorrowing
Test-Close $ttmRevenue 55646 0 'TTM revenue'
Test-Close $ttmNetIncome 1390 0 'TTM net income'
Test-Close $ttmDA 9223 0 'TTM D&A'
Test-Close $ttmCapex 12088 0 'TTM capex'
Test-Close $ttmWorkingCapital 204 0 'TTM working capital'
Test-Close $ttmSbc 661 0 'TTM SBC'
Test-Close $ttmOwnerCash 2102 0 'TTM owner cash'
Test-Close $R 0.0956 0.000000001 'Hurdle rate'
[decimal]$probabilityTotal=0
foreach($cfg in $Outcomes){$probabilityTotal+=$cfg.Probability}
Test-Close $probabilityTotal 1 0.000000001 'Probability total'

$ExpectedModeled = @{O1=[decimal]746.46;O2=[decimal]430.83;O3=[decimal]126.33;O4=[decimal]0;O5=[decimal]0}
$Results=@()
foreach($cfg in $Outcomes){
    $original=Invoke-RefuteOutcome $cfg $false $false $false $AsConvertedShares
    Test-Close ([decimal][math]::Round([double]$original.PerShare,2)) $ExpectedModeled[$cfg.ID] 0.001 "$($cfg.ID) modeled value reproduction"
    $revenueFixed=Invoke-RefuteOutcome $cfg $true $false $false $AsConvertedShares
    $preferredFixed=Invoke-RefutePreferredDecision $cfg $true $false
    $fullyCorrected=Invoke-RefutePreferredDecision $cfg $true $true
    $prefOnly=Invoke-RefutePreferredDecision $cfg $false $false
    $adOnly=Invoke-RefuteOutcome $cfg $false $true $false $AsConvertedShares
    $preFade=Get-RefutePreFade $original
    $Results += [pscustomobject]@{
        ID=$cfg.ID; Probability=$cfg.Probability; Original=$original; RevenueFixed=$revenueFixed
        PreferredFixed=$preferredFixed; Corrected=$fullyCorrected; PreferredOnly=$prefOnly
        AdOnly=$adOnly; PreFade=$preFade
    }
}

function F2([decimal]$x){[math]::Round([double]$x,2)}
function F1([decimal]$x){[math]::Round([double]$x,1)}

Write-Output 'CHECKS'
Write-Output ("TTM|Revenue={0}|NI={1}|DA={2}|Capex={3}|WC={4}|SBC={5}|NetBorrowing={6}|OwnerCash={7}" -f $ttmRevenue,$ttmNetIncome,$ttmDA,$ttmCapex,$ttmWorkingCapital,$ttmSbc,$ttmNetBorrowing,$ttmOwnerCash)
Write-Output ("Rate|Treasury={0}|ERP={1}|r={2}|Probability={3}" -f $Treasury10Y,$ImpliedERP,$R,$probabilityTotal)
Write-Output ("Shares|AsConverted={0}|ExPreferred={1}|PreferredDividend={2}|ConversionPrice={3}" -f $AsConvertedShares,$CommonDilutedSharesExPreferred,$PreferredAnnualDividend,$PreferredConversionPrice)
Write-Output ("Advertising|EvenAnnualized={0}|OddAnnualized={1}|Difference={2}" -f $EvenYearQ3AdvertisingAnnualized,$OddYearQ3AdvertisingAnnualized,$AdvertisingCycleDifference)

[decimal]$wOriginal=0;[decimal]$wRevenue=0;[decimal]$wPreferred=0;[decimal]$wCorrected=0;[decimal]$wPrefOnly=0;[decimal]$wAdOnly=0;[decimal]$wPreFade=0
foreach($x in $Results){
    $wOriginal+=$x.Probability*$x.Original.PerShare
    $wRevenue+=$x.Probability*$x.RevenueFixed.PerShare
    $wPreferred+=$x.Probability*$x.PreferredFixed.PerShare
    $wCorrected+=$x.Probability*$x.Corrected.PerShare
    $wPrefOnly+=$x.Probability*$x.PreferredOnly.PerShare
    $wAdOnly+=$x.Probability*$x.AdOnly.PerShare
    if($x.PreFade -ne $null){
        [decimal]$flooredPreFade = if($x.PreFade -gt 0){$x.PreFade}else{0}
        $wPreFade+=$x.Probability*$flooredPreFade
    }
    $c=$x.Corrected
    Write-Output ("VALUE|{0}|Modeled={1}|RevenueFixed={2}|RevenueEffect={3}|RevenuePlusPreferred={4}|PreferredSequentialEffect={5}|Corrected={6}|AdSequentialEffect={7}|StandalonePref={8}|StandaloneAd={9}|Shares={10}|Converted={11}|Unfloored={12}" -f $x.ID,(F2 $x.Original.PerShare),(F2 $x.RevenueFixed.PerShare),(F2 ($x.RevenueFixed.PerShare-$x.Original.PerShare)),(F2 $x.PreferredFixed.PerShare),(F2 ($x.PreferredFixed.PerShare-$x.RevenueFixed.PerShare)),(F2 $c.PerShare),(F2 ($c.PerShare-$x.PreferredFixed.PerShare)),(F2 ($x.PreferredOnly.PerShare-$x.Original.PerShare)),(F2 ($x.AdOnly.PerShare-$x.Original.PerShare)),$c.ShareCount,(!$c.DeductPreferred),(F2 $c.UnflooredEquityValue))
    Write-Output ("P1|{0}|ModeledRevenue={1}|CorrectedRevenue={2}|ModeledOwnerCash={3}|CorrectedOwnerCash={4}" -f $x.ID,(F1 $x.Original.Rows[0].Revenue),(F1 $c.Rows[0].Revenue),(F1 $x.Original.Rows[0].OwnerCash),(F1 $c.Rows[0].OwnerCash))
    Write-Output ("DCF|{0}|PVExplicit={1}|PVTerminal={2}|P10OwnerCash={3}|P10OwnerMargin={4}|Equity={5}" -f $x.ID,(F1 $c.PVExplicit),(F1 $c.PVTerminal),(F1 $c.Rows[-1].OwnerCash),(F2 (100*$c.Rows[-1].OwnerCash/$c.Rows[-1].Revenue)),(F1 $c.EquityValue))
    if($c.Terminal){
        Write-Output ("TERM|{0}|Revenue={1}|OwnerCash={2}|NOPAT={3}|ReinvestRate={4}|ImpliedRONIC={5}|BalanceRONIC={6}|PVTV={7}|PreFadeOriginal={8}" -f $x.ID,(F1 $c.Terminal.Revenue),(F1 $c.Terminal.OwnerCash),(F1 $c.Terminal.NOPAT),(F2 (100*$c.Terminal.ReinvestmentRate)),(F2 (100*$c.Terminal.ImpliedRONIC)),(F2 (100*$c.Terminal.BalanceRONIC)),(F1 $c.PVTerminal),$(if($x.PreFade -ne $null){F2 $x.PreFade}else{'NA'}))
    }
}
Write-Output ("WEIGHTED|Modeled={0}|RevenueFixed={1}|RevenueEffect={2}|RevenuePlusPreferred={3}|PreferredSequentialEffect={4}|Corrected={5}|AdSequentialEffect={6}|StandalonePreferredEffect={7}|StandaloneAdEffect={8}" -f (F2 $wOriginal),(F2 $wRevenue),(F2 ($wRevenue-$wOriginal)),(F2 $wPreferred),(F2 ($wPreferred-$wRevenue)),(F2 $wCorrected),(F2 ($wCorrected-$wPreferred)),(F2 ($wPrefOnly-$wOriginal)),(F2 ($wAdOnly-$wOriginal)))
Write-Output ("PREFADE|WeightedAfterCommonFloor={0}|ReportedWeighted={1}|Difference={2}" -f (F2 $wPreFade),(F2 $wOriginal),(F2 ($wPreFade-$wOriginal)))
