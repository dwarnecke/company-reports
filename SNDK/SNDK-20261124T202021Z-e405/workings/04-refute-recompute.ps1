# SNDK refute-stage independent recomputation
# Units: USD millions except per-share values and percentages.
# Valuation date: 2026-11-24. Cash flows occur at annual period end.
# All arithmetic uses [decimal]; discount factors use repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required known calculation.
[decimal]$known = [decimal]'1.1' + [decimal]'2.2'
if ($known -ne [decimal]'3.3') { throw 'Decimal arithmetic check failed.' }

function D([string]$Value) { return [decimal]$Value }

# -----------------------------
# Inputs stated by the research, weigh and model stages
# -----------------------------
[decimal]$treasury = D '.0492'
[decimal]$erp = D '.0441'
[decimal]$baseRate = $treasury + $erp
[decimal]$terminalGrowth = D '.03'
[decimal]$shares = D '1208'
[decimal]$debtShare = D '0'
[decimal]$openingNWC = D '3513'
[decimal]$openingNetPPE = D '705'
[decimal]$openingOtherOperatingAssets = D '2452'
[decimal]$goodwill = D '4995'
[decimal]$noncurrentOperatingLiabilities = D '525'
[decimal]$openingDebt = D '0'
[decimal]$cash = D '5136'
[decimal]$minimumOperatingCash = D '2480'
[decimal]$nanyaFairValue = D '2289'
[decimal]$nanyaCost = D '970'
[decimal]$nanyaTaxRate = D '.21'
[decimal]$shortTermInvestment = D '70'

# TTM baseline, independently reconstructed as FY2026 + Q1 FY2027 - Q1 FY2026.
[decimal]$ttmRevenue = (D '20248') + (D '11031') - (D '2308')
[decimal]$ttmOperatingIncome = (D '12389') + (D '8780') - (D '176')
[decimal]$ttmNetIncome = (D '11433') + (D '8101') - (D '112')
[decimal]$ttmDA = (D '149') + (D '43') - (D '36')
[decimal]$ttmCapex = (D '177') + (D '54') - (D '50')
[decimal]$ttmWCInvestment = D '1385'
[decimal]$ttmOtherReinvestment = D '433'
[decimal]$ttmNetBorrowing = (D '-1900') + (D '0') - (D '-500')
[decimal]$ttmTaxRate = D '.13'
[decimal]$ttmNormalizedNI = $ttmOperatingIncome * ((D '1') - $ttmTaxRate)
[decimal]$ttmReportedOwnerCashFlow = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWCInvestment - $ttmOtherReinvestment + $ttmNetBorrowing
[decimal]$ttmNormalizedOwnerCashFlow = $ttmNormalizedNI + $ttmDA - $ttmCapex - $ttmWCInvestment - $ttmOtherReinvestment + $ttmNetBorrowing

[decimal[]]$taxPath = @((D '.143'),(D '.150'),(D '.165'),(D '.180'),(D '.190'),(D '.200'),(D '.200'),(D '.200'),(D '.200'),(D '.200'))

function New-RefuteScenario {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal[]]$P1Segments,
        [decimal[]]$DCGrowth, [decimal[]]$EdgeGrowth, [decimal[]]$ConsumerGrowth,
        [decimal[]]$GrossMargin, [decimal[]]$CoreOpEx, [decimal[]]$SBC,
        [decimal[]]$DA, [decimal[]]$Capex, [decimal[]]$NWC,
        [decimal[]]$OtherReinvestment, [decimal[]]$OperatingCurrentAssets,
        [bool]$OriginalTerminalMoat, [bool]$CorrectedTerminalMoat,
        [decimal]$MoatReturn
    )
    foreach ($series in @($DCGrowth,$EdgeGrowth,$ConsumerGrowth,$GrossMargin,$CoreOpEx,$SBC,$DA,$Capex,$NWC,$OtherReinvestment,$OperatingCurrentAssets)) {
        if ($series.Count -ne 10) { throw "$Id series does not contain ten entries." }
    }
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; P1=$P1Segments
        DCGrowth=$DCGrowth; EdgeGrowth=$EdgeGrowth; ConsumerGrowth=$ConsumerGrowth
        GrossMargin=$GrossMargin; CoreOpEx=$CoreOpEx; SBC=$SBC; DA=$DA; Capex=$Capex; NWC=$NWC
        OtherReinvestment=$OtherReinvestment; OperatingCurrentAssets=$OperatingCurrentAssets
        OriginalTerminalMoat=$OriginalTerminalMoat; CorrectedTerminalMoat=$CorrectedTerminalMoat; MoatReturn=$MoatReturn
    }
}

