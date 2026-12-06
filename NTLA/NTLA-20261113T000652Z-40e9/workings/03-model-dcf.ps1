Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# NTLA stage 03 model. All monetary amounts are USD millions except per-share values.
# Observation / valuation inputs
[decimal]$Treasury10Y = 0.0510
[decimal]$ImpliedERP = 0.0441
[decimal]$R = $Treasury10Y + $ImpliedERP
[decimal]$DebtRate = 0.111
[decimal]$Shares = 152.357158
[decimal]$ReportedExcessAssets = 426.304
[decimal]$StubDays = 43
[decimal]$QuarterDays = 92
[decimal]$Q3CFOUse = 85.430
[decimal]$Q3Capex = 0.888
[decimal]$StubCashUse = ($Q3CFOUse + $Q3Capex) * $StubDays / $QuarterDays
[decimal]$ExcessAssets = $ReportedExcessAssets - $StubCashUse

# September 30, 2026 operating balance sheet
[decimal]$BookEquity = 613.089
[decimal]$Debt0 = 73.731
[decimal]$InvestedCapital0 = $BookEquity + $Debt0 - $ReportedExcessAssets
[decimal]$L = $Debt0 / $InvestedCapital0
[decimal]$OperatingCash0 = 200.000
[decimal]$PPE0 = 13.919
[decimal]$NWC0 = 7.499 + 24.741 - 12.553 - 46.774
[decimal]$OtherOperatingCapital0 = $InvestedCapital0 - $OperatingCash0 - $PPE0 - $NWC0

# Calculation-engine test requested by the analytical policy: repeated decimal multiplication.
[decimal]$Known = 1
1..2 | ForEach-Object { $Known = $Known * ([decimal]1 + [decimal]0.10) }
if ($Known -ne [decimal]1.2100) { throw "Decimal test failed: $Known" }

$PeriodEnds = @(
    '2027-11-12','2028-11-12','2029-11-12','2030-11-12','2031-11-12',
    '2032-11-12','2033-11-12','2034-11-12','2035-11-12','2036-11-12'
)

function D([string]$x) { return [decimal]$x }
function MinD([decimal]$a,[decimal]$b) { if($a -lt $b){return $a}else{return $b} }

function New-Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal[]]$HaeVolume, [decimal]$HaePrice0, [decimal]$HaePriceGrowth,
        [decimal[]]$NexVolume, [decimal]$NexPrice0, [decimal]$NexPriceGrowth,
        [decimal[]]$CollabRevenue, [decimal[]]$EBIT,
        [decimal[]]$Capex, [decimal[]]$DA, [decimal[]]$SBC,
        [decimal]$HaeCogsRate, [decimal]$NexCogsRate, [decimal]$WCRatio,
        [decimal]$FinShare, [decimal]$DebtCap, [bool]$RepayAt5,
        [decimal]$TerminalGrowth, [int]$PreFadeYear, [bool]$HasTerminal,
        [int]$EventYear
    )
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        HaeVolume=$HaeVolume; HaePrice0=$HaePrice0; HaePriceGrowth=$HaePriceGrowth
        NexVolume=$NexVolume; NexPrice0=$NexPrice0; NexPriceGrowth=$NexPriceGrowth
        CollabRevenue=$CollabRevenue; EBIT=$EBIT; Capex=$Capex; DA=$DA; SBC=$SBC
        HaeCogsRate=$HaeCogsRate; NexCogsRate=$NexCogsRate; WCRatio=$WCRatio
        FinShare=$FinShare; DebtCap=$DebtCap; RepayAt5=$RepayAt5
        TerminalGrowth=$TerminalGrowth; PreFadeYear=$PreFadeYear
        HasTerminal=$HasTerminal; EventYear=$EventYear
    }
}

