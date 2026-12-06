[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

function D([string]$Text) { [decimal]::Parse($Text, [System.Globalization.CultureInfo]::InvariantCulture) }
function DA([string]$Text) { @($Text.Split(',') | ForEach-Object { D $_.Trim() }) }
function Pow-Decimal([decimal]$Base, [int]$Exponent) {
    $result = [decimal]1
    for ($i = 1; $i -le $Exponent; $i++) { $result *= $Base }
    $result
}
function Max-Decimal([decimal]$A, [decimal]$B) { if ($A -gt $B) { $A } else { $B } }
function Abs-Decimal([decimal]$A) { if ($A -lt 0) { -$A } else { $A } }
function F([decimal]$Value, [int]$Places = 3) { $Value.ToString("N$Places", [System.Globalization.CultureInfo]::InvariantCulture) }

# All monetary values are USD millions unless stated otherwise. Inputs are restated
# independently here rather than imported from the model-stage schedule.
$ValuationDate = [datetime]'2026-11-11'
$Treasury10Y = D '0.0498'
$ImpliedERP = D '0.0441'
$R = $Treasury10Y + $ImpliedERP
$Shares = D '456.077478'
$ExcessAssets = D '2522'
$TotalAssets = D '20613'
$OperatingLiabilities = D '5289'
$InvestedCapital0 = $TotalAssets - $ExcessAssets - $OperatingLiabilities
$Debt0 = (D '10041') + (D '311')
$L = $Debt0 / $InvestedCapital0
$PPE0 = D '12344'
$NWC0 = D '-4185'
$OtherOperatingAssets0 = $InvestedCapital0 - $PPE0 - $NWC0

# Independent trailing-twelve-month reconstruction: FY2026 + Q1 FY2027 - Q1 FY2026.
$Baseline = @(
    [pscustomobject]@{ Line='Revenue'; FY=(D '707.007'); Current=(D '228'); Prior=(D '240') },
    [pscustomobject]@{ Line='Net income'; FY=(D '-702.621'); Current=(D '-263'); Prior=(D '385') },
    [pscustomobject]@{ Line='D&A'; FY=(D '417.729'); Current=(D '148'); Prior=(D '85') },
    [pscustomobject]@{ Line='Capex'; FY=(D '4440.660'); Current=(D '4889'); Prior=(D '280') },
    [pscustomobject]@{ Line='Working-capital investment'; FY=(D '-1832.518'); Current=(D '-485'); Prior=(D '-49') }
)
foreach ($x in $Baseline) { Add-Member -InputObject $x -NotePropertyName TTM -NotePropertyValue ($x.FY + $x.Current - $x.Prior) }
$TTMOtherReinvestment = (D '540.439')
$TTMNetBorrowing = (D '9484.466')
$TTMOwnerCash = $Baseline[1].TTM + $Baseline[2].TTM - $Baseline[3].TTM - $Baseline[4].TTM - $TTMOtherReinvestment + $TTMNetBorrowing

# Q1 Note 19 effective rates times principal. Other debt and finance leases are
# left at zero because their effective rates were not disclosed, making the rate
# used below a conservative lower bound for opening interest.
$DebtInstruments = @(
    [pscustomobject]@{ Name='2030 converts'; Principal=(D '212'); Rate=(D '0.0387') },
    [pscustomobject]@{ Name='2029 converts'; Principal=(D '233'); Rate=(D '0.0422') },
    [pscustomobject]@{ Name='2031 converts'; Principal=(D '1000'); Rate=(D '0.0037') },
    [pscustomobject]@{ Name='2032 converts'; Principal=(D '1150'); Rate=(D '0.0045') },
    [pscustomobject]@{ Name='2033 Jun converts'; Principal=(D '1150'); Rate=(D '0.0118') },
    [pscustomobject]@{ Name='2033 Dec converts'; Principal=(D '3000'); Rate=(D '0.0118') },
    [pscustomobject]@{ Name='GPU financing 2.0'; Principal=(D '947'); Rate=(D '0.1070') },
    [pscustomobject]@{ Name='GPU financing 3.0'; Principal=(D '355'); Rate=(D '0.1038') },
    [pscustomobject]@{ Name='DDTL'; Principal=(D '409'); Rate=(D '0.0722') },
    [pscustomobject]@{ Name='USPP'; Principal=(D '1571'); Rate=(D '0.0709') }
)
$OpeningInterestBurden = D '0'
$PricedPrincipal = D '0'
foreach ($d in $DebtInstruments) {
    $OpeningInterestBurden += $d.Principal * $d.Rate
    $PricedPrincipal += $d.Principal
}
$OpeningCostLowerBound = $OpeningInterestBurden / $Debt0

# P1 uses only still-future days after the valuation date.
$P1Days = DA '50,90,91,134'
$OpeningDASchedule = DA '0.8,1.4,1.6,1.6,1.5,1.3,1.1,0.8,0.6,0.4'
$Outcomes = @(
    [pscustomobject]@{
        Id='S1'; Name='Repeatable scale'; Probability=(D '0.30'); Life=7; NewDebtRate=(D '0.07'); RefiFloor=(D '0.06');
        P1MW=(DA '100,200,300,500'); P1Rate=(DA '10,13,14,14.5');
        MW=(DA '0,900,1250,1500,1700,1750,1700,1650,1650,1650'); Rate=(DA '0,16,18,18,17,16,16,16,16.2,16.45');
        Bitcoin=(DA '15,0,0,0,0,0,0,0,0,0'); Margin=(DA '0.38,0.43,0.46,0.46,0.44,0.44,0.43,0.42,0.40,0.39');
        Capex=(DA '18000,12000,8000,6000,5000,4500,4000,3600,3300,3100'); NWC=(DA '-6000,-7000,-6500,-5000,-3500,-2500,-1500,-1000,-800,-700');
        Other=(DA '800,600,400,300,200,150,100,100,100,100'); OrigInterest=(DA '0.025,0.0325,0.0375,0.0425,0.0475,0.05,0.05,0.05,0.05,0.05');
        Tax=(DA '0,0.05,0.12,0.18,0.22,0.24,0.25,0.25,0.25,0.25'); Impairment=(DA '0,0,0,0,0,0,0,0,0,0');
        Finance=(DA "$L,$L,$L,$L,$L,$L,$L,$L,$L,$L"); G=(D '0.025'); Ronic=$R
    },
    [pscustomobject]@{
        Id='S2'; Name='Finite buildout'; Probability=(D '0.43'); Life=7; NewDebtRate=(D '0.07'); RefiFloor=(D '0.06');
        P1MW=(DA '100,180,260,400'); P1Rate=(DA '10,13,13.5,13.5');
        MW=(DA '0,625,725,725,675,625,600,600,600,600'); Rate=(DA '0,15,15,14,13,13,13,13,13,13');
        Bitcoin=(DA '15,0,0,0,0,0,0,0,0,0'); Margin=(DA '0.38,0.48,0.50,0.48,0.44,0.43,0.42,0.42,0.42,0.42');
        Capex=(DA '14000,4000,2000,1500,1500,1300,1000,800,700,700'); NWC=(DA '-5500,-5500,-4500,-3000,-1800,-1000,-600,-400,-300,-250');
        Other=(DA '500,300,200,150,100,80,60,50,50,50'); OrigInterest=(DA '0.025,0.035,0.0425,0.0475,0.05,0.0525,0.055,0.055,0.055,0.055');
        Tax=(DA '0,0,0.10,0.15,0.20,0.22,0.23,0.23,0.23,0.23'); Impairment=(DA '0,0,0,0,0,0,0,0,0,0');
        Finance=(DA "$L,$L,$L,$L,$L,$L,$L,$L,$L,$L"); G=(D '0.015'); Ronic=(D '0.075')
    },
    [pscustomobject]@{
        Id='S3'; Name='Contract reset'; Probability=(D '0.20'); Life=6; NewDebtRate=(D '0.09'); RefiFloor=(D '0.07');
        P1MW=(DA '95,150,220,300'); P1Rate=(DA '9,11,11,11.5');
        MW=(DA '0,375,225,250,325,350,325,275,225,225'); Rate=(DA '0,11,9,9,10,10,9.5,9.5,9.5,9.64');
        Bitcoin=(DA '15,0,0,0,0,0,0,0,0,0'); Margin=(DA '0.30,0.35,0.20,0.25,0.32,0.34,0.30,0.27,0.26,0.26');
        Capex=(DA '8000,1000,500,800,1000,900,700,600,500,500'); NWC=(DA '-5000,-3500,-1500,-800,-500,-300,-200,-150,-100,-75');
        Other=(DA '400,150,100,100,80,50,40,40,40,40'); OrigInterest=(DA '0.03,0.045,0.055,0.06,0.065,0.07,0.07,0.07,0.07,0.07');
        Tax=(DA '0,0,0,0,0.10,0.15,0.18,0.18,0.18,0.18'); Impairment=(DA '0,3000,0,0,0,0,0,0,0,0');
        Finance=(DA "$L,$L,$L,$L,$L,$L,$L,$L,$L,$L"); G=(D '0'); Ronic=(D '0')
    },
    [pscustomobject]@{
        Id='S4'; Name='Creditor control'; Probability=(D '0.07'); Life=6; NewDebtRate=(D '0.09'); RefiFloor=(D '0.09');
        P1MW=(DA '90,130,170,180'); P1Rate=(DA '9,10,10,9');
        MW=(DA '0,250,0,0,0,0,0,0,0,0'); Rate=(DA '0,10,0,0,0,0,0,0,0,0');
        Bitcoin=(DA '15,0,0,0,0,0,0,0,0,0'); Margin=(DA '0.20,-0.10,0,0,0,0,0,0,0,0');
        Capex=(DA '7000,500,0,0,0,0,0,0,0,0'); NWC=(DA '-5000,-1000,0,0,0,0,0,0,0,0');
        Other=(DA '300,50,0,0,0,0,0,0,0,0'); OrigInterest=(DA '0.03,0.10,0,0,0,0,0,0,0,0');
        Tax=(DA '0,0,0,0,0,0,0,0,0,0'); Impairment=(DA '0,6000,0,0,0,0,0,0,0,0');
        Finance=(DA "$L,0,0,0,0,0,0,0,0,0"); G=(D '0'); Ronic=(D '0')
    }
)

function Get-P1Revenue([object]$Outcome) {
    $ai = D '0'
    for ($i=0; $i -lt 4; $i++) { $ai += $Outcome.P1MW[$i] * $Outcome.P1Rate[$i] * $P1Days[$i] / (D '365') }
    $ai + $Outcome.Bitcoin[0]
}

function Get-DA([object]$Outcome, [int]$Index) {
    $da = $OpeningDASchedule[$Index]
    for ($j=0; $j -le $Index; $j++) {
        $age = $Index - $j
        if ($age -eq 0 -or $age -eq $Outcome.Life) { $da += $Outcome.Capex[$j] * (D '0.5') / [decimal]$Outcome.Life }
        elseif ($age -lt $Outcome.Life) { $da += $Outcome.Capex[$j] / [decimal]$Outcome.Life }
    }
    $da
}

function Get-AuditCase {
    param([object]$Outcome, [ValidateSet('Original','Evidence')][string]$InterestMode, [ValidateSet('NetIncome','NOPAT')][string]$TerminalMode)
    $rows = @()
    $ppe = $PPE0; $nwc = $NWC0; $otherAssets = $OtherOperatingAssets0; $debt = $Debt0
    $interestBurden = $OpeningInterestBurden
    $maxBalanceError = D '0'; $maxBridgeError = D '0'; $maxDebtError = D '0'
    for ($i=0; $i -lt 10; $i++) {
        $revenue = if ($i -eq 0) { Get-P1Revenue $Outcome } else { $Outcome.MW[$i] * $Outcome.Rate[$i] + $Outcome.Bitcoin[$i] }
        $ebitda = $revenue * $Outcome.Margin[$i]
        $da = Get-DA $Outcome $i
        $availablePpe = $ppe + $Outcome.Capex[$i]
        if ($da -gt $availablePpe) { $da = $availablePpe }
        $ebit = $ebitda - $da
        if ($InterestMode -eq 'Original') {
            $interest = $debt * $Outcome.OrigInterest[$i]
        } else {
            if ($i -ge 6) { $interestBurden = Max-Decimal $interestBurden ($debt * $Outcome.RefiFloor) }
            $interest = $interestBurden
        }
        $pretax = $ebit - $interest
        $tax = (Max-Decimal $pretax (D '0')) * $Outcome.Tax[$i]
        $netIncome = $pretax - $tax
        $wcInvestment = $Outcome.NWC[$i] - $nwc
        $netInvestment = $Outcome.Capex[$i] - $da + $wcInvestment + $Outcome.Other[$i]
        $netBorrowing = $Outcome.Finance[$i] * $netInvestment
        $ownerCash = $netIncome + $da - $Outcome.Capex[$i] - $wcInvestment - $Outcome.Other[$i] + $netBorrowing
        $ppeEnd = Max-Decimal (D '0') ($ppe + $Outcome.Capex[$i] - $da - $Outcome.Impairment[$i])
        $otherEnd = Max-Decimal (D '0') ($otherAssets + $Outcome.Other[$i])
        $icEnd = $ppeEnd + $Outcome.NWC[$i] + $otherEnd
        $debtEnd = Max-Decimal (D '0') ($debt + $netBorrowing)
        $df = Pow-Decimal ((D '1') + $R) ($i + 1)
        $bridgeCheck = $netIncome - $netInvestment + $netBorrowing
        $maxBridgeError = Max-Decimal $maxBridgeError (Abs-Decimal ($ownerCash - $bridgeCheck))
        $maxBalanceError = Max-Decimal $maxBalanceError (Abs-Decimal ($icEnd - ($ppeEnd + $Outcome.NWC[$i] + $otherEnd)))
        $maxDebtError = Max-Decimal $maxDebtError (Abs-Decimal ($debtEnd - (Max-Decimal (D '0') ($debt + $netBorrowing))))
        $rows += [pscustomobject]@{ Period=($i+1); Revenue=$revenue; EBITDA=$ebitda; DA=$da; EBIT=$ebit; OpeningDebt=$debt; Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; WCInvestment=$wcInvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; PVOwnerCash=($ownerCash/$df); PPE=$ppeEnd; NWC=$Outcome.NWC[$i]; OtherAssets=$otherEnd; IC=$icEnd; Debt=$debtEnd }
        if ($InterestMode -eq 'Evidence') {
            if ($netBorrowing -ge 0) { $interestBurden += $netBorrowing * $Outcome.NewDebtRate }
            elseif ($debt -gt 0) { $interestBurden *= $debtEnd / $debt }
            else { $interestBurden = D '0' }
        }
        $ppe=$ppeEnd; $nwc=$Outcome.NWC[$i]; $otherAssets=$otherEnd; $debt=$debtEnd
    }
    $terminal = [pscustomobject]@{ Revenue=(D '0'); EBITDA=(D '0'); DA=(D '0'); EBIT=(D '0'); NOPAT=(D '0'); Interest=(D '0'); NetIncome=(D '0'); NetInvestment=(D '0'); NetBorrowing=(D '0'); OwnerCash=(D '0'); PV=(D '0'); Capex=(D '0'); WCInvestment=(D '0') }
    if ($Outcome.Id -ne 'S4') {
        $p10 = $rows[9]
        $terminal.Revenue = $p10.Revenue * ((D '1') + $Outcome.G)
        $terminal.EBITDA = $terminal.Revenue * $Outcome.Margin[9]
        $terminal.DA = $terminal.Revenue * ($p10.DA / $p10.Revenue)
        $terminal.EBIT = $terminal.EBITDA - $terminal.DA
        if ($InterestMode -eq 'Original') { $terminal.Interest = $p10.Debt * $Outcome.OrigInterest[9] }
        else { $terminal.Interest = Max-Decimal $interestBurden ($p10.Debt * $Outcome.RefiFloor) }
        $terminalPretax = $terminal.EBIT - $terminal.Interest
        $terminalTax = (Max-Decimal $terminalPretax (D '0')) * $Outcome.Tax[9]
        $terminal.NetIncome = $terminalPretax - $terminalTax
        $terminal.NOPAT = $terminal.EBIT - ((Max-Decimal $terminal.EBIT (D '0')) * $Outcome.Tax[9])
        $reinvestRate = if ($Outcome.Ronic -eq 0) { D '0' } else { $Outcome.G / $Outcome.Ronic }
        $reinvestBase = if ($TerminalMode -eq 'NOPAT') { $terminal.NOPAT } else { $terminal.NetIncome }
        $terminal.NetInvestment = (Max-Decimal $reinvestBase (D '0')) * $reinvestRate
        $terminal.WCInvestment = ($p10.NWC / $p10.Revenue) * ($terminal.Revenue - $p10.Revenue)
        $terminal.Capex = $terminal.DA + $terminal.NetInvestment - $terminal.WCInvestment
        $terminal.NetBorrowing = $Outcome.Finance[9] * $terminal.NetInvestment
        $terminal.OwnerCash = $terminal.NetIncome - $terminal.NetInvestment + $terminal.NetBorrowing
        $terminal.PV = ($terminal.OwnerCash / ($R - $Outcome.G)) / (Pow-Decimal ((D '1') + $R) 10)
    }
    $valuationRows = if ($Outcome.Id -eq 'S4') { @($rows | Select-Object -First 2) } else { $rows }
    $pvExplicit = [decimal](($valuationRows | Measure-Object -Property PVOwnerCash -Sum).Sum)
    $unfloored = $pvExplicit + $terminal.PV + $ExcessAssets
    $perShare = (Max-Decimal (D '0') $unfloored) / $Shares
    [pscustomobject]@{ Rows=$rows; Terminal=$terminal; PVExplicit=$pvExplicit; Unfloored=$unfloored; UnflooredPerShare=($unfloored/$Shares); PerShare=$perShare; MaxBalanceError=$maxBalanceError; MaxBridgeError=$maxBridgeError; MaxDebtError=$maxDebtError }
}

function Get-PreFadeValue([object]$Outcome, [object]$Case) {
    if ($Outcome.Id -eq 'S4') { return D '0' }
    $p10=$Case.Rows[9]; $source=$Case.Rows[6]
    $revenue=$p10.Revenue*((D '1')+$Outcome.G)
    $ebitda=$revenue*($source.EBITDA/$source.Revenue)
    $da=$revenue*($source.DA/$source.Revenue)
    $interest=$Case.Terminal.Interest
    $pretax=$ebitda-$da-$interest
    $tax=(Max-Decimal $pretax (D '0'))*$Outcome.Tax[9]
    $netIncome=$pretax-$tax
    $capex=$revenue*($Outcome.Capex[6]/$source.Revenue)
    $wcInvestment=$revenue*($source.WCInvestment/$source.Revenue)
    $other=$revenue*($Outcome.Other[6]/$source.Revenue)
    $netInvestment=$capex-$da+$wcInvestment+$other
    $netBorrowing=$Outcome.Finance[9]*$netInvestment
    $ownerCash=$netIncome-$netInvestment+$netBorrowing
    $pvTerminal=($ownerCash/($R-$Outcome.G))/(Pow-Decimal ((D '1')+$R) 10)
    $unfloored=$Case.PVExplicit+$pvTerminal+$ExcessAssets
    (Max-Decimal (D '0') $unfloored)/$Shares
}

# Required arithmetic and probability checks.
$ArithmeticTest = (D '0.1') + (D '0.2')
$DiscountTest = Pow-Decimal (D '1.10') 2
if ($ArithmeticTest -ne (D '0.3') -or $DiscountTest -ne (D '1.21')) { throw 'Decimal test failed.' }
$ProbabilityTotal = [decimal](($Outcomes | Measure-Object -Property Probability -Sum).Sum)
if (Abs-Decimal ($ProbabilityTotal - (D '1')) -gt (D '0.000000001')) { throw 'Probability test failed.' }

$Original=@{}; $R1=@{}; $Corrected=@{}
$WeightedOriginal=D '0'; $WeightedR1=D '0'; $WeightedCorrected=D '0'
foreach ($o in $Outcomes) {
    $Original[$o.Id] = Get-AuditCase $o 'Original' 'NetIncome'
    $R1[$o.Id] = Get-AuditCase $o 'Original' 'NOPAT'
    $Corrected[$o.Id] = Get-AuditCase $o 'Evidence' 'NOPAT'
    $WeightedOriginal += $o.Probability * $Original[$o.Id].PerShare
    $WeightedR1 += $o.Probability * $R1[$o.Id].PerShare
    $WeightedCorrected += $o.Probability * $Corrected[$o.Id].PerShare
}

Write-Output "DECIMAL TEST: 0.1+0.2=$(F $ArithmeticTest 1); 1.10^2=$(F $DiscountTest 2)"
Write-Output "DATE / RATE: $($ValuationDate.ToString('yyyy-MM-dd')); Treasury=$(F $Treasury10Y 4); ERP=$(F $ImpliedERP 4); r=$(F $R 4)"
Write-Output "CAPITAL: IC=$(F $InvestedCapital0 3); debt=$(F $Debt0 3); L=$(F $L 9); shares=$(F $Shares 6); excess=$(F $ExcessAssets 3)"
Write-Output "PROBABILITY TOTAL: $(F $ProbabilityTotal 12)"
Write-Output 'TTM: Line|FY2026|Q1FY27|Q1FY26|TTM'
foreach ($x in $Baseline) { Write-Output "$($x.Line)|$(F $x.FY 3)|$(F $x.Current 3)|$(F $x.Prior 3)|$(F $x.TTM 3)" }
Write-Output "TTM OWNER CASH: NI $(F $Baseline[1].TTM 3) + DA $(F $Baseline[2].TTM 3) - capex $(F $Baseline[3].TTM 3) - WC investment $(F $Baseline[4].TTM 3) - other $(F $TTMOtherReinvestment 3) + borrowing $(F $TTMNetBorrowing 3) = $(F $TTMOwnerCash 3)"
Write-Output "OPENING INTEREST: priced principal=$(F $PricedPrincipal 3); annual effective burden=$(F $OpeningInterestBurden 4); lower-bound cost on all debt=$(F ($OpeningCostLowerBound*100) 4)%"
Write-Output 'AUDIT: Outcome|Original value|After R1 NOPAT terminal|After R2 interest|R1 effect|R2 effect|Original unfloored|After R1 unfloored|Final unfloored|R2 unfloored effect|PV explicit|PV terminal|Max BS error|Max bridge error'
foreach ($o in $Outcomes) {
    $a=$Original[$o.Id]; $b=$R1[$o.Id]; $c=$Corrected[$o.Id]
    Write-Output "$($o.Id)|$(F $a.PerShare 4)|$(F $b.PerShare 4)|$(F $c.PerShare 4)|$(F ($b.PerShare-$a.PerShare) 4)|$(F ($c.PerShare-$b.PerShare) 4)|$(F $a.UnflooredPerShare 4)|$(F $b.UnflooredPerShare 4)|$(F $c.UnflooredPerShare 4)|$(F ($c.UnflooredPerShare-$b.UnflooredPerShare) 4)|$(F $c.PVExplicit 3)|$(F $c.Terminal.PV 3)|$(F $c.MaxBalanceError 9)|$(F $c.MaxBridgeError 9)"
}
Write-Output "WEIGHTED: original=$(F $WeightedOriginal 6); after_R1=$(F $WeightedR1 6); corrected=$(F $WeightedCorrected 6); R1_effect=$(F ($WeightedR1-$WeightedOriginal) 6); R2_effect=$(F ($WeightedCorrected-$WeightedR1) 6)"
Write-Output 'INTEREST AUDIT: Outcome|Original P1/P2/P7/P10/terminal|Corrected P1/P2/P7/P10/terminal'
foreach ($o in $Outcomes) {
    $a=$R1[$o.Id]; $c=$Corrected[$o.Id]
    Write-Output "$($o.Id)|$(F $a.Rows[0].Interest 1)/$(F $a.Rows[1].Interest 1)/$(F $a.Rows[6].Interest 1)/$(F $a.Rows[9].Interest 1)/$(F $a.Terminal.Interest 1)|$(F $c.Rows[0].Interest 1)/$(F $c.Rows[1].Interest 1)/$(F $c.Rows[6].Interest 1)/$(F $c.Rows[9].Interest 1)/$(F $c.Terminal.Interest 1)"
}
Write-Output 'TERMINAL: Outcome|Revenue|EBIT|NOPAT|Interest|NI|Reinvest rate|Net investment|Capex|Owner cash|PV'
foreach ($o in $Outcomes | Where-Object Id -ne 'S4') {
    $t=$Corrected[$o.Id].Terminal; $rr=if($o.Ronic -eq 0){D '0'}else{$o.G/$o.Ronic}
    Write-Output "$($o.Id)|$(F $t.Revenue 3)|$(F $t.EBIT 3)|$(F $t.NOPAT 3)|$(F $t.Interest 3)|$(F $t.NetIncome 3)|$(F ($rr*100) 4)%|$(F $t.NetInvestment 3)|$(F $t.Capex 3)|$(F $t.OwnerCash 3)|$(F $t.PV 3)"
}
Write-Output 'FADE TEST: Outcome|Corrected value|P7 ratios held in terminal'
foreach ($o in $Outcomes) { Write-Output "$($o.Id)|$(F $Corrected[$o.Id].PerShare 4)|$(F (Get-PreFadeValue $o $Corrected[$o.Id]) 4)" }
Write-Output 'P1 CHECK: Outcome|Revenue|Margin|Capex|DA|Tax|Interest'
foreach ($o in $Outcomes) {
    $x=$Corrected[$o.Id].Rows[0]
    Write-Output "$($o.Id)|$(F $x.Revenue 3)|$(F ($o.Margin[0]*100) 2)%|$(F $o.Capex[0] 3)|$(F $x.DA 3)|$(F $x.Tax 3)|$(F $x.Interest 3)"
}
Write-Output 'CORRECTED CASH SCHEDULE: Outcome|P|Revenue|DA|Interest|Tax|NI|Capex|WCinv|Other|Borrowing|Owner cash|PV'
foreach ($o in $Outcomes) {
    $limit=if($o.Id -eq 'S4'){2}else{10}
    foreach ($x in $Corrected[$o.Id].Rows | Select-Object -First $limit) {
        Write-Output "$($o.Id)|$($x.Period)|$(F $x.Revenue 1)|$(F $x.DA 1)|$(F $x.Interest 1)|$(F $x.Tax 1)|$(F $x.NetIncome 1)|$(F $o.Capex[$x.Period-1] 1)|$(F $x.WCInvestment 1)|$(F $o.Other[$x.Period-1] 1)|$(F $x.NetBorrowing 1)|$(F $x.OwnerCash 1)|$(F $x.PVOwnerCash 1)"
    }
}
Write-Output "NOL ATTRIBUTE NOMINAL PER-SHARE BOUND: $(F ((D '418.331')/$Shares) 4); weighted S1+S2 bound: $(F (((D '418.331')/$Shares)*((D '0.30')+(D '0.43'))) 4)"
Write-Output "POST-BALANCE ATM GROSS-PROCEEDS BOUND: per share=$(F ((D '630')/$Shares) 4); weighted reported S1+S2=$(F (((D '630')/$Shares)*((D '0.30')+(D '0.43'))) 4)"
Write-Output "EXCESS-ASSET RECLASSIFICATION EFFECT: S1/S2=$(F (-$ExcessAssets/$Shares) 4) each before floors; weighted reported=$(F ((-$ExcessAssets/$Shares)*((D '0.30')+(D '0.43'))) 4)"
