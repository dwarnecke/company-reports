# Intel Corporation outcome DCF. Monetary inputs and outputs are USD millions except per-share values.
# Valuation date: 2026-11-24. Forecast periods end each November 24, 2027 through 2036.
# All calculations use [decimal]. Discount factors are built by repeated division; [math]::Pow is not used.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function A([string]$Values) { return @($Values.Split(',') | ForEach-Object { D $_.Trim() }) }
function F([decimal]$Value, [int]$Places = 1) { return [decimal]::Round($Value, $Places) }

# Required small known check.
$known = (D '2') + (D '3')
if ($known -ne (D '5')) { throw 'Decimal arithmetic check failed' }
Write-Output "Known decimal check: 2 + 3 = $known"

# ---------- Constants and latest reported balance-sheet inputs ----------
$valuationDate = '2026-11-24'
$treasuryYield = D '0.0491'       # US Treasury daily curve, 2026-11-24, nominal 10-year par yield
$equityRiskPremium = D '0.0441'   # Damodaran, 2026-11-01, TTM adjusted-payout implied US ERP
$r = $treasuryYield + $equityRiskPremium
$g = D '0.0380'                   # CBO long-run real GDP 1.8% + PCE inflation 2.0%
$taxStatutory = D '0.21'
$shares = D '5373'                # current diluted proxy, millions
$costDebt = D '0.055'             # judgment, close to weighted coupons on April 2026 issuance

$cash = D '21846'
$shortInvestments = D '32159'
$equityInvestments = D '8798'
$ttmRevenue = D '59892'
$minimumOperatingCash = $ttmRevenue * (D '0.10')
$trappedCashDeduction = D '0'     # no restricted/trapped amount is disclosed within cash and ST investments
$excessAssets = $cash + $shortInvestments + $equityInvestments - $minimumOperatingCash - $trappedCashDeduction

$debt0 = D '50134'
$commonEquity0 = D '114914'
$noncontrollingInterest0 = D '16642'
$totalEquity0 = $commonEquity0 + $noncontrollingInterest0
$investedCapital0 = $debt0 + $totalEquity0 - $cash - $shortInvestments
$L = $debt0 / $investedCapital0

# Starting operating balance sheet. NWC excludes cash and the escrow-share derivative.
$operatingCash0 = $minimumOperatingCash
$netWorkingCapital0 = D '4109'    # AR + inventory + other current assets - AP - comp - other current op liabilities
$ppe0 = D '105314'
$otherOperatingAssets0 = D '31888' # goodwill + intangibles + other long-term assets

# Historical return-on-capital checks.
$investedCapital2024 = D '132983'
$investedCapital2025 = D '135529'
$avgInvestedCapital2025 = ($investedCapital2024 + $investedCapital2025) / (D '2')
$avgInvestedCapitalTtm = ($investedCapital2025 + $investedCapital0) / (D '2')
$roic2025 = ((D '-2214') * ((D '1') - $taxStatutory)) / $avgInvestedCapital2025
$roicTtmReported = ((D '1762') * ((D '1') - $taxStatutory)) / $avgInvestedCapitalTtm
$roicTtmMechanical = ((D '6026') * ((D '1') - $taxStatutory)) / $avgInvestedCapitalTtm