$Zero10 = 1..10 | ForEach-Object { [decimal]0 }
$BroadHAE = @('50','300','600','750','700','600','500','425','390','380') | ForEach-Object { D $_ }
$NicheHAE = @('5','40','100','160','190','150','100','70','60','59') | ForEach-Object { D $_ }
$DualNex = @('0','0','25','150','400','700','950','1100','1150','1150') | ForEach-Object { D $_ }
$RescueNex = @('0','0','0','50','250','550','800','950','1025','1050') | ForEach-Object { D $_ }

$Outcomes = @(
    (New-Outcome -Id 'O1' -Name 'Dual franchise' -Probability (D '0.20') `
      -HaeVolume $BroadHAE -HaePrice0 (D '2.25') -HaePriceGrowth (D '0.02') `
      -NexVolume $DualNex -NexPrice0 (D '1.75') -NexPriceGrowth (D '0.02') `
      -CollabRevenue (@('20','15','10','8','8','8','8','8','8','8')|%{D $_}) `
      -EBIT (@('-460','-250','-100','100','350','600','700','600','450','330')|%{D $_}) `
      -Capex (@('5','12','22','35','45','50','55','55','50','45')|%{D $_}) `
      -DA (@('7.692','8','10','14','20','28','35','42','46','47')|%{D $_}) `
      -SBC (@('55','55','60','70','80','90','100','105','105','100')|%{D $_}) `
      -HaeCogsRate (D '0.18') -NexCogsRate (D '0.25') -WCRatio (D '0.12') `
      -FinShare $L -DebtCap (D '400') -RepayAt5 $false -TerminalGrowth (D '0.015') `
      -PreFadeYear 7 -HasTerminal $true -EventYear 0),

    (New-Outcome -Id 'O2' -Name 'HAE franchise' -Probability (D '0.32') `
      -HaeVolume $BroadHAE -HaePrice0 (D '2.25') -HaePriceGrowth (D '0.02') `
      -NexVolume $Zero10 -NexPrice0 (D '1.75') -NexPriceGrowth (D '0.02') `
      -CollabRevenue (@('20','15','10','8','8','8','8','8','8','8')|%{D $_}) `
      -EBIT (@('-460','-250','-80','100','260','330','300','240','180','120')|%{D $_}) `
      -Capex (@('5','10','18','25','32','35','35','32','28','25')|%{D $_}) `
      -DA (@('7.692','8','9','11','15','20','24','27','28','27')|%{D $_}) `
      -SBC (@('55','50','50','55','60','65','65','60','55','50')|%{D $_}) `
      -HaeCogsRate (D '0.18') -NexCogsRate (D '0.25') -WCRatio (D '0.12') `
      -FinShare $L -DebtCap (D '400') -RepayAt5 $false -TerminalGrowth (D '0.005') `
      -PreFadeYear 7 -HasTerminal $true -EventYear 0),

    (New-Outcome -Id 'O3' -Name 'HAE niche' -Probability (D '0.20') `
      -HaeVolume $NicheHAE -HaePrice0 (D '2.00') -HaePriceGrowth (D '0.01') `
      -NexVolume $Zero10 -NexPrice0 (D '1.75') -NexPriceGrowth (D '0.02') `
      -CollabRevenue (@('20','15','10','8','8','8','8','8','8','8')|%{D $_}) `
      -EBIT (@('-420','-300','-200','-100','-30','0','8','8','6','5')|%{D $_}) `
      -Capex (@('5','6','8','10','12','12','10','8','7','6')|%{D $_}) `
      -DA (@('7.692','7','7','8','9','10','10','9','8','7')|%{D $_}) `
      -SBC (@('50','40','35','30','25','20','15','12','10','8')|%{D $_}) `
      -HaeCogsRate (D '0.22') -NexCogsRate (D '0.25') -WCRatio (D '0.15') `
      -FinShare $L -DebtCap (D '150') -RepayAt5 $true -TerminalGrowth (D '0.0') `
      -PreFadeYear 7 -HasTerminal $true -EventYear 0),

    (New-Outcome -Id 'O4' -Name 'ATTR rescue' -Probability (D '0.08') `
      -HaeVolume $Zero10 -HaePrice0 (D '2.25') -HaePriceGrowth (D '0.02') `
      -NexVolume $RescueNex -NexPrice0 (D '1.75') -NexPriceGrowth (D '0.02') `
      -CollabRevenue (@('20','15','10','8','8','8','8','8','8','8')|%{D $_}) `
      -EBIT (@('-420','-330','-280','-240','-150','0','180','280','250','200')|%{D $_}) `
      -Capex (@('4','5','8','15','25','35','45','48','45','40')|%{D $_}) `
      -DA (@('7.692','7','7','8','10','14','20','28','34','38')|%{D $_}) `
      -SBC (@('55','50','50','50','55','60','70','75','70','65')|%{D $_}) `
      -HaeCogsRate (D '0.18') -NexCogsRate (D '0.25') -WCRatio (D '0.12') `
      -FinShare (D '0') -DebtCap (D '75') -RepayAt5 $true -TerminalGrowth (D '0.03') `
      -PreFadeYear 8 -HasTerminal $true -EventYear 0),

    (New-Outcome -Id 'O5' -Name 'Funded reset' -Probability (D '0.14') `
      -HaeVolume $Zero10 -HaePrice0 (D '2.25') -HaePriceGrowth (D '0.02') `
      -NexVolume $Zero10 -NexPrice0 (D '1.75') -NexPriceGrowth (D '0.02') `
      -CollabRevenue (@('20','15','10','60','10','10','40','10','10','10')|%{D $_}) `
      -EBIT (@('-350','-220','-140','-100','-80','-60','-40','-30','-20','-10')|%{D $_}) `
      -Capex (@('3','2','2','2','2','2','2','2','2','2')|%{D $_}) `
      -DA (@('7','5','3','2','2','2','2','2','2','2')|%{D $_}) `
      -SBC (@('45','30','20','15','10','8','6','5','4','3')|%{D $_}) `
      -HaeCogsRate (D '0') -NexCogsRate (D '0') -WCRatio (D '0') `
      -FinShare (D '0') -DebtCap (D '75') -RepayAt5 $true -TerminalGrowth (D '0') `
      -PreFadeYear 7 -HasTerminal $false -EventYear 0),

    (New-Outcome -Id 'O6' -Name 'Distressed exit' -Probability (D '0.06') `
      -HaeVolume $Zero10 -HaePrice0 (D '2.25') -HaePriceGrowth (D '0.02') `
      -NexVolume $Zero10 -NexPrice0 (D '1.75') -NexPriceGrowth (D '0.02') `
      -CollabRevenue (@('15','5','0','0','0','0','0','0','0','0')|%{D $_}) `
      -EBIT (@('-420','-180','0','0','0','0','0','0','0','0')|%{D $_}) `
      -Capex (@('3','1','0','0','0','0','0','0','0','0')|%{D $_}) `
      -DA (@('7','5','0','0','0','0','0','0','0','0')|%{D $_}) `
      -SBC (@('45','20','0','0','0','0','0','0','0','0')|%{D $_}) `
      -HaeCogsRate (D '0') -NexCogsRate (D '0') -WCRatio (D '0') `
      -FinShare (D '0') -DebtCap (D '75') -RepayAt5 $false -TerminalGrowth (D '0') `
      -PreFadeYear 0 -HasTerminal $false -EventYear 2)
)

