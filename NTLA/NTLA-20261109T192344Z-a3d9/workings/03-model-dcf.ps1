$ErrorActionPreference = 'Stop'

# NTLA Stage 03 model. All money amounts are USD millions unless stated.
# Decimal arithmetic test required by the common analytical policy.
$decimalTest = [decimal]'0.10' + [decimal]'0.20'
if ($decimalTest -ne [decimal]'0.30') { throw "Decimal arithmetic test failed" }

$valuationDate = [datetime]'2026-11-09'
$treasury10Y = [decimal]'0.0486'       # 2026-11-06 Daily Treasury Par Yield Curve
$impliedERP = [decimal]'0.0441'       # 2026-11-01 Damodaran trailing 12-month adjusted payout
$r = $treasury10Y + $impliedERP
$g = [decimal]'0.0250'
$shares = [decimal]'146.656668'
$grossExcessAssets = [decimal]'426.304'
$stubDays = [decimal]40
$q3AnnualOperatingLoss = [decimal]'489.300'
$stubBurn = $q3AnnualOperatingLoss * $stubDays / [decimal]365
$excessAssets = $grossExcessAssets - $stubBurn

$openingDebt = [decimal]'73.731'
$openingOperatingAssets = [decimal]'476.256'
$openingOperatingLiabilities = [decimal]'215.740'
$openingInvestedCapital = $openingOperatingAssets - $openingOperatingLiabilities
$L = $openingDebt / $openingInvestedCapital
$openingWC = [decimal]'-27.087'
$openingPPE = [decimal]'13.919'
$operatingCash = [decimal]'200.000'

$outcomeDefinitions = @(
    [pscustomobject]@{ ID='O1'; Name='Dual franchise';   Probability=[decimal]'0.16'; HAE='Broad'; Nex=$true;  Platform=$false; Runoff=$false; Distress=$false }
    [pscustomobject]@{ ID='O2'; Name='HAE franchise';    Probability=[decimal]'0.40'; HAE='Broad'; Nex=$false; Platform=$false; Runoff=$false; Distress=$false }
    [pscustomobject]@{ ID='O3'; Name='ATTR rescue';      Probability=[decimal]'0.08'; HAE='None';  Nex=$true;  Platform=$false; Runoff=$false; Distress=$false }
    [pscustomobject]@{ ID='O4'; Name='Niche HAE';        Probability=[decimal]'0.18'; HAE='Niche'; Nex=$false; Platform=$false; Runoff=$false; Distress=$false }
    [pscustomobject]@{ ID='O5'; Name='Platform renewal'; Probability=[decimal]'0.05'; HAE='None';  Nex=$false; Platform=$true;  Runoff=$false; Distress=$false }
    [pscustomobject]@{ ID='O6'; Name='Asset runoff';     Probability=[decimal]'0.07'; HAE='None';  Nex=$false; Platform=$false; Runoff=$true;  Distress=$false }
    [pscustomobject]@{ ID='O7'; Name='Capital break';    Probability=[decimal]'0.06'; HAE='None';  Nex=$false; Platform=$false; Runoff=$false; Distress=$true  }
)

$probabilitySum = [decimal]0
foreach ($d in $outcomeDefinitions) { $probabilitySum += $d.Probability }
if ($probabilitySum -ne [decimal]1) { throw "Outcome probabilities do not sum to one: $probabilitySum" }

function DecArray([string[]]$values) {
    $result = @()
    foreach ($value in $values) { $result += [decimal]$value }
    return ,$result
}

$collabStandard = DecArray @('35','30','25','20','15','10','5','0','0','0')
$collabRunoff = DecArray @('30','20','10','5','0','0','0','0','0','0')
$platformRevenue = DecArray @('35','40','55','80','120','170','230','300','380','390')
$haeBroadTreatments = DecArray @('100','400','650','750','700','600','520','480','470','475')
$haeNicheTreatments = DecArray @('20','45','65','75','75','75','76','77','78','79')
$nexTreatments = DecArray @('0','0','0','100','400','850','1250','1450','1500','1510')

$rndByOutcome = @{
    O1 = DecArray @('330','340','350','360','370','380','390','450','500','550')
    O2 = DecArray @('300','280','250','220','200','190','185','200','220','240')
    O3 = DecArray @('330','350','370','390','410','420','420','420','500','580')
    O4 = DecArray @('200','150','110','80','60','50','37','30','25','20')
    O5 = DecArray @('280','260','250','240','230','220','210','205','200','195')
    O6 = DecArray @('220','160','100','60','30','10','0','0','0','0')
    O7 = DecArray @('260','180','0','0','0','0','0','0','0','0')
}
$sgaRunoff = DecArray @('110','90','70','50','35','20','0','0','0','0')
$sgaDistress = DecArray @('120','90','0','0','0','0','0','0','0','0')