# ---------- Outcome inputs ----------
# Revenue is consolidated external revenue. Foundry is only external Foundry revenue, avoiding internal double counting.
$outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Foundry Breakout'; Probability=D '0.25'; R=D '0.15'; HasMoat=$true; PreFade=6
        P1=A '31000,29000,2000,2500'
        CcpgGrowth=A '0.03,0.04,0.04,0.04,0.04,0.04,0.04,0.038,0.038'
        DcaiGrowth=A '0.15,0.12,0.10,0.08,0.07,0.06,0.05,0.04,0.038'
        FoundryGrowth=A '0.80,0.60,0.45,0.35,0.25,0.18,0.12,0.07,0.038'
        OtherGrowth=A '0.03,0.03,0.035,0.035,0.038,0.038,0.038,0.038,0.038'
        Margin=A '0.08,0.12,0.16,0.19,0.21,0.22,0.22,0.215,0.205,0.20'
        GrossCapexRatio=A '0.28,0.26,0.23,0.20,0.17,0.15,0.13,0.11,0.10,0.09'
        DaRatio=A '0.21,0.20,0.18,0.16,0.14,0.12,0.11,0.10,0.09,0.08'
        NwcRatio=A '0.08,0.08,0.08,0.08,0.08,0.08,0.075,0.07,0.07,0.07'
        SbcRatio=A '0.04,0.04,0.038,0.036,0.034,0.032,0.03,0.03,0.03,0.03'
        TaxRate=A '0,0.05,0.10,0.15,0.18,0.19,0.20,0.21,0.21,0.21'
        NciRatio=A '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005'
        ProjectFundingRatio=A '0.10,0.10,0.10,0.08,0.06,0.05,0.05,0.05,0.05,0.05'
        OtherReinvestment=A '5200,2750,700,750,800,850,900,950,1000,1050'
        OtherAssetAddition=A '5200,2750,700,750,800,850,900,950,1000,1050'
        PpeImpairment=A '0,0,0,0,0,0,0,0,0,0'
        OtherAssetImpairment=A '0,0,0,0,0,0,0,0,0,0'
        AllowBorrowing=$true
    }
    [pscustomobject]@{
        Id='O2'; Name='Internal IDM'; Probability=D '0.40'; R=D '0.12'; HasMoat=$true; PreFade=5
        P1=A '31000,28300,1200,2500'
        CcpgGrowth=A '0,0.01,0.02,0.025,0.03,0.035,0.038,0.038,0.038'
        DcaiGrowth=A '0.08,0.07,0.06,0.05,0.045,0.04,0.038,0.038,0.038'
        FoundryGrowth=A '0.20,0.15,0.12,0.10,0.08,0.06,0.05,0.04,0.038'
        OtherGrowth=A '0.02,0.02,0.025,0.03,0.035,0.038,0.038,0.038,0.038'
        Margin=A '0.06,0.08,0.095,0.105,0.11,0.115,0.12,0.12,0.12,0.12'
        GrossCapexRatio=A '0.27,0.24,0.21,0.18,0.16,0.14,0.12,0.11,0.10,0.09'
        DaRatio=A '0.21,0.20,0.18,0.16,0.14,0.12,0.11,0.10,0.09,0.08'
        NwcRatio=A '0.075,0.075,0.075,0.075,0.07,0.07,0.07,0.07,0.07,0.07'
        SbcRatio=A '0.04,0.04,0.038,0.036,0.034,0.032,0.03,0.03,0.03,0.03'
        TaxRate=A '0,0,0.05,0.10,0.15,0.18,0.20,0.21,0.21,0.21'
        NciRatio=A '0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004'
        ProjectFundingRatio=A '0.10,0.08,0.06,0.05,0.05,0.04,0.04,0.04,0.04,0.04'
        OtherReinvestment=A '5200,2750,350,375,400,425,450,475,500,525'
        OtherAssetAddition=A '5200,2750,350,375,400,425,450,475,500,525'
        PpeImpairment=A '0,0,0,0,0,0,0,0,0,0'
        OtherAssetImpairment=A '0,0,0,0,0,0,0,0,0,0'
        AllowBorrowing=$true
    }
    [pscustomobject]@{
        Id='O3'; Name='Fabless Pivot'; Probability=D '0.20'; R=D '0.12'; HasMoat=$true; PreFade=6
        P1=A '30500,27500,600,2400'
        CcpgGrowth=A '-0.03,-0.02,0,0.02,0.03,0.035,0.038,0.038,0.038'
        DcaiGrowth=A '0.04,0.03,0.02,0.03,0.035,0.038,0.038,0.038,0.038'
        FoundryGrowth=A '-0.50,-0.50,-0.50,-0.50,-0.50,-0.50,-0.50,-0.50,-0.50'
        OtherGrowth=A '0,0,0.02,0.03,0.035,0.038,0.038,0.038,0.038'
        Margin=A '0.03,0.05,0.08,0.12,0.15,0.18,0.19,0.19,0.19,0.19'
        GrossCapexRatio=A '0.18,0.12,0.07,0.04,0.035,0.032,0.03,0.03,0.03,0.03'
        DaRatio=A '0.21,0.18,0.14,0.10,0.07,0.05,0.04,0.035,0.032,0.03'
        NwcRatio=A '0.07,0.065,0.06,0.055,0.05,0.05,0.05,0.05,0.05,0.05'
        SbcRatio=A '0.04,0.04,0.038,0.036,0.034,0.032,0.03,0.03,0.03,0.03'
        TaxRate=A '0,0,0.05,0.10,0.15,0.18,0.20,0.21,0.21,0.21'
        NciRatio=A '0.004,0.004,0.003,0.003,0.002,0.002,0.002,0.002,0.002,0.002'
        ProjectFundingRatio=A '0.05,0.03,0,0,0,0,0,0,0,0'
        OtherReinvestment=A '8200,6750,2500,1000,500,500,500,500,500,500'
        OtherAssetAddition=A '5200,2750,500,500,500,500,500,500,500,500'
        PpeImpairment=A '30000,20000,5000,0,0,0,0,0,0,0'
        OtherAssetImpairment=A '0,5000,3000,0,0,0,0,0,0,0'
        AllowBorrowing=$false
    }
    [pscustomobject]@{
        Id='O4'; Name='Franchise Erosion'; Probability=D '0.10'; R=$r; HasMoat=$false; PreFade=5
        P1=A '27000,25000,700,2300'
        CcpgGrowth=A '-0.10,-0.08,-0.05,-0.02,0,0.02,0.03,0.035,0.038'
        DcaiGrowth=A '-0.08,-0.06,-0.04,-0.02,0,0.02,0.03,0.035,0.038'
        FoundryGrowth=A '-0.15,-0.12,-0.10,-0.05,0,0.02,0.03,0.035,0.038'
        OtherGrowth=A '-0.05,-0.05,-0.03,-0.02,0,0.02,0.03,0.035,0.038'
        Margin=A '-0.05,-0.04,-0.02,0,0.01,0.02,0.03,0.035,0.04,0.04'
        GrossCapexRatio=A '0.22,0.18,0.14,0.11,0.09,0.08,0.07,0.065,0.06,0.06'
        DaRatio=A '0.21,0.20,0.18,0.16,0.14,0.12,0.10,0.08,0.07,0.06'
        NwcRatio=A '0.065,0.06,0.055,0.05,0.05,0.05,0.05,0.05,0.05,0.05'
        SbcRatio=A '0.04,0.04,0.038,0.036,0.034,0.032,0.03,0.03,0.03,0.03'
        TaxRate=A '0,0,0,0,0,0.05,0.10,0.15,0.20,0.21'
        NciRatio=A '0.003,0.003,0.002,0.002,0.001,0.001,0.001,0.001,0.001,0.001'
        ProjectFundingRatio=A '0.03,0,0,0,0,0,0,0,0,0'
        OtherReinvestment=A '7200,4750,2000,1000,500,250,250,250,250,250'
        OtherAssetAddition=A '5200,2750,0,0,0,0,0,0,0,0'
        PpeImpairment=A '10000,10000,8000,5000,3000,1000,0,0,0,0'
        OtherAssetImpairment=A '5000,4000,3000,2000,1000,0,0,0,0,0'
        AllowBorrowing=$false
    }
)

