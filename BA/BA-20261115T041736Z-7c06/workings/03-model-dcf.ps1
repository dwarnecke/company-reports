$ErrorActionPreference = 'Stop'

# Boeing outcome DCF. Currency is USD millions except per-share amounts.
# Valuation date: 2026-11-14. Period t ends on November 14 in year 2026+t.
[decimal]$Treasury10Y = 0.0515
[decimal]$ImpliedERP = 0.0441
[decimal]$Hurdle = $Treasury10Y + $ImpliedERP
[decimal]$Shares = 830.549940
[decimal]$ExcessAssets = 10671
[decimal]$DebtAtLatestBS = 45920
[decimal]$BookEquityAtLatestBS = 6562
[decimal]$InvestedCapitalAtLatestBS = $DebtAtLatestBS + $BookEquityAtLatestBS - $ExcessAssets
[decimal]$LeverageShare = $DebtAtLatestBS / $InvestedCapitalAtLatestBS
[decimal]$NetFixedAssetsAtLatestBS = 16685
[decimal]$NWCAtLatestBS = -1361
[decimal]$OtherOperatingCapitalAtLatestBS = $InvestedCapitalAtLatestBS - $NetFixedAssetsAtLatestBS - $NWCAtLatestBS
[decimal]$StubFraction = 45 / 365 # 2026-10-01 through 2026-11-14

[decimal]$BaseBCARevenue = 43053
[decimal]$BaseBDSRevenue = 30434
[decimal]$BaseBGSRevenue = 21497

# Decimal arithmetic check: 100 discounted twice at 10% = 82.644628099...
[decimal]$checkFactor = 1
1..2 | ForEach-Object { $checkFactor = $checkFactor * ([decimal]1 + [decimal]0.10) }
[decimal]$checkPV = [decimal]100 / $checkFactor
if ([math]::Abs([double]($checkPV - [decimal]82.64462809917355371900826446)) -gt 0.000000001) {
    throw 'Decimal arithmetic self-test failed.'
}

function DA([object[]]$Values) {
    return [decimal[]]@($Values | ForEach-Object { [decimal]$_ })
}

function New-Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability, [decimal]$TerminalGrowth,
        [decimal[]]$Deliveries, [decimal[]]$RevenuePerDelivery,
        [decimal[]]$BDSGrowth, [decimal[]]$BGSGrowth,
        [decimal[]]$BCAMargin, [decimal[]]$BDSMargin, [decimal[]]$BGSMargin,
        [decimal[]]$CorporateMargin, [decimal[]]$DandAPct, [decimal[]]$Capex,
        [decimal[]]$WCInvestment, [decimal[]]$OtherReinvestmentPct,
        [decimal[]]$InterestRate, [decimal[]]$TaxRate, [decimal[]]$PreferredDividend,
        [decimal[]]$FinancingShare = $null,
        [bool]$CapitalReset = $false
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; TerminalGrowth=$TerminalGrowth
        Deliveries=$Deliveries; RevenuePerDelivery=$RevenuePerDelivery
        BDSGrowth=$BDSGrowth; BGSGrowth=$BGSGrowth
        BCAMargin=$BCAMargin; BDSMargin=$BDSMargin; BGSMargin=$BGSMargin
        CorporateMargin=$CorporateMargin; DandAPct=$DandAPct; Capex=$Capex
        WCInvestment=$WCInvestment; OtherReinvestmentPct=$OtherReinvestmentPct
        InterestRate=$InterestRate; TaxRate=$TaxRate; PreferredDividend=$PreferredDividend
        FinancingShare=$FinancingShare
        CapitalReset=$CapitalReset
    }
}

