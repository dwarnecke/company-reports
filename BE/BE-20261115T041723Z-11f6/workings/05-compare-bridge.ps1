$ErrorActionPreference = 'Stop'

# Compare-stage convention bridge built from the independently corrected Bloom Energy DCF.
# USD millions except MW, shares (millions), and decimal rates.

[decimal]$control = [decimal]2 + [decimal]3
if ($control -ne [decimal]5) { throw 'Decimal control failed.' }

function A([string]$Text) {
    $culture = [System.Globalization.CultureInfo]::InvariantCulture
    return @($Text.Split(',') | ForEach-Object {
        [decimal]::Parse($_.Trim(), $culture)
    })
}
function MinD([decimal]$X, [decimal]$Y) { if ($X -lt $Y) { $X } else { $Y } }
function MaxD([decimal]$X, [decimal]$Y) { if ($X -gt $Y) { $X } else { $Y } }
function R2([decimal]$X) { [math]::Round($X, 2) }
function P2([decimal]$X) { [math]::Round([decimal]100 * $X, 2) }
function SqrtD([decimal]$X) {
    if ($X -lt 0) { throw 'Cannot take square root of a negative decimal.' }
    if ($X -eq 0) { return [decimal]0 }
    [decimal]$guess=$X
    for ($i=0;$i -lt 30;$i++) { $guess=($guess+$X/$guess)/[decimal]2 }
    return $guess
}

# Rate and balance-sheet facts.
[decimal]$treasury = [decimal]0.0515
[decimal]$erp = [decimal]0.0441
[decimal]$r = $treasury + $erp
[decimal]$reportedDilutedShares = [decimal]324.289
[decimal]$coverShares = [decimal]295.656689
[decimal]$q3OptionsAndAwards = [decimal]15.610
[decimal]$q3ConvertibleShares = [decimal]13.922
[decimal]$debtConsistentShares = $coverShares + $q3OptionsAndAwards
[decimal]$excessAssets = [decimal]1886.702
[decimal]$totalAssets = [decimal]6571.583
[decimal]$totalLiabilities = [decimal]4608.473
[decimal]$reportedDebt = [decimal]2476.449
[decimal]$icSep30 = ($totalAssets - $excessAssets) -
    ($totalLiabilities - $reportedDebt)
[decimal]$L = $reportedDebt / $icSep30

# Independently rebuilt TTM baseline: FY2025 + 9M2026 - 9M2025.
$ttmInputs = @(
    [pscustomobject]@{Line='Revenue'; FY=[decimal]2023.994; CY=[decimal]3052.256; PY=[decimal]1246.311},
    [pscustomobject]@{Line='Net income common'; FY=[decimal]-88.434; CY=[decimal]517.214; PY=[decimal]-89.526},
    [pscustomobject]@{Line='D&A'; FY=[decimal]50.566; CY=[decimal]40.830; PY=[decimal]37.382},
    [pscustomobject]@{Line='Capex'; FY=[decimal]56.759; CY=[decimal]231.310; PY=[decimal]33.805},
    [pscustomobject]@{Line='Working-capital investment'; FY=[decimal]175.093; CY=[decimal]185.367; PY=[decimal]428.774},
    [pscustomobject]@{Line='SBC expense'; FY=[decimal]145.015; CY=[decimal]173.515; PY=[decimal]100.532}
)
$ttm = @($ttmInputs | ForEach-Object {
    [pscustomobject]@{Line=$_.Line; FY=$_.FY; CY=$_.CY; PY=$_.PY; TTM=$_.FY+$_.CY-$_.PY}
})

# Other TTM reinvestment and net borrowing are stated separately because they
# are not rows in the six-line baseline table.
[decimal]$ttmOtherLongTerm = [decimal]287.488
[decimal]$ttmAffiliate = [decimal]38.498
[decimal]$ttmNetNotes = [decimal]1522.708
[decimal]$ttmNetFinancingObligations = [decimal]-20.058
[decimal]$ttmOwnerCash = [decimal]518.306 + [decimal]54.014 -
    [decimal]254.264 - [decimal]-68.314 - $ttmOtherLongTerm -
    $ttmAffiliate + $ttmNetNotes + $ttmNetFinancingObligations

