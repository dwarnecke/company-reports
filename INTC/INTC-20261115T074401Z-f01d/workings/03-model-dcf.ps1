Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Intel model stage. All monetary values are USD millions except per-share values.
# Sourced constants are stated here; outcome assumptions are collected below.
[decimal]$Treasury10Y = 0.0515       # 2026-11-13 Daily Treasury Par Yield Curve, 10-year
[decimal]$ImpliedERP = 0.0441        # 2026-11-01 Damodaran monthly implied ERP, TTM adjusted payout
[decimal]$R = $Treasury10Y + $ImpliedERP
[decimal]$Shares = 5378              # diluted shares, millions
[decimal]$ExcessLiquidAssets = 44005 # cash and short investments above $10bn operating minimum
[decimal]$EquityInvestments = 8798   # non-operating equity investments, included at carrying amount
[decimal]$ExcessAssets = $ExcessLiquidAssets + $EquityInvestments
[decimal]$Debt0 = 50134
[decimal]$NWC0 = 3590                # AR + inventory + other current assets - operating current liabilities
[decimal]$PPE0 = 105314
[decimal]$OtherOperatingNet0 = 33136 # includes $10bn minimum operating cash and other net operating assets
[decimal]$InvestedCapital0 = $NWC0 + $PPE0 + $OtherOperatingNet0
[decimal]$L = $Debt0 / $InvestedCapital0
[decimal]$NciShare = 0.057           # Q3 NCI / consolidated NI, rounded judgment for profitable years
[decimal]$Q4GuidanceMidpoint = 15500
[decimal]$Q4FutureDays = 41           # 2026-11-16 through Intel's 2026-12-26 fiscal year-end
[decimal]$Q4QuarterDays = 91
[decimal]$PostQ4DaysInPeriod1 = 324
[decimal]$Q4FutureRevenue = $Q4GuidanceMidpoint * $Q4FutureDays / $Q4QuarterDays

# Verify decimal arithmetic before material calculations.
[decimal]$DecimalTest = [decimal]0.1 + [decimal]0.2
if ($DecimalTest -ne [decimal]0.3) { throw 'Decimal arithmetic test failed.' }
if ($R -ne [decimal]0.0956) { throw 'Hurdle-rate calculation failed.' }

function SeriesFromGrowth {
    param([decimal]$Start, [decimal[]]$Growth)
    $a = [System.Collections.Generic.List[decimal]]::new()
    $a.Add($Start)
    foreach ($g in $Growth) { $a.Add($a[$a.Count - 1] * (1 + $g)) }
    return [decimal[]]$a.ToArray()
}

function DArray { param([string[]]$Values) return [decimal[]]($Values | ForEach-Object { [decimal]$_ }) }

$InterestRates = DArray @('0.026','0.030','0.034','0.038','0.042','0.045','0.047','0.049','0.050','0.050')

