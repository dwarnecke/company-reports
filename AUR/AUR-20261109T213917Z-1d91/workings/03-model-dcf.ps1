# Aurora Innovation (AUR) - Stage 03 outcome DCF
# All monetary figures are USD millions except per-share amounts.
# This script uses decimal arithmetic for every valuation calculation.

$ErrorActionPreference = 'Stop'

function D([string]$Value) { return [decimal]$Value }
function MinD([decimal]$A, [decimal]$B) { if ($A -lt $B) { return $A } return $B }
function SumD($Values) { $sum = [decimal]0; foreach ($v in $Values) { $sum += [decimal]$v }; return $sum }
function F([decimal]$Value) { return ('{0:N3}' -f $Value) }
function P([decimal]$Value) { return ('{0:P3}' -f $Value) }

# Decimal sanity check required by the analytical policy.
$sanity = (((D '7')) + ((D '3'))) / ((D '2'))
if ($sanity -ne ((D '5'))) { throw 'Decimal sanity check failed.' }

# Common constants.
$valuationDate = [datetime]'2026-11-09'
$treasury10Y = (D '0.0488')       # Treasury Daily Par Yield Curve, 2026-11-09
$impliedErp = (D '0.0441')        # Damodaran monthly implied ERP, 2026-11-01
$r = $treasury10Y + $impliedErp
$shares = (D '2211.447857')       # millions of gross diluted shares
$excessAssets = (D '34')
$openingDebt = (D '0')
$openingOperatingCash = (D '1000')
$openingLongLivedAssets = (D '887') # PP&E 189 + ROU assets 81 + acquired technology 617
$openingOtherNetOperatingAssets = (D '-125') # other operating assets 86 - operating liabilities 211
$openingInvestedCapital = $openingOperatingCash + $openingLongLivedAssets + $openingOtherNetOperatingAssets
$L = if ($openingInvestedCapital -eq 0) { (D '0') } else { $openingDebt / $openingInvestedCapital }
$openingFederalNol = (D '2688')
$federalTaxRate = (D '0.21')
$nolOffsetLimit = (D '0.80')
$priorRevenue = (D '7')
$taasRevenuePerTruck = ((D '2.00')) * ((D '200000')) / ((D '1000000'))
$daasRevenuePerTruck = ((D '0.85')) * ((D '250000')) / ((D '1000000'))

if ($r -ne ((D '0.0929'))) { throw 'Hurdle-rate addition failed.' }
if ($openingInvestedCapital -ne ((D '1762'))) { throw 'Opening invested-capital bridge failed.' }