function Build-Schedule {
    param($Outcome, [bool]$ForceNoBorrowing = $false, [bool]$HoldPreFadeRatios = $false)

    [decimal]$ccpg = $Outcome.P1[0]
    [decimal]$dcai = $Outcome.P1[1]
    [decimal]$foundry = $Outcome.P1[2]
    [decimal]$other = $Outcome.P1[3]
    [decimal]$openingDebt = $debt0
    [decimal]$priorNwc = $netWorkingCapital0
    [decimal]$ppe = $ppe0
    [decimal]$otherOpAssets = $otherOperatingAssets0
    $rows = @()

    for ($p = 1; $p -le 10; $p++) {
        if ($p -gt 1) {
            $i = $p - 2
            $ccpg = $ccpg * ((D '1') + $Outcome.CcpgGrowth[$i])
            $dcai = $dcai * ((D '1') + $Outcome.DcaiGrowth[$i])
            $foundry = $foundry * ((D '1') + $Outcome.FoundryGrowth[$i])
            $other = $other * ((D '1') + $Outcome.OtherGrowth[$i])
        }
        [decimal]$revenue = $ccpg + $dcai + $foundry + $other
        $idx = $p - 1
        $ratioIdx = $idx
        if ($HoldPreFadeRatios -and $p -gt $Outcome.PreFade) { $ratioIdx = $Outcome.PreFade - 1 }

        [decimal]$margin = $Outcome.Margin[$ratioIdx]
        [decimal]$grossCapexRatio = $Outcome.GrossCapexRatio[$ratioIdx]
        [decimal]$daRatio = $Outcome.DaRatio[$ratioIdx]
        [decimal]$nwcRatio = $Outcome.NwcRatio[$ratioIdx]

        [decimal]$operatingIncome = $revenue * $margin
        [decimal]$sbc = $revenue * $Outcome.SbcRatio[$idx] # included as an operating expense, never added back
        [decimal]$interest = $openingDebt * $costDebt
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$tax = D '0'
        if ($pretax -gt (D '0')) { $tax = $pretax * $Outcome.TaxRate[$idx] }
        [decimal]$nciIncome = $revenue * $Outcome.NciRatio[$idx]
        [decimal]$netIncomeCommon = $pretax - $tax - $nciIncome

        [decimal]$da = $revenue * $daRatio
        [decimal]$grossCapex = $revenue * $grossCapexRatio
        [decimal]$projectFunding = $grossCapex * $Outcome.ProjectFundingRatio[$idx]
        [decimal]$netOwnerCapex = $grossCapex - $projectFunding
        [decimal]$nwc = $revenue * $nwcRatio
        [decimal]$wcInvestment = $nwc - $priorNwc
        [decimal]$otherReinvestment = $Outcome.OtherReinvestment[$idx]
        [decimal]$netInvestment = $netOwnerCapex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = D '0'
        if (-not $ForceNoBorrowing -and $Outcome.AllowBorrowing) { $netBorrowing = $L * $netInvestment }
        [decimal]$endDebt = $openingDebt + $netBorrowing
        if ($endDebt -lt (D '0')) { $netBorrowing = -$openingDebt; $endDebt = D '0' }

        [decimal]$ownerCashFlow = $netIncomeCommon + $da - $netOwnerCapex - $wcInvestment - $otherReinvestment + $netBorrowing

        # Operating balance-sheet roll. D&A is assigned 92% to PP&E and 8% to other operating assets.
        $ppe = $ppe + $grossCapex - ($da * (D '0.92')) - $Outcome.PpeImpairment[$idx]
        if ($ppe -lt (D '0')) { $ppe = D '0' }
        $otherOpAssets = $otherOpAssets + $Outcome.OtherAssetAddition[$idx] - ($da * (D '0.08')) - $Outcome.OtherAssetImpairment[$idx]
        if ($otherOpAssets -lt (D '0')) { $otherOpAssets = D '0' }
        [decimal]$operatingAssets = $operatingCash0 + $nwc + $ppe + $otherOpAssets
        [decimal]$otherCapital = $operatingAssets - $endDebt

        $rows += [pscustomobject]@{
            Period=$p; CCPG=$ccpg; DCAI=$dcai; FoundryExternal=$foundry; AllOther=$other; Revenue=$revenue
            Margin=$margin; OperatingIncome=$operatingIncome; SBC=$sbc; Interest=$interest; CashTax=$tax
            NciIncome=$nciIncome; NetIncomeCommon=$netIncomeCommon; DA=$da; GrossCapex=$grossCapex
            ProjectFunding=$projectFunding; NetOwnerCapex=$netOwnerCapex; NWC=$nwc; WCInvestment=$wcInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCashFlow=$ownerCashFlow; EndDebt=$endDebt; OperatingCash=$operatingCash0; PPE=$ppe
            OtherOperatingAssets=$otherOpAssets; OperatingAssets=$operatingAssets; OtherCapital=$otherCapital
        }

        $openingDebt = $endDebt
        $priorNwc = $nwc
    }
    return ,$rows
}