function Get-Tax {
    param([decimal]$Pretax, [ref]$PreNOL, [ref]$PostNOL, [ref]$Credits)
    if ($Pretax -le 0) {
        $PostNOL.Value = [decimal]$PostNOL.Value + (-$Pretax)
        return [decimal]0
    }
    [decimal]$preUse = MinD ([decimal]$PreNOL.Value) $Pretax
    $PreNOL.Value = [decimal]$PreNOL.Value - $preUse
    [decimal]$remaining = $Pretax - $preUse
    [decimal]$postLimit = $Pretax * [decimal]0.80
    [decimal]$postUse = MinD ([decimal]$PostNOL.Value) (MinD $remaining $postLimit)
    $PostNOL.Value = [decimal]$PostNOL.Value - $postUse
    [decimal]$taxable = $Pretax - $preUse - $postUse
    [decimal]$grossTax = $taxable * [decimal]0.25
    [decimal]$creditUse = MinD ([decimal]$Credits.Value) $grossTax
    $Credits.Value = [decimal]$Credits.Value - $creditUse
    return $grossTax - $creditUse
}

function Build-Schedule {
    param([pscustomobject]$O, [bool]$ZeroBorrowing, [bool]$HoldPreFade)
    [decimal]$debt = $Debt0
    [decimal]$ic = $InvestedCapital0
    [decimal]$ppe = $PPE0
    [decimal]$nwc = $NWC0
    [decimal]$otherCapital = $OtherOperatingCapital0
    [decimal]$preNOL = 36.9
    [decimal]$postNOL = 1634.4
    [decimal]$credits = 175.5
    $rows = @()
    [int]$pf = $O.PreFadeYear - 1

    for ($i=0; $i -lt 10; $i++) {
        if ($O.EventYear -gt 0 -and ($i+1) -gt $O.EventYear) {
            $rows += [pscustomobject]@{T=$i+1; End=$PeriodEnds[$i]; HAEVol=0; HAEPrice=0; HAERev=0; NexVol=0; NexPrice=0; NexRev=0; CollabRev=0; Revenue=0; COGS=0; RD=0; SGA=0; EBIT=0; Margin=0; Interest=0; Pretax=0; Tax=0; NetIncome=0; SBC=0; DA=0; Capex=0; WC=0; WCInvestment=0; OtherReinvestment=0; NetInvestment=0; NetBorrowing=0; OwnerCash=0; PPE=0; OtherCapital=0; InvestedCapital=0; Debt=0; OperatingEquity=0}
            continue
        }

        [decimal]$haePrice = 0
        [decimal]$haeRev = 0
        if ($O.HaeVolume[$i] -gt 0) {
            $haePrice = $O.HaePrice0
            if ($i -gt 0) { 1..$i | ForEach-Object { $haePrice = $haePrice * ([decimal]1 + $O.HaePriceGrowth) } }
            $haeRev = $O.HaeVolume[$i] * $haePrice
        }
        [decimal]$nexPrice = 0
        [decimal]$nexRev = 0
        if ($O.NexVolume[$i] -gt 0) {
            $nexPrice = $O.NexPrice0
            # Nex-z's modeled launch price begins in period 3; later periods inflate from there.
            if ($i -gt 2) { 1..($i-2) | ForEach-Object { $nexPrice = $nexPrice * ([decimal]1 + $O.NexPriceGrowth) } }
            $nexRev = $O.NexVolume[$i] * $nexPrice * [decimal]0.75
        }
        [decimal]$collab = $O.CollabRevenue[$i]
        [decimal]$revenue = $haeRev + $nexRev + $collab
        [decimal]$ebit = $O.EBIT[$i]
        [decimal]$capex = $O.Capex[$i]
        [decimal]$da = $O.DA[$i]
        if ($HoldPreFade -and $O.PreFadeYear -gt 0 -and $i -gt $pf) {
            [decimal]$pfHaePrice = 0; [decimal]$pfHaeRev = 0; [decimal]$pfNexPrice = 0; [decimal]$pfNexRev = 0
            if ($O.HaeVolume[$pf] -gt 0) {
                $pfHaePrice=$O.HaePrice0; if($pf -gt 0){1..$pf | % { $pfHaePrice=$pfHaePrice*([decimal]1+$O.HaePriceGrowth) }}; $pfHaeRev=$O.HaeVolume[$pf]*$pfHaePrice
            }
            if ($O.NexVolume[$pf] -gt 0) {
                $pfNexPrice=$O.NexPrice0; if ($pf -gt 2) { 1..($pf-2)|%{$pfNexPrice=$pfNexPrice*([decimal]1+$O.NexPriceGrowth)} }; $pfNexRev=$O.NexVolume[$pf]*$pfNexPrice*[decimal]0.75
            }
            [decimal]$pfRev=$pfHaeRev+$pfNexRev+$O.CollabRevenue[$pf]
            $ebit = $revenue * ($O.EBIT[$pf] / $pfRev)
            $capex = $revenue * ($O.Capex[$pf] / $pfRev)
            $da = $revenue * ($O.DA[$pf] / $pfRev)
        }
        [decimal]$cogs = $haeRev*$O.HaeCogsRate + $nexRev*$O.NexCogsRate
        [decimal]$remainingOpex = $revenue - $cogs - $ebit
        [decimal]$rdShare = [decimal]0.58 - ([decimal]0.013 * [decimal]$i)
        [decimal]$rd = $remainingOpex * $rdShare
        [decimal]$sga = $remainingOpex - $rd
        [decimal]$openingDebt = $debt
        [decimal]$interest = $openingDebt * $DebtRate
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = Get-Tax -Pretax $pretax -PreNOL ([ref]$preNOL) -PostNOL ([ref]$postNOL) -Credits ([ref]$credits)
        [decimal]$ni = $pretax - $tax
        [decimal]$newNWC = ($haeRev + $nexRev) * $O.WCRatio
        [decimal]$wcInv = $newNWC - $nwc
        [decimal]$otherReinvestment = 0
        [decimal]$netInvestment = $capex - $da + $wcInv + $otherReinvestment
        [decimal]$netBorrowing = 0
        if (-not $ZeroBorrowing) {
            $netBorrowing = $O.FinShare * $netInvestment
            if (($debt + $netBorrowing) -gt $O.DebtCap) { $netBorrowing = $O.DebtCap - $debt }
            if (($debt + $netBorrowing) -lt 0) { $netBorrowing = -$debt }
        }
        if (-not $ZeroBorrowing -and $O.RepayAt5 -and ($i+1) -eq 5) { $netBorrowing = -$debt }
        $debt = $debt + $netBorrowing
        [decimal]$ownerCash = $ni + $da - $capex - $wcInv - $otherReinvestment + $netBorrowing
        $ppe = $ppe + $capex - $da
        if ($ppe -lt 0) { $ppe = 0 }
        $nwc = $newNWC
        $ic = $ic + $netInvestment
        [decimal]$operatingEquity = $ic - $debt
        [decimal]$margin = 0; if ($revenue -ne 0) { $margin = $ebit/$revenue }
        $rows += [pscustomobject]@{T=$i+1; End=$PeriodEnds[$i]; HAEVol=$O.HaeVolume[$i]; HAEPrice=$haePrice; HAERev=$haeRev; NexVol=$O.NexVolume[$i]; NexPrice=$nexPrice; NexRev=$nexRev; CollabRev=$collab; Revenue=$revenue; COGS=$cogs; RD=$rd; SGA=$sga; EBIT=$ebit; Margin=$margin; Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$ni; SBC=$O.SBC[$i]; DA=$da; Capex=$capex; WC=$nwc; WCInvestment=$wcInv; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; PPE=$ppe; OtherCapital=$otherCapital; InvestedCapital=$ic; Debt=$debt; OperatingEquity=$operatingEquity}
    }

    $terminal = $null
    if ($O.HasTerminal) {
        $last = $rows[9]
        [decimal]$g = $O.TerminalGrowth
        [decimal]$termRevenue = $last.Revenue * ([decimal]1+$g)
        [decimal]$termMargin = $last.Margin
        [decimal]$termDA = $last.DA * ([decimal]1+$g)
        [decimal]$wcInvTerm = $last.WC * $g
        [decimal]$termEBIT = $termRevenue * $termMargin
        [decimal]$termCapex = 0
        [decimal]$termNetInv = 0
        if ($HoldPreFade) {
            [decimal]$pfRevenue = $rows[$pf].Revenue
            $termMargin = $rows[$pf].Margin
            $termEBIT = $termRevenue*$termMargin
            $termDA = $termRevenue*($rows[$pf].DA/$pfRevenue)
            $termCapex = $termRevenue*($rows[$pf].Capex/$pfRevenue)
            $termNetInv = $termCapex-$termDA+$wcInvTerm
        } else {
            [decimal]$nopat10 = $last.EBIT * ([decimal]1-[decimal]0.25)
            $termNetInv = $nopat10*$g/$R
            $termCapex = $termDA + $termNetInv - $wcInvTerm
        }
        [decimal]$termNB = 0
        if (-not $ZeroBorrowing) { $termNB = $O.FinShare*$termNetInv }
        [decimal]$termInterest = $last.Debt*$DebtRate
        [decimal]$termPretax = $termEBIT-$termInterest
        [decimal]$termTax = 0; if ($termPretax -gt 0) { $termTax=$termPretax*[decimal]0.25 }
        [decimal]$termNI = $termPretax-$termTax
        [decimal]$termOCF = $termNI+$termDA-$termCapex-$wcInvTerm+$termNB
        [decimal]$reinvestmentRate = 0; [decimal]$newCapitalReturn=0; [decimal]$balanceReturn=0
        [decimal]$nopatBase=$last.EBIT*([decimal]1-[decimal]0.25)
        [decimal]$nopatTerm=$termEBIT*([decimal]1-[decimal]0.25)
        if ($nopatBase -ne 0) { $reinvestmentRate=$termNetInv/$nopatBase }
        if ($reinvestmentRate -ne 0) { $newCapitalReturn=$g/$reinvestmentRate }
        if ($termNetInv -ne 0) { $balanceReturn=($nopatTerm-$nopatBase)/$termNetInv }
        $terminal=[pscustomobject]@{Revenue=$termRevenue; Margin=$termMargin; EBIT=$termEBIT; NOPAT=$nopatTerm; DA=$termDA; Capex=$termCapex; WC=$last.WC+$wcInvTerm; WCInvestment=$wcInvTerm; OtherReinvestment=0; NetInvestment=$termNetInv; NetBorrowing=$termNB; NetIncome=$termNI; OwnerCash=$termOCF; Growth=$g; ReinvestmentRate=$reinvestmentRate; NewCapitalReturn=$newCapitalReturn; BalanceReturn=$balanceReturn; InvestedCapital=$last.InvestedCapital+$termNetInv}
    }
    return [pscustomobject]@{Rows=$rows; Terminal=$terminal}
}

