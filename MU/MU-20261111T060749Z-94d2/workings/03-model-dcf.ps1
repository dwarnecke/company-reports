# Micron Technology (MU) model-stage DCF
# Units: USD millions except per-share amounts, ratios, and shares (millions).

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed' }

function D([object]$x) { return [decimal]$x }
function Pct([decimal]$x) { return [math]::Round([double]($x * 100), 2) }
function MinD([decimal]$a,[decimal]$b) { if ($a -lt $b) { return $a }; return $b }
function MaxD([decimal]$a,[decimal]$b) { if ($a -gt $b) { return $a }; return $b }
function Discount-Factor([decimal]$rate,[int]$period) {
    $factor=[decimal]1
    1..$period | ForEach-Object { $factor=$factor*([decimal]1+$rate) }
    return $factor
}

# Common constants fixed by the prompt.
$treasury10Y=[decimal]0.0498       # Treasury daily nominal 10-year par yield, 2026-11-10
$impliedERP=[decimal]0.0441        # Damodaran TTM adjusted-payout ERP, 2026-11-01
$r=$treasury10Y+$impliedERP
$shares=[decimal]1150
$excessAssets=[decimal]40738
$terminalG=[decimal]0.038          # CBO: ~1.8% real growth + 2.0% long-run inflation

# Latest operating balance sheet, 2026-09-03.
$opening=[ordered]@{
    PPE=[decimal]63310
    AR=[decimal]36197
    Inventory=[decimal]10372
    OtherCA=[decimal]1067
    AP=[decimal]22605
    OtherCL=[decimal]4386
    Deposits=[decimal]12895
    Debt=[decimal]5179
}
$openingInvestedCapital=$opening.PPE+$opening.AR+$opening.Inventory+$opening.OtherCA-$opening.AP-$opening.OtherCL-$opening.Deposits
$L=$opening.Debt/$openingInvestedCapital

# Valuation-date stub: 69/91 of guided FQ1-27 elapsed between the latest balance sheet
# date and 2026-11-11. It is included at t=0 and excluded from period 1.
$elapsedFraction=[decimal]69/[decimal]91
$remainingFraction=[decimal]22/[decimal]91
$guidedQ1Revenue=[decimal]61500
$guidedQ1NetIncome=[decimal]37.84*[decimal]1150
$q4DA=[decimal]2641
$guidedQ1GrossCapex=[decimal]12500  # judgment: $11.5bn company net capex + $1.0bn incentives
$guidedQ1WC=[decimal]3075           # judgment: 5% of guided revenue
$guidedQ1NetInvestment=$guidedQ1GrossCapex-$q4DA+$guidedQ1WC
$guidedQ1NetBorrowing=$L*$guidedQ1NetInvestment
$guidedQ1OwnerCash=$guidedQ1NetIncome+$q4DA-$guidedQ1GrossCapex-$guidedQ1WC+$guidedQ1NetBorrowing
$valuationDateStub=$guidedQ1OwnerCash*$elapsedFraction

$periodDates=@('2027-11-10','2028-11-10','2029-11-10','2030-11-10','2031-11-10','2032-11-10','2033-11-10','2034-11-10','2035-11-10','2036-11-10')
$segments=@('CMBU','CDBU','MCBU','AEBU')
$baseSegmentRevenue=[ordered]@{CMBU=[decimal]43085;CDBU=[decimal]37592;MCBU=[decimal]36601;AEBU=[decimal]15886}
$q4SegmentRevenue=[ordered]@{CMBU=[decimal]16283;CDBU=[decimal]18002;MCBU=[decimal]13114;AEBU=[decimal]6824}
$q4SegmentTotal=[decimal]54223
$segmentQuarterAdjustment=@{CMBU=[decimal]0.005;CDBU=[decimal]0.010;MCBU=[decimal]-0.010;AEBU=[decimal]-0.005}
$segmentVolumeAdjustment=@{CMBU=[decimal]0.020;CDBU=[decimal]0.020;MCBU=[decimal]-0.020;AEBU=[decimal]0.000}
$segmentASPAdjustment=@{CMBU=[decimal]0.020;CDBU=[decimal]0.010;MCBU=[decimal]-0.015;AEBU=[decimal]-0.010}
$segmentGrossSpread=@{CMBU=[decimal]-0.030;CDBU=[decimal]0.030;MCBU=[decimal]0.030;AEBU=[decimal]-0.020}

function A10([string]$values) {
    $items=$values.Split(',')
    if ($items.Count -ne 10) { throw "Expected 10 values: $values" }
    return @($items | ForEach-Object { [decimal]$_.Trim() })
}