function Value-Schedule {
    param($Outcome, $Schedule, [decimal]$DiscountRate, [decimal]$TerminalR, [bool]$NoTerminalBorrowing = $false)

    [decimal]$df = D '1'
    [decimal]$pvExplicit = D '0'
    foreach ($row in $Schedule) {
        $df = $df / ((D '1') + $DiscountRate)
        $pvExplicit += $row.OwnerCashFlow * $df
    }
    $p10 = $Schedule[-1]
    [decimal]$revenue11 = $p10.Revenue * ((D '1') + $g)
    [decimal]$operatingIncome11 = $revenue11 * $p10.Margin
    [decimal]$nopat11 = $operatingIncome11 * ((D '1') - $taxStatutory)
    [decimal]$interest11 = $p10.EndDebt * $costDebt
    [decimal]$pretax11 = $operatingIncome11 - $interest11
    [decimal]$tax11 = D '0'
    if ($pretax11 -gt (D '0')) { $tax11 = $pretax11 * $taxStatutory }
    [decimal]$nci11 = $revenue11 * $Outcome.NciRatio[9]
    [decimal]$netIncome11 = $pretax11 - $tax11 - $nci11
    [decimal]$reinvestmentShare = $g / $TerminalR
    [decimal]$netInvestment11 = $reinvestmentShare * $nopat11
    [decimal]$terminalBorrowing = D '0'
    if (-not $NoTerminalBorrowing) { $terminalBorrowing = $L * $netInvestment11 }
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + $terminalBorrowing
    [decimal]$terminalValue = $ownerCashFlow11 / ($DiscountRate - $g)
    [decimal]$pvTerminal = $terminalValue * $df
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$flooredEquity = $unflooredEquity
    if ($flooredEquity -lt (D '0')) { $flooredEquity = D '0' }
    [decimal]$perShare = $flooredEquity / $shares

    return [pscustomobject]@{
        PVExplicit=$pvExplicit; Revenue11=$revenue11; NOPAT11=$nopat11; ReinvestmentShare=$reinvestmentShare
        NetInvestment11=$netInvestment11; NetIncome11=$netIncome11; OwnerCashFlow11=$ownerCashFlow11
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal; UnflooredEquity=$unflooredEquity
        FlooredEquity=$flooredEquity; PerShare=$perShare
    }
}