function Value-Schedule {
    param([pscustomobject]$O, [pscustomobject]$Schedule, [decimal]$DiscountRate)
    [decimal]$factor=1; [decimal]$pvExplicit=0
    foreach ($row in $Schedule.Rows) {
        $factor=$factor*([decimal]1+$DiscountRate)
        $pvExplicit=$pvExplicit+$row.OwnerCash/$factor
    }
    [decimal]$tv=0; [decimal]$pvTV=0
    if ($O.HasTerminal) {
        $tv=$Schedule.Terminal.OwnerCash/($DiscountRate-$O.TerminalGrowth)
        $pvTV=$tv/$factor
    }
    [decimal]$unfloored=$ExcessAssets+$pvExplicit+$pvTV
    [decimal]$equity=$unfloored; if ($equity -lt 0) { $equity=0 }
    return [pscustomobject]@{PVExplicit=$pvExplicit; TV=$tv; PVTV=$pvTV; Unfloored=$unfloored; Equity=$equity; PerShare=$equity/$Shares; UnflooredPerShare=$unfloored/$Shares}
}

$Results=@()
foreach($o in $Outcomes) {
    $schedule=Build-Schedule -O $o -ZeroBorrowing $false -HoldPreFade $false
    $value=Value-Schedule -O $o -Schedule $schedule -DiscountRate $R
    $zeroSchedule=Build-Schedule -O $o -ZeroBorrowing $true -HoldPreFade $false
    $zeroValue=Value-Schedule -O $o -Schedule $zeroSchedule -DiscountRate $R
    $lowRateValue=Value-Schedule -O $o -Schedule $schedule -DiscountRate ($R-[decimal]0.01)
    $highRateValue=Value-Schedule -O $o -Schedule $schedule -DiscountRate ($R+[decimal]0.01)
    $holdValue=$null
    if($o.HasTerminal){$holdSchedule=Build-Schedule -O $o -ZeroBorrowing $false -HoldPreFade $true; $holdValue=Value-Schedule -O $o -Schedule $holdSchedule -DiscountRate $R}
    $Results += [pscustomobject]@{Outcome=$o; Schedule=$schedule; Value=$value; ZeroValue=$zeroValue; LowRate=$lowRateValue; HighRate=$highRateValue; HoldValue=$holdValue}
}