# Scenario assumptions. Volume and ASP arrays are base drivers; segment differentials fade to zero.
$scenarios=[ordered]@{}
$scenarios.O1=[ordered]@{
    Name='Platform Lock-in'; Probability=[decimal]0.18
    QSeq=@([decimal]0.030,[decimal]0.030,[decimal]0.030,[decimal]0.030)
    Volume=A10 '0.15,0.14,0.12,0.10,0.08,0.07,0.06,0.05,0.04,0.03'
    ASP=A10 '0.68,0.06,0.05,0.04,0.03,0.025,0.02,0.015,0.01,0.008'
    Gross=A10 '0.86,0.78,0.72,0.66,0.60,0.55,0.51,0.48,0.46,0.45'
    Opex=A10 '0.030,0.032,0.035,0.038,0.040,0.042,0.045,0.047,0.049,0.050'
    Capex=A10 '0.21,0.25,0.25,0.24,0.24,0.24,0.23,0.22,0.22,0.22'
    DA=A10 '0.05,0.06,0.06,0.08,0.08,0.08,0.09,0.10,0.10,0.10'
    Tax=A10 '0.155,0.155,0.155,0.155,0.16,0.17,0.17,0.18,0.185,0.185'
    SBC=A10 '0.010,0.010,0.010,0.011,0.011,0.011,0.012,0.012,0.012,0.012'
    AR=A10 '0.24,0.23,0.22,0.21,0.205,0.20,0.20,0.20,0.20,0.20'
    Inventory=A10 '0.08,0.07,0.07,0.07,0.075,0.08,0.08,0.08,0.08,0.08'
    OtherCA=A10 '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010'
    AP=A10 '0.16,0.16,0.16,0.155,0.155,0.15,0.15,0.15,0.15,0.15'
    OtherCL=A10 '0.030,0.030,0.030,0.030,0.030,0.030,0.030,0.030,0.030,0.030'
    Deposits=A10 '0.10,0.10,0.10,0.09,0.08,0.08,0.08,0.08,0.08,0.08'
    Interest=A10 '0.055,0.055,0.055,0.055,0.058,0.058,0.060,0.060,0.060,0.060'
    Qualified=@(1,1,2,2,3,3,4,4,5,5); Coverage=@(35,38,42,45,48,45,43,42,41,40)
    Platform=@(0,0,1,1,1,1,1,1,1,1); Tight=@(1,1,1,1,1,0,0,0,0,0)
    SCAPerf=@(100,100,100,100,98,98,97,97,96,96); Erosion=@(0,0,0,0,0,0,0,0,0,0); Default=@(0,0,0,0,0,0,0,0,0,0)
}
$scenarios.O2=[ordered]@{
    Name='Contracted Scarcity'; Probability=[decimal]0.30
    QSeq=@([decimal]0.025,[decimal]0.020,[decimal]0.015,[decimal]0.015)
    Volume=A10 '0.13,0.10,0.08,0.06,0.05,0.04,0.035,0.03,0.025,0.02'
    ASP=A10 '0.65,0.02,0.01,0.00,0.00,0.00,0.005,0.008,0.01,0.015'
    Gross=A10 '0.85,0.75,0.65,0.55,0.48,0.43,0.40,0.38,0.37,0.36'
    Opex=A10 '0.030,0.032,0.035,0.038,0.042,0.045,0.047,0.048,0.049,0.050'
    Capex=A10 '0.22,0.27,0.27,0.24,0.24,0.24,0.23,0.23,0.23,0.23'
    DA=A10 '0.05,0.07,0.07,0.09,0.09,0.09,0.10,0.10,0.10,0.10'
    Tax=A10 '0.155,0.155,0.155,0.155,0.16,0.17,0.17,0.18,0.185,0.185'
    SBC=A10 '0.010,0.010,0.010,0.011,0.011,0.011,0.012,0.012,0.012,0.012'
    AR=A10 '0.24,0.23,0.22,0.21,0.205,0.20,0.20,0.20,0.20,0.20'
    Inventory=A10 '0.08,0.07,0.07,0.075,0.08,0.08,0.08,0.08,0.08,0.08'
    OtherCA=A10 '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010'
    AP=A10 '0.16,0.16,0.16,0.155,0.155,0.15,0.15,0.15,0.15,0.15'
    OtherCL=A10 '0.030,0.030,0.030,0.030,0.030,0.030,0.030,0.030,0.030,0.030'
    Deposits=A10 '0.10,0.10,0.09,0.07,0.05,0.03,0.02,0.02,0.02,0.02'
    Interest=A10 '0.055,0.055,0.055,0.055,0.058,0.058,0.060,0.060,0.060,0.060'
    Qualified=@(1,1,1,1,1,1,1,1,1,1); Coverage=@(35,38,40,42,35,25,20,20,20,20)
    Platform=@(0,0,0,0,0,0,0,0,0,0); Tight=@(1,1,1,1,0,0,0,0,0,0)
    SCAPerf=@(100,100,98,96,94,93,92,92,92,92); Erosion=@(0,0,0,0,0,0,0,0,0,0); Default=@(0,0,0,0,0,0,0,0,0,0)
}
$scenarios.O3=[ordered]@{
    Name='Managed Reversion'; Probability=[decimal]0.38
    QSeq=@([decimal]0.010,[decimal]0.000,[decimal]-0.020,[decimal]-0.080)
    Volume=A10 '0.10,0.10,0.05,0.03,0.08,0.08,0.06,0.04,0.03,0.02'
    ASP=A10 '0.62,-0.05,-0.30,-0.28,0.08,0.06,0.00,0.00,0.005,0.015'
    Gross=A10 '0.82,0.60,0.10,0.05,0.35,0.45,0.38,0.34,0.32,0.30'
    Opex=A10 '0.035,0.040,0.065,0.070,0.060,0.055,0.055,0.058,0.060,0.060'
    Capex=A10 '0.24,0.28,0.25,0.25,0.22,0.22,0.20,0.20,0.20,0.20'
    DA=A10 '0.06,0.07,0.15,0.15,0.12,0.12,0.11,0.11,0.11,0.11'
    Tax=A10 '0.155,0.155,0.155,0.155,0.16,0.17,0.17,0.18,0.185,0.185'
    SBC=A10 '0.010,0.011,0.015,0.016,0.015,0.014,0.013,0.013,0.013,0.013'
    AR=A10 '0.24,0.23,0.22,0.20,0.21,0.21,0.20,0.20,0.20,0.20'
    Inventory=A10 '0.08,0.09,0.16,0.18,0.13,0.11,0.10,0.09,0.09,0.09'
    OtherCA=A10 '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010'
    AP=A10 '0.16,0.16,0.18,0.18,0.17,0.16,0.15,0.15,0.15,0.15'
    OtherCL=A10 '0.030,0.030,0.030,0.030,0.030,0.030,0.030,0.030,0.030,0.030'
    Deposits=A10 '0.08,0.07,0.05,0.03,0.02,0.015,0.01,0.01,0.01,0.01'
    Interest=A10 '0.055,0.055,0.060,0.065,0.065,0.062,0.060,0.060,0.060,0.060'
    Qualified=@(1,1,1,1,1,1,1,1,1,1); Coverage=@(35,35,30,25,20,15,10,10,10,10)
    Platform=@(0,0,0,0,0,0,0,0,0,0); Tight=@(1,1,0,0,0,0,0,0,0,0)
    SCAPerf=@(100,96,90,88,90,92,94,94,94,94); Erosion=@(0,0,0,0,0,0,0,0,0,0); Default=@(0,0,0,0,0,0,0,0,0,0)
}
$scenarios.O4=[ordered]@{
    Name='Competitive Erosion'; Probability=[decimal]0.12
    QSeq=@([decimal]-0.020,[decimal]-0.050,[decimal]-0.080,[decimal]-0.100)
    Volume=A10 '0.08,0.02,0.00,0.00,0.00,0.01,0.015,0.02,0.02,0.02'
    ASP=A10 '0.52,-0.28,-0.25,0.00,0.00,0.00,0.00,0.00,0.005,0.015'
    Gross=A10 '0.70,0.05,0.00,0.20,0.25,0.30,0.225,0.215,0.205,0.195'
    Opex=A10 '0.050,0.080,0.085,0.080,0.080,0.080,0.080,0.080,0.080,0.080'
    Capex=A10 '0.26,0.25,0.25,0.20,0.20,0.20,0.19,0.19,0.19,0.19'
    DA=A10 '0.07,0.15,0.15,0.15,0.15,0.15,0.13,0.13,0.13,0.13'
    Tax=A10 '0.155,0.18,0.18,0.18,0.19,0.20,0.20,0.20,0.20,0.20'
    SBC=A10 '0.012,0.017,0.018,0.018,0.017,0.017,0.016,0.016,0.016,0.016'
    AR=A10 '0.24,0.25,0.25,0.23,0.22,0.21,0.20,0.20,0.20,0.20'
    Inventory=A10 '0.09,0.18,0.20,0.17,0.15,0.13,0.12,0.11,0.11,0.11'
    OtherCA=A10 '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010'
    AP=A10 '0.16,0.19,0.19,0.18,0.17,0.16,0.15,0.15,0.15,0.15'
    OtherCL=A10 '0.030,0.030,0.030,0.030,0.030,0.030,0.030,0.030,0.030,0.030'
    Deposits=A10 '0.06,0.03,0.01,0.00,0.00,0.00,0.00,0.00,0.00,0.00'
    Interest=A10 '0.060,0.070,0.075,0.075,0.075,0.075,0.072,0.070,0.070,0.070'
    Qualified=@(1,0,0,0,0,0,0,0,0,0); Coverage=@(35,25,15,10,5,5,5,5,5,5)
    Platform=@(0,0,0,0,0,0,0,0,0,0); Tight=@(1,0,0,0,0,0,0,0,0,0)
    SCAPerf=@(95,75,65,60,60,60,60,60,60,60); Erosion=@(0,1,1,1,1,1,1,1,1,1); Default=@(0,0,0,0,0,0,0,0,0,0)
}
$scenarios.O5=[ordered]@{
    Name='Solvency Failure'; Probability=[decimal]0.02
    QSeq=@([decimal]-0.050,[decimal]-0.100,[decimal]-0.150,[decimal]-0.200)
    Volume=A10 '0.05,-0.20,0,0,0,0,0,0,0,0'; ASP=A10 '0.45,-0.375,0,0,0,0,0,0,0,0'
    Gross=A10 '0.55,-0.20,0,0,0,0,0,0,0,0'; Opex=A10 '0.070,0.120,0,0,0,0,0,0,0,0'
    Capex=A10 '0.30,0.30,0,0,0,0,0,0,0,0'; DA=A10 '0.08,0.18,0,0,0,0,0,0,0,0'
    Tax=A10 '0.155,0.20,0,0,0,0,0,0,0,0'; SBC=A10 '0.015,0.020,0,0,0,0,0,0,0,0'
    AR=A10 '0.24,0.30,0,0,0,0,0,0,0,0'; Inventory=A10 '0.10,0.25,0,0,0,0,0,0,0,0'
    OtherCA=A10 '0.01,0.01,0,0,0,0,0,0,0,0'; AP=A10 '0.16,0.22,0,0,0,0,0,0,0,0'
    OtherCL=A10 '0.03,0.03,0,0,0,0,0,0,0,0'; Deposits=A10 '0.05,0.00,0,0,0,0,0,0,0,0'
    Interest=A10 '0.065,0.10,0,0,0,0,0,0,0,0'
    Qualified=@(1,0,0,0,0,0,0,0,0,0); Coverage=@(30,0,0,0,0,0,0,0,0,0)
    Platform=@(0,0,0,0,0,0,0,0,0,0); Tight=@(1,0,0,0,0,0,0,0,0,0)
    SCAPerf=@(90,20,0,0,0,0,0,0,0,0); Erosion=@(0,1,1,1,1,1,1,1,1,1); Default=@(0,1,1,1,1,1,1,1,1,1)
    FailurePeriod=2
}