# Roll the September 30 operating balance sheet to the November 14 valuation
# date using the exact method disclosed in the Model report, but recompute it
# here from raw balance-sheet inputs.
[decimal]$ppeSep30 = [decimal]539.726
[decimal]$nwcSep30 = [decimal]634.743 + [decimal]792.833 + [decimal]927.670 +
    [decimal]95.743 + [decimal]90.967 + [decimal]178.244 -
    [decimal]493.033 - [decimal]70.267 - [decimal]479.782 - [decimal]278.985
[decimal]$otherSep30 = $icSep30 - $ppeSep30 - $nwcSep30
[decimal]$centralP1Revenue = [decimal]1350 * [decimal]3.70 +
    ([decimal]1350 * [decimal]3.70 * [decimal]0.06) +
    (([decimal]1800 + ([decimal]1800 + [decimal]0.80 * [decimal]1350)) /
        [decimal]2 * [decimal]0.145) + [decimal]40
[decimal]$stubFraction = [decimal]45 / [decimal]410
[decimal]$ppe0 = $ppeSep30 + [decimal]153.487 * [decimal]45 / [decimal]92 -
    [decimal]13.805 * [decimal]45 / [decimal]92
[decimal]$nwc0 = $nwcSep30 + $stubFraction *
    ($centralP1Revenue * [decimal]0.32 - $nwcSep30)
[decimal]$other0 = $otherSep30 + $stubFraction *
    ($centralP1Revenue * [decimal]0.12 - $otherSep30)
[decimal]$ic0 = $ppe0 + $nwc0 + $other0
[decimal]$debt0 = $reportedDebt + $L * ($ic0 - $icSep30)

[decimal]$legacyRate = [decimal]0.0135
[decimal]$refinanceRate = [decimal]0.0740
[decimal]$fedRate = [decimal]0.21
[decimal]$stateRate = [decimal]0.03
[decimal]$allTaxRate = $fedRate + $stateRate
[decimal]$serviceRate = [decimal]0.145
[decimal]$serviceAttach = [decimal]0.80
[decimal]$openingServiceMW = [decimal]1800
[decimal]$facilityCapacity = [decimal]510