# Exact identity checks on every live forecast period.
foreach($x in $Results){
    [decimal]$priorIC=$InvestedCapital0
    foreach($row in $x.Schedule.Rows){
        if($x.Outcome.EventYear -gt 0 -and $row.T -gt $x.Outcome.EventYear){continue}
        if(($row.HAERev+$row.NexRev+$row.CollabRev) -ne $row.Revenue){throw "Revenue identity failed $($x.Outcome.Id) T$($row.T)"}
        if(($row.NetIncome+$row.DA-$row.Capex-$row.WCInvestment-$row.OtherReinvestment+$row.NetBorrowing) -ne $row.OwnerCash){throw "Owner cash identity failed $($x.Outcome.Id) T$($row.T)"}
        if(($priorIC+$row.NetInvestment) -ne $row.InvestedCapital){throw "Invested capital roll failed $($x.Outcome.Id) T$($row.T)"}
        $priorIC=$row.InvestedCapital
    }
}

[decimal]$probSum=0; [decimal]$weighted=0
foreach($x in $Results){$probSum+=$x.Outcome.Probability; $weighted+=$x.Outcome.Probability*$x.Value.PerShare}
if([math]::Abs([double]($probSum-[decimal]1)) -gt 0.000000001){throw "Probability sum $probSum"}