$Outcomes = @(
    $(New-Outcome -Id 'O1' -Name 'Integrated recovery' -Probability 0.33 -TerminalGrowth 0.030 `
        -Deliveries (DA @(680,770,850,880,900,915,930,940,950,960)) `
        -RevenuePerDelivery (DA @(68,69,70,71,72,73,74,75,76,77)) `
        -BDSGrowth (DA @(0.08,0.08,0.07,0.06,0.05,0.04,0.035,0.03,0.03,0.03)) `
        -BGSGrowth (DA @(0.06,0.06,0.05,0.05,0.04,0.04,0.035,0.03,0.03,0.03)) `
        -BCAMargin (DA @(-0.02,0.01,0.05,0.08,0.09,0.095,0.095,0.093,0.091,0.090)) `
        -BDSMargin (DA @(0.04,0.055,0.07,0.08,0.085,0.085,0.085,0.085,0.085,0.085)) `
        -BGSMargin (DA @(0.18,0.18,0.178,0.175,0.175,0.173,0.170,0.168,0.165,0.165)) `
        -CorporateMargin (DA @(-0.019,-0.018,-0.017,-0.016,-0.015,-0.015,-0.015,-0.015,-0.015,-0.015)) `
        -DandAPct (DA @(0.0235,0.0225,0.0215,0.0205,0.020,0.020,0.020,0.020,0.020,0.020)) `
        -Capex (DA @(5000,4100,4000,4200,4300,4400,4500,4600,4700,4800)) `
        -WCInvestment (DA @(3000,500,-2500,-2000,-1000,-500,-300,-200,-150,-100)) `
        -OtherReinvestmentPct (DA @(0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003)) `
        -InterestRate (DA @(0.050,0.050,0.049,0.049,0.048,0.048,0.048,0.048,0.048,0.048)) `
        -TaxRate (DA @(0,0,0,0.05,0.10,0.15,0.18,0.21,0.21,0.21)) `
        -PreferredDividend (DA @(318,0,0,0,0,0,0,0,0,0))),

    $(New-Outcome -Id 'O2' -Name 'Defense drag' -Probability 0.22 -TerminalGrowth 0.0275 `
        -Deliveries (DA @(670,750,830,860,880,895,905,915,925,935)) `
        -RevenuePerDelivery (DA @(68,69,70,71,72,73,74,75,76,77)) `
        -BDSGrowth (DA @(0.08,0.08,0.07,0.06,0.05,0.04,0.035,0.03,0.03,0.0275)) `
        -BGSGrowth (DA @(0.06,0.06,0.05,0.05,0.04,0.04,0.035,0.03,0.03,0.0275)) `
        -BCAMargin (DA @(-0.02,0.01,0.05,0.08,0.085,0.09,0.09,0.088,0.085,0.083)) `
        -BDSMargin (DA @(0.02,0.01,0.02,0.03,0.03,0.035,0.04,0.04,0.045,0.045)) `
        -BGSMargin (DA @(0.18,0.18,0.178,0.175,0.175,0.173,0.170,0.168,0.165,0.165)) `
        -CorporateMargin (DA @(-0.019,-0.018,-0.017,-0.016,-0.015,-0.015,-0.015,-0.015,-0.015,-0.015)) `
        -DandAPct (DA @(0.0235,0.0225,0.0215,0.021,0.021,0.021,0.021,0.021,0.021,0.021)) `
        -Capex (DA @(5000,4100,4000,4200,4300,4400,4500,4600,4700,4800)) `
        -WCInvestment (DA @(3000,1000,-1500,-1000,-500,-250,-150,-100,-75,-50)) `
        -OtherReinvestmentPct (DA @(0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004)) `
        -InterestRate (DA @(0.051,0.051,0.051,0.050,0.050,0.050,0.050,0.050,0.050,0.050)) `
        -TaxRate (DA @(0,0,0,0.05,0.10,0.15,0.18,0.21,0.21,0.21)) `
        -PreferredDividend (DA @(318,0,0,0,0,0,0,0,0,0))),

    $(New-Outcome -Id 'O3' -Name 'Bottleneck plateau' -Probability 0.30 -TerminalGrowth 0.020 `
        -Deliveries (DA @(620,640,660,675,690,700,710,720,730,740)) `
        -RevenuePerDelivery (DA @(67.5,68,68.5,69,69.5,70,70.5,71,71.5,72)) `
        -BDSGrowth (DA @(0.05,0.05,0.04,0.04,0.035,0.03,0.03,0.025,0.025,0.020)) `
        -BGSGrowth (DA @(0.04,0.04,0.035,0.03,0.03,0.025,0.025,0.02,0.02,0.020)) `
        -BCAMargin (DA @(-0.04,-0.02,0,0.01,0.02,0.025,0.03,0.035,0.04,0.045)) `
        -BDSMargin (DA @(0.03,0.04,0.05,0.055,0.06,0.06,0.065,0.065,0.065,0.065)) `
        -BGSMargin (DA @(0.175,0.17,0.168,0.165,0.163,0.162,0.160,0.160,0.160,0.160)) `
        -CorporateMargin (DA @(-0.019,-0.019,-0.019,-0.0185,-0.0185,-0.018,-0.018,-0.018,-0.018,-0.018)) `
        -DandAPct (DA @(0.024,0.024,0.024,0.024,0.023,0.023,0.023,0.023,0.023,0.023)) `
        -Capex (DA @(5000,4200,4200,4300,4400,4500,4600,4700,4800,4900)) `
        -WCInvestment (DA @(2000,1500,1000,750,500,400,300,250,200,150)) `
        -OtherReinvestmentPct (DA @(0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004)) `
        -InterestRate (DA @(0.052,0.053,0.054,0.055,0.056,0.057,0.058,0.058,0.058,0.058)) `
        -TaxRate (DA @(0,0,0,0,0.05,0.10,0.15,0.18,0.21,0.21)) `
        -PreferredDividend (DA @(318,0,0,0,0,0,0,0,0,0))),

    $(New-Outcome -Id 'O4' -Name 'Quality relapse' -Probability 0.11 -TerminalGrowth 0.015 `
        -Deliveries (DA @(620,450,520,590,650,680,700,715,725,735)) `
        -RevenuePerDelivery (DA @(67.5,66,66.5,67,68,69,70,71,72,73)) `
        -BDSGrowth (DA @(0.04,0.03,0.03,0.03,0.03,0.025,0.025,0.02,0.02,0.015)) `
        -BGSGrowth (DA @(0.03,-0.02,0.01,0.03,0.03,0.025,0.025,0.02,0.02,0.015)) `
        -BCAMargin (DA @(-0.04,-0.12,-0.08,-0.03,0,0.02,0.03,0.035,0.04,0.04)) `
        -BDSMargin (DA @(0.03,0.03,0.04,0.05,0.055,0.06,0.06,0.06,0.06,0.06)) `
        -BGSMargin (DA @(0.175,0.17,0.165,0.165,0.163,0.162,0.160,0.160,0.160,0.160)) `
        -CorporateMargin (DA @(-0.020,-0.024,-0.023,-0.022,-0.021,-0.020,-0.020,-0.020,-0.020,-0.020)) `
        -DandAPct (DA @(0.024,0.026,0.027,0.026,0.025,0.025,0.025,0.025,0.025,0.025)) `
        -Capex (DA @(4500,4200,4000,4100,4200,4300,4400,4500,4600,4700)) `
        -WCInvestment (DA @(2000,5000,3000,1000,0,-500,-500,-250,0,100)) `
        -OtherReinvestmentPct (DA @(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005)) `
        -InterestRate (DA @(0.053,0.057,0.062,0.064,0.065,0.065,0.064,0.063,0.062,0.062)) `
        -TaxRate (DA @(0,0,0,0,0,0.05,0.10,0.15,0.18,0.21)) `
        -PreferredDividend (DA @(318,0,0,0,0,0,0,0,0,0))),

    $(New-Outcome -Id 'O5' -Name 'Capital reset' -Probability 0.04 -TerminalGrowth 0 `
        -Deliveries (DA @(600,420,350)) `
        -RevenuePerDelivery (DA @(66.5,65,64)) `
        -BDSGrowth (DA @(0.02,-0.05,-0.10)) `
        -BGSGrowth (DA @(0,-0.05,-0.10)) `
        -BCAMargin (DA @(-0.05,-0.12,-0.15)) `
        -BDSMargin (DA @(0.01,-0.02,-0.05)) `
        -BGSMargin (DA @(0.17,0.15,0.13)) `
        -CorporateMargin (DA @(-0.022,-0.028,-0.035)) `
        -DandAPct (DA @(0.025,0.027,0.027)) `
        -Capex (DA @(3500,2500,1500)) `
        -WCInvestment (DA @(2500,4000,3000)) `
        -OtherReinvestmentPct (DA @(0.01,0.01,0.01)) `
        -InterestRate (DA @(0.060,0.085,0.110)) `
        -TaxRate (DA @(0,0,0)) `
        -PreferredDividend (DA @(318,0,0)) -FinancingShare (DA @(1.0,0.9,0.0)) -CapitalReset $true)
)

function Get-Factor([decimal]$Rate, [int]$Periods) {
    [decimal]$f = 1
    1..$Periods | ForEach-Object { $f = $f * ([decimal]1 + $Rate) }
    return $f
}

function Invoke-DCF {
    param([object]$Outcome, [decimal]$DiscountRate, [bool]$ZeroBorrowing = $false, [bool]$PreFadeTerminal = $false)

    [int]$n = $Outcome.Deliveries.Count
    [decimal]$stubBCA = $Outcome.Deliveries[0] * $Outcome.RevenuePerDelivery[0]
    [decimal]$stubBDS = $BaseBDSRevenue * ([decimal]1 + $Outcome.BDSGrowth[0])
    [decimal]$stubBGS = $BaseBGSRevenue * ([decimal]1 + $Outcome.BGSGrowth[0])
    [decimal]$stubRevenue = $stubBCA + $stubBDS + $stubBGS
    [decimal]$stubDA = $stubRevenue * $Outcome.DandAPct[0]
    [decimal]$stubOther = $stubRevenue * $Outcome.OtherReinvestmentPct[0]
    [decimal]$stubNetInvestmentAnnual = $Outcome.Capex[0] - $stubDA + $Outcome.WCInvestment[0] + $stubOther
    [decimal]$stubNetInvestment = $stubNetInvestmentAnnual * $StubFraction
    [decimal]$stubShare = if ($Outcome.FinancingShare) { $Outcome.FinancingShare[0] } else { $LeverageShare }
    [decimal]$stubBorrow = if ($ZeroBorrowing) { 0 } else { $stubShare * $stubNetInvestment }

    [decimal]$debt = $DebtAtLatestBS + $stubBorrow
    [decimal]$investedCapital = $InvestedCapitalAtLatestBS + $stubNetInvestment
    [decimal]$fixedAssets = $NetFixedAssetsAtLatestBS + (($Outcome.Capex[0] - $stubDA) * $StubFraction)
    [decimal]$nwc = $NWCAtLatestBS + ($Outcome.WCInvestment[0] * $StubFraction)
    [decimal]$otherCapital = $OtherOperatingCapitalAtLatestBS + ($stubOther * $StubFraction)
    [decimal]$bdsRevenue = $BaseBDSRevenue
    [decimal]$bgsRevenue = $BaseBGSRevenue
    [decimal]$pvExplicit = 0
    $rows = @()

    for ($i=0; $i -lt $n; $i++) {
        [decimal]$bcaRevenue = $Outcome.Deliveries[$i] * $Outcome.RevenuePerDelivery[$i]
        $bdsRevenue = $bdsRevenue * ([decimal]1 + $Outcome.BDSGrowth[$i])
        $bgsRevenue = $bgsRevenue * ([decimal]1 + $Outcome.BGSGrowth[$i])
        [decimal]$revenue = $bcaRevenue + $bdsRevenue + $bgsRevenue
        [decimal]$bcaOI = $bcaRevenue * $Outcome.BCAMargin[$i]
        [decimal]$bdsOI = $bdsRevenue * $Outcome.BDSMargin[$i]
        [decimal]$bgsOI = $bgsRevenue * $Outcome.BGSMargin[$i]
        [decimal]$corporate = $revenue * $Outcome.CorporateMargin[$i]
        [decimal]$ebit = $bcaOI + $bdsOI + $bgsOI + $corporate
        [decimal]$openingDebt = $debt
        [decimal]$interest = $openingDebt * $Outcome.InterestRate[$i]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $Outcome.TaxRate[$i] } else { 0 }
        [decimal]$netIncome = $pretax - $tax - $Outcome.PreferredDividend[$i]
        [decimal]$da = $revenue * $Outcome.DandAPct[$i]
        [decimal]$otherReinvestment = $revenue * $Outcome.OtherReinvestmentPct[$i]
        [decimal]$netInvestment = $Outcome.Capex[$i] - $da + $Outcome.WCInvestment[$i] + $otherReinvestment
        [decimal]$financingShare = if ($Outcome.FinancingShare) { $Outcome.FinancingShare[$i] } else { $LeverageShare }
        [decimal]$netBorrowing = if ($ZeroBorrowing) { 0 } else { $financingShare * $netInvestment }
        [decimal]$ownerCash = $netIncome + $da - $Outcome.Capex[$i] - $Outcome.WCInvestment[$i] - $otherReinvestment + $netBorrowing

        $debt = $debt + $netBorrowing
        $investedCapital = $investedCapital + $netInvestment
        $fixedAssets = $fixedAssets + $Outcome.Capex[$i] - $da
        $nwc = $nwc + $Outcome.WCInvestment[$i]
        $otherCapital = $otherCapital + $otherReinvestment
        [decimal]$factor = Get-Factor $DiscountRate ($i + 1)
        $pvExplicit = $pvExplicit + ($ownerCash / $factor)

        $rows += [pscustomobject]@{
            T=$i+1; EndDate=('{0}-11-14' -f (2027+$i)); Deliveries=$Outcome.Deliveries[$i]
            BCARevenue=$bcaRevenue; BDSRevenue=$bdsRevenue; BGSRevenue=$bgsRevenue; Revenue=$revenue
            BCAOI=$bcaOI; BDSOI=$bdsOI; BGSOI=$bgsOI; Corporate=$corporate; EBIT=$ebit
            EBITMargin=if ($revenue -ne 0) {$ebit/$revenue} else {0}; OpeningDebt=$openingDebt
            Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; DA=$da
            Capex=$Outcome.Capex[$i]; WCInvestment=$Outcome.WCInvestment[$i]
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; EndingDebt=$debt
            InvestedCapital=$investedCapital; FixedAssets=$fixedAssets; NWC=$nwc; OtherCapital=$otherCapital
        }
    }

    [decimal]$terminalValue = 0
    [decimal]$pvTerminal = 0
    $terminal = $null
    if (-not $Outcome.CapitalReset) {
        $last = $rows[-1]
        [decimal]$g = $Outcome.TerminalGrowth
        [decimal]$terminalRevenue = $last.Revenue * ([decimal]1 + $g)
        [int]$ratioIndex = if ($PreFadeTerminal) { 4 } else { $n - 1 }
        [decimal]$ratioRevenue = $rows[$ratioIndex].Revenue
        [decimal]$terminalEBITMargin = $rows[$ratioIndex].EBITMargin
        [decimal]$terminalDAPct = $rows[$ratioIndex].DA / $ratioRevenue
        [decimal]$terminalCapexPct = $rows[$ratioIndex].Capex / $ratioRevenue
        [decimal]$terminalOtherPct = $rows[$ratioIndex].OtherReinvestment / $ratioRevenue
        [decimal]$terminalNWCRatio = $rows[$ratioIndex].NWC / $ratioRevenue
        [decimal]$terminalEBIT = $terminalRevenue * $terminalEBITMargin
        [decimal]$terminalInterest = $last.EndingDebt * $Outcome.InterestRate[-1]
        [decimal]$terminalPretax = $terminalEBIT - $terminalInterest
        [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * [decimal]0.21 } else { 0 }
        [decimal]$terminalNI = $terminalPretax - $terminalTax
        [decimal]$terminalDA = $terminalRevenue * $terminalDAPct
        [decimal]$terminalCapex = $terminalRevenue * $terminalCapexPct
        [decimal]$terminalWCInvestment = $terminalNWCRatio * ($terminalRevenue - $last.Revenue)
        [decimal]$terminalOther = $terminalRevenue * $terminalOtherPct
        [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWCInvestment + $terminalOther
        [decimal]$terminalNetBorrowing = if ($ZeroBorrowing) { 0 } else { $LeverageShare * $terminalNetInvestment }
        [decimal]$terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWCInvestment - $terminalOther + $terminalNetBorrowing
        [decimal]$terminalNOPAT = $terminalEBIT * ([decimal]1 - [decimal]0.21)
        [decimal]$reinvestmentRate = if ($terminalNOPAT -ne 0) { $terminalNetInvestment / $terminalNOPAT } else { 0 }
        [decimal]$impliedReturn = if ($reinvestmentRate -ne 0) { $g / $reinvestmentRate } else { 0 }
        [decimal]$bsReturn = if ($last.InvestedCapital -ne 0) { $terminalNOPAT / $last.InvestedCapital } else { 0 }
        $terminalValue = $terminalOwnerCash / ($DiscountRate - $g)
        [decimal]$terminalFactor = Get-Factor $DiscountRate $n
        $pvTerminal = $terminalValue / $terminalFactor
        $terminal = [pscustomobject]@{
            Revenue=$terminalRevenue; EBITMargin=$terminalEBITMargin; EBIT=$terminalEBIT
            Interest=$terminalInterest; Tax=$terminalTax; NetIncome=$terminalNI; DA=$terminalDA
            Capex=$terminalCapex; WCInvestment=$terminalWCInvestment; OtherReinvestment=$terminalOther
            NetInvestment=$terminalNetInvestment; NetBorrowing=$terminalNetBorrowing
            OwnerCash=$terminalOwnerCash; NOPAT=$terminalNOPAT; ReinvestmentRate=$reinvestmentRate
            ImpliedReturn=$impliedReturn; BalanceSheetReturn=$bsReturn; Growth=$g
        }
    }

    # In O5, zero recovery at the end of period 3 is an explicit judgment.
    [decimal]$unflooredEquity = $ExcessAssets + $pvExplicit + $pvTerminal
    [decimal]$reportedEquity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { 0 }
    [decimal]$perShare = $reportedEquity / $Shares
    [pscustomobject]@{
        Outcome=$Outcome; Rows=$rows; Terminal=$terminal; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal
        TerminalValue=$terminalValue; UnflooredEquity=$unflooredEquity; ReportedEquity=$reportedEquity
        PerShare=$perShare; StubNetInvestment=$stubNetInvestment; StubBorrowing=$stubBorrow
        OpeningDebt=$DebtAtLatestBS+$stubBorrow; OpeningIC=$InvestedCapitalAtLatestBS+$stubNetInvestment
    }
}

$Results = @()
foreach ($o in $Outcomes) {
    $base = Invoke-DCF -Outcome $o -DiscountRate $Hurdle
    $zero = Invoke-DCF -Outcome $o -DiscountRate $Hurdle -ZeroBorrowing $true
    $lowR = Invoke-DCF -Outcome $o -DiscountRate ($Hurdle - [decimal]0.01)
    $highR = Invoke-DCF -Outcome $o -DiscountRate ($Hurdle + [decimal]0.01)
    $preFade = if ($o.CapitalReset) { $null } else { Invoke-DCF -Outcome $o -DiscountRate $Hurdle -PreFadeTerminal $true }
    $Results += [pscustomobject]@{Outcome=$o; Base=$base; Zero=$zero; LowR=$lowR; HighR=$highR; PreFade=$preFade}
}

function N([decimal]$x) { return $x.ToString('#,##0.0') }
function P([decimal]$x) { return ($x * 100).ToString('0.0') + '%' }
function S([decimal]$x) { return '$' + $x.ToString('0.00') }

Write-Output ('SELF_TEST_PV={0}' -f $checkPV)
Write-Output ('R={0}; IC0={1}; L={2}; OTHER_CAPITAL0={3}' -f $Hurdle,$InvestedCapitalAtLatestBS,$LeverageShare,$OtherOperatingCapitalAtLatestBS)
foreach ($result in $Results) {
    $o = $result.Outcome
    $b = $result.Base
    Write-Output ''
    Write-Output ('## {0} {1}' -f $o.Id,$o.Name)
    Write-Output ('VALUE per_share={0} unfloored_equity={1} pv_explicit={2} pv_terminal={3} zero_borrow_per_share={4} r_minus_100bp={5} r_plus_100bp={6} pre_fade_per_share={7}' -f `
        (S $b.PerShare),(N $b.UnflooredEquity),(N $b.PVExplicit),(N $b.PVTerminal),(S $result.Zero.PerShare),` 
        (S $result.LowR.PerShare),(S $result.HighR.PerShare),$(if($result.PreFade){S $result.PreFade.PerShare}else{'n/a'}))
    Write-Output ('STUB net_investment={0} net_borrowing={1} opening_debt={2} opening_ic={3}' -f (N $b.StubNetInvestment),(N $b.StubBorrowing),(N $b.OpeningDebt),(N $b.OpeningIC))
    Write-Output '|T|End|Units|BCA rev|BDS rev|BGS rev|Revenue|BCA OI|BDS OI|BGS OI|Corp|EBIT|EBIT margin|Interest|Pretax|Tax|Common NI|'
    Write-Output '|-:|---|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|'
    foreach ($row in $b.Rows) {
        Write-Output ('|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|' -f `
            $row.T,$row.EndDate,(N $row.Deliveries),(N $row.BCARevenue),(N $row.BDSRevenue),(N $row.BGSRevenue),(N $row.Revenue),` 
            (N $row.BCAOI),(N $row.BDSOI),(N $row.BGSOI),(N $row.Corporate),(N $row.EBIT),(P $row.EBITMargin),(N $row.Interest),(N $row.Pretax),(N $row.Tax),(N $row.NetIncome))
    }
    Write-Output '|T|Common NI|D&A|Capex|WC invest.|Other reinvest.|Net invest.|Net borrow.|Owner cash|End debt|End invested capital|End PP&E/intang.|End NWC|End other capital|'
    Write-Output '|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|'
    foreach ($row in $b.Rows) {
        Write-Output ('|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|' -f `
            $row.T,(N $row.NetIncome),(N $row.DA),(N $row.Capex),(N $row.WCInvestment),(N $row.OtherReinvestment),` 
            (N $row.NetInvestment),(N $row.NetBorrowing),(N $row.OwnerCash),(N $row.EndingDebt),(N $row.InvestedCapital),` 
            (N $row.FixedAssets),(N $row.NWC),(N $row.OtherCapital))
    }
    if ($b.Terminal) {
        $t = $b.Terminal
        Write-Output ('TERMINAL revenue={0} ebit_margin={1} da={2} capex={3} wc_investment={4} other_reinvestment={5} net_investment={6} net_borrowing={7} owner_cash={8} g={9} reinvestment_rate={10} implied_return={11} bs_roic={12}' -f `
            (N $t.Revenue),(P $t.EBITMargin),(N $t.DA),(N $t.Capex),(N $t.WCInvestment),(N $t.OtherReinvestment),` 
            (N $t.NetInvestment),(N $t.NetBorrowing),(N $t.OwnerCash),(P $t.Growth),(P $t.ReinvestmentRate),(P $t.ImpliedReturn),(P $t.BalanceSheetReturn))
    } else {
        Write-Output 'TERMINAL restructuring at end of T3; common recovery=0.'
    }
}