$scenarios = @(
    [pscustomobject]@{
        ID='O1'; Name='Power Platform'; Probability=[decimal]0.28; G=[decimal]0.025; RONIC=$r; Default=$false
        MW=A '1500,1800,2100,2300,2450,2500,2500,2450,2400,2350'
        Price=A '3.70,3.72,3.74,3.76,3.78,3.79,3.80,3.81,3.82,3.83'
        Install=A '0.060,0.055,0.050,0.045,0.040,0.040,0.040,0.040,0.040,0.040'
        ProductGM=A '0.370,0.385,0.400,0.400,0.380,0.360,0.340,0.325,0.315,0.310'
        InstallGM=A '-0.080,-0.050,-0.020,0,0,0,0,0,0,0'
        ServiceGM=A '0.180,0.200,0.220,0.240,0.250,0.250,0.240,0.230,0.225,0.220'
        ElectricGM=A '0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200'
        Opex=A '0.155,0.140,0.125,0.115,0.115,0.120,0.130,0.130,0.128,0.127'
        DA=A '0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018'
        Capex=A '0.060,0.060,0.055,0.050,0.045,0.040,0.035,0.030,0.027,0.025'
        NWC=A '0.300,0.270,0.240,0.210,0.180,0.160,0.140,0.125,0.115,0.105'
        Other=A '0.140,0.130,0.120,0.105,0.090,0.075,0.065,0.055,0.0475,0.040'
        Electric=A '40,41,42,43,44,45,46,47,48,49'
    },
    [pscustomobject]@{
        ID='O2'; Name='AI Bridge'; Probability=[decimal]0.42; G=[decimal]0.025; RONIC=$r; Default=$false
        MW=A '1350,1550,1700,1600,1450,1250,1050,900,850,850'
        Price=A '3.70,3.68,3.65,3.60,3.55,3.50,3.45,3.40,3.38,3.38'
        Install=A '0.060,0.055,0.050,0.045,0.040,0.040,0.040,0.040,0.040,0.040'
        ProductGM=A '0.360,0.370,0.370,0.350,0.330,0.310,0.300,0.290,0.285,0.280'
        InstallGM=A '-0.080,-0.060,-0.040,-0.020,0,0,0,0,0,0'
        ServiceGM=A '0.180,0.190,0.200,0.200,0.190,0.180,0.175,0.170,0.170,0.170'
        ElectricGM=A '0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200'
        Opex=A '0.155,0.145,0.140,0.140,0.140,0.145,0.150,0.140,0.135,0.130'
        DA=A '0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018'
        Capex=A '0.058,0.055,0.050,0.045,0.040,0.035,0.030,0.026,0.024,0.022'
        NWC=A '0.320,0.290,0.250,0.210,0.170,0.140,0.115,0.095,0.085,0.080'
        Other=A '0.120,0.110,0.100,0.090,0.080,0.070,0.060,0.052,0.046,0.040'
        Electric=A '40,40,40,39,38,37,36,35,34,34'
    },
    [pscustomobject]@{
        ID='O3'; Name='Project Retrenchment'; Probability=[decimal]0.20; G=[decimal]0.020; RONIC=[decimal]0.080; Default=$false
        MW=A '850,700,600,550,575,625,675,700,740,750'
        Price=A '3.65,3.58,3.52,3.47,3.44,3.42,3.40,3.39,3.39,3.39'
        Install=A '0.060,0.055,0.050,0.045,0.040,0.040,0.040,0.040,0.040,0.040'
        ProductGM=A '0.300,0.270,0.240,0.220,0.220,0.230,0.240,0.250,0.250,0.250'
        InstallGM=A '-0.100,-0.100,-0.080,-0.060,-0.050,-0.040,-0.030,-0.030,-0.030,-0.030'
        ServiceGM=A '0.150,0.140,0.130,0.120,0.110,0.100,0.100,0.100,0.100,0.100'
        ElectricGM=A '0.150,0.150,0.150,0.150,0.150,0.150,0.150,0.150,0.150,0.150'
        Opex=A '0.190,0.200,0.205,0.205,0.200,0.195,0.185,0.180,0.175,0.170'
        DA=A '0.020,0.021,0.022,0.022,0.022,0.022,0.022,0.022,0.022,0.022'
        Capex=A '0.040,0.032,0.025,0.020,0.020,0.020,0.020,0.020,0.020,0.020'
        NWC=A '0.350,0.300,0.240,0.190,0.150,0.125,0.110,0.100,0.095,0.090'
        Other=A '0.100,0.085,0.070,0.060,0.055,0.050,0.047,0.045,0.043,0.040'
        Electric=A '40,38,36,34,32,30,29,28,27,27'
    },
    [pscustomobject]@{
        ID='O4'; Name='Supply Breakdown'; Probability=[decimal]0.08; G=[decimal]0.010; RONIC=[decimal]0.060; Default=$false
        MW=A '600,400,250,275,325,375,425,500,525,525'
        Price=A '3.60,3.50,3.40,3.35,3.32,3.30,3.29,3.29,3.29,3.29'
        Install=A '0.060,0.055,0.050,0.045,0.040,0.040,0.040,0.040,0.040,0.040'
        ProductGM=A '0.200,0.100,0.050,0.080,0.100,0.120,0.150,0.170,0.190,0.200'
        InstallGM=A '-0.150,-0.180,-0.200,-0.180,-0.150,-0.120,-0.100,-0.080,-0.060,-0.050'
        ServiceGM=A '0,-0.100,-0.150,-0.100,-0.050,0,0.030,0.050,0.070,0.080'
        ElectricGM=A '0.100,0.100,0.100,0.100,0.100,0.100,0.100,0.100,0.100,0.100'
        Opex=A '0.280,0.300,0.320,0.300,0.280,0.270,0.260,0.230,0.215,0.205'
        DA=A '0.025,0.028,0.030,0.030,0.030,0.030,0.030,0.030,0.030,0.030'
        Capex=A '0.030,0.020,0.012,0.012,0.014,0.016,0.018,0.020,0.022,0.022'
        NWC=A '0.400,0.320,0.220,0.160,0.120,0.100,0.090,0.085,0.082,0.080'
        Other=A '0.090,0.075,0.060,0.050,0.045,0.042,0.040,0.038,0.036,0.035'
        Electric=A '38,34,30,27,25,24,23,22,22,22'
    },
    [pscustomobject]@{
        ID='O5'; Name='Capital Restructuring'; Probability=[decimal]0.02; G=[decimal]0; RONIC=[decimal]0; Default=$true
        MW=A '500,325,175,75,0,0,0,0,0,0'
        Price=A '3.55,3.45,3.35,3.25,0,0,0,0,0,0'
        Install=A '0.060,0.055,0.050,0.045,0,0,0,0,0,0'
        ProductGM=A '0.160,0.050,-0.050,-0.150,0,0,0,0,0,0'
        InstallGM=A '-0.180,-0.220,-0.250,-0.300,0,0,0,0,0,0'
        ServiceGM=A '-0.050,-0.150,-0.250,-0.300,0,0,0,0,0,0'
        ElectricGM=A '0.050,0,-0.050,-0.100,0,0,0,0,0,0'
        Opex=A '0.320,0.360,0.420,0.500,0,0,0,0,0,0'
        DA=A '0.030,0.035,0.040,0.045,0,0,0,0,0,0'
        Capex=A '0.025,0.015,0.008,0.005,0,0,0,0,0,0'
        NWC=A '0.420,0.320,0.200,0.100,0,0,0,0,0,0'
        Other=A '0.090,0.070,0.050,0.030,0,0,0,0,0,0'
        Electric=A '36,30,24,18,0,0,0,0,0,0'
    }
)