$Outcomes = @(
    [ordered]@{
        ID='O1'; Name='External scale'; Probability=[decimal]0.18; G=[decimal]0.025
        CCPG=SeriesFromGrowth 28000 (DArray @('0.03','0.04','0.04','0.035','0.03','0.03','0.025','0.025','0.025'))
        DCAI=SeriesFromGrowth 35000 (DArray @('0.15','0.12','0.10','0.08','0.06','0.05','0.04','0.03','0.025'))
        Foundry=SeriesFromGrowth 2000 (DArray @('0.80','0.60','0.40','0.30','0.20','0.15','0.10','0.05','0.025'))
        Other=SeriesFromGrowth 3000 (DArray @('0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.025'))
        GM=DArray @('0.40','0.43','0.45','0.47','0.485','0.495','0.505','0.510','0.515','0.520')
        Opex=DArray @('0.310','0.305','0.300','0.300','0.300','0.300','0.300','0.300','0.300','0.300')
        Tax=DArray @('0.12','0.13','0.14','0.15','0.15','0.15','0.15','0.15','0.15','0.15')
        Capex=DArray @('0.4411764705882352941176470588','0.38','0.32','0.28','0.25','0.24','0.235','0.23','0.23','0.23')
        DA=DArray @('0.1911764705882352941176470588','0.18','0.18','0.18','0.18','0.18','0.18','0.18','0.18','0.18')
        NWC=DArray @('0.06','0.06','0.06','0.06','0.06','0.06','0.06','0.06','0.06','0.06')
        OtherReinv=DArray @('0.0330882352941176470588235294','0.020','0.015','0.012','0.010','0.010','0.010','0.010','0.010','0.010')
        SBC=DArray @('0.040','0.038','0.036','0.034','0.032','0.031','0.030','0.030','0.030','0.030')
        Impairment=DArray @('0','0','0','0','0','0','0','0','0','0')
    },
    [ordered]@{
        ID='O2'; Name='Product engine'; Probability=[decimal]0.32; G=[decimal]0.025
        CCPG=SeriesFromGrowth 28000 (DArray @('0.01','0.03','0.03','0.025','0.025','0.025','0.025','0.025','0.025'))
        DCAI=SeriesFromGrowth 35000 (DArray @('0.12','0.09','0.07','0.06','0.05','0.04','0.03','0.025','0.025'))
        Foundry=SeriesFromGrowth 1000 (DArray @('0.10','0.08','0.08','0.06','0.05','0.05','0.04','0.03','0.025'))
        Other=SeriesFromGrowth 3000 (DArray @('0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025'))
        GM=DArray @('0.390','0.420','0.440','0.450','0.460','0.465','0.470','0.470','0.475','0.480')
        Opex=DArray @('0.315','0.315','0.315','0.315','0.315','0.315','0.315','0.315','0.315','0.315')
        Tax=DArray @('0.12','0.13','0.14','0.15','0.15','0.15','0.15','0.15','0.15','0.15')
        Capex=DArray @('0.4179104477611940298507462687','0.35','0.28','0.24','0.22','0.21','0.205','0.20','0.20','0.20')
        DA=DArray @('0.1940298507462686567164179104','0.19','0.19','0.19','0.19','0.19','0.19','0.19','0.19','0.19')
        NWC=DArray @('0.06','0.06','0.06','0.06','0.06','0.06','0.06','0.06','0.06','0.06')
        OtherReinv=DArray @('0.0335820895522388059701492537','0.015','0.012','0.010','0.010','0.010','0.010','0.010','0.010','0.010')
        SBC=DArray @('0.040','0.038','0.036','0.034','0.032','0.031','0.030','0.030','0.030','0.030')
        Impairment=DArray @('0','0','0','0','0','0','0','0','0','0')
    },
    [ordered]@{
        ID='O3'; Name='Fab-lite reset'; Probability=[decimal]0.25; G=[decimal]0.025
        CCPG=SeriesFromGrowth 27000 (DArray @('-0.05','-0.03','0.01','0.02','0.02','0.02','0.02','0.02','0.02'))
        DCAI=SeriesFromGrowth 33000 (DArray @('0','0.02','0.04','0.04','0.04','0.03','0.03','0.025','0.025'))
        Foundry=SeriesFromGrowth 800 (DArray @('-0.75','0','0','0','0','0','0','0','0'))
        Other=SeriesFromGrowth 3000 (DArray @('0','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02'))
        GM=DArray @('0.380','0.360','0.400','0.440','0.460','0.470','0.475','0.480','0.480','0.480')
        Opex=DArray @('0.320','0.340','0.330','0.320','0.315','0.310','0.310','0.310','0.310','0.310')
        Tax=DArray @('0.12','0.12','0.14','0.15','0.16','0.16','0.16','0.16','0.16','0.16')
        Capex=DArray @('0.3761755485893416927899686520','0.26','0.16','0.13','0.12','0.12','0.12','0.125','0.13','0.13')
        DA=DArray @('0.2037617554858934169278996865','0.19','0.16','0.13','0.12','0.12','0.12','0.12','0.12','0.12')
        NWC=DArray @('0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05')
        OtherReinv=DArray @('0.0626959247648902821316614420','0.10','0.04','0.015','0.0075','0.0075','0.0075','0.0075','0.0075','0.0075')
        SBC=DArray @('0.040','0.038','0.036','0.034','0.032','0.031','0.030','0.030','0.030','0.030')
        Impairment=DArray @('0','35000','0','0','0','0','0','0','0','0')
    },
    [ordered]@{
        ID='O4'; Name='Capital drag'; Probability=[decimal]0.20; G=[decimal]0.020
        CCPG=SeriesFromGrowth 26000 (DArray @('-0.08','-0.05','-0.03','-0.02','-0.01','0','0.01','0.02','0.02'))
        DCAI=SeriesFromGrowth 31000 (DArray @('0.02','0','-0.02','-0.01','0','0.01','0.02','0.02','0.02'))
        Foundry=SeriesFromGrowth 700 (DArray @('0','0','0','0','0','0','0','0','0'))
        Other=SeriesFromGrowth 3000 (DArray @('0','0','0','0','0','0.01','0.01','0.01','0.01'))
        GM=DArray @('0.360','0.340','0.340','0.350','0.360','0.380','0.400','0.420','0.430','0.440')
        Opex=DArray @('0.340','0.350','0.355','0.355','0.355','0.355','0.350','0.345','0.340','0.340')
        Tax=DArray @('0.12','0.12','0.12','0.12','0.13','0.14','0.15','0.15','0.15','0.15')
        Capex=DArray @('0.4942339373970345963756177924','0.48','0.43','0.38','0.33','0.30','0.27','0.25','0.24','0.24')
        DA=DArray @('0.2141680395387149917627677100','0.215','0.215','0.215','0.215','0.210','0.210','0.210','0.210','0.210')
        NWC=DArray @('0.07','0.07','0.07','0.07','0.07','0.07','0.07','0.07','0.07','0.07')
        OtherReinv=DArray @('0.0494233937397034596375617792','0.030','0.020','0.015','0.010','0.010','0.010','0.010','0.010','0.010')
        SBC=DArray @('0.040','0.038','0.036','0.034','0.032','0.031','0.030','0.030','0.030','0.030')
        Impairment=DArray @('0','0','0','0','0','0','0','0','0','0')
    }
)
# O3 balance-sheet proxy: one-third of opening net PP&E is written down in period 2.
# Intel discloses no amount, only that a 14A exit would cause significant material
# foundry impairments; the one-third fraction is therefore an explicit model judgment.
$Outcomes[2].Impairment[1] = $PPE0 / 3