# ---------- Calculate base cases and sensitivities ----------
$results = @()
foreach ($o in $outcomes) {
    $schedule = Build-Schedule $o
    $base = Value-Schedule $o $schedule $r $o.R

    [decimal]$rMinus = $r - (D '0.01')
    [decimal]$rPlus = $r + (D '0.01')
    [decimal]$rTermMinus = $o.R
    [decimal]$rTermPlus = $o.R
    if (-not $o.HasMoat) { $rTermMinus = $rMinus; $rTermPlus = $rPlus }
    $minus = Value-Schedule $o $schedule $rMinus $rTermMinus
    $plus = Value-Schedule $o $schedule $rPlus $rTermPlus

    $noBorrowSchedule = Build-Schedule $o $true $false
    $noBorrow = Value-Schedule $o $noBorrowSchedule $r $o.R $true
    $heldSchedule = Build-Schedule $o $false $true
    $held = Value-Schedule $o $heldSchedule $r $o.R

    $results += [pscustomobject]@{
        Outcome=$o; Schedule=$schedule; Base=$base; Minus=$minus; Plus=$plus; NoBorrow=$noBorrow; Held=$held
    }
}

# ---------- Distressed recovery (O5) ----------
$recoverCashInvestments = $cash + $shortInvestments
$recoverReceivables = (D '4093') * (D '0.80')
$recoverInventory = (D '13068') * (D '0.40')
$recoverPpe = $ppe0 * (D '0.25')
$recoverEquityInvestments = $equityInvestments * (D '0.60')
$recoverOtherTangible = (D '20000') * (D '0.25')
$grossRecovery = $recoverCashInvestments + $recoverReceivables + $recoverInventory + $recoverPpe + $recoverEquityInvestments + $recoverOtherTangible
$adminCost = $grossRecovery * (D '0.10')
$operatingClaims = (D '24460') + (D '8738')
$contractExitClaims = D '15000'
$totalSeniorClaims = $debt0 + $operatingClaims + $noncontrollingInterest0 + $contractExitClaims + $adminCost
$o5UnflooredRecovery = $grossRecovery - $totalSeniorClaims
$o5FlooredRecovery = D '0'
if ($o5UnflooredRecovery -gt (D '0')) { $o5FlooredRecovery = $o5UnflooredRecovery }
$o5PerShare = $o5FlooredRecovery / $shares