function Get-OriginalTax([decimal]$Pretax, [ref]$NOL) {
    if ($Pretax -le 0) { $NOL.Value = [decimal]$NOL.Value - $Pretax; return [decimal]0 }
    [decimal]$use = MinD ([decimal]$NOL.Value) ($Pretax * [decimal]0.80)
    $NOL.Value = [decimal]$NOL.Value - $use
    return ($Pretax - $use) * $fedRate + $Pretax * $stateRate
}

function Get-SplitTax([decimal]$Pretax, [ref]$PreNOL, [ref]$PostNOL) {
    if ($Pretax -le 0) { $PostNOL.Value = [decimal]$PostNOL.Value - $Pretax; return [decimal]0 }
    [decimal]$preUse = MinD ([decimal]$PreNOL.Value) $Pretax
    $PreNOL.Value = [decimal]$PreNOL.Value - $preUse
    [decimal]$remaining = $Pretax - $preUse
    [decimal]$postUse = MinD ([decimal]$PostNOL.Value) ($remaining * [decimal]0.80)
    $PostNOL.Value = [decimal]$PostNOL.Value - $postUse
    return ($remaining - $postUse) * $fedRate + $Pretax * $stateRate
}

function Run-AuditScenario(
    [pscustomobject]$S,
    [decimal]$Shares,
    [bool]$CapBorrowing,
    [bool]$SplitNOL,
    [bool]$ExplicitTail,
    [bool]$HoldPreFade=$false,
    [decimal]$DiscountRate=$r,
    [decimal]$TerminalGOverride=[decimal]-1,
    [bool]$MidYear=$false
) {
    [decimal]$ppe=$ppe0; [decimal]$nwc=$nwc0; [decimal]$other=$other0
    [decimal]$ic=$ic0; [decimal]$debt=$debt0; [decimal]$serviceMW=$openingServiceMW
    [decimal]$nol=[decimal]2000; [decimal]$preNOL=[decimal]1400; [decimal]$postNOL=[decimal]600
    [decimal]$df=[decimal]1; [decimal]$pv=[decimal]0; [decimal]$facilityUsed=[decimal]0
    [decimal]$explicitTimingFactor=if ($MidYear) { SqrtD ([decimal]1+$DiscountRate) } else { [decimal]1 }
    [decimal]$terminalG=if ($TerminalGOverride -ge 0) { $TerminalGOverride } else { $S.G }
    $rows=@()

    for ($i=0; $i -lt 10; $i++) {
        [int]$p=$i+1
        if ($S.Default -and $p -ge 5) {
            $df *= ([decimal]1+$DiscountRate)
            $rows += [pscustomobject]@{P=$p;Revenue=[decimal]0;EBIT=[decimal]0;Interest=[decimal]0;Tax=[decimal]0;NI=[decimal]0;DA=[decimal]0;Capex=[decimal]0;WC=[decimal]0;Other=[decimal]0;Borrow=[decimal]0;OCF=[decimal]0;PPE=[decimal]0;NWC=[decimal]0;OtherIC=[decimal]0;IC=[decimal]0;Debt=[decimal]0;DF=$df}
            continue
        }
        [int]$j=$i
        if ($HoldPreFade -and $i -gt 4) { $j=4 }
        [decimal]$product=$S.MW[$i]*$S.Price[$i]
        [decimal]$install=$product*$S.Install[$i]
        [decimal]$newServiceMW=$serviceMW+$serviceAttach*$S.MW[$i]
        [decimal]$service=(($serviceMW+$newServiceMW)/[decimal]2)*$serviceRate
        [decimal]$revenue=$product+$install+$service+$S.Electric[$i]
        [decimal]$gp=$product*$S.ProductGM[$j]+$install*$S.InstallGM[$j]+
            $service*$S.ServiceGM[$j]+$S.Electric[$i]*$S.ElectricGM[$j]
        [decimal]$ebit=$gp-$revenue*$S.Opex[$j]
        [decimal]$da=$revenue*$S.DA[$j]
        [decimal]$capex=$revenue*$S.Capex[$j]
        [decimal]$newPPE=$ppe+$capex-$da
        [decimal]$newNWC=$revenue*$S.NWC[$j]
        [decimal]$wc=$newNWC-$nwc
        [decimal]$newOther=$revenue*$S.Other[$j]
        [decimal]$otherInv=$newOther-$other
        [decimal]$newIC=$newPPE+$newNWC+$newOther
        [decimal]$netInv=$newIC-$ic
        [decimal]$desiredBorrow=$L*$netInv
        [decimal]$borrow=$desiredBorrow
        if ($CapBorrowing -and $desiredBorrow -gt 0) {
            if ($p -le 4) {
                [decimal]$available=MaxD ($facilityCapacity-$facilityUsed) ([decimal]0)
                $borrow=MinD $desiredBorrow $available
                $facilityUsed += $borrow
            } else { $borrow=[decimal]0 }
        }
        if ($CapBorrowing -and $borrow -lt 0 -and $p -le 4) {
            # Repayment first reduces any revolver amount previously used.
            $facilityUsed=MaxD ($facilityUsed+$borrow) ([decimal]0)
        }
        [decimal]$legacyOpen=MinD $debt $reportedDebt
        [decimal]$growthOpen=MaxD ($debt-$reportedDebt) ([decimal]0)
        [decimal]$interest=if ($p -le 4) {
            $legacyOpen*$legacyRate+$growthOpen*$refinanceRate
        } else { $debt*$refinanceRate }
        [decimal]$pretax=$ebit-$interest
        [decimal]$tax=if ($SplitNOL) {
            Get-SplitTax $pretax ([ref]$preNOL) ([ref]$postNOL)
        } else { Get-OriginalTax $pretax ([ref]$nol) }
        [decimal]$ni=$pretax-$tax
        [decimal]$ocf=$ni+$da-$capex-$wc-$otherInv+$borrow
        [decimal]$newDebt=MaxD ($debt+$borrow) ([decimal]0)
        $df *= ([decimal]1+$DiscountRate)
        $pv += ($ocf/$df)*$explicitTimingFactor
        $rows += [pscustomobject]@{P=$p;Revenue=$revenue;EBIT=$ebit;Interest=$interest;Tax=$tax;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$otherInv;Borrow=$borrow;OCF=$ocf;PPE=$newPPE;NWC=$newNWC;OtherIC=$newOther;IC=$newIC;Debt=$newDebt;DF=$df}
        $ppe=$newPPE; $nwc=$newNWC; $other=$newOther; $ic=$newIC; $debt=$newDebt; $serviceMW=$newServiceMW
    }

    [decimal]$pvTerminal=[decimal]0
    [decimal]$terminalAtP10=[decimal]0
    if (-not $S.Default) {
        $last=$rows[-1]
        [decimal]$nopat0=$last.EBIT*([decimal]1-$allTaxRate)
        if (-not $ExplicitTail) {
            [decimal]$terminalNOPAT=$nopat0*([decimal]1+$terminalG)
            [decimal]$netInv=$terminalG*$nopat0/$S.RONIC
            [decimal]$borrow=if ($CapBorrowing) { [decimal]0 } else { $L*$netInv }
            [decimal]$interest=$last.Debt*$refinanceRate
            [decimal]$pretax=($terminalNOPAT/([decimal]1-$allTaxRate))-$interest
            [decimal]$tax=if ($SplitNOL) {
                Get-SplitTax $pretax ([ref]$preNOL) ([ref]$postNOL)
            } else { Get-OriginalTax $pretax ([ref]$nol) }
            [decimal]$ni=$pretax-$tax
            [decimal]$terminalOCF=$ni-$netInv+$borrow
            $terminalAtP10=$terminalOCF/($DiscountRate-$terminalG)
        } else {
            [decimal]$nopatPrev=$nopat0
            [decimal]$tailDebt=$last.Debt
            [decimal]$tailDF=[decimal]1
            # 500 explicit years leaves a sub-cent residual at the valuation
            # date because r exceeds g by at least 7.06 percentage points.
            for ($k=1; $k -le 500; $k++) {
                [decimal]$nopat=$nopatPrev*([decimal]1+$terminalG)
                [decimal]$netInv=($nopat-$nopatPrev)/$S.RONIC
                [decimal]$borrow=if (-not $CapBorrowing) {
                    $L*$netInv
                } elseif ($netInv -lt 0) {
                    MaxD ($L*$netInv) (-$tailDebt)
                } else { [decimal]0 }
                [decimal]$interest=$tailDebt*$refinanceRate
                [decimal]$pretax=($nopat/([decimal]1-$allTaxRate))-$interest
                [decimal]$tax=Get-SplitTax $pretax ([ref]$preNOL) ([ref]$postNOL)
                [decimal]$ni=$pretax-$tax
                [decimal]$ocf=$ni-$netInv+$borrow
                $tailDF *= ([decimal]1+$DiscountRate)
                $terminalAtP10 += $ocf/$tailDF
                $tailDebt=MaxD ($tailDebt+$borrow) ([decimal]0)
                $nopatPrev=$nopat
            }
        }
        $pvTerminal=$terminalAtP10/$last.DF
    }
    [decimal]$unfloored=if ($S.Default) { $pv } else { $pv+$pvTerminal+$excessAssets }
    [decimal]$value=(MaxD $unfloored ([decimal]0))/$Shares
    return [pscustomobject]@{ID=$S.ID;Rows=$rows;PVExplicit=$pv;PVTerminal=$pvTerminal;Unfloored=$unfloored;Value=$value;TailAtP10=$terminalAtP10}
}