function Invoke-OperatingOutcome {
    param(
        [System.Collections.IDictionary]$Outcome,
        [decimal]$DiscountRate,
        [bool]$AllowNetBorrowing = $true,
        [bool]$UsePreFadeTerminalRatios = $false
    )
    $rows = [System.Collections.Generic.List[object]]::new()
    [decimal]$openingDebt = $Debt0
    [decimal]$openingNWC = $NWC0
    [decimal]$ppe = $PPE0
    [decimal]$otherNet = $OtherOperatingNet0
    [decimal]$discountFactor = 1
    [decimal]$pvFlows = 0
    for ($i=0; $i -lt 10; $i++) {
        [decimal]$revenue = $Outcome.CCPG[$i] + $Outcome.DCAI[$i] + $Outcome.Foundry[$i] + $Outcome.Other[$i]
        [decimal]$grossProfit = $revenue * $Outcome.GM[$i]
        [decimal]$opex = $revenue * $Outcome.Opex[$i]
        [decimal]$ebit = $grossProfit - $opex
        [decimal]$interest = $openingDebt * $InterestRates[$i]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = 0
        if ($pretax -gt 0) { $tax = $pretax * $Outcome.Tax[$i] }
        [decimal]$netIncomeConsolidated = $pretax - $tax
        [decimal]$nci = 0
        if ($netIncomeConsolidated -gt 0) { $nci = $netIncomeConsolidated * $NciShare }
        [decimal]$netIncomeCommon = $netIncomeConsolidated - $nci
        [decimal]$da = $revenue * $Outcome.DA[$i]
        [decimal]$capex = $revenue * $Outcome.Capex[$i]
        [decimal]$endingNWC = $revenue * $Outcome.NWC[$i]
        [decimal]$wcInvestment = $endingNWC - $openingNWC
        [decimal]$otherReinvestment = $revenue * $Outcome.OtherReinv[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = 0
        if ($AllowNetBorrowing) { $netBorrowing = $L * $netInvestment }
        [decimal]$ownerCash = $netIncomeCommon + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$endingDebt = $openingDebt + $netBorrowing
        $ppe = $ppe + $capex - $da - $Outcome.Impairment[$i]
        if ($ppe -lt 0) { $ppe = 0 }
        $otherNet = $otherNet + $otherReinvestment
        [decimal]$investedCapital = $endingNWC + $ppe + $otherNet
        $discountFactor = $discountFactor * (1 + $DiscountRate)
        [decimal]$pv = $ownerCash / $discountFactor
        $pvFlows += $pv
        $rows.Add([pscustomobject]@{
            Period=$i+1; EndDate=([datetime]'2027-11-15').AddYears($i).ToString('yyyy-MM-dd')
            CCPG=$Outcome.CCPG[$i]; DCAI=$Outcome.DCAI[$i]; ExternalFoundry=$Outcome.Foundry[$i]; OtherRevenue=$Outcome.Other[$i]
            Revenue=$revenue; GrossMargin=$Outcome.GM[$i]; GrossProfit=$grossProfit; Opex=$opex; EBIT=$ebit
            Interest=$interest; Pretax=$pretax; Tax=$tax; NCI=$nci; NetIncomeCommon=$netIncomeCommon; SBC=$revenue*$Outcome.SBC[$i]
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; EndingNWC=$endingNWC; EndingPPE=$ppe; OtherOperatingNet=$otherNet
            InvestedCapital=$investedCapital; EndingDebt=$endingDebt; DiscountFactor=$discountFactor; PV=$pv
        })
        $openingDebt = $endingDebt
        $openingNWC = $endingNWC
    }

    $terminalIndex = if ($UsePreFadeTerminalRatios) { 4 } else { 9 }
    $last = $rows[9]
    [decimal]$terminalRevenue = $last.Revenue * (1 + $Outcome.G)
    [decimal]$terminalGrossProfit = $terminalRevenue * $Outcome.GM[$terminalIndex]
    [decimal]$terminalOpex = $terminalRevenue * $Outcome.Opex[$terminalIndex]
    [decimal]$terminalEbit = $terminalGrossProfit - $terminalOpex
    [decimal]$terminalInterest = $last.EndingDebt * $InterestRates[9]
    [decimal]$terminalPretax = $terminalEbit - $terminalInterest
    [decimal]$terminalTax = 0
    if ($terminalPretax -gt 0) { $terminalTax = $terminalPretax * $Outcome.Tax[$terminalIndex] }
    [decimal]$terminalConsolidatedNI = $terminalPretax - $terminalTax
    [decimal]$terminalNCI = 0
    if ($terminalConsolidatedNI -gt 0) { $terminalNCI = $terminalConsolidatedNI * $NciShare }
    [decimal]$terminalNI = $terminalConsolidatedNI - $terminalNCI
    [decimal]$terminalDA = $terminalRevenue * $Outcome.DA[$terminalIndex]
    [decimal]$terminalCapex = $terminalRevenue * $Outcome.Capex[$terminalIndex]
    [decimal]$terminalWCInvestment = $Outcome.NWC[$terminalIndex] * ($terminalRevenue - $last.Revenue)
    [decimal]$terminalOtherReinvestment = $terminalRevenue * $Outcome.OtherReinv[$terminalIndex]
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWCInvestment + $terminalOtherReinvestment
    [decimal]$terminalNetBorrowing = 0
    if ($AllowNetBorrowing) { $terminalNetBorrowing = $L * $terminalNetInvestment }
    [decimal]$terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWCInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($DiscountRate - $Outcome.G)
    [decimal]$pvTerminal = $terminalValue / $last.DiscountFactor
    [decimal]$unflooredEquityValue = $pvFlows + $pvTerminal + $ExcessAssets
    [decimal]$equityValue = if ($unflooredEquityValue -lt 0) { 0 } else { $unflooredEquityValue }
    [decimal]$perShare = $equityValue / $Shares
    [decimal]$terminalReinvestmentRate = 0
    [decimal]$impliedReturn = 0
    if ($terminalNI -ne 0) { $terminalReinvestmentRate = $terminalNetInvestment / $terminalNI }
    if ($terminalReinvestmentRate -ne 0) { $impliedReturn = $Outcome.G / $terminalReinvestmentRate }
    [decimal]$balanceSheetReturn = $last.NetIncomeCommon / $last.InvestedCapital
    return [pscustomobject]@{
        Outcome=$Outcome; Rows=$rows; PVFlows=$pvFlows; TerminalRevenue=$terminalRevenue
        TerminalGM=$Outcome.GM[$terminalIndex]; TerminalOpexRatio=$Outcome.Opex[$terminalIndex]
        TerminalNI=$terminalNI; TerminalDA=$terminalDA; TerminalCapex=$terminalCapex
        TerminalWCInvestment=$terminalWCInvestment; TerminalOtherReinvestment=$terminalOtherReinvestment
        TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        EquityValue=$equityValue; UnflooredEquityValue=$unflooredEquityValue; UnflooredPerShare=$unflooredEquityValue/$Shares
        PerShare=$perShare; ReinvestmentRate=$terminalReinvestmentRate
        ImpliedReturn=$impliedReturn; BalanceSheetReturn=$balanceSheetReturn
    }
}

function Invoke-RestructuringOutcome {
    param([decimal]$DiscountRate)
    # O5: no new lender funding; event occurs at the end of period 2; common recovery is a labeled zero judgment.
    $revenue = DArray @('58500','52000','0','0','0','0','0','0','0','0')
    $gm = DArray @('0.32','0.25','0','0','0','0','0','0','0','0')
    $opexRatio = DArray @('0.44773','0.37108','0','0','0','0','0','0','0','0')
    $capex = DArray @('9360','8320','0','0','0','0','0','0','0','0')
    $da = DArray @('11700','10400','0','0','0','0','0','0','0','0')
    $other = DArray @('1170','1040','0','0','0','0','0','0','0','0')
    $nwcRatio = DArray @('0.0613675213675213675213675214','0.0690384615384615384615384615','0','0','0','0','0','0','0','0')
    $rows = [System.Collections.Generic.List[object]]::new()
    [decimal]$openingNWC = $NWC0
    [decimal]$discountFactor = 1
    [decimal]$pvFlows = 0
    for ($i=0; $i -lt 10; $i++) {
        [decimal]$ebit = $revenue[$i] * ($gm[$i] - $opexRatio[$i])
        [decimal]$interest = if ($i -lt 2) { $Debt0 * $InterestRates[$i] } else { 0 }
        [decimal]$pretax = $ebit - $interest
        [decimal]$ni = $pretax # no tax benefit because of the domestic valuation allowance
        [decimal]$endNWC = $revenue[$i] * $nwcRatio[$i]
        [decimal]$wc = $endNWC - $openingNWC
        [decimal]$ocf = $ni + $da[$i] - $capex[$i] - $wc - $other[$i]
        if ($i -ge 2) { $ocf = 0; $wc = 0 }
        $discountFactor = $discountFactor * (1 + $DiscountRate)
        [decimal]$pv = $ocf / $discountFactor
        $pvFlows += $pv
        $rows.Add([pscustomobject]@{ Period=$i+1; EndDate=([datetime]'2027-11-15').AddYears($i).ToString('yyyy-MM-dd'); Revenue=$revenue[$i]
            GrossMargin=$gm[$i]; EBIT=$ebit; Interest=$interest; Tax=[decimal]0; NetIncomeCommon=$ni; DA=$da[$i]; Capex=$capex[$i]
            WCInvestment=$wc; OtherReinvestment=$other[$i]; NetBorrowing=[decimal]0; OwnerCash=$ocf; PV=$pv })
        $openingNWC = $endNWC
    }
    [decimal]$commonRecovery = 0
    [decimal]$unfloored = $pvFlows + $commonRecovery
    [decimal]$floored = if ($unfloored -lt 0) { 0 } else { $unfloored }
    return [pscustomobject]@{ Rows=$rows; PVFlows=$pvFlows; Recovery=$commonRecovery; EquityValue=$floored; Unfloored=$unfloored; PerShare=$floored/$Shares; UnflooredPerShare=$unfloored/$Shares }
}

$Results = [ordered]@{}
foreach ($o in $Outcomes) {
    $base = Invoke-OperatingOutcome $o $R $true $false
    $noBorrow = Invoke-OperatingOutcome $o $R $false $false
    $preFade = Invoke-OperatingOutcome $o $R $true $true
    $lowRate = Invoke-OperatingOutcome $o ($R-[decimal]0.01) $true $false
    $highRate = Invoke-OperatingOutcome $o ($R+[decimal]0.01) $true $false
    $Results[$o.ID] = [pscustomobject]@{ Base=$base; NoBorrow=$noBorrow; PreFade=$preFade; LowRate=$lowRate; HighRate=$highRate }
}
$O5 = Invoke-RestructuringOutcome $R
$O5LowRate = Invoke-RestructuringOutcome ($R-[decimal]0.01)
$O5HighRate = Invoke-RestructuringOutcome ($R+[decimal]0.01)

[decimal]$probabilitySum = 0
[decimal]$weightedValue = 0
foreach ($o in $Outcomes) { $probabilitySum += $o.Probability; $weightedValue += $o.Probability * $Results[$o.ID].Base.PerShare }
$probabilitySum += [decimal]0.05
$weightedValue += [decimal]0.05 * $O5.PerShare
if ($probabilitySum -ne 1) { throw "Probabilities do not sum to 1: $probabilitySum" }

Write-Output "DECIMAL TEST: $DecimalTest"
Write-Output ("CONSTANTS r={0:P4}; IC0={1:N3}; L={2:P6}; shares={3:N0}; excess={4:N3}" -f $R,($InvestedCapital0/1000),$L,$Shares,($ExcessAssets/1000))
Write-Output ("PERIOD1 STUB: Q4 future revenue={0:N6}; O1 implied post-Q4 annual run={1:N6}; O2={2:N6}; O3={3:N6}; O4={4:N6}; O5={5:N6}" -f ($Q4FutureRevenue/1000),((68000-$Q4FutureRevenue)*365/$PostQ4DaysInPeriod1/1000),((67000-$Q4FutureRevenue)*365/$PostQ4DaysInPeriod1/1000),((63800-$Q4FutureRevenue)*365/$PostQ4DaysInPeriod1/1000),((60700-$Q4FutureRevenue)*365/$PostQ4DaysInPeriod1/1000),((58500-$Q4FutureRevenue)*365/$PostQ4DaysInPeriod1/1000))
foreach ($o in $Outcomes) {
    $z = $Results[$o.ID]
    Write-Output ""
    Write-Output ("### {0} {1} | p={2:P0} | value={3:C2} | unfloored={4:C2} | no borrowing={5:C2} | pre-fade={6:C2} | r-100bp={7:C2} | r+100bp={8:C2}" -f $o.ID,$o.Name,$o.Probability,$z.Base.PerShare,$z.Base.UnflooredPerShare,$z.NoBorrow.PerShare,$z.PreFade.PerShare,$z.LowRate.PerShare,$z.HighRate.PerShare)
    Write-Output "Period|End|CCPG|DCAI|ExtFoundry|Other|Revenue|GM|EBIT|Interest|Tax|NI common|D&A|Capex|dWC|Other reinv|Net borrow|Owner cash|Debt|IC"
    foreach ($row in $z.Base.Rows) {
        Write-Output ("{0}|{1}|{2:N2}|{3:N2}|{4:N2}|{5:N2}|{6:N2}|{7:P1}|{8:N2}|{9:N2}|{10:N2}|{11:N2}|{12:N2}|{13:N2}|{14:N2}|{15:N2}|{16:N2}|{17:N2}|{18:N2}|{19:N2}" -f $row.Period,$row.EndDate,($row.CCPG/1000),($row.DCAI/1000),($row.ExternalFoundry/1000),($row.OtherRevenue/1000),($row.Revenue/1000),$row.GrossMargin,($row.EBIT/1000),($row.Interest/1000),($row.Tax/1000),($row.NetIncomeCommon/1000),($row.DA/1000),($row.Capex/1000),($row.WCInvestment/1000),($row.OtherReinvestment/1000),($row.NetBorrowing/1000),($row.OwnerCash/1000),($row.EndingDebt/1000),($row.InvestedCapital/1000))
    }
    Write-Output ("Terminal Y11: revenue={0:N2}; GM={1:P1}; NI={2:N2}; D&A={3:N2}; capex={4:N2}; dWC={5:N2}; other={6:N2}; net investment={7:N2}; borrowing={8:N2}; owner cash={9:N2}; reinvestment rate={10:P2}; implied return={11:P2}; balance-sheet return={12:P2}; PV flows={13:N2}; PV terminal={14:N2}; equity={15:N2}" -f ($z.Base.TerminalRevenue/1000),$z.Base.TerminalGM,($z.Base.TerminalNI/1000),($z.Base.TerminalDA/1000),($z.Base.TerminalCapex/1000),($z.Base.TerminalWCInvestment/1000),($z.Base.TerminalOtherReinvestment/1000),($z.Base.TerminalNetInvestment/1000),($z.Base.TerminalNetBorrowing/1000),($z.Base.TerminalOwnerCash/1000),$z.Base.ReinvestmentRate,$z.Base.ImpliedReturn,$z.Base.BalanceSheetReturn,($z.Base.PVFlows/1000),($z.Base.PVTerminal/1000),($z.Base.EquityValue/1000))
}
Write-Output ""
Write-Output ("### O5 Forced restructuring | p=5% | value={0:C2} | unfloored={1:C2} | r-100bp={2:C2} | r+100bp={3:C2}" -f $O5.PerShare,$O5.UnflooredPerShare,$O5LowRate.PerShare,$O5HighRate.PerShare)
Write-Output "Period|End|Revenue|GM|EBIT|Interest|NI common|D&A|Capex|dWC|Other reinv|Net borrow|Owner cash"
foreach ($row in $O5.Rows) {
    Write-Output ("{0}|{1}|{2:N2}|{3:P1}|{4:N2}|{5:N2}|{6:N2}|{7:N2}|{8:N2}|{9:N2}|{10:N2}|{11:N2}|{12:N2}" -f $row.Period,$row.EndDate,($row.Revenue/1000),$row.GrossMargin,($row.EBIT/1000),($row.Interest/1000),($row.NetIncomeCommon/1000),($row.DA/1000),($row.Capex/1000),($row.WCInvestment/1000),($row.OtherReinvestment/1000),($row.NetBorrowing/1000),($row.OwnerCash/1000))
}
Write-Output ("PROBABILITY SUM={0:N12}; WEIGHTED VALUE={1:C2}" -f $probabilitySum,$weightedValue)