function Get-Price([decimal]$start, [decimal]$growth, [int]$period, [int]$launchPeriod) {
    if ($period -lt $launchPeriod) { return [decimal]0 }
    $price = $start
    if ($period -gt $launchPeriod) {
        foreach ($unused in ($launchPeriod + 1)..$period) { $price *= ([decimal]1 + $growth) }
    }
    return $price
}

function Get-DiscountFactors([decimal]$rate) {
    $factors = @()
    $compound = [decimal]1
    foreach ($period in 1..10) {
        $compound *= ([decimal]1 + $rate)
        $factors += ([decimal]1 / $compound)
    }
    return ,$factors
}

function Build-Scenario($definition) {
    $rows = @()
    $debt = $openingDebt
    $investedCapital = $openingInvestedCapital
    $ppe = $openingPPE
    $priorWC = $openingWC
    $post2017NOL = [decimal]'1634.4'
    $pre2018NOL = [decimal]'36.9'
    $cumHaeDirect = [decimal]0

    foreach ($period in 1..10) {
        $endDate = $valuationDate.AddYears($period)
        $collab = if ($definition.Platform) { $platformRevenue[$period-1] } elseif ($definition.Runoff -or $definition.Distress) { $collabRunoff[$period-1] } else { $collabStandard[$period-1] }
        if ($definition.Distress -and $period -ge 3) { $collab = [decimal]0 }

        $haeRevenue = [decimal]0
        $haeCOGS = [decimal]0
        if ($definition.HAE -eq 'Broad') {
            $haePrice = Get-Price ([decimal]'1.750') ([decimal]'0.020') $period 1
            $haeRevenue = $haeBroadTreatments[$period-1] * $haePrice
            $haeCOGS = $haeRevenue * [decimal]'0.15'
        } elseif ($definition.HAE -eq 'Niche') {
            $haePrice = Get-Price ([decimal]'1.400') ([decimal]'0.010') $period 1
            $haeRevenue = $haeNicheTreatments[$period-1] * $haePrice
            $haeCOGS = $haeRevenue * [decimal]'0.20'
        }

        $nexGrossSales = [decimal]0
        $nexRevenue = [decimal]0
        $nexCOGS = [decimal]0
        if ($definition.Nex) {
            $nexPrice = Get-Price ([decimal]'1.500') ([decimal]'0.015') $period 4
            $nexGrossSales = $nexTreatments[$period-1] * $nexPrice
            $nexRevenue = $nexGrossSales * [decimal]'0.75'
            $nexCOGS = $nexRevenue * [decimal]'0.20'
        }

        $revenue = $collab + $haeRevenue + $nexRevenue
        $cogs = $haeCOGS + $nexCOGS
        if ($definition.Platform) { $cogs = $revenue * [decimal]'0.05' }

        $rnd = $rndByOutcome[$definition.ID][$period-1]
        if ($definition.ID -eq 'O1') { $sga = [decimal]180 + ([decimal]'0.12' * ($haeRevenue + $nexRevenue)) }
        elseif ($definition.ID -eq 'O2') { $sga = [decimal]120 + ([decimal]'0.15' * $haeRevenue) }
        elseif ($definition.ID -eq 'O3') { $sga = [decimal]180 + ([decimal]'0.15' * $nexRevenue) }
        elseif ($definition.ID -eq 'O4') { $sga = [decimal]45 + ([decimal]'0.15' * $haeRevenue) }
        elseif ($definition.ID -eq 'O5') { $sga = [decimal]80 + ([decimal]'0.10' * $revenue) }
        elseif ($definition.ID -eq 'O6') { $sga = $sgaRunoff[$period-1] }
        else { $sga = $sgaDistress[$period-1] }

        $ebit = $revenue - $cogs - $rnd - $sga
        $operatingMargin = if ($revenue -ne [decimal]0) { $ebit / $revenue } else { [decimal]0 }

        if ($definition.Distress -and $period -ge 3) {
            $da = [decimal]0
            $capex = [decimal]0
        } elseif ($definition.Runoff -or $definition.Distress) {
            if ($period -le 2) {
                $da = [decimal]8 - ([decimal]$period * [decimal]'0.5')
                $capex = [decimal]2
            } else {
                $da = if ($period -le 6) { [decimal]7 - ([decimal]($period-2) * [decimal]'1.4') } else { [decimal]0 }
                if ($da -lt [decimal]0) { $da = [decimal]0 }
                $capex = if ($period -le 4) { [decimal]1 } else { [decimal]0 }
            }
        } else {
            $da = [decimal]8 + ([decimal]'0.010' * $revenue)
            $capex = [decimal]6 + ([decimal]'0.012' * $revenue)
        }
        # A runoff schedule cannot depreciate PPE below zero.
        if (($ppe + $capex - $da) -lt [decimal]0) { $da = $ppe + $capex }

        $wcRatio = if ($definition.Platform) { [decimal]'0.02' } elseif ($definition.Runoff -or $definition.Distress) { [decimal]0 } else { [decimal]'0.05' }
        $wcBalance = $revenue * $wcRatio
        $wcInvestment = $wcBalance - $priorWC
        if ($definition.Distress -and $period -ge 3) { $wcInvestment = [decimal]0 }
        $otherReinvestment = [decimal]0
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = $L * $netInvestment

        $interestRate = [decimal]'0.111'
        # The P5 maturity is refinanced at the filed 11.1% effective cost; no lower
        # successful-product spread is assumed without lender evidence.
        $interest = if ($definition.Distress -and $period -ge 3) { [decimal]0 } else { $debt * $interestRate }
        $pretax = $ebit - $interest
        $tax = [decimal]0
        if ($pretax -gt [decimal]0) {
            $remainingPretax = $pretax
            $usePre = if ($pre2018NOL -lt $remainingPretax) { $pre2018NOL } else { $remainingPretax }
            $pre2018NOL -= $usePre
            $remainingPretax -= $usePre
            if ($remainingPretax -gt [decimal]0) {
                $maxPostUse = $remainingPretax * [decimal]'0.80'
                $usePost = if ($post2017NOL -lt $maxPostUse) { $post2017NOL } else { $maxPostUse }
                $post2017NOL -= $usePost
                $taxable = $remainingPretax - $usePost
                $tax = $taxable * [decimal]'0.21'
            }
        } else {
            $post2017NOL += -$pretax
        }
        $netIncome = $pretax - $tax
        if ($definition.Distress -and $period -ge 3) {
            $pretax = [decimal]0
            $tax = [decimal]0
            $netIncome = [decimal]0
            $netBorrowing = [decimal]0
            $netInvestment = [decimal]0
        }
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $ownerCashNoBorrow = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment

        # SBC is a memo component already expensed inside R&D and SG&A; it is never added back.
        $sbcRate = [decimal]'0.15' - ([decimal]($period-1) * [decimal]'0.007')
        if ($sbcRate -lt [decimal]'0.08') { $sbcRate = [decimal]'0.08' }
        $sbc = ($rnd + $sga) * $sbcRate

        $ppe += $capex - $da
        $investedCapital += $netInvestment
        $debt += $netBorrowing
        $priorWC = $wcBalance

        $haeDirect = [decimal]0
        if ($definition.HAE -eq 'Broad') {
            $haeDirect = $haeRevenue - $haeCOGS - ([decimal]60 + [decimal]'0.10' * $haeRevenue) - [decimal]30 - ([decimal]'0.05' * ($haeRevenue - $(if ($period -eq 1) { [decimal]0 } else { $rows[$period-2].HAERevenue }))) - ([decimal]'0.01' * $haeRevenue)
        } elseif ($definition.HAE -eq 'Niche') {
            $haeDirect = $haeRevenue - $haeCOGS - ([decimal]120 + [decimal]'0.20' * $haeRevenue) - [decimal]40 - ([decimal]'0.05' * ($haeRevenue - $(if ($period -eq 1) { [decimal]0 } else { $rows[$period-2].HAERevenue }))) - ([decimal]'0.01' * $haeRevenue)
        }
        $cumHaeDirect += $haeDirect
        $nexDirect = [decimal]0
        if ($definition.Nex) {
            $priorNex = if ($period -eq 1) { [decimal]0 } else { $rows[$period-2].NexRevenue }
            $nexDirect = $nexRevenue - $nexCOGS - ([decimal]150 + [decimal]'0.12' * $nexRevenue) - [decimal]80 - ([decimal]'0.05' * ($nexRevenue - $priorNex)) - ([decimal]'0.01' * $nexRevenue)
        }

        $haeLaunched = if ($definition.HAE -ne 'None') { 1 } else { 0 }
        $nexMarketed = if ($definition.Nex -and $period -ge 4) { 1 } else { 0 }
        $hPass = 0
        if ($definition.HAE -eq 'Broad' -and $period -ge 5 -and $rows.Count -ge 4) {
            if ($rows[3].HAEDirectOCF -gt [decimal]0 -and $haeDirect -gt [decimal]0 -and $cumHaeDirect -ge [decimal]0) { $hPass = 1 }
        }
        $nPass = 0
        if ($definition.Nex -and $period -ge 10 -and $rows.Count -ge 9) {
            if ($rows[8].NexDirectOCF -gt [decimal]0 -and $nexDirect -gt [decimal]0) { $nPass = 1 }
        }
        $aPass = if ($definition.ID -eq 'O4' -and $period -ge 1) { 1 } else { 0 }
        $rPass = if ($definition.ID -eq 'O5' -and $period -ge 7) { 1 } else { 0 }
        $dPass = if ($definition.ID -eq 'O7' -and $period -ge 3) { 1 } else { 0 }

        $rows += [pscustomobject]@{
            Period=$period; EndDate=$endDate; CollaborationRevenue=$collab; HAERevenue=$haeRevenue; NexGrossSales=$nexGrossSales; NexRevenue=$nexRevenue; Revenue=$revenue; COGS=$cogs; RnD=$rnd; SGA=$sga; SBCMemo=$sbc; EBIT=$ebit; OperatingMargin=$operatingMargin; Interest=$interest; Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex; WCBalance=$wcBalance; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerCashNoBorrow=$ownerCashNoBorrow; Debt=$debt; PPE=$ppe; InvestedCapital=$investedCapital; OperatingCash=$operatingCash; HAELaunched=$haeLaunched; HAEDirectOCF=$haeDirect; HAECumulativeOCF=$cumHaeDirect; HPass=$hPass; NexMarketed=$nexMarketed; NexDirectOCF=$nexDirect; NPass=$nPass; APass=$aPass; RPass=$rPass; DPass=$dPass
        }
    }

    $discountFactors = Get-DiscountFactors $r
    $pvOwnerCash = [decimal]0
    $pvOwnerCashNoBorrow = [decimal]0
    foreach ($row in $rows) {
        $pvOwnerCash += $row.OwnerCash * $discountFactors[$row.Period-1]
        $pvOwnerCashNoBorrow += $row.OwnerCashNoBorrow * $discountFactors[$row.Period-1]
    }

    $terminal = $null
    $terminalValue = [decimal]0
    $terminalValueNoBorrow = [decimal]0
    if (-not $definition.Runoff -and -not $definition.Distress -and $rows[9].EBIT -gt [decimal]0) {
        $p10 = $rows[9]
        $terminalRevenue = $p10.Revenue * ([decimal]1 + $g)
        $terminalEbitMargin = $p10.OperatingMargin
        $terminalEBIT = $terminalRevenue * $terminalEbitMargin
        $terminalTax = if ($terminalEBIT -gt [decimal]0) { $terminalEBIT * [decimal]'0.21' } else { [decimal]0 }
        $terminalNOPAT = $terminalEBIT - $terminalTax
        $terminalDA = $p10.DA / $p10.Revenue * $terminalRevenue
        $terminalCapex = $p10.Capex / $p10.Revenue * $terminalRevenue
        $terminalWC = $p10.WCBalance / $p10.Revenue * $terminalRevenue
        $terminalWCInvestment = $terminalWC - $p10.WCBalance
        $requiredReinvestment = $terminalNOPAT * $g / $r
        $terminalOtherReinvestment = $requiredReinvestment - ($terminalCapex - $terminalDA + $terminalWCInvestment)
        if ($terminalOtherReinvestment -lt [decimal]0) { $terminalOtherReinvestment = [decimal]0 }
        $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWCInvestment + $terminalOtherReinvestment
        $terminalNetBorrowing = $L * $terminalNetInvestment
        $terminalInterestRate = [decimal]'0.111'
        $terminalInterest = $p10.Debt * $terminalInterestRate
        $terminalPretax = $terminalEBIT - $terminalInterest
        $terminalIncomeTax = if ($terminalPretax -gt [decimal]0) { $terminalPretax * [decimal]'0.21' } else { [decimal]0 }
        $terminalNI = $terminalPretax - $terminalIncomeTax
        $terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWCInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
        $terminalOwnerCashNoBorrow = $terminalNI + $terminalDA - $terminalCapex - $terminalWCInvestment - $terminalOtherReinvestment
        $terminalValue = $terminalOwnerCash / ($r - $g)
        $terminalValueNoBorrow = $terminalOwnerCashNoBorrow / ($r - $g)
        $terminalEconomicIC = $terminalNOPAT / $r
        $reinvestmentRate = if ($terminalNOPAT -ne [decimal]0) { $terminalNetInvestment / $terminalNOPAT } else { [decimal]0 }
        $impliedRONIC = if ($reinvestmentRate -ne [decimal]0) { $g / $reinvestmentRate } else { [decimal]0 }
        $balanceSheetROC = if ($terminalEconomicIC -ne [decimal]0) { $terminalNOPAT / $terminalEconomicIC } else { [decimal]0 }
        $terminal = [pscustomobject]@{ Revenue=$terminalRevenue; EBITMargin=$terminalEbitMargin; NOPAT=$terminalNOPAT; DA=$terminalDA; Capex=$terminalCapex; WC=$terminalWC; WCInvestment=$terminalWCInvestment; OtherReinvestment=$terminalOtherReinvestment; NetInvestment=$terminalNetInvestment; NetBorrowing=$terminalNetBorrowing; NetIncome=$terminalNI; OwnerCash=$terminalOwnerCash; OwnerCashNoBorrow=$terminalOwnerCashNoBorrow; EconomicIC=$terminalEconomicIC; ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$impliedRONIC; BalanceSheetROC=$balanceSheetROC }
    }

    # Asset-runoff has no going-concern terminal value; remaining debt and the 7% exit fee are paid at P10.
    $runoffDebtSettlementPV = [decimal]0
    if ($definition.Runoff) { $runoffDebtSettlementPV = ($rows[9].Debt * [decimal]'1.07') * $discountFactors[9] }
    $pvTerminal = $terminalValue * $discountFactors[9]
    $pvTerminalNoBorrow = $terminalValueNoBorrow * $discountFactors[9]
    $assetAdd = if ($definition.Distress) { [decimal]0 } else { $excessAssets }
    $unflooredEquity = $pvOwnerCash + $pvTerminal + $assetAdd - $runoffDebtSettlementPV
    $unflooredEquityNoBorrow = $pvOwnerCashNoBorrow + $pvTerminalNoBorrow + $assetAdd - $runoffDebtSettlementPV
    $equity = if ($unflooredEquity -gt [decimal]0) { $unflooredEquity } else { [decimal]0 }
    $equityNoBorrow = if ($unflooredEquityNoBorrow -gt [decimal]0) { $unflooredEquityNoBorrow } else { [decimal]0 }

    # Pre-fade sensitivity: P7 operating margin is held into the terminal instead of P10's ratio.
    $preFadePerShare = [decimal]0
    if ($terminal -ne $null) {
        $preFadeMargin = $rows[6].OperatingMargin
        $preFadeEBIT = $terminal.Revenue * $preFadeMargin
        $preFadeNOPAT = if ($preFadeEBIT -gt [decimal]0) { $preFadeEBIT * [decimal]'0.79' } else { $preFadeEBIT }
        $preFadeDA = $rows[6].DA / $rows[6].Revenue * $terminal.Revenue
        $preFadeCapex = $rows[6].Capex / $rows[6].Revenue * $terminal.Revenue
        $preFadeWC = $rows[6].WCBalance / $rows[6].Revenue * $terminal.Revenue
        $preFadeWCInvestment = $preFadeWC - $rows[9].WCBalance
        $preFadeRequiredReinvestment = if ($preFadeNOPAT -gt [decimal]0) { $preFadeNOPAT * $g / $r } else { [decimal]0 }
        $preFadeOtherReinvestment = $preFadeRequiredReinvestment - ($preFadeCapex - $preFadeDA + $preFadeWCInvestment)
        if ($preFadeOtherReinvestment -lt [decimal]0) { $preFadeOtherReinvestment = [decimal]0 }
        $preFadeReinvestment = $preFadeCapex - $preFadeDA + $preFadeWCInvestment + $preFadeOtherReinvestment
        $preFadeInterest = $rows[9].Debt * [decimal]'0.111'
        $preFadePretax = $preFadeEBIT - $preFadeInterest
        $preFadeNI = if ($preFadePretax -gt [decimal]0) { $preFadePretax * [decimal]'0.79' } else { $preFadePretax }
        $preFadeOCF = $preFadeNI - $preFadeReinvestment * ([decimal]1 - $L)
        $preFadeTV = if ($preFadeOCF -gt [decimal]0) { $preFadeOCF / ($r - $g) } else { [decimal]0 }
        $preFadeEquity = $pvOwnerCash + $preFadeTV * $discountFactors[9] + $assetAdd
        if ($preFadeEquity -gt [decimal]0) { $preFadePerShare = $preFadeEquity / $shares }
    }

    $rateSensitivity = @()
    foreach ($sensitivityRate in @((($r - [decimal]'0.01')),$r,(($r + [decimal]'0.01')))) {
        $dfs = Get-DiscountFactors $sensitivityRate
        $pv = [decimal]0
        foreach ($row in $rows) { $pv += $row.OwnerCash * $dfs[$row.Period-1] }
        $tv = [decimal]0
        if ($terminal -ne $null -and $sensitivityRate -gt $g) { $tv = ($terminal.OwnerCash / ($sensitivityRate - $g)) * $dfs[9] }
        $eq = $pv + $tv + $assetAdd
        if ($definition.Runoff) { $eq -= ($rows[9].Debt * [decimal]'1.07') * $dfs[9] }
        if ($eq -lt [decimal]0) { $eq = [decimal]0 }
        $rateSensitivity += [pscustomobject]@{ Rate=$sensitivityRate; PerShare=$eq/$shares }
    }

    return [pscustomobject]@{ Definition=$definition; Rows=$rows; Terminal=$terminal; PVOwnerCash=$pvOwnerCash; PVTerminal=$pvTerminal; ExcessAssets=$assetAdd; RunoffDebtSettlementPV=$runoffDebtSettlementPV; UnflooredEquity=$unflooredEquity; Equity=$equity; PerShare=$equity/$shares; UnflooredPerShare=$unflooredEquity/$shares; PerShareNoBorrow=$equityNoBorrow/$shares; PreFadePerShare=$preFadePerShare; RateSensitivity=$rateSensitivity }
}