function Run-Version(
    [string]$Name,
    [decimal]$Shares,
    [bool]$Cap,
    [bool]$Split,
    [bool]$Tail,
    [bool]$HoldPreFade=$false,
    [decimal]$DiscountRate=$r,
    [decimal]$TerminalGOverride=[decimal]-1,
    [bool]$MidYear=$false
) {
    $res=@($scenarios | ForEach-Object { Run-AuditScenario $_ $Shares $Cap $Split $Tail $HoldPreFade $DiscountRate $TerminalGOverride $MidYear })
    [decimal]$weighted=[decimal]0
    for ($i=0;$i -lt $scenarios.Count;$i++) { $weighted += $scenarios[$i].Probability*$res[$i].Value }
    [pscustomobject]@{Name=$Name;Shares=$Shares;Results=$res;Weighted=$weighted}
}

$versions=@(
    Run-Version 'A-Reproduced model' $reportedDilutedShares $false $false $false
    Run-Version 'B-Debt-consistent shares' $debtConsistentShares $false $false $false
    Run-Version 'C-Split NOL tax law' $debtConsistentShares $false $true $false
    Run-Version 'D-Explicit terminal tail' $debtConsistentShares $false $true $true
)

# The model policy requires the balance-sheet leverage share even where actual
# lender capacity is unverified. This is therefore reported only as an
# unapplied financing-capacity sensitivity, not as a correction.
$financingSensitivity=Run-Version 'Unapplied: documented borrowing only' $debtConsistentShares $true $true $true
$preFadeSensitivity=Run-Version 'Unapplied: hold period-5 ratios' $debtConsistentShares $false $true $true $true