$probabilitySum=[decimal]0
$scenarios.GetEnumerator() | ForEach-Object { $probabilitySum += $_.Value.Probability }
if ([math]::Abs([double]($probabilitySum-[decimal]1)) -gt 0.000000001) { throw "Probability sum $probabilitySum" }

function Get-P1SegmentRevenue([hashtable]$scenario,[string]$segment) {
    $q1=$guidedQ1Revenue*($q4SegmentRevenue[$segment]/$q4SegmentTotal)
    $adjust=$segmentQuarterAdjustment[$segment]
    $q2=$q1*([decimal]1+$scenario.QSeq[0]+$adjust)
    $q3=$q2*([decimal]1+$scenario.QSeq[1]+$adjust)
    $q4=$q3*([decimal]1+$scenario.QSeq[2]+$adjust)
    $q1next=$q4*([decimal]1+$scenario.QSeq[3]+$adjust)
    return $q1*$remainingFraction+$q2+$q3+$q4+$q1next*$elapsedFraction
}

function Build-Scenario([string]$id,[hashtable]$s,[decimal]$discountRate,[bool]$zeroBorrowing,[bool]$preFadeTerminal) {
    $rows=@(); $segmentRows=@(); $testRows=@()
    $prevSegment=@{}
    $segments | ForEach-Object { $prevSegment[$_]=[decimal]$baseSegmentRevenue[$_] }
    $beginPPE=$opening.PPE; $beginAR=$opening.AR; $beginInv=$opening.Inventory; $beginOCA=$opening.OtherCA
    $beginAP=$opening.AP; $beginOCL=$opening.OtherCL; $beginDeposits=$opening.Deposits
    $beginDebt=$opening.Debt; $nol=[decimal]0; $pvExplicit=[decimal]0

    for ($i=0; $i -lt 10; $i++) {
        $t=$i+1
        $failed=($s.Contains('FailurePeriod') -and $t -gt [int]$s.FailurePeriod)
        if ($failed) {
            $rows += [pscustomobject]@{ID=$id;Period=$t;EndDate=$periodDates[$i];Revenue=[decimal]0;GrossProfit=[decimal]0;Opex=[decimal]0;OperatingIncome=[decimal]0;Interest=[decimal]0;Tax=[decimal]0;NetIncome=[decimal]0;SBC=[decimal]0;DA=[decimal]0;Capex=[decimal]0;WCInvestment=[decimal]0;OtherReinvestment=[decimal]0;NetBorrowing=[decimal]0;OwnerCash=[decimal]0;PV=[decimal]0;PPE=[decimal]0;AR=[decimal]0;Inventory=[decimal]0;OtherCA=[decimal]0;AP=[decimal]0;OtherCL=[decimal]0;Deposits=[decimal]0;InvestedCapital=[decimal]0;Debt=[decimal]0;OwnerCashMargin=[decimal]0;NOPAT=[decimal]0}
            continue
        }

        $segmentRevenue=@{}; $segmentGrossProfit=[decimal]0; $revenue=[decimal]0
        foreach ($seg in $segments) {
            if ($t -eq 1) {
                $segRev=Get-P1SegmentRevenue $s $seg
                $segVol= if ($seg -eq 'CMBU') {[decimal]0.15} elseif ($seg -eq 'CDBU') {[decimal]0.18} elseif ($seg -eq 'MCBU') {[decimal]0.00} else {[decimal]0.05}
                $segASP=($segRev/$prevSegment[$seg])/([decimal]1+$segVol)-[decimal]1
            } else {
                $fade=[decimal](10-$t)/[decimal]8
                if ($fade -lt 0) { $fade=[decimal]0 }
                $segVol=$s.Volume[$i]+$segmentVolumeAdjustment[$seg]*$fade
                $segASP=$s.ASP[$i]+$segmentASPAdjustment[$seg]*$fade
                $segRev=$prevSegment[$seg]*([decimal]1+$segVol)*([decimal]1+$segASP)
            }
            $segmentRevenue[$seg]=$segRev; $revenue+=$segRev
            $segGrossMargin=MaxD ([decimal]-0.50) (MinD ([decimal]0.95) ($s.Gross[$i]+$segmentGrossSpread[$seg]))
            $segmentGrossProfit += $segRev*$segGrossMargin
            $segmentRows += [pscustomobject]@{ID=$id;Period=$t;EndDate=$periodDates[$i];Segment=$seg;VolumeGrowth=$segVol;ASPChange=$segASP;Revenue=$segRev;GrossMargin=$segGrossMargin}
            $prevSegment[$seg]=$segRev
        }

        $grossProfit=$segmentGrossProfit
        $opex=$revenue*$s.Opex[$i]
        $operatingIncome=$grossProfit-$opex
        $interest=$beginDebt*$s.Interest[$i]
        $pretax=$operatingIncome-$interest
        if ($pretax -lt 0) { $nol += -$pretax; $tax=[decimal]0 }
        else {
            $taxable=MaxD ([decimal]0) ($pretax-$nol)
            $nol=MaxD ([decimal]0) ($nol-$pretax)
            $tax=$taxable*$s.Tax[$i]
        }
        $netIncome=$pretax-$tax
        $sbc=$revenue*$s.SBC[$i]
        $da=$revenue*$s.DA[$i]
        $capex=$revenue*$s.Capex[$i]

        $endAR=$revenue*$s.AR[$i]; $endInv=$revenue*$s.Inventory[$i]; $endOCA=$revenue*$s.OtherCA[$i]
        $endAP=$revenue*$s.AP[$i]; $endOCL=$revenue*$s.OtherCL[$i]; $endDeposits=$revenue*$s.Deposits[$i]
        $beginNWC=$beginAR+$beginInv+$beginOCA-$beginAP-$beginOCL
        $endNWC=$endAR+$endInv+$endOCA-$endAP-$endOCL
        $wcInvestment=$endNWC-$beginNWC
        $otherReinvestment=-($endDeposits-$beginDeposits)
        $operatingNetInvestment=$capex-$da+$wcInvestment+$otherReinvestment
        $netBorrowing=if ($zeroBorrowing) {[decimal]0} else {$L*$operatingNetInvestment}
        if ($beginDebt+$netBorrowing -lt 0) { $netBorrowing=-$beginDebt }
        $endDebt=$beginDebt+$netBorrowing
        $endPPE=$beginPPE+$capex-$da
        $investedCapital=$endPPE+$endAR+$endInv+$endOCA-$endAP-$endOCL-$endDeposits
        $ownerCash=$netIncome+$da-$capex-$wcInvestment-$otherReinvestment+$netBorrowing
        $df=Discount-Factor $discountRate $t
        $pv=$ownerCash/$df; $pvExplicit+=$pv
        $nopat=$operatingIncome*([decimal]1-$s.Tax[$i])
        $ocMargin=if ($revenue -eq 0) {[decimal]0} else {$ownerCash/$revenue}

        $rows += [pscustomobject]@{ID=$id;Period=$t;EndDate=$periodDates[$i];Revenue=$revenue;GrossProfit=$grossProfit;Opex=$opex;OperatingIncome=$operatingIncome;Interest=$interest;Tax=$tax;NetIncome=$netIncome;SBC=$sbc;DA=$da;Capex=$capex;WCInvestment=$wcInvestment;OtherReinvestment=$otherReinvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;PV=$pv;PPE=$endPPE;AR=$endAR;Inventory=$endInv;OtherCA=$endOCA;AP=$endAP;OtherCL=$endOCL;Deposits=$endDeposits;InvestedCapital=$investedCapital;Debt=$endDebt;OwnerCashMargin=$ocMargin;NOPAT=$nopat}

        $assignedPass=1
        if ($id -eq 'O1') {
            if ($t -ge 4 -and !($s.Qualified[$i] -ge 2 -and $s.Coverage[$i] -ge 40 -and $s.Platform[$i] -eq 1)) {$assignedPass=0}
            if ($t -ge 7 -and $ocMargin -lt [decimal]0.15) {$assignedPass=0}
        } elseif ($id -eq 'O2') {
            if ($t -le 4 -and !($s.Tight[$i] -eq 1 -and $s.SCAPerf[$i] -ge 90)) {$assignedPass=0}
            if ($s.Platform[$i] -eq 1 -or $s.Erosion[$i] -eq 1 -or $s.Default[$i] -eq 1) {$assignedPass=0}
        } elseif ($id -eq 'O3') {
            if ($s.Platform[$i] -eq 1 -or $s.Erosion[$i] -eq 1 -or $s.Default[$i] -eq 1) {$assignedPass=0}
        } elseif ($id -eq 'O4') {
            if ($t -ge 2 -and $s.Erosion[$i] -ne 1) {$assignedPass=0}
            if ($t -eq 10) {
                $lateMarginSum=$ocMargin
                $rows | Where-Object {$_.Period -ge 7 -and $_.Period -le 9} | ForEach-Object {$lateMarginSum += $_.OwnerCashMargin}
                if (($lateMarginSum/[decimal]4) -gt [decimal]0.05) {$assignedPass=0}
            }
            if ($s.Default[$i] -eq 1) {$assignedPass=0}
        } elseif ($id -eq 'O5') {
            if ($t -ge 2 -and $s.Default[$i] -ne 1) {$assignedPass=0}
        }
        $testRows += [pscustomobject]@{ID=$id;Period=$t;EndDate=$periodDates[$i];Default=$s.Default[$i];QualifiedGenerations=$s.Qualified[$i];CoveragePct=$s.Coverage[$i];PlatformEvidence=$s.Platform[$i];SupplyTight=$s.Tight[$i];SCAPerformancePct=$s.SCAPerf[$i];Erosion=$s.Erosion[$i];OwnerCashMarginPct=Pct $ocMargin;AssignedPathPass=$assignedPass}

        $beginPPE=$endPPE; $beginAR=$endAR; $beginInv=$endInv; $beginOCA=$endOCA
        $beginAP=$endAP; $beginOCL=$endOCL; $beginDeposits=$endDeposits; $beginDebt=$endDebt
    }

    $terminalValue=[decimal]0; $terminalPV=[decimal]0; $terminalRevenue=[decimal]0; $terminalOwnerCash=[decimal]0
    $terminalGrossMargin=[decimal]0; $terminalOpex=[decimal]0; $terminalOperatingIncome=[decimal]0
    $terminalNI=[decimal]0; $terminalDA=[decimal]0; $terminalCapex=[decimal]0; $terminalWC=[decimal]0
    $terminalOther=[decimal]0; $terminalBorrowing=[decimal]0; $terminalOperatingInvestment=[decimal]0; $terminalNOPAT=[decimal]0; $terminalIC=[decimal]0
    $terminalReinvestmentRate=[decimal]0; $impliedRONIC=[decimal]0; $balanceSheetRONIC=[decimal]0
    if (!$s.Contains('FailurePeriod')) {
        $year10=$rows[9]
        $terminalRevenue=$year10.Revenue*([decimal]1+$terminalG)
        $ratioIndex=if ($preFadeTerminal) {6} else {9}
        $grossMargin=$s.Gross[$ratioIndex]; $terminalGrossMargin=$grossMargin; $opexPct=$s.Opex[$ratioIndex]
        $terminalOpex=$terminalRevenue*$opexPct
        $terminalOperatingIncome=$terminalRevenue*($grossMargin-$opexPct)
        $terminalInterest=$year10.Debt*$s.Interest[$ratioIndex]
        $terminalPretax=$terminalOperatingIncome-$terminalInterest
        $terminalTax=MaxD ([decimal]0) ($terminalPretax*$s.Tax[$ratioIndex])
        $terminalNI=$terminalPretax-$terminalTax
        $terminalDA=$terminalRevenue*$s.DA[$ratioIndex]
        $terminalCapex=$terminalRevenue*$s.Capex[$ratioIndex]
        $terminalAR=$terminalRevenue*$s.AR[$ratioIndex]; $terminalInv=$terminalRevenue*$s.Inventory[$ratioIndex]
        $terminalOCA=$terminalRevenue*$s.OtherCA[$ratioIndex]; $terminalAP=$terminalRevenue*$s.AP[$ratioIndex]
        $terminalOCL=$terminalRevenue*$s.OtherCL[$ratioIndex]; $terminalDeposits=$terminalRevenue*$s.Deposits[$ratioIndex]
        $terminalNWC=$terminalAR+$terminalInv+$terminalOCA-$terminalAP-$terminalOCL
        $year10NWC=$year10.AR+$year10.Inventory+$year10.OtherCA-$year10.AP-$year10.OtherCL
        $terminalWC=$terminalNWC-$year10NWC
        $terminalOther=-($terminalDeposits-$year10.Deposits)
        $terminalOperatingInvestment=$terminalCapex-$terminalDA+$terminalWC+$terminalOther
        $terminalBorrowing=if ($zeroBorrowing) {[decimal]0} else {$L*$terminalOperatingInvestment}
        $terminalOwnerCash=$terminalNI+$terminalDA-$terminalCapex-$terminalWC-$terminalOther+$terminalBorrowing
        $terminalValue=$terminalOwnerCash/($discountRate-$terminalG)
        $terminalPV=$terminalValue/(Discount-Factor $discountRate 10)
        $terminalNOPAT=$terminalOperatingIncome*([decimal]1-$s.Tax[$ratioIndex])
        $terminalReinvestmentRate=if ($terminalNOPAT -eq 0) {[decimal]0} else {$terminalOperatingInvestment/$terminalNOPAT}
        $impliedRONIC=if ($terminalReinvestmentRate -eq 0) {[decimal]0} else {$terminalG/$terminalReinvestmentRate}
        $terminalPPE=$year10.PPE+$terminalCapex-$terminalDA
        $terminalIC=$terminalPPE+$terminalAR+$terminalInv+$terminalOCA-$terminalAP-$terminalOCL-$terminalDeposits
        $deltaIC=$terminalIC-$year10.InvestedCapital; $deltaNOPAT=$terminalNOPAT-$year10.NOPAT
        $balanceSheetRONIC=if ($deltaIC -eq 0) {[decimal]0} else {$deltaNOPAT/$deltaIC}
    }

    $equityUnfloored=$pvExplicit+$terminalPV+$excessAssets+$valuationDateStub
    $equity=MaxD ([decimal]0) $equityUnfloored
    $perShare=$equity/$shares
    return [pscustomobject]@{ID=$id;Rows=$rows;SegmentRows=$segmentRows;TestRows=$testRows;PVExplicit=$pvExplicit;TerminalValue=$terminalValue;TerminalPV=$terminalPV;TerminalRevenue=$terminalRevenue;TerminalGrossMargin=$terminalGrossMargin;TerminalOpex=$terminalOpex;TerminalOperatingIncome=$terminalOperatingIncome;TerminalNI=$terminalNI;TerminalDA=$terminalDA;TerminalCapex=$terminalCapex;TerminalWC=$terminalWC;TerminalOther=$terminalOther;TerminalBorrowing=$terminalBorrowing;TerminalOperatingInvestment=$terminalOperatingInvestment;TerminalNOPAT=$terminalNOPAT;TerminalInvestedCapital=$terminalIC;TerminalOwnerCash=$terminalOwnerCash;TerminalReinvestmentRate=$terminalReinvestmentRate;ImpliedRONIC=$impliedRONIC;BalanceSheetRONIC=$balanceSheetRONIC;UnflooredEquity=$equityUnfloored;Equity=$equity;PerShare=$perShare}
}