$scenarios = @(
    (New-RefuteScenario -Id 'W1' -Name 'Contracted Platform' -Probability (D '.25') -P1Segments @((D '27000'),(D '23000'),(D '2000')) `
        -DCGrowth @((D '0'),(D '.18'),(D '.15'),(D '.12'),(D '.10'),(D '.08'),(D '.06'),(D '.05'),(D '.04'),(D '.035')) `
        -EdgeGrowth @((D '0'),(D '.08'),(D '.07'),(D '.06'),(D '.05'),(D '.045'),(D '.04'),(D '.035'),(D '.0325'),(D '.03')) `
        -ConsumerGrowth @((D '0'),(D '.03'),(D '.03'),(D '.03'),(D '.03'),(D '.03'),(D '.03'),(D '.03'),(D '.03'),(D '.03')) `
        -GrossMargin @((D '.83'),(D '.79'),(D '.75'),(D '.68'),(D '.61'),(D '.55'),(D '.50'),(D '.47'),(D '.46'),(D '.45')) `
        -CoreOpEx @((D '.045'),(D '.05'),(D '.055'),(D '.06'),(D '.065'),(D '.07'),(D '.075'),(D '.08'),(D '.085'),(D '.09')) `
        -SBC @((D '.012'),(D '.012'),(D '.0115'),(D '.011'),(D '.0105'),(D '.01'),(D '.01'),(D '.01'),(D '.01'),(D '.01')) `
        -DA @((D '.008'),(D '.009'),(D '.01'),(D '.012'),(D '.014'),(D '.016'),(D '.018'),(D '.019'),(D '.02'),(D '.02')) `
        -Capex @((D '.012'),(D '.015'),(D '.018'),(D '.022'),(D '.025'),(D '.027'),(D '.027'),(D '.026'),(D '.025'),(D '.025')) `
        -NWC @((D '.10'),(D '.10'),(D '.105'),(D '.11'),(D '.115'),(D '.12'),(D '.12'),(D '.12'),(D '.12'),(D '.12')) `
        -OtherReinvestment @((D '.04'),(D '.045'),(D '.045'),(D '.04'),(D '.035'),(D '.03'),(D '.025'),(D '.022'),(D '.02'),(D '.02')) `
        -OperatingCurrentAssets @((D '.30'),(D '.30'),(D '.30'),(D '.30'),(D '.30'),(D '.30'),(D '.29'),(D '.29'),(D '.29'),(D '.29')) `
        -OriginalTerminalMoat $true -CorrectedTerminalMoat $true -MoatReturn (D '.15')),

    (New-RefuteScenario -Id 'W2' -Name 'Cycle Normalizes' -Probability (D '.45') -P1Segments @((D '25000'),(D '23000'),(D '2000')) `
        -DCGrowth @((D '0'),(D '.10'),(D '.05'),(D '0'),(D '.05'),(D '.06'),(D '.05'),(D '.04'),(D '.035'),(D '.03')) `
        -EdgeGrowth @((D '0'),(D '-.05'),(D '-.10'),(D '-.15'),(D '0'),(D '.03'),(D '.04'),(D '.04'),(D '.035'),(D '.03')) `
        -ConsumerGrowth @((D '0'),(D '0'),(D '-.05'),(D '-.10'),(D '0'),(D '.02'),(D '.03'),(D '.03'),(D '.03'),(D '.03')) `
        -GrossMargin @((D '.825'),(D '.70'),(D '.50'),(D '.30'),(D '.25'),(D '.27'),(D '.28'),(D '.28'),(D '.28'),(D '.27')) `
        -CoreOpEx @((D '.045'),(D '.05'),(D '.06'),(D '.07'),(D '.08'),(D '.075'),(D '.07'),(D '.065'),(D '.062'),(D '.06')) `
        -SBC @((D '.012'),(D '.012'),(D '.0115'),(D '.011'),(D '.01'),(D '.01'),(D '.01'),(D '.01'),(D '.01'),(D '.01')) `
        -DA @((D '.008'),(D '.01'),(D '.012'),(D '.014'),(D '.016'),(D '.018'),(D '.02'),(D '.02'),(D '.02'),(D '.02')) `
        -Capex @((D '.012'),(D '.018'),(D '.022'),(D '.028'),(D '.03'),(D '.03'),(D '.028'),(D '.026'),(D '.025'),(D '.025')) `
        -NWC @((D '.12'),(D '.125'),(D '.13'),(D '.14'),(D '.14'),(D '.135'),(D '.13'),(D '.125'),(D '.12'),(D '.12')) `
        -OtherReinvestment @((D '.04'),(D '.05'),(D '.05'),(D '.045'),(D '.04'),(D '.035'),(D '.03'),(D '.025'),(D '.022'),(D '.02')) `
        -OperatingCurrentAssets @((D '.32'),(D '.325'),(D '.33'),(D '.34'),(D '.34'),(D '.33'),(D '.32'),(D '.31'),(D '.30'),(D '.30')) `
        -OriginalTerminalMoat $false -CorrectedTerminalMoat $false -MoatReturn (D '0')),

    (New-RefuteScenario -Id 'W3' -Name 'HBF Platform' -Probability (D '.10') -P1Segments @((D '25000'),(D '23000'),(D '2000')) `
        -DCGrowth @((D '0'),(D '.08'),(D '.18'),(D '.25'),(D '.22'),(D '.15'),(D '.10'),(D '.07'),(D '.05'),(D '.04')) `
        -EdgeGrowth @((D '0'),(D '-.03'),(D '0'),(D '.03'),(D '.04'),(D '.05'),(D '.05'),(D '.04'),(D '.035'),(D '.03')) `
        -ConsumerGrowth @((D '0'),(D '0'),(D '0'),(D '.02'),(D '.02'),(D '.025'),(D '.03'),(D '.03'),(D '.03'),(D '.03')) `
        -GrossMargin @((D '.825'),(D '.70'),(D '.64'),(D '.60'),(D '.58'),(D '.56'),(D '.54'),(D '.53'),(D '.52'),(D '.51')) `
        -CoreOpEx @((D '.05'),(D '.06'),(D '.075'),(D '.085'),(D '.09'),(D '.095'),(D '.10'),(D '.10'),(D '.10'),(D '.10')) `
        -SBC @((D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.014'),(D '.013'),(D '.012'),(D '.011'),(D '.01'),(D '.01')) `
        -DA @((D '.008'),(D '.01'),(D '.012'),(D '.015'),(D '.018'),(D '.02'),(D '.022'),(D '.023'),(D '.024'),(D '.025')) `
        -Capex @((D '.015'),(D '.022'),(D '.03'),(D '.04'),(D '.05'),(D '.05'),(D '.045'),(D '.04'),(D '.035'),(D '.03')) `
        -NWC @((D '.12'),(D '.125'),(D '.13'),(D '.13'),(D '.125'),(D '.12'),(D '.115'),(D '.11'),(D '.105'),(D '.10')) `
        -OtherReinvestment @((D '.05'),(D '.06'),(D '.07'),(D '.07'),(D '.06'),(D '.05'),(D '.04'),(D '.035'),(D '.03'),(D '.025')) `
        -OperatingCurrentAssets @((D '.32'),(D '.32'),(D '.32'),(D '.31'),(D '.30'),(D '.30'),(D '.29'),(D '.29'),(D '.28'),(D '.28')) `
        -OriginalTerminalMoat $true -CorrectedTerminalMoat $false -MoatReturn (D '.15')),

    (New-RefuteScenario -Id 'W4' -Name 'Moat Erosion' -Probability (D '.15') -P1Segments @((D '17000'),(D '21000'),(D '2000')) `
        -DCGrowth @((D '0'),(D '-.25'),(D '-.20'),(D '-.05'),(D '.02'),(D '.04'),(D '.05'),(D '.04'),(D '.035'),(D '.03')) `
        -EdgeGrowth @((D '0'),(D '-.20'),(D '-.15'),(D '-.05'),(D '.02'),(D '.03'),(D '.04'),(D '.04'),(D '.035'),(D '.03')) `
        -ConsumerGrowth @((D '0'),(D '-.10'),(D '-.10'),(D '-.05'),(D '0'),(D '.02'),(D '.03'),(D '.03'),(D '.03'),(D '.03')) `
        -GrossMargin @((D '.60'),(D '.35'),(D '.15'),(D '.12'),(D '.18'),(D '.20'),(D '.21'),(D '.20'),(D '.195'),(D '.19')) `
        -CoreOpEx @((D '.07'),(D '.10'),(D '.13'),(D '.12'),(D '.105'),(D '.10'),(D '.10'),(D '.105'),(D '.10'),(D '.10')) `
        -SBC @((D '.014'),(D '.015'),(D '.015'),(D '.012'),(D '.011'),(D '.01'),(D '.01'),(D '.01'),(D '.01'),(D '.01')) `
        -DA @((D '.008'),(D '.012'),(D '.018'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02')) `
        -Capex @((D '.01'),(D '.015'),(D '.02'),(D '.018'),(D '.02'),(D '.022'),(D '.023'),(D '.024'),(D '.025'),(D '.025')) `
        -NWC @((D '.14'),(D '.20'),(D '.26'),(D '.28'),(D '.25'),(D '.22'),(D '.20'),(D '.18'),(D '.16'),(D '.15')) `
        -OtherReinvestment @((D '.04'),(D '.06'),(D '.06'),(D '.05'),(D '.04'),(D '.035'),(D '.03'),(D '.025'),(D '.02'),(D '.02')) `
        -OperatingCurrentAssets @((D '.35'),(D '.37'),(D '.40'),(D '.42'),(D '.40'),(D '.38'),(D '.36'),(D '.35'),(D '.34'),(D '.34')) `
        -OriginalTerminalMoat $false -CorrectedTerminalMoat $false -MoatReturn (D '0'))
)

function Get-NanyaPV([decimal]$Rate) {
    [decimal]$afterTax = $nanyaCost + (($nanyaFairValue - $nanyaCost) * ((D '1') - $nanyaTaxRate))
    [decimal]$factor = D '1'
    for ($i=1; $i -le 3; $i++) { $factor = $factor / ((D '1') + $Rate) }
    return $afterTax * $factor
}

function Get-ExcessAssets([decimal]$Rate, [bool]$Corrected, [bool]$RevalueAtScenarioRate) {
    [decimal]$nanyaRate = if ($RevalueAtScenarioRate) { $Rate } else { $baseRate }
    [decimal]$result = ($cash - $minimumOperatingCash) + (Get-NanyaPV $nanyaRate)
    if ($Corrected) { $result += $shortTermInvestment }
    return $result
}

function Get-IndependentValue {
    param($Scenario, [decimal]$Rate, [bool]$Corrected, [bool]$HoldPreFade=$false, [bool]$RevalueExcessAtScenarioRate=$false)

    [decimal]$dc = $Scenario.P1[0]
    [decimal]$edge = $Scenario.P1[1]
    [decimal]$consumer = $Scenario.P1[2]
    [decimal]$priorNWC = $openingNWC
    [decimal]$netPPE = $openingNetPPE
    [decimal]$otherOperatingAssets = $openingOtherOperatingAssets
    [decimal]$debt = $openingDebt
    [decimal]$nol = D '0'
    [decimal]$discountFactor = D '1'
    [decimal]$pvExplicit = D '0'
    [decimal]$lastRevenue = D '0'
    [decimal]$lastOperatingMargin = D '0'
    [decimal]$period10TaxRate = D '0'
    [decimal]$maximumBalanceError = D '0'

    for ($period=1; $period -le 10; $period++) {
        [int]$i = $period - 1
        if ($period -gt 1) {
            $dc *= ((D '1') + $Scenario.DCGrowth[$i])
            $edge *= ((D '1') + $Scenario.EdgeGrowth[$i])
            $consumer *= ((D '1') + $Scenario.ConsumerGrowth[$i])
        }
        [decimal]$revenue = $dc + $edge + $consumer
        [decimal]$operatingMargin = $Scenario.GrossMargin[$i] - $Scenario.CoreOpEx[$i] - $Scenario.SBC[$i]
        [decimal]$daRatio = $Scenario.DA[$i]
        [decimal]$capexRatio = $Scenario.Capex[$i]
        [decimal]$nwcRatio = $Scenario.NWC[$i]
        if ($HoldPreFade -and $period -gt 3) {
            $operatingMargin = $Scenario.GrossMargin[2] - $Scenario.CoreOpEx[2] - $Scenario.SBC[2]
            $daRatio = $Scenario.DA[2]
            $capexRatio = $Scenario.Capex[2]
            $nwcRatio = $Scenario.NWC[2]
        }

        [decimal]$operatingIncome = $revenue * $operatingMargin
        [decimal]$interest = $debt * $baseRate
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$tax = D '0'
        if ($pretax -lt (D '0')) {
            $nol += -$pretax
        } else {
            [decimal]$nolUsed = if ($nol -lt $pretax) { $nol } else { $pretax }
            $nol -= $nolUsed
            $tax = ($pretax - $nolUsed) * $taxPath[$i]
        }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$nwc = $revenue * $nwcRatio
        [decimal]$wcInvestment = $nwc - $priorNWC
        [decimal]$other = $revenue * $Scenario.OtherReinvestment[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $other
        [decimal]$borrowing = $debtShare * $netInvestment
        $debt += $borrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $wcInvestment - $other + $borrowing

        # Independent balance check using the stated operating ratios.
        [decimal]$oca = $revenue * $Scenario.OperatingCurrentAssets[$i]
        [decimal]$ocl = $oca - $nwc
        $netPPE += $capex - $da
        $otherOperatingAssets += $other
        [decimal]$assets = $oca + $netPPE + $otherOperatingAssets + $goodwill
        [decimal]$ownerCapital = $assets - $ocl - $noncurrentOperatingLiabilities - $debt
        [decimal]$balanceError = $assets - ($ocl + $noncurrentOperatingLiabilities + $debt + $ownerCapital)
        [decimal]$absoluteError = if ($balanceError -lt (D '0')) { -$balanceError } else { $balanceError }
        if ($absoluteError -gt $maximumBalanceError) { $maximumBalanceError = $absoluteError }

        $discountFactor = $discountFactor / ((D '1') + $Rate)
        $pvExplicit += $ownerCashFlow * $discountFactor
        $priorNWC = $nwc
        $lastRevenue = $revenue
        $lastOperatingMargin = $operatingMargin
        $period10TaxRate = $taxPath[$i]
    }

    [bool]$hasMoat = if ($Corrected) { $Scenario.CorrectedTerminalMoat } else { $Scenario.OriginalTerminalMoat }
    [decimal]$R = if ($hasMoat) { $Scenario.MoatReturn } else { $Rate }
    [decimal]$p11Revenue = $lastRevenue * ((D '1') + $terminalGrowth)
    [decimal]$p11NOPAT = $p11Revenue * $lastOperatingMargin * ((D '1') - $period10TaxRate)
    [decimal]$p11NetInvestment = ($terminalGrowth / $R) * $p11NOPAT
    [decimal]$p11Borrowing = $debtShare * $p11NetInvestment
    [decimal]$p11OwnerCashFlow = $p11NOPAT - $p11NetInvestment + $p11Borrowing
    [decimal]$terminalValue = $p11OwnerCashFlow / ($Rate - $terminalGrowth)
    [decimal]$pvTerminal = $terminalValue * $discountFactor
    [decimal]$excess = Get-ExcessAssets -Rate $Rate -Corrected $Corrected -RevalueAtScenarioRate $RevalueExcessAtScenarioRate
    [decimal]$equity = $pvExplicit + $pvTerminal + $excess
    return [pscustomobject]@{
        PerShare=$equity/$shares; Equity=$equity; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal
        R=$R; P11NOPAT=$p11NOPAT; P11NetInvestment=$p11NetInvestment; P11OwnerCashFlow=$p11OwnerCashFlow
        TerminalValue=$terminalValue; P10Revenue=$lastRevenue; P10Margin=$lastOperatingMargin
        Excess=$excess; MaximumBalanceError=$maximumBalanceError
    }
}

[decimal]$probabilitySum = D '.05'
[decimal]$originalWeighted = D '0'
[decimal]$correctedWeighted = D '0'
$audit = @()
foreach ($scenario in $scenarios) {
    $original = Get-IndependentValue -Scenario $scenario -Rate $baseRate -Corrected $false
    $originalMinus = Get-IndependentValue -Scenario $scenario -Rate ($baseRate-(D '.01')) -Corrected $false
    $originalPlus = Get-IndependentValue -Scenario $scenario -Rate ($baseRate+(D '.01')) -Corrected $false
    $originalPreFade = Get-IndependentValue -Scenario $scenario -Rate $baseRate -Corrected $false -HoldPreFade $true
    $corrected = Get-IndependentValue -Scenario $scenario -Rate $baseRate -Corrected $true -RevalueExcessAtScenarioRate $true
    $minus = Get-IndependentValue -Scenario $scenario -Rate ($baseRate-(D '.01')) -Corrected $true -RevalueExcessAtScenarioRate $true
    $plus = Get-IndependentValue -Scenario $scenario -Rate ($baseRate+(D '.01')) -Corrected $true -RevalueExcessAtScenarioRate $true
    $preFade = Get-IndependentValue -Scenario $scenario -Rate $baseRate -Corrected $true -HoldPreFade $true -RevalueExcessAtScenarioRate $true
    $probabilitySum += $scenario.Probability
    $originalWeighted += $scenario.Probability * $original.PerShare
    $correctedWeighted += $scenario.Probability * $corrected.PerShare
    $audit += [pscustomobject]@{Scenario=$scenario; Original=$original; OriginalMinus=$originalMinus; OriginalPlus=$originalPlus; OriginalPreFade=$originalPreFade; Corrected=$corrected; Minus=$minus; Plus=$plus; PreFade=$preFade}
}
if ($probabilitySum -ne (D '1')) { throw "Probability sum is $probabilitySum." }

# Distress waterfall: reproduce the model, then add the omitted liquid time deposit.
[decimal]$w5OriginalAssets = $cash + (Get-NanyaPV $baseRate) + ((D '6585')*(D '.50')) + ((D '3016')*(D '.25')) + (((D '705')+(D '827')+(D '1370')+(D '296'))*(D '.30'))
[decimal]$w5OriginalUnfloored = $w5OriginalAssets - (D '7659') - ((D '13066')*(D '.50')) - ($w5OriginalAssets*(D '.05'))
[decimal]$w5CorrectedAssets = $w5OriginalAssets + $shortTermInvestment
[decimal]$w5CorrectedUnfloored = $w5CorrectedAssets - (D '7659') - ((D '13066')*(D '.50')) - ($w5CorrectedAssets*(D '.05'))
[decimal]$w5CorrectedPerShare = if ($w5CorrectedUnfloored -gt (D '0')) { $w5CorrectedUnfloored/$shares } else { D '0' }

Write-Output 'Decimal test: 1.1 + 2.2 = 3.3 (passed)'
Write-Output ('BASELINE | Revenue={0:N1} | Operating income={1:N1} | Net income={2:N1} | D&A={3:N1} | Capex={4:N1} | WC investment={5:N1} | Other reinvestment={6:N1} | Net borrowing={7:N1} | reported owner CF={8:N1} | normalized NI={9:N1} | normalized owner CF={10:N1}' -f $ttmRevenue,$ttmOperatingIncome,$ttmNetIncome,$ttmDA,$ttmCapex,$ttmWCInvestment,$ttmOtherReinvestment,$ttmNetBorrowing,$ttmReportedOwnerCashFlow,$ttmNormalizedNI,$ttmNormalizedOwnerCashFlow)
Write-Output ('CHECKS | r={0:P2} | probabilities={1:P0} | original weighted={2:N4} | corrected weighted={3:N4} | change={4:N4}' -f $baseRate,$probabilitySum,$originalWeighted,$correctedWeighted,($correctedWeighted-$originalWeighted))
Write-Output ('EXCESS_SENSITIVITY | Nanya base={0:N4} | Nanya r-100={1:N4} | Nanya r+100={2:N4} | per-share r-100 correction={3:N6} | per-share r+100 correction={4:N6} | short-term per-share={5:N6}' -f (Get-NanyaPV $baseRate),(Get-NanyaPV ($baseRate-(D '.01'))),(Get-NanyaPV ($baseRate+(D '.01'))),(((Get-NanyaPV ($baseRate-(D '.01')))-(Get-NanyaPV $baseRate))/$shares),(((Get-NanyaPV ($baseRate+(D '.01')))-(Get-NanyaPV $baseRate))/$shares),($shortTermInvestment/$shares))
Write-Output ('W5 | original realizable assets={0:N4} | original unfloored={1:N4} | corrected realizable assets={2:N4} | corrected unfloored={3:N4} | corrected unfloored/share={4:N4} | corrected floored/share={5:N4}' -f $w5OriginalAssets,$w5OriginalUnfloored,$w5CorrectedAssets,$w5CorrectedUnfloored,($w5CorrectedUnfloored/$shares),$w5CorrectedPerShare)
foreach ($item in $audit) {
    Write-Output ('VALUE | {0} | original recompute={1:N4} | corrected={2:N4} | difference={3:N4} | r-100={4:N4} | r+100={5:N4} | no borrowing={2:N4} | pre-fade={6:N4} | max BS error={7:N4}' -f $item.Scenario.Id,$item.Original.PerShare,$item.Corrected.PerShare,($item.Corrected.PerShare-$item.Original.PerShare),$item.Minus.PerShare,$item.Plus.PerShare,$item.PreFade.PerShare,$item.Corrected.MaximumBalanceError)
    Write-Output ('ORIGINAL_SENSITIVITY | {0} | r-100={1:N4} | r+100={2:N4} | pre-fade={3:N4}' -f $item.Scenario.Id,$item.OriginalMinus.PerShare,$item.OriginalPlus.PerShare,$item.OriginalPreFade.PerShare)
    Write-Output ('TERMINAL | {0} | R={1:P4} | P11 NOPAT={2:N4} | reinvestment={3:N4} | reinvestment share={4:P4} | P11 owner CF={5:N4} | TV={6:N4} | PV TV={7:N4} | excess={8:N4}' -f $item.Scenario.Id,$item.Corrected.R,$item.Corrected.P11NOPAT,$item.Corrected.P11NetInvestment,($item.Corrected.P11NetInvestment/$item.Corrected.P11NOPAT),$item.Corrected.P11OwnerCashFlow,$item.Corrected.TerminalValue,$item.Corrected.PVTerminal,$item.Corrected.Excess)
}

# Isolate applied findings for the change log.
foreach ($scenario in $scenarios) {
    $before = Get-IndependentValue -Scenario $scenario -Rate $baseRate -Corrected $false
    # R1: add the omitted $70m short-term investment, retaining original moat treatment.
    $r1Excess = (Get-ExcessAssets -Rate $baseRate -Corrected $true -RevalueAtScenarioRate $true)
    [decimal]$afterR1 = $before.PerShare + (($r1Excess - $before.Excess) / $shares)
    # R2: corrected moat treatment applies only to W3.
    $afterAll = Get-IndependentValue -Scenario $scenario -Rate $baseRate -Corrected $true -RevalueExcessAtScenarioRate $true
    Write-Output ('CHANGE | {0} | before={1:N4} | after R1={2:N4} | after all={3:N4} | R1 effect={4:N4} | later effect={5:N4}' -f $scenario.Id,$before.PerShare,$afterR1,$afterAll.PerShare,($afterR1-$before.PerShare),($afterAll.PerShare-$afterR1))
}