# Sonde Markets' 26 October 2026 outside DCF uses a 10.0% discount rate,
# mid-year explicit cash flows, 3.0% terminal growth and 301.73m shares.
# Change each convention separately from the corrected run; operating paths stay fixed.
$compareBaseline=Run-Version 'Compare baseline' $debtConsistentShares $false $true $true
$compareRate=Run-Version 'Sonde rate only' $debtConsistentShares $false $true $true $false ([decimal]0.10)
$compareMidYear=Run-Version 'Sonde timing only' $debtConsistentShares $false $true $true $false $r ([decimal]-1) $true
$compareTerminalG=Run-Version 'Sonde terminal g only' $debtConsistentShares $false $true $true $false $r ([decimal]0.03)
$compareShares=Run-Version 'Sonde shares only' ([decimal]301.73) $false $true $true
$compareAll=Run-Version 'All four conventions' ([decimal]301.73) $false $true $true $false ([decimal]0.10) ([decimal]0.03) $true

Write-Output "Decimal test: $control"
Write-Output "`nTTM RECOMPUTATION"
$ttm | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
[pscustomobject]@{TTMOtherLongTerm=$ttmOtherLongTerm;TTMAffiliate=$ttmAffiliate;TTMNetNotes=$ttmNetNotes;TTMNetFinancingObligations=$ttmNetFinancingObligations;MechanicalTTMOwnerCash=$ttmOwnerCash} | Format-List | Out-String | Write-Output

