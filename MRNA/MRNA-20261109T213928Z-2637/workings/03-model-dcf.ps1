$ErrorActionPreference = 'Stop'

# Moderna outcome DCF. Monetary amounts are USD billions unless stated otherwise.
# Decimal arithmetic is used throughout. Discount factors are built iteratively.

$known = [decimal]1.10 * [decimal]1.10
if ($known -ne [decimal]1.21) { throw "Decimal arithmetic check failed: $known" }

$ValuationDate = [datetime]'2026-11-09'
$Treasury10Y = [decimal]0.0488
$ImpliedERP = [decimal]0.0420
$R = $Treasury10Y + $ImpliedERP
$SharesMM = [decimal]442.620975
$ExcessAssets = [decimal]5.976
$Debt = [decimal]3.549
$BookEquity = [decimal]6.837
$InvestedCapital0 = $Debt + $BookEquity - $ExcessAssets
$L = $Debt / $InvestedCapital0
$OperatingCash0 = [decimal]2.000
$NWC0 = [decimal]0.145
$FixedOperatingAssets0 = $InvestedCapital0 - $OperatingCash0 - $NWC0
$TermDebt0 = [decimal]0.591
$Convert0 = [decimal]2.958
$TermRate = [decimal]0.0923
$TaxRate = [decimal]0.21
$ForeignTaxFloor = [decimal]0.005
$FederalNOL0 = [decimal]4.100

function D([string]$s) { return [decimal]$s }
function DA([string]$s) { return @($s.Split(',') | ForEach-Object { [decimal]$_.Trim() }) }

function New-Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal[]]$Covid, [decimal[]]$RSV, [decimal[]]$Flu,
        [decimal[]]$Intismeran, [decimal[]]$Alternative, [decimal[]]$Other,
        [decimal[]]$CostRatio, [decimal[]]$RD, [decimal[]]$SGA,
        [decimal[]]$DA, [decimal[]]$Capex, [decimal[]]$OtherReinvestment,
        [decimal[]]$SBC, [decimal]$NWCRatio, [decimal]$TerminalGrowth,
        [int]$DistressPeriod, [int[]]$Melanoma, [int[]]$SecondTumor,
        [int[]]$AltApproval, [int[]]$AltRecurring, [int[]]$VaccineFranchises,
        [int[]]$ExternalFunding
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; Covid=$Covid; RSV=$RSV; Flu=$Flu
        Intismeran=$Intismeran; Alternative=$Alternative; Other=$Other
        CostRatio=$CostRatio; RD=$RD; SGA=$SGA; DA=$DA; Capex=$Capex
        OtherReinvestment=$OtherReinvestment; SBC=$SBC; NWCRatio=$NWCRatio
        TerminalGrowth=$TerminalGrowth; DistressPeriod=$DistressPeriod
        Melanoma=$Melanoma; SecondTumor=$SecondTumor; AltApproval=$AltApproval
        AltRecurring=$AltRecurring; VaccineFranchises=$VaccineFranchises
        ExternalFunding=$ExternalFunding
    }
}

$z10 = @(0,0,0,0,0,0,0,0,0,0)