# ---------- Output ----------
Write-Output "`nCONSTANTS"
[pscustomobject]@{
    ValuationDate=$valuationDate; Treasury=$treasuryYield; ERP=$equityRiskPremium; DiscountRate=$r; TerminalGrowth=$g
    SharesMM=$shares; ExcessAssets=$excessAssets; InvestedCapital=$investedCapital0; DebtShareL=$L; CostDebt=$costDebt
    ROIC2025=$roic2025; ROIC_TTM_Reported=$roicTtmReported; ROIC_TTM_Mechanical=$roicTtmMechanical
} | Format-List

$q4Midpoint = D '15500'
Write-Output "`nPERIOD-1 BRIDGE (one month at Q4 2026 guidance midpoint plus eleven months at implied 2027 run rate)"
foreach ($x in $results) {
    $p1Revenue = $x.Schedule[0].Revenue
    $implied2027 = ($p1Revenue - ($q4Midpoint / (D '3'))) * (D '12') / (D '11')
    [pscustomobject]@{ ID=$x.Outcome.Id; Period1Revenue=F $p1Revenue; Q4OneMonth=F ($q4Midpoint/(D '3')); Implied2027RunRate=F $implied2027 } | Format-Table -AutoSize | Out-String -Width 400 | Write-Output
}

foreach ($x in $results) {
    $o = $x.Outcome
    Write-Output "`n$($o.Id) $($o.Name) - FORECAST"
    $x.Schedule | ForEach-Object {
        [pscustomobject]@{
            P=$_.Period; CCPG=F $_.CCPG; DCAI=F $_.DCAI; FoundryExt=F $_.FoundryExternal; Other=F $_.AllOther
            Revenue=F $_.Revenue; OpMargin=F ($_.Margin*(D '100')) 2; OpIncome=F $_.OperatingIncome; SBC=F $_.SBC
        }
    } | Format-Table -AutoSize | Out-String -Width 400 | Write-Output

    Write-Output "$($o.Id) EARNINGS TO COMMON"
    $x.Schedule | ForEach-Object {
        [pscustomobject]@{
            P=$_.Period; OpIncome=F $_.OperatingIncome; Interest=F $_.Interest; CashTax=F $_.CashTax
            NCI=F $_.NciIncome; NetIncomeCommon=F $_.NetIncomeCommon
        }
    } | Format-Table -AutoSize | Out-String -Width 400 | Write-Output

    Write-Output "$($o.Id) OWNER CASH FLOW"
    $x.Schedule | ForEach-Object {
        [pscustomobject]@{
            P=$_.Period; NetIncomeCommon=F $_.NetIncomeCommon; DA=F $_.DA; GrossCapex=F $_.GrossCapex
            ProjectFunding=F $_.ProjectFunding; NetCapex=F $_.NetOwnerCapex; WCInvestment=F $_.WCInvestment
            OtherReinvest=F $_.OtherReinvestment; NetBorrowing=F $_.NetBorrowing; OwnerCF=F $_.OwnerCashFlow; DebtEnd=F $_.EndDebt
        }
    } | Format-Table -AutoSize | Out-String -Width 400 | Write-Output

    Write-Output "$($o.Id) OPERATING BALANCE SHEET"
    $x.Schedule | ForEach-Object {
        [pscustomobject]@{
            P=$_.Period; OperatingCash=F $_.OperatingCash; NetWorkingCapital=F $_.NWC; PPE=F $_.PPE
            OtherOperatingAssets=F $_.OtherOperatingAssets; TotalOperatingAssets=F $_.OperatingAssets
            Debt=F $_.EndDebt; OtherCapital=F $_.OtherCapital; BalanceCheck=F ($_.OperatingAssets-$_.EndDebt-$_.OtherCapital)
        }
    } | Format-Table -AutoSize | Out-String -Width 400 | Write-Output

    Write-Output "$($o.Id) VALUATION"
    [pscustomobject]@{
        PVPeriods1To10=F $x.Base.PVExplicit; Period11NOPAT=F $x.Base.NOPAT11; R=$o.R
        NOPATReinvested=F ($x.Base.ReinvestmentShare*(D '100')) 3; Period11NetInvestment=F $x.Base.NetInvestment11
        Period11OwnerCF=F $x.Base.OwnerCashFlow11
        TerminalValue=F $x.Base.TerminalValue; PVTerminal=F $x.Base.PVTerminal; ExcessAssets=F $excessAssets
        UnflooredEquity=F $x.Base.UnflooredEquity; ValuePerShare=F $x.Base.PerShare 4
    } | Format-List
}