Write-Output "RATE, SHARES AND LEVERAGE"
[pscustomobject]@{Treasury=$treasury;ERP=$erp;R=$r;ReportedDiluted=$reportedDilutedShares;LessConvertible=$q3ConvertibleShares;CoverShares=$coverShares;OptionsAndAwards=$q3OptionsAndAwards;DebtConsistentShares=$debtConsistentShares;InvestedCapitalSep30=$icSep30;L=$L;ValuationDateIC=$ic0;ValuationDateDebt=$debt0} | Format-List | Out-String -Width 220 | Write-Output

Write-Output "SEQUENTIAL CORRECTIONS"
@($versions | ForEach-Object {
    [pscustomobject]@{Version=$_.Name;O1=R2 $_.Results[0].Value;O2=R2 $_.Results[1].Value;O3=R2 $_.Results[2].Value;O4=R2 $_.Results[3].Value;O5=R2 $_.Results[4].Value;Weighted=R2 $_.Weighted}
}) | Format-Table -AutoSize | Out-String -Width 220 | Write-Output

Write-Output "SEQUENTIAL SIGNED EFFECTS"
for ($v=1;$v -lt $versions.Count;$v++) {
    [pscustomobject]@{
        Finding="Version $v"
        O1=R2 ($versions[$v].Results[0].Value-$versions[$v-1].Results[0].Value)
        O2=R2 ($versions[$v].Results[1].Value-$versions[$v-1].Results[1].Value)
        O3=R2 ($versions[$v].Results[2].Value-$versions[$v-1].Results[2].Value)
        O4=R2 ($versions[$v].Results[3].Value-$versions[$v-1].Results[3].Value)
        O5=R2 ($versions[$v].Results[4].Value-$versions[$v-1].Results[4].Value)
        Weighted=R2 ($versions[$v].Weighted-$versions[$v-1].Weighted)
    } | Format-List | Out-String | Write-Output
}

Write-Output "FINAL RECOMPUTATION DETAILS"
@($versions[-1].Results | ForEach-Object {
    [pscustomobject]@{ID=$_.ID;PVExplicit=R2 $_.PVExplicit;PVTerminal=R2 $_.PVTerminal;Unfloored=R2 $_.Unfloored;PerShare=R2 $_.Value}
}) | Format-Table -AutoSize | Out-String -Width 180 | Write-Output

Write-Output "FINAL OWNER-CASH SCHEDULES"
foreach ($result in $versions[-1].Results) {
    Write-Output $result.ID
    @($result.Rows | ForEach-Object {
        [pscustomobject]@{
            P=$_.P;Revenue=R2 $_.Revenue;NI=R2 $_.NI;DA=R2 $_.DA;Capex=R2 $_.Capex
            WC=R2 $_.WC;Other=R2 $_.Other;Borrow=R2 $_.Borrow;OwnerCash=R2 $_.OCF
            Debt=R2 $_.Debt;IC=R2 $_.IC
        }
    }) | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
}