$Outcomes = @(
    (New-Outcome -Id 'O1' -Name 'Broad oncology' -Probability (D '.30') `
      -Covid (DA '2.35,2.30,2.25,2.20,2.15,2.10,2.05,2.00,1.95,1.90') `
      -RSV (DA '.10,.14,.18,.21,.23,.25,.26,.27,.28,.29') `
      -Flu (DA '.25,.55,.80,1.00,1.20,1.35,1.45,1.55,1.62,1.68') `
      -Intismeran (DA '.25,1.00,2.20,3.00,4.00,5.40,6.70,7.80,8.45,8.80') `
      -Alternative (DA '.05,.10,.15,.25,.40,.55,.70,.85,1.00,1.10') `
      -Other (DA '.25,.30,.35,.40,.45,.50,.55,.60,.65,.70') `
      -CostRatio (DA '.40,.39,.38,.37,.36,.355,.35,.35,.35,.35') `
      -RD (DA '2.40,2.40,2.50,2.70,2.90,3.10,3.30,3.50,3.65,3.65') `
      -SGA (DA '.90,.95,1.05,1.15,1.25,1.40,1.55,1.70,1.85,1.85') `
      -DA (DA '.25,.24,.24,.25,.27,.30,.33,.36,.39,.42') `
      -Capex (DA '.25,.28,.35,.40,.45,.50,.55,.60,.64,.68') `
      -OtherReinvestment (DA '.15,.20,.20,.15,.10,.05,0,0,0,0') `
      -SBC (DA '.45,.43,.40,.38,.36,.34,.32,.30,.29,.28') -NWCRatio (D '.05') -TerminalGrowth (D '.03') `
      -DistressPeriod 0 -Melanoma @(1,1,1,1,1,1,1,1,1,1) -SecondTumor @(0,0,0,0,1,1,1,1,1,1) `
      -AltApproval $z10 -AltRecurring $z10 -VaccineFranchises @(5,5,5,5,5,5,5,5,5,5) `
      -ExternalFunding @(1,1,0,0,0,0,0,0,0,0))

    (New-Outcome -Id 'O2' -Name 'Melanoma franchise' -Probability (D '.36') `
      -Covid (DA '2.30,2.25,2.20,2.15,2.10,2.05,2.00,1.95,1.90,1.85') `
      -RSV (DA '.10,.13,.15,.16,.17,.18,.18,.18,.18,.18') `
      -Flu (DA '.25,.50,.70,.82,.92,1.00,1.08,1.12,1.15,1.18') `
      -Intismeran (DA '.20,.80,1.50,2.00,2.30,2.50,2.60,2.65,2.70,2.75') `
      -Alternative (DA '0,0,0,0,0,0,0,0,0,0') `
      -Other (DA '.25,.28,.30,.32,.34,.36,.38,.40,.42,.48') `
      -CostRatio (DA '.40,.39,.38,.37,.36,.355,.35,.35,.35,.35') `
      -RD (DA '2.35,2.25,2.15,2.10,2.05,2.05,2.05,2.07,2.08,2.10') `
      -SGA (DA '.88,.85,.84,.87,.92,.98,1.03,1.07,1.10,1.14') `
      -DA (DA '.25,.24,.23,.23,.24,.25,.26,.27,.28,.30') `
      -Capex (DA '.22,.24,.27,.30,.32,.34,.35,.36,.37,.38') `
      -OtherReinvestment (DA '.10,.12,.10,.08,.05,0,0,0,0,0') `
      -SBC (DA '.44,.42,.39,.36,.34,.32,.30,.29,.28,.28') -NWCRatio (D '.05') -TerminalGrowth (D '.03') `
      -DistressPeriod 0 -Melanoma @(1,1,1,1,1,1,1,1,1,1) -SecondTumor $z10 `
      -AltApproval $z10 -AltRecurring $z10 -VaccineFranchises @(5,5,5,5,5,5,5,5,5,5) `
      -ExternalFunding @(1,1,0,0,0,0,0,0,0,0))

    (New-Outcome -Id 'O3' -Name 'Alternative therapy' -Probability (D '.06') `
      -Covid (DA '2.30,2.25,2.20,2.15,2.10,2.05,2.00,1.95,1.90,1.85') `
      -RSV (DA '.10,.13,.15,.16,.17,.17,.18,.18,.18,.18') `
      -Flu (DA '.25,.50,.70,.82,.92,1.00,1.08,1.12,1.16,1.20') `
      -Intismeran (DA '0,0,0,0,0,0,0,0,0,0') `
      -Alternative (DA '.05,.15,.40,1.00,1.80,2.60,3.30,3.80,4.10,4.25') `
      -Other (DA '.25,.27,.30,.32,.34,.36,.38,.40,.42,.44') `
      -CostRatio (DA '.42,.40,.38,.37,.36,.35,.34,.34,.34,.34') `
      -RD (DA '2.40,2.30,2.20,2.15,2.20,2.25,2.30,2.35,2.42,2.50') `
      -SGA (DA '.90,.86,.85,.88,.95,1.02,1.08,1.14,1.21,1.28') `
      -DA (DA '.25,.24,.24,.25,.27,.29,.31,.33,.34,.35') `
      -Capex (DA '.22,.25,.30,.35,.38,.40,.42,.44,.45,.46') `
      -OtherReinvestment (DA '.12,.15,.15,.12,.08,.05,0,0,0,0') `
      -SBC (DA '.45,.43,.40,.38,.36,.34,.32,.31,.30,.30') -NWCRatio (D '.06') -TerminalGrowth (D '.03') `
      -DistressPeriod 0 -Melanoma $z10 -SecondTumor $z10 `
      -AltApproval @(0,0,0,1,1,1,1,1,1,1) -AltRecurring @(0,0,0,0,1,1,1,1,1,1) `
      -VaccineFranchises @(5,5,5,5,5,5,5,5,5,5) -ExternalFunding @(1,1,1,0,0,0,0,0,0,0))

    (New-Outcome -Id 'O4' -Name 'Seasonal self-funding' -Probability (D '.13') `
      -Covid (DA '2.35,2.30,2.25,2.20,2.15,2.10,2.05,2.00,1.95,1.90') `
      -RSV (DA '.10,.13,.15,.17,.18,.19,.20,.21,.22,.23') `
      -Flu (DA '.25,.55,.80,1.00,1.20,1.35,1.50,1.65,1.78,1.90') `
      -Intismeran (DA '0,0,0,0,0,0,0,0,0,0') `
      -Alternative (DA '0,0,0,0,0,0,0,0,0,0') `
      -Other (DA '.30,.32,.35,.38,.42,.46,.50,.54,.58,.62') `
      -CostRatio (DA '.42,.40,.39,.38,.37,.36,.35,.35,.35,.35') `
      -RD (DA '2.30,2.05,1.85,1.65,1.55,1.55,1.56,1.57,1.58,1.60') `
      -SGA (DA '.85,.78,.72,.68,.68,.70,.73,.76,.79,.82') `
      -DA (DA '.25,.24,.23,.22,.22,.21,.21,.21,.21,.21') `
      -Capex (DA '.20,.20,.21,.22,.23,.24,.25,.26,.27,.28') `
      -OtherReinvestment (DA '.05,.05,.03,0,0,0,0,0,0,0') `
      -SBC (DA '.42,.40,.37,.34,.31,.29,.27,.26,.25,.25') -NWCRatio (D '.03') -TerminalGrowth (D '.03') `
      -DistressPeriod 0 -Melanoma $z10 -SecondTumor $z10 -AltApproval $z10 -AltRecurring $z10 `
      -VaccineFranchises @(5,5,5,5,5,5,5,5,5,5) -ExternalFunding @(1,1,1,0,0,0,0,0,0,0))

    (New-Outcome -Id 'O5' -Name 'Controlled runoff' -Probability (D '.12') `
      -Covid (DA '2.20,2.00,1.80,1.60,1.45,1.30,1.20,1.16,1.12,1.08') `
      -RSV (DA '.08,.07,.06,.05,.05,.04,.04,.04,.04,.04') `
      -Flu (DA '.15,.25,.32,.38,.42,.45,.45,.46,.47,.48') `
      -Intismeran (DA '0,0,0,0,0,0,0,0,0,0') `
      -Alternative (DA '0,0,0,0,0,0,0,0,0,0') `
      -Other (DA '.25,.25,.24,.23,.22,.21,.20,.20,.20,.20') `
      -CostRatio (DA '.48,.47,.46,.45,.44,.43,.42,.42,.42,.42') `
      -RD (DA '2.20,1.80,1.45,1.15,.95,.82,.74,.70,.68,.66') `
      -SGA (DA '.80,.68,.58,.50,.44,.42,.40,.39,.38,.38') `
      -DA (DA '.24,.23,.21,.19,.17,.16,.15,.14,.13,.12') `
      -Capex (DA '.12,.11,.10,.09,.08,.08,.08,.08,.08,.08') `
      -OtherReinvestment (DA '0,0,0,0,0,0,0,0,0,0') `
      -SBC (DA '.38,.34,.30,.27,.24,.22,.20,.18,.17,.16') -NWCRatio (D '.02') -TerminalGrowth (D '-.02') `
      -DistressPeriod 0 -Melanoma $z10 -SecondTumor $z10 -AltApproval $z10 -AltRecurring $z10 `
      -VaccineFranchises @(5,5,5,5,5,5,5,5,5,5) -ExternalFunding @(1,1,1,1,1,1,1,1,1,1))

    (New-Outcome -Id 'O6' -Name 'Financial distress' -Probability (D '.03') `
      -Covid (DA '2.20,1.90,1.55,1.18,0,0,0,0,0,0') `
      -RSV (DA '.08,.06,.05,.04,0,0,0,0,0,0') `
      -Flu (DA '.12,.14,.15,.16,0,0,0,0,0,0') `
      -Intismeran (DA '0,0,0,0,0,0,0,0,0,0') `
      -Alternative (DA '0,0,0,0,0,0,0,0,0,0') `
      -Other (DA '.25,.20,.15,.12,0,0,0,0,0,0') `
      -CostRatio (DA '.50,.50,.52,.55,0,0,0,0,0,0') `
      -RD (DA '2.40,2.20,1.90,1.60,0,0,0,0,0,0') `
      -SGA (DA '.90,.85,.75,.65,0,0,0,0,0,0') `
      -DA (DA '.25,.23,.20,.18,0,0,0,0,0,0') `
      -Capex (DA '.15,.12,.10,.08,0,0,0,0,0,0') `
      -OtherReinvestment (DA '.10,.05,0,0,0,0,0,0,0,0') `
      -SBC (DA '.40,.35,.30,.25,0,0,0,0,0,0') -NWCRatio (D '.04') -TerminalGrowth (D '0') `
      -DistressPeriod 4 -Melanoma $z10 -SecondTumor $z10 -AltApproval $z10 -AltRecurring $z10 `
      -VaccineFranchises @(5,5,5,5,0,0,0,0,0,0) -ExternalFunding @(1,1,1,1,1,1,1,1,1,1))
)

function Run-Outcome {
    param([pscustomobject]$O, [decimal]$Rate=$R, [decimal]$BorrowShare=$L, [switch]$HoldPreFade)

    $rows = [System.Collections.Generic.List[object]]::new()
    $nwcPrev = $NWC0
    $fixedPrev = $FixedOperatingAssets0
    $icPrev = $InvestedCapital0
    $termDebt = $TermDebt0
    $convert = $Convert0
    $nol = $FederalNOL0
    $df = [decimal]1
    $pv = [decimal]0
    $positiveStreak = 0
    $conversion = [decimal]0

    for ($i=0; $i -lt 10; $i++) {
        $p = $i + 1
        $end = $ValuationDate.AddYears($p).ToString('yyyy-MM-dd')
        if ($O.DistressPeriod -gt 0 -and $p -gt $O.DistressPeriod) {
            $df *= ([decimal]1+$Rate)
            $rows.Add([pscustomobject]@{
                ID=$O.Id; P=$p; End=$end; Covid=0; RSV=0; Flu=0; INT=0; Alt=0; Other=0; Revenue=0
                COGS=0; RD=0; SGA=0; EBIT=0; Interest=0; Pretax=0; Tax=0; NetIncome=0; SBC=0
                DA=0; Capex=0; WCInv=0; OtherReinv=0; NetInvestment=0; NetBorrowing=0; FCFE=0; PVFCFE=0
                OpCash=0; NWC=0; FixedAssets=0; InvestedCapital=0; Debt=0; OwnerCapital=0; NOL=$nol
                Distress=1; Melanoma=0; SecondTumor=0; AltApproval=0; AltRecurring=0; TwoYearPositive=0
                VaccineFranchises=0; ExternalFunding=1; AssignmentPass=1
            })
            continue
        }
        $revenue = $O.Covid[$i]+$O.RSV[$i]+$O.Flu[$i]+$O.Intismeran[$i]+$O.Alternative[$i]+$O.Other[$i]

        if ($HoldPreFade -and $i -ge 6 -and $O.DistressPeriod -eq 0) {
            $rev6 = $O.Covid[5]+$O.RSV[5]+$O.Flu[5]+$O.Intismeran[5]+$O.Alternative[5]+$O.Other[5]
            $costRatio = $O.CostRatio[5]
            $rd = $revenue * ($O.RD[5]/$rev6)
            $sga = $revenue * ($O.SGA[5]/$rev6)
            $da = $revenue * ($O.DA[5]/$rev6)
            $capex = $revenue * ($O.Capex[5]/$rev6)
            $otherReinv = $revenue * ($O.OtherReinvestment[5]/$rev6)
            $sbc = $revenue * ($O.SBC[5]/$rev6)
        } else {
            $costRatio = $O.CostRatio[$i]
            $rd = $O.RD[$i]
            $sga = $O.SGA[$i]
            $da = $O.DA[$i]
            $capex = $O.Capex[$i]
            $otherReinv = $O.OtherReinvestment[$i]
            $sbc = $O.SBC[$i]
        }
        $cost = $revenue*$costRatio
        $ebit = $revenue-$cost-$rd-$sga
        $interest = $termDebt*$TermRate
        $pretax = $ebit-$interest
        $foreignTax = $revenue*$ForeignTaxFloor
        $federalTax = [decimal]0
        if ($pretax -gt 0) {
            $maxUse = $pretax*[decimal]0.80
            $use = if ($nol -lt $maxUse) { $nol } else { $maxUse }
            $federalTax = ($pretax-$use)*$TaxRate
            $nol -= $use
        } else {
            $nol += -$pretax
        }
        $tax = $foreignTax+$federalTax
        $netIncome = $pretax-$tax

        $nwc = $revenue*$O.NWCRatio
        $wcInvestment = $nwc-$nwcPrev
        $netInvestment = $capex-$da+$wcInvestment+$otherReinv
        $netBorrowing = $BorrowShare*$netInvestment
        if (($termDebt+$netBorrowing) -lt 0) { $netBorrowing = -$termDebt }
        $fcfe = $netIncome+$da-$capex-$wcInvestment-$otherReinv+$netBorrowing

        $fixed = $fixedPrev+$capex-$da+$otherReinv
        $ic = $OperatingCash0+$nwc+$fixed
        $termDebtEnd = $termDebt+$netBorrowing
        $conversion = if ($p -eq 6) { $convert } else { [decimal]0 }
        $convertEnd = $convert-$conversion
        $debtEnd = $termDebtEnd+$convertEnd
        $ownerCapital = $ic-$debtEnd

        $df *= ([decimal]1+$Rate)
        $pvFcfe = $fcfe/$df
        $pv += $pvFcfe

        if ($fcfe -gt 0) { $positiveStreak++ } else { $positiveStreak=0 }
        $distress = if ($O.DistressPeriod -gt 0 -and $p -ge $O.DistressPeriod) {1} else {0}
        $twoYearPositive = if ($positiveStreak -ge 2) {1} else {0}
        $assignmentPass = switch ($O.Id) {
            'O1' { if ($O.Melanoma[$i] -eq 1 -and $O.SecondTumor[$i] -eq 1) {1}else{0} }
            'O2' { if ($p -ge 8 -and $O.Melanoma[$i] -eq 1 -and $O.SecondTumor[$i] -eq 0) {1}else{0} }
            'O3' { if ($p -ge 8 -and $O.AltApproval[$i] -eq 1 -and $O.AltRecurring[$i] -eq 1) {1}else{0} }
            'O4' { if ($p -ge 8 -and $twoYearPositive -eq 1 -and $O.VaccineFranchises[$i] -ge 3 -and $O.ExternalFunding[$i] -eq 0) {1}else{0} }
            'O5' { if ($p -ge 8 -and $distress -eq 0) {1}else{0} }
            'O6' { if ($distress -eq 1) {1}else{0} }
        }

        $rows.Add([pscustomobject]@{
            ID=$O.Id; P=$p; End=$end; Covid=$O.Covid[$i]; RSV=$O.RSV[$i]; Flu=$O.Flu[$i]
            INT=$O.Intismeran[$i]; Alt=$O.Alternative[$i]; Other=$O.Other[$i]; Revenue=$revenue
            COGS=$cost; RD=$rd; SGA=$sga; EBIT=$ebit; Interest=$interest; Pretax=$pretax
            Tax=$tax; NetIncome=$netIncome; SBC=$sbc; DA=$da; Capex=$capex
            WCInv=$wcInvestment; OtherReinv=$otherReinv; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; FCFE=$fcfe; PVFCFE=$pvFcfe; OpCash=$OperatingCash0
            NWC=$nwc; FixedAssets=$fixed; InvestedCapital=$ic; Debt=$debtEnd
            OwnerCapital=$ownerCapital; NOL=$nol; Distress=$distress; Melanoma=$O.Melanoma[$i]
            SecondTumor=$O.SecondTumor[$i]; AltApproval=$O.AltApproval[$i]
            AltRecurring=$O.AltRecurring[$i]; TwoYearPositive=$twoYearPositive
            VaccineFranchises=$O.VaccineFranchises[$i]; ExternalFunding=$O.ExternalFunding[$i]
            AssignmentPass=$assignmentPass
        })
        $nwcPrev=$nwc; $fixedPrev=$fixed; $icPrev=$ic; $termDebt=$termDebtEnd; $convert=$convertEnd
        if ($O.DistressPeriod -gt 0 -and $p -eq $O.DistressPeriod) {
            $termDebt=[decimal]0; $convert=[decimal]0
        }
    }

    $terminal = $null
    if ($O.DistressPeriod -eq 0) {
        $last = $rows[9]
        $g = $O.TerminalGrowth
        $revenue11 = $last.Revenue*([decimal]1+$g)
        $margin10 = $last.EBIT/$last.Revenue
        $ebit11 = $revenue11*$margin10
        $nopat10 = $last.EBIT*([decimal]1-$TaxRate)
        $nopat11 = $ebit11*([decimal]1-$TaxRate)
        $netInvestment11 = if ($g -eq 0) {[decimal]0} else {$nopat10*$g/$Rate}
        $wcInvestment11 = $O.NWCRatio*($revenue11-$last.Revenue)
        $da11 = $last.DA*([decimal]1+$g)
        $capex11 = $da11+$netInvestment11-$wcInvestment11
        $otherReinv11 = [decimal]0
        if ($capex11 -lt 0) {
            $capex11=[decimal]0
            $otherReinv11=$netInvestment11-$wcInvestment11+$da11
        }
        $netBorrowing11=$BorrowShare*$netInvestment11
        $interest11=$termDebt*$TermRate
        $netIncome11=($ebit11-$interest11)*([decimal]1-$TaxRate)
        $fcfe11=$netIncome11+$da11-$capex11-$wcInvestment11-$otherReinv11+$netBorrowing11
        $tv=$fcfe11/($Rate-$g)
        $pvTv=$tv/$df
        $pv += $pvTv
        $reinvestmentRate=if($nopat10 -ne 0){$netInvestment11/$nopat10}else{[decimal]0}
        $ronic=if($reinvestmentRate -ne 0){$g/$reinvestmentRate}else{[decimal]0}
        $ic11=$last.InvestedCapital+$netInvestment11
        $balanceRonic=if($netInvestment11 -ne 0){($nopat11-$nopat10)/$netInvestment11}else{[decimal]0}
        $terminal=[pscustomobject]@{
            Revenue=$revenue11; EBITMargin=$margin10; EBIT=$ebit11; NOPAT=$nopat11
            DA=$da11; Capex=$capex11; WCInv=$wcInvestment11; OtherReinv=$otherReinv11
            NetInvestment=$netInvestment11; ReinvestmentRate=$reinvestmentRate; RONIC=$ronic
            BalanceRONIC=$balanceRonic; InvestedCapital=$ic11; NetBorrowing=$netBorrowing11
            Interest=$interest11; NetIncome=$netIncome11; FCFE=$fcfe11; TV=$tv; PVTV=$pvTv
        }
    }
    $unflooredEquity=$pv+$ExcessAssets
    $equity=if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }
    $perShare=$equity*1000/$SharesMM
    [pscustomobject]@{
        Outcome=$O; Rows=$rows; Terminal=$terminal; PVOperating=$pv
        UnflooredEquity=$unflooredEquity; Equity=$equity; PerShare=$perShare
    }
}

$Results = @{}
foreach($o in $Outcomes){ $Results[$o.Id]=Run-Outcome -O $o }

$ProbabilitySum=($Outcomes | Measure-Object -Property Probability -Sum).Sum
if ([math]::Abs([double]($ProbabilitySum-[decimal]1)) -gt 1e-9) { throw "Probability sum $ProbabilitySum" }
$ValidationRows=0
foreach($o in $Outcomes){
    foreach($x in $Results[$o.Id].Rows){
        $revenueCheck=$x.Covid+$x.RSV+$x.Flu+$x.INT+$x.Alt+$x.Other
        $bridgeCheck=$x.NetIncome+$x.DA-$x.Capex-$x.WCInv-$x.OtherReinv+$x.NetBorrowing
        $balanceCheck=$x.OpCash+$x.NWC+$x.FixedAssets
        $d1=$x.Revenue-$revenueCheck; if($d1 -lt 0){$d1=-$d1}
        $d2=$x.FCFE-$bridgeCheck; if($d2 -lt 0){$d2=-$d2}
        $d3=$x.InvestedCapital-$balanceCheck; if($d3 -lt 0){$d3=-$d3}
        if($d1 -gt [decimal]0.000000001 -or $d2 -gt [decimal]0.000000001 -or $d3 -gt [decimal]0.000000001){
            throw "Validation failed $($o.Id) P$($x.P): revenue=$d1 bridge=$d2 balance=$d3"
        }
        $ValidationRows++
    }
}

$Summary=[System.Collections.Generic.List[object]]::new()
foreach($o in $Outcomes){
    $base=$Results[$o.Id]
    $zero=Run-Outcome -O $o -BorrowShare ([decimal]0)
    $low=Run-Outcome -O $o -Rate ($R-[decimal]0.01)
    $high=Run-Outcome -O $o -Rate ($R+[decimal]0.01)
    $prefade=Run-Outcome -O $o -HoldPreFade
    $Summary.Add([pscustomobject]@{
        ID=$o.Id; Name=$o.Name; Probability=$o.Probability; PerShare=$base.PerShare
        ZeroBorrowPerShare=$zero.PerShare; RateMinus100bp=$low.PerShare
        RatePlus100bp=$high.PerShare; PreFadeRatios=$prefade.PerShare
        UnflooredEquity=$base.UnflooredEquity; PVOperating=$base.PVOperating
    })
}
$WeightedPerShare=[decimal]0
foreach($s in $Summary){$WeightedPerShare += $s.Probability*$s.PerShare}

"DECIMAL_TEST=$known"
"CONSTANTS Treasury=$Treasury10Y ERP=$ImpliedERP r=$R SharesMM=$SharesMM ExcessAssets=$ExcessAssets IC0=$InvestedCapital0 L=$L"
"PROBABILITY_SUM=$ProbabilitySum WEIGHTED_PER_SHARE=$WeightedPerShare"
"VALIDATION_ROWS=$ValidationRows REVENUE_BRIDGE_BALANCE=PASS"
"SUMMARY"
$Summary | ConvertTo-Csv -NoTypeInformation
foreach($o in $Outcomes){
    "SCHEDULE $($o.Id) $($o.Name)"
    $Results[$o.Id].Rows | ConvertTo-Csv -NoTypeInformation
    "TERMINAL $($o.Id)"
    if($null -ne $Results[$o.Id].Terminal){$Results[$o.Id].Terminal | ConvertTo-Csv -NoTypeInformation}else{"NO_TERMINAL_DISTRESS"}
}