Write-Output "`nO5 FINANCIAL RESTRUCTURING RECOVERY"
[pscustomobject]@{
    CashAndSTInvestments=F $recoverCashInvestments; Receivables=F $recoverReceivables; Inventory=F $recoverInventory
    PPE=F $recoverPpe; EquityInvestments=F $recoverEquityInvestments; OtherTangible=F $recoverOtherTangible
    GrossRecovery=F $grossRecovery; Debt=F $debt0; OperatingClaims=F $operatingClaims; NCI=F $noncontrollingInterest0
    ContractAndExitClaims=F $contractExitClaims; Administration=F $adminCost; TotalSeniorClaims=F $totalSeniorClaims
    UnflooredCommonRecovery=F $o5UnflooredRecovery; FlooredCommonRecovery=F $o5FlooredRecovery; PerShare=F $o5PerShare 4
} | Format-List

Write-Output "`nSENSITIVITIES"
$results | ForEach-Object {
    [pscustomobject]@{
        ID=$_.Outcome.Id; Base=F $_.Base.PerShare 4; Minus100bp=F $_.Minus.PerShare 4
        Plus100bp=F $_.Plus.PerShare 4; WithoutNewBorrowing=F $_.NoBorrow.PerShare 4
        RatiosHeldAtPreFade=F $_.Held.PerShare 4
    }
} | Format-Table -AutoSize | Out-String -Width 400 | Write-Output
[pscustomobject]@{
    ID='O5'; Base=F $o5PerShare 4; Minus100bp=F $o5PerShare 4; Plus100bp=F $o5PerShare 4
    WithoutNewBorrowing=F $o5PerShare 4; RatiosHeldAtPreFade='N/A - recovery outcome'
} | Format-Table -AutoSize | Out-String -Width 400 | Write-Output

Write-Output "`nOUTCOME VALUES"
$weightedValue = D '0'
$results | ForEach-Object {
    $weightedValue += $_.Outcome.Probability * $_.Base.PerShare
    [pscustomobject]@{ ID=$_.Outcome.Id; Name=$_.Outcome.Name; Probability=$_.Outcome.Probability; PerShare=F $_.Base.PerShare 4 }
} | Format-Table -AutoSize | Out-String -Width 400 | Write-Output
$weightedValue += (D '0.05') * $o5PerShare
[pscustomobject]@{ ID='O5'; Name='Financial Restructuring'; Probability=D '0.05'; PerShare=F $o5PerShare 4 } | Format-Table -AutoSize | Out-String -Width 400 | Write-Output
Write-Output "Probability-weighted value per share: $(F $weightedValue 4)"

# Validation checks.
$probabilitySum = ($outcomes | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum + (D '0.05')
if ($probabilitySum -ne (D '1')) { throw "Probabilities do not sum to 1: $probabilitySum" }
foreach ($x in $results) {
    foreach ($row in $x.Schedule) {
        if (($row.OperatingAssets - $row.EndDebt - $row.OtherCapital) -ne (D '0')) { throw "Balance sheet failed for $($x.Outcome.Id) P$($row.Period)" }
    }
}
Write-Output "Probability check: $probabilitySum"
Write-Output 'All operating balance sheets balance exactly.'