[decimal]$probSum=($scenarios | Measure-Object -Property Probability -Sum).Sum
Write-Output "Probability sum: $probSum"
Write-Output "Corrected weighted value: $(R2 $versions[-1].Weighted)"
Write-Output "Unapplied documented-borrowing sensitivity: $(R2 $financingSensitivity.Weighted)"
Write-Output "UNAPPLIED FINANCING-CAPACITY EFFECT"
@($financingSensitivity.Results | ForEach-Object {
    [int]$idx=[array]::IndexOf([array]$financingSensitivity.Results, $_)
    [pscustomobject]@{ID=$_.ID;Corrected=R2 $versions[-1].Results[$idx].Value;DocumentedCapacity=R2 $_.Value;Effect=R2 ($_.Value-$versions[-1].Results[$idx].Value)}
}) | Format-Table -AutoSize | Out-String -Width 160 | Write-Output

Write-Output "PRE-FADE-RATIO TEST (CORRECTED BASIS)"
@($preFadeSensitivity.Results | ForEach-Object {
    [int]$idx=[array]::IndexOf([array]$preFadeSensitivity.Results, $_)
    [pscustomobject]@{ID=$_.ID;Main=R2 $versions[-1].Results[$idx].Value;PreFadeRatiosHeld=R2 $_.Value;Effect=R2 ($_.Value-$versions[-1].Results[$idx].Value)}
}) | Format-Table -AutoSize | Out-String -Width 160 | Write-Output

Write-Output "OUTSIDE-METHOD CONVENTION BRIDGE (EACH CHANGE FROM CORRECTED BASELINE)"
@(
    [pscustomobject]@{Convention='Corrected run';Value=R2 $compareBaseline.Weighted;Effect=[decimal]0}
    [pscustomobject]@{Convention='Discount rate 9.56% to 10.00%';Value=R2 $compareRate.Weighted;Effect=R2 ($compareRate.Weighted-$compareBaseline.Weighted)}
    [pscustomobject]@{Convention='Year-end to mid-year explicit cash';Value=R2 $compareMidYear.Weighted;Effect=R2 ($compareMidYear.Weighted-$compareBaseline.Weighted)}
    [pscustomobject]@{Convention='Terminal growth to 3.00%';Value=R2 $compareTerminalG.Weighted;Effect=R2 ($compareTerminalG.Weighted-$compareBaseline.Weighted)}
    [pscustomobject]@{Convention='Shares 311.266689m to 301.73m';Value=R2 $compareShares.Weighted;Effect=R2 ($compareShares.Weighted-$compareBaseline.Weighted)}
    [pscustomobject]@{Convention='All four together (not additive)';Value=R2 $compareAll.Weighted;Effect=R2 ($compareAll.Weighted-$compareBaseline.Weighted)}
    [pscustomobject]@{Convention='Explicit horizon: both end in 2036';Value=R2 $compareBaseline.Weighted;Effect=[decimal]0}
) | Format-Table -AutoSize | Out-String -Width 200 | Write-Output

Write-Output "SHARE-COUNT CONVENTION EFFECT BY OUTCOME"
@($compareShares.Results | ForEach-Object {
    [int]$idx=[array]::IndexOf([array]$compareShares.Results, $_)
    [pscustomobject]@{ID=$_.ID;RunShares=R2 $compareBaseline.Results[$idx].Value;SondeShares=R2 $_.Value;Effect=R2 ($_.Value-$compareBaseline.Results[$idx].Value)}
}) | Format-Table -AutoSize | Out-String -Width 160 | Write-Output

# Identity tests for every version and scenario.
foreach ($version in @($versions)+@($financingSensitivity,$preFadeSensitivity,$compareBaseline,$compareRate,$compareMidYear,$compareTerminalG,$compareShares,$compareAll)) {
    foreach ($result in $version.Results) {
        foreach ($row in $result.Rows) {
            [decimal]$bridge=$row.NI+$row.DA-$row.Capex-$row.WC-$row.Other+$row.Borrow
            if ([math]::Abs([double]($bridge-$row.OCF)) -gt 0.000000001) { throw "Bridge failure $($version.Name) $($result.ID) P$($row.P)" }
            [decimal]$operatingAssets=$row.PPE+$row.NWC+$row.OtherIC
            if ([math]::Abs([double]($operatingAssets-$row.IC)) -gt 0.000000001) { throw "Balance-sheet failure $($version.Name) $($result.ID) P$($row.P)" }
        }
    }
}