$scenarios = @()
foreach ($definition in $outcomeDefinitions) { $scenarios += Build-Scenario $definition }

$weightedPerShare = [decimal]0
foreach ($scenario in $scenarios) { $weightedPerShare += $scenario.Definition.Probability * $scenario.PerShare }

"Known decimal test: 0.10 + 0.20 = $decimalTest"
"Rate: Treasury $treasury10Y + ERP $impliedERP = $r"
"Stub burn: $stubBurn; valuation-date excess assets: $excessAssets"
"Invested capital: $openingOperatingAssets - $openingOperatingLiabilities = $openingInvestedCapital"
"L: $openingDebt / $openingInvestedCapital = $L"
"Probability sum: $probabilitySum"
""
foreach ($scenario in $scenarios) {
    "{0} {1}: probability={2}; per share={3:N4}; unfloored={4:N4}; no borrowing={5:N4}; pre-fade={6:N4}" -f $scenario.Definition.ID,$scenario.Definition.Name,$scenario.Definition.Probability,$scenario.PerShare,$scenario.UnflooredPerShare,$scenario.PerShareNoBorrow,$scenario.PreFadePerShare
    "Income schedule"
    $scenario.Rows | Select-Object Period,@{n='End';e={$_.EndDate.ToString('yyyy-MM-dd')}},CollaborationRevenue,HAERevenue,NexRevenue,Revenue,COGS,RnD,SGA,EBIT,OperatingMargin,Interest,Tax,NetIncome | Format-Table -AutoSize | Out-String
    "Owner cash and operating balance sheet"
    $scenario.Rows | Select-Object Period,DA,Capex,WCInvestment,OtherReinvestment,NetBorrowing,OwnerCash,OwnerCashNoBorrow,Debt,PPE,WCBalance,InvestedCapital,OperatingCash,SBCMemo | Format-Table -AutoSize | Out-String
    "Partition tests"
    $scenario.Rows | Select-Object Period,HAELaunched,HAEDirectOCF,HAECumulativeOCF,HPass,NexMarketed,NexDirectOCF,NPass,APass,RPass,DPass | Format-Table -AutoSize | Out-String
    if ($scenario.Terminal -ne $null) { "Terminal"; $scenario.Terminal | Format-List | Out-String }
    "Rate sensitivity"; $scenario.RateSensitivity | Format-Table -AutoSize | Out-String
}
"Weighted per-share scenario value: {0:N6}" -f $weightedPerShare