Write-Output ''
Write-Output '## PERIOD1_COMPONENTS'
[decimal]$restDays = 47
[decimal]$nineMonthsDays = 273
[decimal]$q4StubDays = 45
[decimal]$runRevenue = 24188 * 4
[decimal]$runEBIT = (354 - 252) * 4 # excludes the HRL sale gain
[decimal]$runDA = (1753 - 1169) * 4
[decimal]$runCapex = 1032 * 4
[decimal]$runTax = -7 * 4 # benefit shown as negative tax expense
Write-Output '|ID|Component|Revenue|EBIT|EBIT margin|D&A|Capex|Tax expense/(benefit)|'
Write-Output '|---|---|-:|-:|-:|-:|-:|-:|'
foreach ($result in $Results) {
    $p1 = $result.Base.Rows[0]
    [decimal]$revA = $runRevenue * $restDays / 365
    [decimal]$ebitA = $runEBIT * $restDays / 365
    [decimal]$daA = $runDA * $restDays / 365
    [decimal]$capexA = $runCapex * $restDays / 365
    [decimal]$taxA = $runTax * $restDays / 365
    [decimal]$revRem = $p1.Revenue - $revA
    [decimal]$ebitRem = $p1.EBIT - $ebitA
    [decimal]$daRem = $p1.DA - $daA
    [decimal]$capexRem = $p1.Capex - $capexA
    [decimal]$taxRem = $p1.Tax - $taxA
    [decimal]$revB = $revRem * $nineMonthsDays / ($nineMonthsDays + $q4StubDays)
    [decimal]$ebitB = $ebitRem * $nineMonthsDays / ($nineMonthsDays + $q4StubDays)
    [decimal]$daB = $daRem * $nineMonthsDays / ($nineMonthsDays + $q4StubDays)
    [decimal]$capexB = $capexRem * $nineMonthsDays / ($nineMonthsDays + $q4StubDays)
    [decimal]$taxB = $taxRem * $nineMonthsDays / ($nineMonthsDays + $q4StubDays)
    [decimal]$revC = $revRem - $revB
    [decimal]$ebitC = $ebitRem - $ebitB
    [decimal]$daC = $daRem - $daB
    [decimal]$capexC = $capexRem - $capexB
    [decimal]$taxC = $taxRem - $taxB
    Write-Output ('|{0}|2026-11-15 to 2026-12-31|{1}|{2}|{3}|{4}|{5}|{6}|' -f $result.Outcome.Id,(N $revA),(N $ebitA),(P ($ebitA/$revA)),(N $daA),(N $capexA),(N $taxA))
    Write-Output ('|{0}|2027 Q1-Q3|{1}|{2}|{3}|{4}|{5}|{6}|' -f $result.Outcome.Id,(N $revB),(N $ebitB),(P ($ebitB/$revB)),(N $daB),(N $capexB),(N $taxB))
    Write-Output ('|{0}|2027-10-01 to 2027-11-14|{1}|{2}|{3}|{4}|{5}|{6}|' -f $result.Outcome.Id,(N $revC),(N $ebitC),(P ($ebitC/$revC)),(N $daC),(N $capexC),(N $taxC))
    Write-Output ('|{0}|Period 1 total|{1}|{2}|{3}|{4}|{5}|{6}|' -f $result.Outcome.Id,(N $p1.Revenue),(N $p1.EBIT),(P $p1.EBITMargin),(N $p1.DA),(N $p1.Capex),(N $p1.Tax))
}

[decimal]$weighted = 0
foreach ($result in $Results) { $weighted += $result.Outcome.Probability * $result.Base.PerShare }
Write-Output ''
Write-Output ('WEIGHTED_VALUE={0}' -f (S $weighted))
Write-Output '|ID|Name|Probability|Per-share value|Weighted contribution|'
Write-Output '|---|---|-:|-:|-:|'
foreach ($result in $Results) {
    [decimal]$contribution = $result.Outcome.Probability * $result.Base.PerShare
    Write-Output ('|{0}|{1}|{2}|{3}|{4}|' -f $result.Outcome.Id,$result.Outcome.Name,(P $result.Outcome.Probability),(S $result.Base.PerShare),(S $contribution))
}