$results=[ordered]@{}
foreach ($entry in $scenarios.GetEnumerator()) {
    $id=$entry.Key; $s=$entry.Value
    $base=Build-Scenario $id $s $r $false $false
    $zero=Build-Scenario $id $s $r $true $false
    $lower=Build-Scenario $id $s ($r-[decimal]0.01) $false $false
    $higher=Build-Scenario $id $s ($r+[decimal]0.01) $false $false
    $prefade=Build-Scenario $id $s $r $false $true
    $results[$id]=[pscustomobject]@{Base=$base;Zero=$zero;Lower=$lower;Higher=$higher;PreFade=$prefade}
}

Write-Output "Constants: Treasury=$treasury10Y ERP=$impliedERP r=$r shares=$shares excessAssets=$excessAssets openingIC=$openingInvestedCapital L=$L valuationDateStub=$valuationDateStub probabilitySum=$probabilitySum"
foreach ($entry in $results.GetEnumerator()) {
    $id=$entry.Key; $bundle=$entry.Value; $s=$scenarios[$id]
    Write-Output "`n===== $id $($s.Name) ====="
    Write-Output 'Segment drivers and revenue'
    $bundle.Base.SegmentRows | ForEach-Object {[pscustomobject]@{Period=$_.Period;EndDate=$_.EndDate;Segment=$_.Segment;VolumePct=Pct $_.VolumeGrowth;ASPPct=Pct $_.ASPChange;Revenue=[math]::Round([double]$_.Revenue,0);GrossMarginPct=Pct $_.GrossMargin}} | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
    Write-Output 'Income, owner cash, and valuation schedule'
    $bundle.Base.Rows | ForEach-Object {[pscustomobject]@{P=$_.Period;End=$_.EndDate;Revenue=[math]::Round([double]$_.Revenue,0);GrossProfit=[math]::Round([double]$_.GrossProfit,0);Opex=[math]::Round([double]$_.Opex,0);OpIncome=[math]::Round([double]$_.OperatingIncome,0);Interest=[math]::Round([double]$_.Interest,0);Tax=[math]::Round([double]$_.Tax,0);NetIncome=[math]::Round([double]$_.NetIncome,0);SBC=[math]::Round([double]$_.SBC,0);DA=[math]::Round([double]$_.DA,0);Capex=[math]::Round([double]$_.Capex,0);WC=[math]::Round([double]$_.WCInvestment,0);OtherReinv=[math]::Round([double]$_.OtherReinvestment,0);NetBorrow=[math]::Round([double]$_.NetBorrowing,0);OwnerCash=[math]::Round([double]$_.OwnerCash,0);PV=[math]::Round([double]$_.PV,0)}} | Format-Table -AutoSize | Out-String -Width 260 | Write-Output
    Write-Output 'Owner cash bridge detail'
    $bundle.Base.Rows | ForEach-Object {[pscustomobject]@{P=$_.Period;End=$_.EndDate;NetIncome=[math]::Round([double]$_.NetIncome,0);DA=[math]::Round([double]$_.DA,0);Capex=[math]::Round([double]$_.Capex,0);WC=[math]::Round([double]$_.WCInvestment,0);OtherReinv=[math]::Round([double]$_.OtherReinvestment,0);NetBorrow=[math]::Round([double]$_.NetBorrowing,0);OwnerCash=[math]::Round([double]$_.OwnerCash,0);OwnerCashMarginPct=Pct $_.OwnerCashMargin;PV=[math]::Round([double]$_.PV,0)}} | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
    Write-Output 'Operating balance sheet'
    $bundle.Base.Rows | ForEach-Object {[pscustomobject]@{P=$_.Period;End=$_.EndDate;PPE=[math]::Round([double]$_.PPE,0);AR=[math]::Round([double]$_.AR,0);Inventory=[math]::Round([double]$_.Inventory,0);OtherCA=[math]::Round([double]$_.OtherCA,0);AP=[math]::Round([double]$_.AP,0);OtherCL=[math]::Round([double]$_.OtherCL,0);Deposits=[math]::Round([double]$_.Deposits,0);InvestedCapital=[math]::Round([double]$_.InvestedCapital,0);Debt=[math]::Round([double]$_.Debt,0)}} | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
    Write-Output 'Partition variables'
    $bundle.Base.TestRows | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
    Write-Output ("Valuation: explicitPV={0:N0}; terminalRevenue={1:N0}; terminalOwnerCash={2:N0}; terminalPV={3:N0}; unflooredEquity={4:N0}; perShare={5:N2}; zeroBorrowPerShare={6:N2}; r-100bp={7:N2}; r+100bp={8:N2}; preFadePerShare={9:N2}; terminalReinvestmentRate={10:P2}; impliedRONIC={11:P2}; balanceSheetRONIC={12:P2}" -f $bundle.Base.PVExplicit,$bundle.Base.TerminalRevenue,$bundle.Base.TerminalOwnerCash,$bundle.Base.TerminalPV,$bundle.Base.UnflooredEquity,$bundle.Base.PerShare,$bundle.Zero.PerShare,$bundle.Lower.PerShare,$bundle.Higher.PerShare,$bundle.PreFade.PerShare,$bundle.Base.TerminalReinvestmentRate,$bundle.Base.ImpliedRONIC,$bundle.Base.BalanceSheetRONIC)
}

$weighted=[decimal]0
Write-Output "`nOutcome valuation summary"
$scenarios.GetEnumerator() | ForEach-Object {
    $id=$_.Key; $value=$results[$id].Base.PerShare; $effect=$_.Value.Probability*$value; $weighted+=$effect
    [pscustomobject]@{ID=$id;Name=$_.Value.Name;Probability=$_.Value.Probability;PerShare=$value;WeightedContribution=$effect;ZeroBorrowingPerShare=$results[$id].Zero.PerShare}
} | Format-Table -AutoSize | Out-String | Write-Output
Write-Output "Probability-weighted scenario value per share = $weighted"