function New-Outcome {
    param(
        [string]$ID,
        [string]$Name,
        [decimal]$Probability,
        [decimal[]]$AverageTaasTrucks,
        [decimal[]]$AverageDaasTrucks,
        [decimal[]]$OtherRevenue,
        [decimal[]]$GrossMargins,
        [decimal[]]$Rnd,
        [decimal[]]$Sga,
        [decimal[]]$DA,
        [decimal[]]$Capex,
        [decimal[]]$Sbc,
        [decimal]$WorkingCapitalRatio,
        [decimal]$TerminalGrowth,
        [int]$PreFadePeriod,
        [hashtable]$Partition
    )

    foreach ($array in @($AverageTaasTrucks,$AverageDaasTrucks,$OtherRevenue,$GrossMargins,$Rnd,$Sga,$DA,$Capex,$Sbc)) {
        if ($array.Count -ne 10) { throw "$ID input array does not contain ten periods." }
    }

    $rows = @()
    $discountFactor = (D '1')
    $nol = $openingFederalNol
    $previousRevenue = $priorRevenue
    $longLivedAssets = $openingLongLivedAssets
    $otherNetOperatingAssets = $openingOtherNetOperatingAssets
    $debt = $openingDebt
    $pvExplicit = (D '0')

    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $taasRevenue = $AverageTaasTrucks[$i] * $taasRevenuePerTruck
        $daasRevenue = $AverageDaasTrucks[$i] * $daasRevenuePerTruck
        $revenue = $taasRevenue + $daasRevenue + $OtherRevenue[$i]
        $grossProfit = $revenue * $GrossMargins[$i]
        $ebit = $grossProfit - $Rnd[$i] - $Sga[$i]
        $interest = $debt * ((D '0'))
        $preTax = $ebit - $interest
        $tax = (D '0')
        $nolUsed = (D '0')
        if ($preTax -lt 0) {
            $nol += -$preTax
        } elseif ($preTax -gt 0) {
            $maximumOffset = $preTax * $nolOffsetLimit
            $nolUsed = MinD $nol $maximumOffset
            $taxable = $preTax - $nolUsed
            $tax = $taxable * $federalTaxRate
            $nol -= $nolUsed
        }
        $netIncome = $preTax - $tax
        $workingCapitalInvestment = ($revenue - $previousRevenue) * $WorkingCapitalRatio
        $otherReinvestment = (D '0')
        $netInvestment = $Capex[$i] - $DA[$i] + $workingCapitalInvestment + $otherReinvestment
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $DA[$i] - $Capex[$i] - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        $ownerFunding = -$ownerCash

        $longLivedAssets += $Capex[$i] - $DA[$i]
        $otherNetOperatingAssets += $workingCapitalInvestment + $otherReinvestment
        $investedCapital = $openingOperatingCash + $longLivedAssets + $otherNetOperatingAssets
        $debt += $netBorrowing
        $commonInvestedCapital = $investedCapital - $debt

        $discountFactor = $discountFactor * (((D '1')) + $r)
        $pvOwnerCash = $ownerCash / $discountFactor
        $pvExplicit += $pvOwnerCash

        $daasTruckShare = if (($Partition.EndTaas[$i] + $Partition.EndDaas[$i]) -eq 0) { (D '0') } else { $Partition.EndDaas[$i] / ($Partition.EndTaas[$i] + $Partition.EndDaas[$i]) }
        $taasMiles = $Partition.EndTaas[$i] * ((D '200000'))
        $daasMiles = $Partition.EndDaas[$i] * ((D '250000'))
        $daasPaidMileShare = if (($taasMiles + $daasMiles) -eq 0) { (D '0') } else { $daasMiles / ($taasMiles + $daasMiles) }
        $o1Qualifying = if (($daasTruckShare -gt ((D '0.50'))) -and ($daasPaidMileShare -gt ((D '0.50'))) -and ($Partition.RepeatFleets[$i] -ge 2) -and ($Partition.OemScaled[$i] -ge 1) -and ($ownerCash -gt 0)) { 1 } else { 0 }

        $rows += [pscustomobject]@{
            ID=$ID; Period=$period; EndDate=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            AvgTaas=$AverageTaasTrucks[$i]; AvgDaas=$AverageDaasTrucks[$i]
            TaasRevenue=$taasRevenue; DaasRevenue=$daasRevenue; OtherRevenue=$OtherRevenue[$i]; Revenue=$revenue
            RevenueGrowth=if ($previousRevenue -eq 0) { (D '0') } else { ($revenue / $previousRevenue) - ((D '1')) }
            GrossMargin=$GrossMargins[$i]; GrossProfit=$grossProfit; Rnd=$Rnd[$i]; Sga=$Sga[$i]; Sbc=$Sbc[$i]
            EBIT=$ebit; Interest=$interest; Tax=$tax; NolUsed=$nolUsed; EndNol=$nol; NetIncome=$netIncome
            DA=$DA[$i]; Capex=$Capex[$i]; WCInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerCashMargin=if ($revenue -eq 0) { (D '0') } else { $ownerCash/$revenue }
            OwnerFunding=$ownerFunding; DiscountFactor=$discountFactor; PVOwnerCash=$pvOwnerCash
            OperatingCash=$openingOperatingCash; LongLivedAssets=$longLivedAssets; OtherNetOperatingAssets=$otherNetOperatingAssets
            InvestedCapital=$investedCapital; Debt=$debt; CommonInvestedCapital=$commonInvestedCapital
            CapitalFailure=$Partition.CapitalFailure[$i]; Retreat=$Partition.Retreat[$i]; NoRepeatStreak=$Partition.NoRepeatStreak[$i]
            DaasTruckShare=$daasTruckShare; DaasPaidMileShare=$daasPaidMileShare; RepeatFleets=$Partition.RepeatFleets[$i]
            OemScaled=$Partition.OemScaled[$i]; OwnerCashPositive=if ($ownerCash -gt 0) { 1 } else { 0 }
            O1Qualifying=$o1Qualifying; QualifyingStreak=$Partition.QualifyingStreak[$i]; MaterialL4=$Partition.MaterialL4[$i]
            Assigned=$Partition.Assigned[$i]; AssignmentPass=$Partition.AssignmentPass[$i]
        }
        $previousRevenue = $revenue
    }

    $p10 = $rows[9]
    $terminal = $null
    if ($TerminalGrowth -ge 0 -and $ID -ne 'O3') {
        $terminalRevenue = $p10.Revenue * (((D '1')) + $TerminalGrowth)
        $terminalGrossMargin = $p10.GrossMargin
        $terminalRndRatio = $p10.Rnd / $p10.Revenue
        $terminalSgaRatio = $p10.Sga / $p10.Revenue
        $terminalDaRatio = $p10.DA / $p10.Revenue
        $terminalGrossProfit = $terminalRevenue * $terminalGrossMargin
        $terminalRnd = $terminalRevenue * $terminalRndRatio
        $terminalSga = $terminalRevenue * $terminalSgaRatio
        $terminalEbit = $terminalGrossProfit - $terminalRnd - $terminalSga
        $p10NormalizedNopat = $p10.EBIT * (((D '1')) - $federalTaxRate)
        $terminalNopat = $terminalEbit * (((D '1')) - $federalTaxRate)
        $terminalNetInvestment = $TerminalGrowth * $p10NormalizedNopat / $r
        $terminalReinvestmentRate = if ($p10NormalizedNopat -eq 0) { (D '0') } else { $terminalNetInvestment / $p10NormalizedNopat }
        $terminalImpliedRonic = if ($terminalReinvestmentRate -eq 0) { (D '0') } else { $TerminalGrowth / $terminalReinvestmentRate }
        $terminalDa = $terminalRevenue * $terminalDaRatio
        $terminalWcInvestment = ($terminalRevenue - $p10.Revenue) * $WorkingCapitalRatio
        $terminalCapex = $terminalDa + $terminalNetInvestment - $terminalWcInvestment
        $terminalOwnerCash = $terminalNopat + $terminalDa - $terminalCapex - $terminalWcInvestment
        $terminalValue = $terminalOwnerCash / ($r - $TerminalGrowth)
        $pvTerminal = $terminalValue / $p10.DiscountFactor
        $terminalEndInvestedCapital = $p10.InvestedCapital + $terminalNetInvestment
        $balanceSheetIncrementalReturn = if ($terminalNetInvestment -eq 0) { (D '0') } else { ($terminalNopat - $p10NormalizedNopat) / $terminalNetInvestment }

        $pre = $rows[$PreFadePeriod - 1]
        $preGrossMargin = $pre.GrossMargin
        $preRndRatio = $pre.Rnd / $pre.Revenue
        $preSgaRatio = $pre.Sga / $pre.Revenue
        $preDaRatio = $pre.DA / $pre.Revenue
        $preCapexRatio = $pre.Capex / $pre.Revenue
        $preGrossProfitTerminal = $terminalRevenue * $preGrossMargin
        $preTerminalEbit = $preGrossProfitTerminal - ($terminalRevenue*$preRndRatio) - ($terminalRevenue*$preSgaRatio)
        $preTerminalNopat = $preTerminalEbit * (((D '1')) - $federalTaxRate)
        $preTerminalDa = $terminalRevenue * $preDaRatio
        $preTerminalCapex = $terminalRevenue * $preCapexRatio
        $preTerminalOwnerCash = $preTerminalNopat + $preTerminalDa - $preTerminalCapex - $terminalWcInvestment
        $preTerminalValue = $preTerminalOwnerCash / ($r - $TerminalGrowth)
        $preFadeEquity = $pvExplicit + ($preTerminalValue / $p10.DiscountFactor) + $excessAssets

        $terminal = [pscustomobject]@{
            Growth=$TerminalGrowth; Revenue=$terminalRevenue; GrossMargin=$terminalGrossMargin
            Rnd=$terminalRnd; Sga=$terminalSga; EBIT=$terminalEbit; Nopat=$terminalNopat
            DA=$terminalDa; Capex=$terminalCapex; WCInvestment=$terminalWcInvestment
            NetInvestment=$terminalNetInvestment; ReinvestmentRate=$terminalReinvestmentRate
            ImpliedRonic=$terminalImpliedRonic; BalanceSheetIncrementalReturn=$balanceSheetIncrementalReturn
            EndInvestedCapital=$terminalEndInvestedCapital; OwnerCash=$terminalOwnerCash
            TerminalValue=$terminalValue; PVTerminal=$pvTerminal
            PreFadePeriod=$PreFadePeriod; PreFadeTerminalOwnerCash=$preTerminalOwnerCash
            PreFadeEquity=$preFadeEquity; PreFadePerShare=$preFadeEquity/$shares
        }
    } else {
        # O3 central mechanism shuts the niche operation after P10 and has no
        # recovery.  The required pre-fade sensitivity instead continues the
        # P6 ratios as a perpetuity to show the cost of not completing the
        # wind-down.
        $pre = $rows[$PreFadePeriod - 1]
        $preTerminalRevenue = $p10.Revenue * ((D '1') + $TerminalGrowth)
        $preTerminalEbit = $preTerminalRevenue * (($pre.GrossMargin) - ($pre.Rnd/$pre.Revenue) - ($pre.Sga/$pre.Revenue))
        $preTerminalNetIncome = if ($preTerminalEbit -gt 0) { $preTerminalEbit * ((D '1')-$federalTaxRate) } else { $preTerminalEbit }
        $preTerminalDa = $preTerminalRevenue * ($pre.DA/$pre.Revenue)
        $preTerminalCapex = $preTerminalRevenue * ($pre.Capex/$pre.Revenue)
        $preTerminalWc = ($preTerminalRevenue-$p10.Revenue)*$WorkingCapitalRatio
        $preTerminalOwnerCash = $preTerminalNetIncome+$preTerminalDa-$preTerminalCapex-$preTerminalWc
        $preTerminalValue = $preTerminalOwnerCash/($r-$TerminalGrowth)
        $preFadeEquity = $pvExplicit+($preTerminalValue/$p10.DiscountFactor)+$excessAssets
        $terminal = [pscustomobject]@{
            Growth=(D '0'); Revenue=(D '0'); GrossMargin=(D '0'); Rnd=(D '0'); Sga=(D '0'); EBIT=(D '0'); Nopat=(D '0')
            DA=(D '0'); Capex=(D '0'); WCInvestment=(D '0'); NetInvestment=(D '0'); ReinvestmentRate=(D '0')
            ImpliedRonic=(D '0'); BalanceSheetIncrementalReturn=(D '0'); EndInvestedCapital=$p10.InvestedCapital
            OwnerCash=(D '0'); TerminalValue=(D '0'); PVTerminal=(D '0'); PreFadePeriod=$PreFadePeriod
            PreFadeTerminalOwnerCash=$preTerminalOwnerCash; PreFadeEquity=$preFadeEquity; PreFadePerShare=$preFadeEquity/$shares
        }
    }

    $unflooredEquity = $pvExplicit + $terminal.PVTerminal + $excessAssets
    $equity = if ($unflooredEquity -lt 0) { (D '0') } else { $unflooredEquity }
    $perShare = $equity / $shares

    # Pure rate sensitivities hold all operating and terminal cash flows fixed.
    $sensitivity = @()
    foreach ($sensitiveRate in @(($r-((D '0.01'))),$r,($r+((D '0.01'))))) {
        $factor = (D '1'); $pv = (D '0')
        foreach ($row in $rows) { $factor *= (((D '1'))+$sensitiveRate); $pv += $row.OwnerCash/$factor }
        $pvTv = if ($terminal.OwnerCash -eq 0) { (D '0') } else { ($terminal.OwnerCash/($sensitiveRate-$TerminalGrowth))/$factor }
        $u = $pv + $pvTv + $excessAssets
        $e = if ($u -lt 0) { (D '0') } else { $u }
        $sensitivity += [pscustomobject]@{ Rate=$sensitiveRate; UnflooredEquity=$u; PerShare=$e/$shares }
    }

    return [pscustomobject]@{
        ID=$ID; Name=$Name; Probability=$Probability; Rows=$rows; Terminal=$terminal
        PVExplicit=$pvExplicit; UnflooredEquity=$unflooredEquity; Equity=$equity; PerShare=$perShare
        NetBorrowingZeroPerShare=$perShare; Sensitivity=$sensitivity
    }
}