Write-Output ("TEST decimal 1.10^2={0:N4}" -f $Known)
Write-Output ("CONSTANTS treasury={0:P4} erp={1:P4} r={2:P4} shares={3:N6} gross_excess={4:N3} stub_use={5:N3} net_excess={6:N3} IC0={7:N3} debt0={8:N3} L={9:P6}" -f $Treasury10Y,$ImpliedERP,$R,$Shares,$ReportedExcessAssets,$StubCashUse,$ExcessAssets,$InvestedCapital0,$Debt0,$L)
Write-Output ("OPENING_BS op_cash={0:N3} ppe={1:N3} nwc={2:N3} other_operating={3:N3} IC={4:N3}" -f $OperatingCash0,$PPE0,$NWC0,$OtherOperatingCapital0,$InvestedCapital0)

foreach($x in $Results){
    $o=$x.Outcome
    Write-Output ""
    Write-Output ("OUTCOME {0} {1} probability={2:P2}" -f $o.Id,$o.Name,$o.Probability)
    Write-Output "DRIVERS T|End|HAE patients|HAE net price|HAE revenue|Nex patients|Nex net price|Nex retained revenue|Collab revenue|Total revenue"
    foreach($z in $x.Schedule.Rows){Write-Output ("{0}|{1}|{2:N0}|{3:N3}|{4:N3}|{5:N0}|{6:N3}|{7:N3}|{8:N3}|{9:N3}" -f $z.T,$z.End,$z.HAEVol,$z.HAEPrice,$z.HAERev,$z.NexVol,$z.NexPrice,$z.NexRev,$z.CollabRev,$z.Revenue)}
    Write-Output "INCOME T|Revenue|COGS|R&D|SG&A|EBIT|Margin|Interest|Pretax|Tax|Net income|SBC memo"
    foreach($z in $x.Schedule.Rows){Write-Output ("{0}|{1:N3}|{2:N3}|{3:N3}|{4:N3}|{5:N3}|{6:P2}|{7:N3}|{8:N3}|{9:N3}|{10:N3}|{11:N3}" -f $z.T,$z.Revenue,$z.COGS,$z.RD,$z.SGA,$z.EBIT,$z.Margin,$z.Interest,$z.Pretax,$z.Tax,$z.NetIncome,$z.SBC)}
    Write-Output "OWNER_CASH T|Net income|D&A|-Capex|-WC investment|-Other reinvestment|+Net borrowing|Owner cash"
    foreach($z in $x.Schedule.Rows){Write-Output ("{0}|{1:N3}|{2:N3}|{3:N3}|{4:N3}|{5:N3}|{6:N3}|{7:N3}" -f $z.T,$z.NetIncome,$z.DA,(-$z.Capex),(-$z.WCInvestment),(-$z.OtherReinvestment),$z.NetBorrowing,$z.OwnerCash)}
    Write-Output "OPERATING_BS T|Operating cash|PPE net|NWC|Other operating capital|Invested capital|Debt|Operating equity"
    foreach($z in $x.Schedule.Rows){[decimal]$shownCash=$OperatingCash0;if($z.InvestedCapital-eq 0){$shownCash=0};Write-Output ("{0}|{1:N3}|{2:N3}|{3:N3}|{4:N3}|{5:N3}|{6:N3}|{7:N3}" -f $z.T,$shownCash,$z.PPE,$z.WC,$z.OtherCapital,$z.InvestedCapital,$z.Debt,$z.OperatingEquity)}
    if($o.HasTerminal){$t=$x.Schedule.Terminal; Write-Output ("TERMINAL revenue={0:N3} margin={1:P2} DA={2:N3} capex={3:N3} WC={4:N3} WC_invest={5:N3} other_reinvest={6:N3} net_invest={7:N3} reinvest_rate={8:P3} new_capital_return={9:P3} BS_incremental_return={10:P3} owner_cash={11:N3} IC={12:N3}" -f $t.Revenue,$t.Margin,$t.DA,$t.Capex,$t.WC,$t.WCInvestment,$t.OtherReinvestment,$t.NetInvestment,$t.ReinvestmentRate,$t.NewCapitalReturn,$t.BalanceReturn,$t.OwnerCash,$t.InvestedCapital)}
    [string]$hold='n/a'; if($null-ne$x.HoldValue){$hold=("{0:N4}" -f $x.HoldValue.PerShare)}
    Write-Output ("VALUE pv_explicit={0:N3} tv={1:N3} pv_tv={2:N3} excess={3:N3} unfloored={4:N3} unfloored_per_share={5:N4} reported_per_share={6:N4} zero_borrow_per_share={7:N4} pre_fade_hold_per_share={8} rate_minus_100bp={9:N4} rate_plus_100bp={10:N4}" -f $x.Value.PVExplicit,$x.Value.TV,$x.Value.PVTV,$ExcessAssets,$x.Value.Unfloored,$x.Value.UnflooredPerShare,$x.Value.PerShare,$x.ZeroValue.PerShare,$hold,$x.LowRate.PerShare,$x.HighRate.PerShare)
}

Write-Output ""
Write-Output "SUMMARY ID|Probability|Per share|Unfloored per share|Zero borrowing|r-100bp|r+100bp|Weighted contribution"
foreach($x in $Results){Write-Output ("{0}|{1:P2}|{2:N4}|{3:N4}|{4:N4}|{5:N4}|{6:N4}|{7:N4}" -f $x.Outcome.Id,$x.Outcome.Probability,$x.Value.PerShare,$x.Value.UnflooredPerShare,$x.ZeroValue.PerShare,$x.LowRate.PerShare,$x.HighRate.PerShare,($x.Outcome.Probability*$x.Value.PerShare))}
Write-Output ("TOTAL probability={0:N10} weighted_per_share={1:N4}" -f $probSum,$weighted)