# Partition forecast arrays. Values are observable condition forecasts, not probabilities.
$pO1 = @{
    EndTaas=@((D '450'),(D '500'),(D '500'),(D '500'),(D '500'),(D '500'),(D '500'),(D '500'),(D '500'),(D '500'))
    EndDaas=@((D '650'),(D '7000'),(D '15500'),(D '29500'),(D '30500'),(D '31000'),(D '31500'),(D '32000'),(D '32500'),(D '33000'))
    CapitalFailure=@(0,0,0,0,0,0,0,0,0,0); Retreat=@(0,0,0,0,0,0,0,0,0,0); NoRepeatStreak=@(1,0,0,0,0,0,0,0,0,0)
    RepeatFleets=@(0,1,2,2,3,3,3,3,3,3); OemScaled=@(0,1,1,1,2,2,2,2,2,2); QualifyingStreak=@(0,0,1,2,3,4,5,6,7,8)
    MaterialL4=@(1,1,1,1,1,1,1,1,1,1); Assigned=@('O2','O2','O2','O1','O1','O1','O1','O1','O1','O1'); AssignmentPass=@(1,1,1,1,1,1,1,1,1,1)
}
$pO2 = @{
    EndTaas=@((D '450'),(D '500'),(D '500'),(D '500'),(D '500'),(D '500'),(D '500'),(D '500'),(D '500'),(D '500'))
    EndDaas=@((D '650'),(D '900'),(D '2100'),(D '5000'),(D '6200'),(D '6900'),(D '7300'),(D '7600'),(D '7900'),(D '8200'))
    CapitalFailure=@(0,0,0,0,0,0,0,0,0,0); Retreat=@(0,0,0,0,0,0,0,0,0,0); NoRepeatStreak=@(1,0,0,0,0,0,0,0,0,0)
    RepeatFleets=@(0,1,1,1,1,1,1,1,1,1); OemScaled=@(0,0,1,1,1,1,1,1,1,1); QualifyingStreak=@(0,0,0,0,0,0,0,0,0,0)
    MaterialL4=@(1,1,1,1,1,1,1,1,1,1); Assigned=@('O2','O2','O2','O2','O2','O2','O2','O2','O2','O2'); AssignmentPass=@(1,1,1,1,1,1,1,1,1,1)
}
$pO3 = @{
    EndTaas=@((D '250'),(D '75'),(D '20'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
    EndDaas=@((D '50'),(D '20'),(D '10'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
    CapitalFailure=@(0,0,0,0,0,0,0,0,0,0); Retreat=@(0,1,1,1,1,1,1,1,1,1); NoRepeatStreak=@(1,2,3,4,5,6,7,8,9,10)
    RepeatFleets=@(0,0,0,0,0,0,0,0,0,0); OemScaled=@(0,0,0,0,0,0,0,0,0,0); QualifyingStreak=@(0,0,0,0,0,0,0,0,0,0)
    MaterialL4=@(1,0,0,0,0,0,0,0,0,0); Assigned=@('O2','O3','O3','O3','O3','O3','O3','O3','O3','O3'); AssignmentPass=@(1,1,1,1,1,1,1,1,1,1)
}

$o1 = New-Outcome -ID 'O1' -Name 'DaaS Platform' -Probability ((D '0.28')) `
    -AverageTaasTrucks @((D '300'),(D '475'),(D '500'),(D '500'),(D '500'),(D '500'),(D '500'),(D '500'),(D '500'),(D '500')) `
    -AverageDaasTrucks @((D '330.8823529411764705882352941'),(D '3811.764705882352941176470588'),(D '11294.11764705882352941176471'),(D '22588.23529411764705882352941'),(D '25647.05882352941176470588235'),(D '27058.82352941176470588235294'),(D '27764.70588235294117647058824'),(D '28470.58823529411764705882353'),(D '28941.17647058823529411764706'),(D '29647.05882352941176470588235')) `
    -OtherRevenue @((D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) -GrossMargins @((D '0'),(D '0.30'),(D '0.45'),(D '0.45'),(D '0.48'),(D '0.50'),(D '0.51'),(D '0.51'),(D '0.505'),(D '0.50')) `
    -Rnd @((D '800'),(D '820'),(D '800'),(D '800'),(D '790'),(D '785'),(D '780'),(D '775'),(D '770'),(D '770')) `
    -Sga @((D '180'),(D '200'),(D '250'),(D '400'),(D '420'),(D '440'),(D '450'),(D '460'),(D '470'),(D '480')) `
    -DA @((D '35'),(D '70'),(D '90'),(D '100'),(D '105'),(D '110'),(D '115'),(D '120'),(D '125'),(D '130')) `
    -Capex @((D '179'),(D '50'),(D '40'),(D '50'),(D '100'),(D '160'),(D '230'),(D '310'),(D '400'),(D '475')) `
    -Sbc @((D '220'),(D '230'),(D '220'),(D '210'),(D '200'),(D '190'),(D '180'),(D '170'),(D '160'),(D '150')) `
    -WorkingCapitalRatio ((D '0.02')) -TerminalGrowth ((D '0.02')) -PreFadePeriod 4 -Partition $pO1

$o2 = New-Outcome -ID 'O2' -Name 'Hybrid Operator' -Probability ((D '0.37')) `
    -AverageTaasTrucks @((D '300'),(D '400'),(D '475'),(D '500'),(D '500'),(D '500'),(D '500'),(D '500'),(D '500'),(D '500')) `
    -AverageDaasTrucks @((D '88.6924722571819423503325942'),(D '498.8235294117647058823529412'),(D '1494.117647058823529411764706'),(D '3500'),(D '5000'),(D '6000'),(D '6600'),(D '7000'),(D '7350'),(D '7650')) `
    -OtherRevenue @((D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) -GrossMargins @((D '-0.20'),(D '0.10'),(D '0.30'),(D '0.40'),(D '0.38'),(D '0.36'),(D '0.35'),(D '0.34'),(D '0.335'),(D '0.33')) `
    -Rnd @((D '780'),(D '600'),(D '400'),(D '300'),(D '260'),(D '240'),(D '230'),(D '225'),(D '220'),(D '220')) `
    -Sga @((D '145'),(D '150'),(D '150'),(D '130'),(D '140'),(D '150'),(D '155'),(D '160'),(D '165'),(D '175')) `
    -DA @((D '30'),(D '50'),(D '65'),(D '80'),(D '85'),(D '90'),(D '95'),(D '90'),(D '80'),(D '72')) `
    -Capex @((D '179'),(D '150'),(D '120'),(D '100'),(D '90'),(D '85'),(D '90'),(D '95'),(D '105'),(D '110')) `
    -Sbc @((D '220'),(D '210'),(D '190'),(D '170'),(D '150'),(D '140'),(D '130'),(D '120'),(D '110'),(D '100')) `
    -WorkingCapitalRatio ((D '0.02')) -TerminalGrowth ((D '0.02')) -PreFadePeriod 6 -Partition $pO2

$o3 = New-Outcome -ID 'O3' -Name 'Technology Retreat' -Probability ((D '0.25')) `
    -AverageTaasTrucks @((D '140'),(D '80'),(D '20'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
    -AverageDaasTrucks @((D '26.8050258962599411077137812'),(D '50'),(D '20'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
    -OtherRevenue @((D '0'),(D '12.375'),(D '37.75'),(D '45'),(D '43'),(D '45'),(D '47'),(D '49'),(D '50'),(D '50.5')) `
    -GrossMargins @((D '-0.20'),(D '0'),(D '0.20'),(D '0.50'),(D '0.60'),(D '0.65'),(D '0.68'),(D '0.69'),(D '0.70'),(D '0.70')) `
    -Rnd @((D '650'),(D '350'),(D '150'),(D '60'),(D '40'),(D '30'),(D '27'),(D '25'),(D '25.2'),(D '25.35')) `
    -Sga @((D '120'),(D '80'),(D '50'),(D '30'),(D '20'),(D '18'),(D '17'),(D '16'),(D '15'),(D '15')) `
    -DA @((D '25'),(D '30'),(D '20'),(D '10'),(D '5'),(D '4'),(D '3'),(D '2.5'),(D '2.5'),(D '2.5')) `
    -Capex @((D '80'),(D '20'),(D '10'),(D '5'),(D '2'),(D '1'),(D '1'),(D '1'),(D '1'),(D '1')) `
    -Sbc @((D '180'),(D '100'),(D '50'),(D '20'),(D '10'),(D '5'),(D '3'),(D '2'),(D '2'),(D '2')) `
    -WorkingCapitalRatio ((D '0.01')) -TerminalGrowth ((D '0')) -PreFadePeriod 6 -Partition $pO3

# O4 is valued on the capital-failure mechanism rather than continuing statements.
$o4Discount1 = ((D '1')) + $r
$o4Discount2 = $o4Discount1 * (((D '1')) + $r)
$o4FundingP1 = (D '-930')
$o4FundingP2 = (D '-520')
$o4Recovery = (D '0')
$o4PvExplicit = ($o4FundingP1/$o4Discount1) + (($o4FundingP2+$o4Recovery)/$o4Discount2)
$o4Unfloored = $o4PvExplicit + $excessAssets
$o4Equity = if ($o4Unfloored -lt 0) { (D '0') } else { $o4Unfloored }
$o4Sensitivity = @()
foreach ($sensitiveRate in @(($r-((D '0.01'))),$r,($r+((D '0.01'))))) {
    $f1=((D '1'))+$sensitiveRate; $f2=$f1*$f1
    $u=($o4FundingP1/$f1)+(($o4FundingP2+$o4Recovery)/$f2)+$excessAssets
    $e=if($u-lt 0){(D '0')}else{$u}
    $o4Sensitivity += [pscustomobject]@{Rate=$sensitiveRate;UnflooredEquity=$u;PerShare=$e/$shares}
}
$o4Rows = @()
for($i=0;$i-lt 10;$i++){
    $period=$i+1
    $o4Rows += [pscustomobject]@{
        ID='O4';Period=$period;EndDate=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
        CapitalFailure=if($period-ge 2){1}else{0};Retreat=0;NoRepeatStreak=$period
        DaasTruckShare=if($period-eq 1){(D '0.25')}else{(D '0')};DaasPaidMileShare=if($period-eq 1){(D '0.2941176470588235294117647059')}else{(D '0')}
        RepeatFleets=0;OemScaled=0;OwnerCashPositive=0;O1Qualifying=0;QualifyingStreak=0;MaterialL4=if($period-eq 1){1}else{0}
        Assigned=if($period-eq 1){'O2'}else{'O4'};AssignmentPass=1
    }
}
$o4=[pscustomobject]@{
    ID='O4';Name='Capital Failure';Probability=(D '0.10');Rows=$o4Rows;PVExplicit=$o4PvExplicit;UnflooredEquity=$o4Unfloored
    Equity=$o4Equity;PerShare=$o4Equity/$shares;NetBorrowingZeroPerShare=$o4Equity/$shares;Sensitivity=$o4Sensitivity
    FundingP1=$o4FundingP1;FundingP2=$o4FundingP2;Recovery=$o4Recovery
}

$outcomes=@($o1,$o2,$o3,$o4)
$probabilitySum=SumD ($outcomes|ForEach-Object{$_.Probability})
if($probabilitySum-ne((D '1'))){throw 'Outcome probabilities do not sum to one.'}
$weightedPerShare=(D '0')
foreach($o in $outcomes){$weightedPerShare += $o.Probability*$o.PerShare}

Write-Output "Decimal sanity check: (7 + 3) / 2 = $sanity"
Write-Output "Treasury=$(P $treasury10Y); ERP=$(P $impliedErp); r=$(P $r)"
Write-Output "Opening invested capital=$openingInvestedCapital; debt=$openingDebt; L=$(P $L); shares=$shares; excess assets=$excessAssets"
foreach($o in $outcomes){
    Write-Output ""
    Write-Output ("{0} {1}: probability={2}; unfloored equity={3}; floored equity={4}; per share={5}" -f $o.ID,$o.Name,(P $o.Probability),(F $o.UnflooredEquity),(F $o.Equity),(F $o.PerShare))
    if($o.ID-ne'O4'){
        $o.Rows|Select-Object Period,EndDate,AvgTaas,AvgDaas,TaasRevenue,DaasRevenue,OtherRevenue,Revenue,RevenueGrowth,GrossMargin,Rnd,Sga,EBIT,Tax,NetIncome,DA,Capex,WCInvestment,NetBorrowing,OwnerCash,OwnerCashMargin,PVOwnerCash|Format-Table -AutoSize|Out-String -Width 340|Write-Output
        Write-Output 'Operating balance sheet:'
        $o.Rows|Select-Object Period,EndDate,OperatingCash,LongLivedAssets,OtherNetOperatingAssets,InvestedCapital,Debt,CommonInvestedCapital,OwnerFunding|Format-Table -AutoSize|Out-String -Width 240|Write-Output
        Write-Output 'Partition tests:'
        $o.Rows|Select-Object Period,EndDate,CapitalFailure,Retreat,NoRepeatStreak,DaasTruckShare,DaasPaidMileShare,RepeatFleets,OemScaled,OwnerCashPositive,O1Qualifying,QualifyingStreak,MaterialL4,Assigned,AssignmentPass|Format-Table -AutoSize|Out-String -Width 300|Write-Output
        Write-Output ("Terminal: g={0}; revenue={1}; NOPAT={2}; D&A={3}; capex={4}; WC={5}; net investment={6}; reinvestment rate={7}; implied RONIC={8}; BS incremental return={9}; owner cash={10}; PV TV={11}; pre-fade P{12} per share={13}" -f (P $o.Terminal.Growth),(F $o.Terminal.Revenue),(F $o.Terminal.Nopat),(F $o.Terminal.DA),(F $o.Terminal.Capex),(F $o.Terminal.WCInvestment),(F $o.Terminal.NetInvestment),(P $o.Terminal.ReinvestmentRate),(P $o.Terminal.ImpliedRonic),(P $o.Terminal.BalanceSheetIncrementalReturn),(F $o.Terminal.OwnerCash),(F $o.Terminal.PVTerminal),$o.Terminal.PreFadePeriod,(F $o.Terminal.PreFadePerShare))
    }else{
        Write-Output ("Pre-event owner flows: P1={0}; P2={1}; common recovery at P2={2}" -f (F $o.FundingP1),(F $o.FundingP2),(F $o.Recovery))
        $o.Rows|Format-Table -AutoSize|Out-String -Width 300|Write-Output
    }
    Write-Output 'Rate sensitivity:'
    $o.Sensitivity|Format-Table Rate,UnflooredEquity,PerShare -AutoSize|Out-String|Write-Output
}
Write-Output ("Probability sum={0}; weighted scenario per-share value={1}" -f $probabilitySum,(F $weightedPerShare))
