$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Reddit, Inc. (RDDT) model-stage DCF.
# All monetary inputs and outputs are USD millions except per-share amounts.
# All percentages are stored as decimals. Display rounding occurs only in Format-Number.

[decimal]$Treasury10Y = 0.0498       # U.S. Treasury, 2026-11-10 nominal 10-year par yield
[decimal]$ImpliedErp = 0.0441        # Damodaran, 2026-11-01 TTM adjusted-payout U.S. ERP
[decimal]$R = $Treasury10Y + $ImpliedErp
[decimal]$Shares = 206.270303
[decimal]$ExcessAssets = 2533.432
[decimal]$OpeningDebt = 0
[decimal]$OpeningInvestedCapital = 548.276
[decimal]$L = $OpeningDebt / $OpeningInvestedCapital
[decimal]$OpeningNwc = 470.801
[decimal]$OpeningLongAssets = 77.475
[decimal]$BaseRevenue = 3088.880
[decimal]$BaseAdRevenue = 2923.014
[decimal]$BaseDataRevenue = 100.000   # judgment inside undisclosed $165.866m other revenue
[decimal]$BaseConsumerRevenue = 65.866
[decimal]$Q1_2026 = 663.411
[decimal]$Q2_2026 = 804.905
[decimal]$Q3_2026 = 894.957
[decimal]$Q4_2026_GuidanceMid = 1015.000
[decimal]$Q4_2025 = 725.607
[decimal]$ElapsedQ4Fraction = [decimal]41 / [decimal]92
[decimal]$ValuationDateRevenueBase = $BaseRevenue + $ElapsedQ4Fraction * ($Q4_2026_GuidanceMid - $Q4_2025)
[decimal]$ModelOpeningNwc = $ValuationDateRevenueBase * ($OpeningNwc / $BaseRevenue)
[decimal]$ModelOpeningLongAssets = $OpeningLongAssets + $ElapsedQ4Fraction * ([decimal]1.229 - [decimal]4.260)

$ValuationDate = [datetime]'2026-11-10'
$PeriodEnds = 1..10 | ForEach-Object { $ValuationDate.AddYears($_).ToString('yyyy-MM-dd') }

function ConvertTo-DecimalArray([string]$Csv) {
    @($Csv.Split(',') | ForEach-Object { [decimal]::Parse($_.Trim(), [Globalization.CultureInfo]::InvariantCulture) })
}

function ConvertTo-PercentArray([string]$Csv) {
    @($Csv.Split(',') | ForEach-Object { [decimal]::Parse($_.Trim(), [Globalization.CultureInfo]::InvariantCulture) / [decimal]100 })
}

function Format-Number([decimal]$Value, [int]$Digits = 1) {
    $Value.ToString("N$Digits", [Globalization.CultureInfo]::InvariantCulture)
}

function Format-Percent([decimal]$Value, [int]$Digits = 1) {
    ($Value * [decimal]100).ToString("N$Digits", [Globalization.CultureInfo]::InvariantCulture) + '%'
}

function Get-Maximum([decimal[]]$Values) {
    [decimal]$m = $Values[0]
    foreach ($v in $Values) { if ($v -gt $m) { $m = $v } }
    return $m
}

function Get-PresentValue {
    param(
        [decimal[]]$CashFlows,
        [decimal]$Rate,
        [decimal]$TerminalCash,
        [decimal]$TerminalGrowth,
        [bool]$HasTerminal
    )
    [decimal]$factor = 1
    [decimal]$pvFlows = 0
    foreach ($cf in $CashFlows) {
        $factor = $factor * (1 + $Rate)
        $pvFlows += $cf / $factor
    }
    [decimal]$terminalValue = 0
    [decimal]$pvTerminal = 0
    if ($HasTerminal) {
        $terminalValue = $TerminalCash / ($Rate - $TerminalGrowth)
        $pvTerminal = $terminalValue / $factor
    }
    [pscustomobject]@{
        PVFlows = $pvFlows
        TerminalValue = $terminalValue
        PVTerminal = $pvTerminal
        OperatingValue = $pvFlows + $pvTerminal
    }
}

# One deliberately simple known-value check required by the calculation policy.
[decimal]$KnownCheck = [decimal]100 / (1 + [decimal]0.10)
Write-Output ("KNOWN CHECK: 100 / 1.10 = {0}" -f $KnownCheck)
Write-Output ("RATE: {0} + {1} = {2}" -f $Treasury10Y, $ImpliedErp, $R)
Write-Output ("FINANCING: L = {0} / {1} = {2}" -f $OpeningDebt, $OpeningInvestedCapital, $L)

$Configs = [ordered]@{
    O1 = @{
        Name='Data Tollgate'; Probability=[decimal]0.08; HasTerminal=$true; G=[decimal]0.035
        QGrowth=ConvertTo-PercentArray '40,35,30,28'; P1Data=[decimal]250; P1Consumer=[decimal]70; P1Volume=[decimal]0.18
        Volume=ConvertTo-PercentArray '15,14,12,10,8,6,4,3,2'; Price=ConvertTo-PercentArray '8,7,6,5,4,3,2,1.5,1.5'
        DataGrowth=ConvertTo-PercentArray '80,75,60,40,25,18,12,8,6'; ConsumerGrowth=ConvertTo-PercentArray '15,15,12,10,8,6,5,4,3'
        GrossMargin=ConvertTo-PercentArray '91.7,92.0,92.3,92.7,93.0,93.2,93.4,93.5,93.5,93.5'
        OpMargin=ConvertTo-PercentArray '30,33,36,39,42,44,45,46,46.5,47'; Tax=ConvertTo-PercentArray '21,23,24,25,25,25,25,25,25,25'
        DA=ConvertTo-PercentArray '0.50,0.46,0.43,0.40,0.38,0.36,0.35,0.35,0.35,0.35'; Capex=ConvertTo-PercentArray '0.22,0.25,0.28,0.30,0.32,0.34,0.36,0.38,0.40,0.42'
        Nwc=ConvertTo-PercentArray '14.8,14.4,14.0,13.6,13.2,12.9,12.6,12.4,12.2,12.0'; Sbc=ConvertTo-PercentArray '12.5,12,11.5,11,10.5,10,9.5,9,8.5,8'
        TermDA=[decimal]0.0035; TermCapex=[decimal]0.0055
        DirectShare=ConvertTo-PercentArray '45,48,52,56,60,63,66,68,70,72'; DirectIndex=ConvertTo-DecimalArray '108,117,126,135,144,151,157,162,167,172'
        ContentIndex=ConvertTo-DecimalArray '110,121,133,146,161,177,195,214,230,246'; ContractYears=ConvertTo-DecimalArray '2,5,4,4,4,4,4,4,4,4'; Enforce=ConvertTo-DecimalArray '0,1,1,1,1,1,1,1,1,1'
        ExternalShare=ConvertTo-PercentArray '38,34,30,27,24,22,20,19,18,17'; AvoidedDecline=ConvertTo-PercentArray '5,5,5,5,5,5,5,5,5,5'; Formal=ConvertTo-DecimalArray '0,0,0,0,0,0,0,0,0,0'
    }
    O2 = @{
        Name='Direct Habit'; Probability=[decimal]0.28; HasTerminal=$true; G=[decimal]0.030
        QGrowth=ConvertTo-PercentArray '35,30,26,24'; P1Data=[decimal]80; P1Consumer=[decimal]80; P1Volume=[decimal]0.16
        Volume=ConvertTo-PercentArray '12,11,9,7,6,5,4,3,2'; Price=ConvertTo-PercentArray '8,7,6,5,4,3,2,1.5,1.5'
        DataGrowth=ConvertTo-PercentArray '0,-10,-5,0,0,0,0,0,0'; ConsumerGrowth=ConvertTo-PercentArray '25,20,15,12,10,8,6,5,4'
        GrossMargin=ConvertTo-PercentArray '91.5,91.7,91.9,92.1,92.2,92.3,92.4,92.5,92.5,92.5'
        OpMargin=ConvertTo-PercentArray '29,31,33,35,37,39,40,41,41.5,42'; Tax=ConvertTo-PercentArray '21,23,24,25,25,25,25,25,25,25'
        DA=ConvertTo-PercentArray '0.50,0.46,0.43,0.40,0.38,0.36,0.35,0.35,0.35,0.35'; Capex=ConvertTo-PercentArray '0.22,0.24,0.26,0.28,0.30,0.32,0.34,0.35,0.37,0.38'
        Nwc=ConvertTo-PercentArray '14.8,14.5,14.2,13.9,13.6,13.3,13.0,12.8,12.6,12.5'; Sbc=ConvertTo-PercentArray '12.5,12,11.5,11,10.5,10,9.5,9,8.5,8.5'
        TermDA=[decimal]0.0035; TermCapex=[decimal]0.0050
        DirectShare=ConvertTo-PercentArray '48,55,62,68,73,77,80,82,84,85'; DirectIndex=ConvertTo-DecimalArray '110,121,133,146,160,174,188,202,216,230'
        ContentIndex=ConvertTo-DecimalArray '108,118,130,143,157,173,190,209,225,243'; ContractYears=ConvertTo-DecimalArray '1,0,0,0,0,0,0,0,0,0'; Enforce=ConvertTo-DecimalArray '0,0,0,0,0,0,0,0,0,0'
        ExternalShare=ConvertTo-PercentArray '35,29,24,20,17,15,14,13,12,12'; AvoidedDecline=ConvertTo-PercentArray '5,5,5,5,5,5,5,5,5,5'; Formal=ConvertTo-DecimalArray '0,0,0,0,0,0,0,0,0,0'
    }
    O3 = @{
        Name='Profitable Core'; Probability=[decimal]0.42; HasTerminal=$true; G=[decimal]0.025
        QGrowth=ConvertTo-PercentArray '28,23,20,18'; P1Data=[decimal]100; P1Consumer=[decimal]70; P1Volume=[decimal]0.10
        Volume=ConvertTo-PercentArray '5,4,3,2,2,1,1,0,0'; Price=ConvertTo-PercentArray '7,6,5,4,4,3,3,2.5,2.5'
        DataGrowth=ConvertTo-PercentArray '0,-5,0,0,0,0,0,0,0'; ConsumerGrowth=ConvertTo-PercentArray '10,8,6,5,4,3,3,2,2'
        GrossMargin=ConvertTo-PercentArray '91.4,91.4,91.4,91.5,91.5,91.5,91.5,91.5,91.5,91.5'
        OpMargin=ConvertTo-PercentArray '28,29,30,31,32,32,32.5,33,33,33'; Tax=ConvertTo-PercentArray '21,23,24,25,25,25,25,25,25,25'
        DA=ConvertTo-PercentArray '0.50,0.46,0.43,0.40,0.38,0.36,0.35,0.35,0.35,0.35'; Capex=ConvertTo-PercentArray '0.22,0.24,0.26,0.28,0.29,0.30,0.31,0.32,0.34,0.35'
        Nwc=ConvertTo-PercentArray '14.8,14.6,14.4,14.2,14.0,13.8,13.6,13.4,13.2,13.0'; Sbc=ConvertTo-PercentArray '12.5,12,11.5,11,10.5,10,9.8,9.5,9.2,9'
        TermDA=[decimal]0.0035; TermCapex=[decimal]0.0045
        DirectShare=ConvertTo-PercentArray '44,47,50,53,55,57,59,60,61,62'; DirectIndex=ConvertTo-DecimalArray '104,108,112,116,120,124,127,130,133,136'
        ContentIndex=ConvertTo-DecimalArray '103,106,109,112,115,118,120,122,124,126'; ContractYears=ConvertTo-DecimalArray '1,0,0,0,0,0,0,0,0,0'; Enforce=ConvertTo-DecimalArray '0,0,0,0,0,0,0,0,0,0'
        ExternalShare=ConvertTo-PercentArray '42,38,34,29,25,24,23,22,22,22'; AvoidedDecline=ConvertTo-PercentArray '5,5,5,5,5,5,5,5,5,5'; Formal=ConvertTo-DecimalArray '0,0,0,0,0,0,0,0,0,0'
    }
    O4 = @{
        Name='Distribution Trap'; Probability=[decimal]0.15; HasTerminal=$true; G=[decimal]0.010
        QGrowth=ConvertTo-PercentArray '8,6,5,4'; P1Data=[decimal]80; P1Consumer=[decimal]60; P1Volume=[decimal]-0.03
        Volume=ConvertTo-PercentArray '-3,-2,-1,-1,0,0,0,0,0'; Price=ConvertTo-PercentArray '7,6,5,4,3,2,1.5,1,1'
        DataGrowth=ConvertTo-PercentArray '-10,-10,-5,0,0,0,0,0,0'; ConsumerGrowth=ConvertTo-PercentArray '2,2,1,1,1,1,1,1,1'
        GrossMargin=ConvertTo-PercentArray '91,90.5,90,89.5,89,88.5,88.5,88.5,88.5,88.5'
        OpMargin=ConvertTo-PercentArray '24,22,20,18,17,16,16,16,16,16'; Tax=ConvertTo-PercentArray '21,23,24,25,25,25,25,25,25,25'
        DA=ConvertTo-PercentArray '0.45,0.42,0.38,0.34,0.30,0.28,0.26,0.25,0.25,0.25'; Capex=ConvertTo-PercentArray '0.18,0.18,0.19,0.20,0.21,0.22,0.23,0.24,0.25,0.25'
        Nwc=ConvertTo-PercentArray '15.2,15.3,15.4,15.5,15.6,15.7,15.8,15.9,16.0,16.0'; Sbc=ConvertTo-PercentArray '13,12.5,12,11.5,11,10.5,10,10,10,10'
        TermDA=[decimal]0.0025; TermCapex=[decimal]0.0030
        DirectShare=ConvertTo-PercentArray '42,43,44,45,46,47,48,49,50,50'; DirectIndex=ConvertTo-DecimalArray '100,99,98,98,98,98,98,98,98,98'
        ContentIndex=ConvertTo-DecimalArray '100,100,99,99,98,98,98,98,98,98'; ContractYears=ConvertTo-DecimalArray '1,0,0,0,0,0,0,0,0,0'; Enforce=ConvertTo-DecimalArray '0,0,0,0,0,0,0,0,0,0'
        ExternalShare=ConvertTo-PercentArray '48,47,46,45,44,43,42,41,40,40'; AvoidedDecline=ConvertTo-PercentArray '12,12,12,12,12,12,12,12,12,12'; Formal=ConvertTo-DecimalArray '0,0,0,0,0,0,0,0,0,0'
    }
    O5 = @{
        Name='Platform Erosion'; Probability=[decimal]0.06; HasTerminal=$true; G=[decimal]0.000
        QGrowth=ConvertTo-PercentArray '-10,-10,-10,-10'; P1Data=[decimal]50; P1Consumer=[decimal]50; P1Volume=[decimal]-0.15
        Volume=ConvertTo-PercentArray '-12,-10,-8,-6,-4,-3,-2,-1,0'; Price=ConvertTo-PercentArray '3,2,1,0,0,0,0,0,0'
        DataGrowth=ConvertTo-PercentArray '-20,-20,-15,-10,-10,-5,0,0,0'; ConsumerGrowth=ConvertTo-PercentArray '-10,-10,-8,-5,-5,-3,0,0,0'
        GrossMargin=ConvertTo-PercentArray '90,87,84,82,82,83,84,85,85,85'
        OpMargin=ConvertTo-PercentArray '15,5,-3,-8,-5,-2,0,2,4,5'; Tax=ConvertTo-PercentArray '21,21,0,0,0,0,0,21,23,25'
        DA=ConvertTo-PercentArray '0.40,0.35,0.30,0.25,0.20,0.18,0.16,0.15,0.15,0.15'; Capex=ConvertTo-PercentArray '0.15,0.15,0.15,0.12,0.10,0.10,0.10,0.12,0.14,0.15'
        Nwc=ConvertTo-PercentArray '16,17,18,18,18,18,18,18,18,18'; Sbc=ConvertTo-PercentArray '14,15,16,17,15,12,10,9,8,8'
        TermDA=[decimal]0.0015; TermCapex=[decimal]0.0015
        DirectShare=ConvertTo-PercentArray '38,34,30,27,25,24,23,22,22,22'; DirectIndex=ConvertTo-DecimalArray '82,65,50,38,32,28,25,23,22,22'
        ContentIndex=ConvertTo-DecimalArray '85,70,55,42,35,30,27,25,24,24'; ContractYears=ConvertTo-DecimalArray '0,0,0,0,0,0,0,0,0,0'; Enforce=ConvertTo-DecimalArray '0,0,0,0,0,0,0,0,0,0'
        ExternalShare=ConvertTo-PercentArray '50,55,60,65,68,70,72,73,74,74'; AvoidedDecline=ConvertTo-PercentArray '15,18,20,22,25,25,25,25,25,25'; Formal=ConvertTo-DecimalArray '0,0,0,0,0,0,0,0,0,0'
    }
    O6 = @{
        Name='Corporate Failure'; Probability=[decimal]0.01; HasTerminal=$false; G=[decimal]0
        QGrowth=ConvertTo-PercentArray '-25,-35,-45,-55'; P1Data=[decimal]20; P1Consumer=[decimal]20; P1Volume=[decimal]-0.30
        FailureRevenue=ConvertTo-DecimalArray '2279.1875239130434782608695652,1400,700,200,0,0,0,0,0,0'
        GrossMargin=ConvertTo-PercentArray '88,80,70,50,0,0,0,0,0,0'; OpMargin=ConvertTo-PercentArray '-25,-75,-180,-600,0,0,0,0,0,0'; Tax=ConvertTo-PercentArray '0,0,0,0,0,0,0,0,0,0'
        DA=ConvertTo-PercentArray '0.40,0.30,0.20,0.10,0,0,0,0,0,0'; Capex=ConvertTo-PercentArray '0.10,0.05,0,0,0,0,0,0,0,0'
        Nwc=ConvertTo-PercentArray '18,22,25,30,0,0,0,0,0,0'; Sbc=ConvertTo-PercentArray '14,15,10,0,0,0,0,0,0,0'
        TermDA=[decimal]0; TermCapex=[decimal]0
        DirectShare=ConvertTo-PercentArray '35,28,20,10,0,0,0,0,0,0'; DirectIndex=ConvertTo-DecimalArray '75,50,30,10,0,0,0,0,0,0'
        ContentIndex=ConvertTo-DecimalArray '75,50,30,10,0,0,0,0,0,0'; ContractYears=ConvertTo-DecimalArray '0,0,0,0,0,0,0,0,0,0'; Enforce=ConvertTo-DecimalArray '0,0,0,0,0,0,0,0,0,0'
        ExternalShare=ConvertTo-PercentArray '55,65,75,85,0,0,0,0,0,0'; AvoidedDecline=ConvertTo-PercentArray '20,30,40,60,0,0,0,0,0,0'; Formal=ConvertTo-DecimalArray '0,0,0,1,1,1,1,1,1,1'
    }
}

function New-OutcomeModel([string]$Id, [hashtable]$C) {
    [decimal[]]$ad = @()
    [decimal[]]$data = @()
    [decimal[]]$consumer = @()
    [decimal[]]$revenue = @()
    [decimal[]]$volumeGrowth = @()
    [decimal[]]$priceGrowth = @()
    [decimal[]]$parts = @()

    [decimal]$q4Stub = ([decimal]51 / [decimal]92) * $Q4_2026_GuidanceMid
    [decimal]$q1Next = $Q1_2026 * (1 + $C.QGrowth[0])
    [decimal]$q2Next = $Q2_2026 * (1 + $C.QGrowth[1])
    [decimal]$q3Next = $Q3_2026 * (1 + $C.QGrowth[2])
    [decimal]$q4NextStub = ([decimal]41 / [decimal]92) * $Q4_2026_GuidanceMid * (1 + $C.QGrowth[3])
    [decimal]$p1Total = $q4Stub + $q1Next + $q2Next + $q3Next + $q4NextStub
    $parts = @($q4Stub,$q1Next,$q2Next,$q3Next,$q4NextStub)

    if ($Id -eq 'O6') { $p1Total = $C.FailureRevenue[0] }
    $data += [decimal]$C.P1Data
    $consumer += [decimal]$C.P1Consumer
    $ad += $p1Total - $data[0] - $consumer[0]
    $revenue += $p1Total
    $volumeGrowth += [decimal]$C.P1Volume
    $priceGrowth += ($ad[0] / $BaseAdRevenue) / (1 + $volumeGrowth[0]) - 1

    for ($i=1; $i -lt 10; $i++) {
        if ($Id -eq 'O6') {
            [decimal]$total = $C.FailureRevenue[$i]
            $revenue += $total
            if ($total -gt 0) {
                $data += $total * [decimal]0.02
                $consumer += $total * [decimal]0.02
                $ad += $total * [decimal]0.96
            } else {
                $data += 0; $consumer += 0; $ad += 0
            }
            $volumeGrowth += $(if ($i -lt 4) { [decimal]-0.40 } else { [decimal]0 })
            $priceGrowth += $(if ($ad[$i-1] -ne 0) { ($ad[$i]/$ad[$i-1])/(1+$volumeGrowth[$i])-1 } else { [decimal]0 })
        } else {
            $volumeGrowth += $C.Volume[$i-1]
            $priceGrowth += $C.Price[$i-1]
            $ad += $ad[$i-1] * (1 + $volumeGrowth[$i]) * (1 + $priceGrowth[$i])
            $data += $data[$i-1] * (1 + $C.DataGrowth[$i-1])
            $consumer += $consumer[$i-1] * (1 + $C.ConsumerGrowth[$i-1])
            $revenue += $ad[$i] + $data[$i] + $consumer[$i]
        }
    }

    [decimal[]]$costRevenue=@(); [decimal[]]$rd=@(); [decimal[]]$sm=@(); [decimal[]]$ga=@(); [decimal[]]$opIncome=@()
    [decimal[]]$interest=@(); [decimal[]]$tax=@(); [decimal[]]$netIncome=@(); [decimal[]]$da=@(); [decimal[]]$capex=@(); [decimal[]]$nwc=@(); [decimal[]]$wcInvestment=@()
    [decimal[]]$otherReinvestment=@(); [decimal[]]$netInvestment=@(); [decimal[]]$netBorrowing=@(); [decimal[]]$ownerCash=@(); [decimal[]]$longAssets=@(); [decimal[]]$investedCapital=@(); [decimal[]]$debt=@(); [decimal[]]$sbc=@()
    [decimal]$priorNwc=$ModelOpeningNwc; [decimal]$priorLong=$ModelOpeningLongAssets; [decimal]$priorDebt=$OpeningDebt
    for ($i=0; $i -lt 10; $i++) {
        $costRevenue += $revenue[$i] * (1 - $C.GrossMargin[$i])
        [decimal]$totalOpex = $revenue[$i] * ($C.GrossMargin[$i] - $C.OpMargin[$i])
        $rd += $totalOpex * [decimal]0.47
        $sm += $totalOpex * [decimal]0.38
        $ga += $totalOpex * [decimal]0.15
        $opIncome += $revenue[$i] * $C.OpMargin[$i]
        $interest += 0 # opening and forecast debt are zero under L=0
        [decimal]$pretax = $opIncome[$i] - $interest[$i]
        $tax += $(if ($pretax -gt 0) { $pretax * $C.Tax[$i] } else { [decimal]0 })
        $netIncome += $pretax - $tax[$i]
        $da += $revenue[$i] * $C.DA[$i]
        $capex += $revenue[$i] * $C.Capex[$i]
        if ($Id -eq 'O6' -and $i -ge 4) { $nwc += $priorNwc } else { $nwc += $revenue[$i] * $C.Nwc[$i] }
        $wcInvestment += $nwc[$i] - $priorNwc
        $otherReinvestment += 0
        $netInvestment += $capex[$i] - $da[$i] + $wcInvestment[$i] + $otherReinvestment[$i]
        $netBorrowing += $L * $netInvestment[$i]
        $debt += $priorDebt + $netBorrowing[$i]
        $ownerCash += $netIncome[$i] + $da[$i] - $capex[$i] - $wcInvestment[$i] - $otherReinvestment[$i] + $netBorrowing[$i]
        if ($Id -eq 'O6' -and $i -ge 4) { $longAssets += $priorLong } else { $longAssets += $priorLong + $capex[$i] - $da[$i] }
        $investedCapital += $nwc[$i] + $longAssets[$i]
        $sbc += $revenue[$i] * $C.Sbc[$i]
        $priorNwc=$nwc[$i]; $priorLong=$longAssets[$i]; $priorDebt=$debt[$i]
    }

    [decimal]$termRevenue=0; [decimal]$termOpIncome=0; [decimal]$termTax=0; [decimal]$termNI=0; [decimal]$termDA=0; [decimal]$termCapex=0; [decimal]$termNwc=0; [decimal]$termWcInvestment=0; [decimal]$termOther=0; [decimal]$termNetInvestment=0; [decimal]$termBorrowing=0; [decimal]$termOwnerCash=0; [decimal]$termLong=0; [decimal]$termIC=0; [decimal]$reinvestmentRate=0; [decimal]$impliedRoc=0; [decimal]$bsIncrementalRoc=0
    if ($C.HasTerminal) {
        $termRevenue = $revenue[9] * (1 + $C.G)
        $termOpIncome = $termRevenue * $C.OpMargin[9]
        $termTax = $(if ($termOpIncome -gt 0) { $termOpIncome * $C.Tax[9] } else { [decimal]0 })
        $termNI = $termOpIncome - $termTax
        $termDA = $termRevenue * $C.TermDA
        $termCapex = $termRevenue * $C.TermCapex
        $termNwc = $termRevenue * $C.Nwc[9]
        $termWcInvestment = $termNwc - $nwc[9]
        $termOther = 0
        $termNetInvestment = $termCapex - $termDA + $termWcInvestment + $termOther
        $termBorrowing = $L * $termNetInvestment
        $termOwnerCash = $termNI + $termDA - $termCapex - $termWcInvestment - $termOther + $termBorrowing
        $termLong = $longAssets[9] + $termCapex - $termDA
        $termIC = $termNwc + $termLong
        if ($termNI -ne 0) { $reinvestmentRate = $termNetInvestment / $termNI }
        if ($reinvestmentRate -ne 0) { $impliedRoc = $C.G / $reinvestmentRate }
        if ($termNetInvestment -ne 0) { $bsIncrementalRoc = ($termNI - $netIncome[9]) / $termNetInvestment }
    }

    $dcf = Get-PresentValue -CashFlows $ownerCash -Rate $R -TerminalCash $termOwnerCash -TerminalGrowth $C.G -HasTerminal $C.HasTerminal
    [decimal]$unflooredEquity = $dcf.OperatingValue + $ExcessAssets
    [decimal]$equity = $(if ($unflooredEquity -lt 0) { [decimal]0 } else { $unflooredEquity })
    [decimal]$perShare = $equity / $Shares
    $lowRate = Get-PresentValue -CashFlows $ownerCash -Rate ($R-[decimal]0.01) -TerminalCash $termOwnerCash -TerminalGrowth $C.G -HasTerminal $C.HasTerminal
    $highRate = Get-PresentValue -CashFlows $ownerCash -Rate ($R+[decimal]0.01) -TerminalCash $termOwnerCash -TerminalGrowth $C.G -HasTerminal $C.HasTerminal
    [decimal]$lowRateEquity = $lowRate.OperatingValue + $ExcessAssets
    [decimal]$highRateEquity = $highRate.OperatingValue + $ExcessAssets
    if ($lowRateEquity -lt 0) { $lowRateEquity = 0 }
    if ($highRateEquity -lt 0) { $highRateEquity = 0 }
    [decimal]$lowRatePerShare = $lowRateEquity/$Shares
    [decimal]$highRatePerShare = $highRateEquity/$Shares

    # Pre-fade sensitivity: P1-P5 stay as modeled; P5 consolidated growth and operating ratios
    # persist through P10. Terminal growth and terminal capex spread still normalize.
    [decimal[]]$preCash=@($ownerCash[0..4]); [decimal]$preRevenue=$revenue[4]; [decimal]$preNwc=$nwc[4]
    [decimal]$preGrowth = $(if ($revenue[3] -ne 0) { $revenue[4]/$revenue[3]-1 } else { [decimal]0 })
    for($i=5;$i -lt 10;$i++) {
        $preRevenue *= (1+$preGrowth)
        [decimal]$preOp=$preRevenue*$C.OpMargin[4]
        [decimal]$preTax=$(if($preOp -gt 0){$preOp*$C.Tax[4]}else{[decimal]0})
        [decimal]$preNi=$preOp-$preTax
        [decimal]$preDa=$preRevenue*$C.DA[4]
        [decimal]$preCap=$preRevenue*$C.Capex[4]
        [decimal]$nextNwc=$preRevenue*$C.Nwc[4]
        [decimal]$preWc=$nextNwc-$preNwc
        $preCash += $preNi+$preDa-$preCap-$preWc
        $preNwc=$nextNwc
    }
    [decimal]$preTermCash=0; [decimal]$preValue=0
    if($C.HasTerminal){
        [decimal]$preTermRevenue=$preRevenue*(1+$C.G)
        [decimal]$preTermNi=$preTermRevenue*$C.OpMargin[4]*(1-$C.Tax[4])
        [decimal]$preTermDa=$preTermRevenue*$C.TermDA
        [decimal]$preTermCap=$preTermRevenue*$C.TermCapex
        [decimal]$preTermNwc=$preTermRevenue*$C.Nwc[4]
        $preTermCash=$preTermNi+$preTermDa-$preTermCap-($preTermNwc-$preNwc)
        $preValue=(Get-PresentValue -CashFlows $preCash -Rate $R -TerminalCash $preTermCash -TerminalGrowth $C.G -HasTerminal $true).OperatingValue+$ExcessAssets
    } else { $preValue=$unflooredEquity }
    if ($preValue -lt 0) { $preValue = 0 }
    [decimal]$prePerShare=$preValue/$Shares

    # Partition-rule calculations.
    [decimal[]]$dataShare=@(); [decimal[]]$directCagr=@(); [decimal[]]$o5Pass=@(); [decimal[]]$o1Pass=@(); [decimal[]]$o2Pass=@(); [decimal[]]$o4Pass=@(); [decimal[]]$intendedPass=@()
    [bool]$priorLow=$false
    [bool]$erosionTriggered=$false
    [decimal[]]$directAll=@([decimal]100)+$C.DirectIndex
    [decimal[]]$contentAll=@([decimal]100)+$C.ContentIndex
    [decimal[]]$adAll=@($BaseAdRevenue)+$ad
    for($i=0;$i -lt 10;$i++){
        $dataShare += $(if($revenue[$i] -ne 0){$data[$i]/$revenue[$i]}else{[decimal]0})
        if($i -ge 2 -and $directAll[$i-2] -gt 0){
            [double]$ratio=[double]($directAll[$i+1]/$directAll[$i-2])
            $directCagr += [decimal]([math]::Pow($ratio,(1.0/3.0))-1.0)
        } else { $directCagr += 0 }
        [int]$start=[math]::Max(0,$i-2)
        [decimal[]]$priorDirect=@($directAll[$start..$i])
        [decimal[]]$priorContent=@($contentAll[$start..$i])
        [bool]$lowNow=($C.DirectIndex[$i] -le [decimal]0.8*(Get-Maximum $priorDirect)) -and ($C.ContentIndex[$i] -le [decimal]0.8*(Get-Maximum $priorContent)) -and ($ad[$i] -lt $adAll[$i])
        [bool]$erosionOne=$lowNow -and $priorLow
        [bool]$erosionTwo=$false
        if($i -ge 2){$erosionTwo=($ownerCash[$i] -le 0 -and $ownerCash[$i-1] -le 0 -and $ownerCash[$i-2] -le 0 -and $revenue[9] -lt $revenue[0])}
        if ($erosionOne -or $erosionTwo) { $erosionTriggered = $true }
        $o5Pass += $(if($erosionTriggered){[decimal]1}else{[decimal]0})
        $priorLow=$lowNow
        [bool]$dataTest=($i -ge 4 -and $dataShare[$i] -ge [decimal]0.15 -and $dataShare[$i-1] -ge [decimal]0.15 -and ($C.ContractYears[$i] -ge 3 -or $C.Enforce[$i] -eq 1))
        $o1Pass += $(if($dataTest){[decimal]1}else{[decimal]0})
        [bool]$directTest=($i -ge 4 -and $C.DirectShare[$i] -ge [decimal]0.70 -and $directCagr[$i] -ge [decimal]0.05 -and $C.ContentIndex[9] -ge $C.ContentIndex[4] -and $ownerCash[$i] -gt 0)
        $o2Pass += $(if($directTest){[decimal]1}else{[decimal]0})
        [bool]$distributionTest=(($i -eq 4 -or $i -eq 9) -and ($C.ExternalShare[$i] -ge [decimal]0.30 -or $C.AvoidedDecline[$i] -gt [decimal]0.10) -and -not $directTest -and $o5Pass[$i] -eq 0 -and $C.Formal[$i] -eq 0)
        $o4Pass += $(if($distributionTest){[decimal]1}else{[decimal]0})
        [decimal]$pass=0
        switch($Id){
            'O1' {$pass=$o1Pass[$i]}
            'O2' {$pass=$o2Pass[$i]}
            'O3' {$pass=$(if($i -eq 9 -and $C.Formal[$i]-eq0 -and $o5Pass[$i]-eq0 -and $o1Pass[$i]-eq0 -and $o2Pass[$i]-eq0 -and $o4Pass[$i]-eq0 -and $ownerCash[$i]-gt0){[decimal]1}else{[decimal]0})}
            'O4' {$pass=$o4Pass[$i]}
            'O5' {$pass=$o5Pass[$i]}
            'O6' {$pass=$C.Formal[$i]}
        }
        $intendedPass += $pass
    }

    [pscustomobject]@{
        Id=$Id; Name=$C.Name; Probability=$C.Probability; G=$C.G; HasTerminal=$C.HasTerminal; Parts=$parts
        Ad=$ad; Data=$data; Consumer=$consumer; Revenue=$revenue; VolumeGrowth=$volumeGrowth; PriceGrowth=$priceGrowth
        CostRevenue=$costRevenue; RD=$rd; SM=$sm; GA=$ga; OpIncome=$opIncome; Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex; Nwc=$nwc; WcInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; LongAssets=$longAssets; InvestedCapital=$investedCapital; Debt=$debt; Sbc=$sbc
        TermRevenue=$termRevenue; TermOpIncome=$termOpIncome; TermTax=$termTax; TermNI=$termNI; TermDA=$termDA; TermCapex=$termCapex; TermNwc=$termNwc; TermWcInvestment=$termWcInvestment; TermNetInvestment=$termNetInvestment; TermBorrowing=$termBorrowing; TermOwnerCash=$termOwnerCash; TermLong=$termLong; TermIC=$termIC; ReinvestmentRate=$reinvestmentRate; ImpliedRoc=$impliedRoc; BsIncrementalRoc=$bsIncrementalRoc
        Dcf=$dcf; UnflooredEquity=$unflooredEquity; Equity=$equity; PerShare=$perShare; LowRatePerShare=$lowRatePerShare; HighRatePerShare=$highRatePerShare; PreFadePerShare=$prePerShare
        DataShare=$dataShare; DirectCagr=$directCagr; O5Pass=$o5Pass; O1Pass=$o1Pass; O2Pass=$o2Pass; O4Pass=$o4Pass; IntendedPass=$intendedPass
        DirectShare=$C.DirectShare; DirectIndex=$C.DirectIndex; ContentIndex=$C.ContentIndex; ContractYears=$C.ContractYears; Enforce=$C.Enforce; ExternalShare=$C.ExternalShare; AvoidedDecline=$C.AvoidedDecline; Formal=$C.Formal; GrossMargin=$C.GrossMargin; OpMargin=$C.OpMargin; TaxRate=$C.Tax; DARate=$C.DA; CapexRate=$C.Capex; NwcRate=$C.Nwc; SbcRate=$C.Sbc
    }
}

$Models=[ordered]@{}
foreach($id in $Configs.Keys){ $Models[$id]=New-OutcomeModel -Id $id -C $Configs[$id] }

[decimal]$probabilitySum=0; [decimal]$weightedValue=0
foreach($m in $Models.Values){$probabilitySum+=$m.Probability;$weightedValue+=$m.Probability*$m.PerShare}
Write-Output ("PROBABILITY SUM: {0}" -f $probabilitySum)
Write-Output ("WEIGHTED PER SHARE: {0}" -f $weightedValue)

foreach($m in $Models.Values){
    Write-Output ''
    Write-Output ("## {0} {1}" -f $m.Id,$m.Name)
    Write-Output '|P|End|Imp g|Price g|Ad rev|Data rev|Consumer|Revenue|GM|Op mgn|NI|D&A|Capex|NWC inv|Net borrow|Owner cash|OCF mgn|IC|SBC|'
    Write-Output '|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    for($i=0;$i -lt 10;$i++){
        [decimal]$ocm=$(if($m.Revenue[$i]-ne0){$m.OwnerCash[$i]/$m.Revenue[$i]}else{[decimal]0})
        Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|" -f ($i+1),$PeriodEnds[$i],(Format-Percent $m.VolumeGrowth[$i]),(Format-Percent $m.PriceGrowth[$i]),(Format-Number $m.Ad[$i]),(Format-Number $m.Data[$i]),(Format-Number $m.Consumer[$i]),(Format-Number $m.Revenue[$i]),(Format-Percent $m.GrossMargin[$i]),(Format-Percent $m.OpMargin[$i]),(Format-Number $m.NetIncome[$i]),(Format-Number $m.DA[$i]),(Format-Number $m.Capex[$i]),(Format-Number $m.WcInvestment[$i]),(Format-Number $m.NetBorrowing[$i]),(Format-Number $m.OwnerCash[$i]),(Format-Percent $ocm),(Format-Number $m.InvestedCapital[$i]),(Format-Number $m.Sbc[$i]))
    }
    Write-Output '|P|Data %|Contract yrs|Enforce|Direct %|Direct 3y g|Direct idx|Content idx|Ad rev|OCF|External %|Avoid decline|Formal|O5|O1|O2|O4|Intended|'
    Write-Output '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    for($i=0;$i -lt 10;$i++){
        Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|" -f ($i+1),(Format-Percent $m.DataShare[$i]),(Format-Number $m.ContractYears[$i] 0),(Format-Number $m.Enforce[$i] 0),(Format-Percent $m.DirectShare[$i]),(Format-Percent $m.DirectCagr[$i]),(Format-Number $m.DirectIndex[$i] 0),(Format-Number $m.ContentIndex[$i] 0),(Format-Number $m.Ad[$i]),(Format-Number $m.OwnerCash[$i]),(Format-Percent $m.ExternalShare[$i]),(Format-Percent $m.AvoidedDecline[$i]),(Format-Number $m.Formal[$i] 0),(Format-Number $m.O5Pass[$i] 0),(Format-Number $m.O1Pass[$i] 0),(Format-Number $m.O2Pass[$i] 0),(Format-Number $m.O4Pass[$i] 0),(Format-Number $m.IntendedPass[$i] 0))
    }
    Write-Output ("TERMINAL: rev={0}; NI={1}; DA={2}; capex={3}; WCinv={4}; netinv={5}; OCF={6}; reinv={7}; g/reinv={8}; BS incremental return={9}; IC={10}" -f (Format-Number $m.TermRevenue),(Format-Number $m.TermNI),(Format-Number $m.TermDA),(Format-Number $m.TermCapex),(Format-Number $m.TermWcInvestment),(Format-Number $m.TermNetInvestment),(Format-Number $m.TermOwnerCash),(Format-Percent $m.ReinvestmentRate),(Format-Percent $m.ImpliedRoc),(Format-Percent $m.BsIncrementalRoc),(Format-Number $m.TermIC))
    Write-Output ("VALUATION: PV flows={0}; TV={1}; PV TV={2}; excess={3}; unfloored={4}; per share={5}; r-100={6}; r+100={7}; pre-fade={8}" -f (Format-Number $m.Dcf.PVFlows),(Format-Number $m.Dcf.TerminalValue),(Format-Number $m.Dcf.PVTerminal),(Format-Number $ExcessAssets),(Format-Number $m.UnflooredEquity),(Format-Number $m.PerShare 2),(Format-Number $m.LowRatePerShare 2),(Format-Number $m.HighRatePerShare 2),(Format-Number $m.PreFadePerShare 2))
    Write-Output ("P1 PARTS: q4stub={0}; q1={1}; q2={2}; q3={3}; q4stubnext={4}" -f (Format-Number $m.Parts[0]),(Format-Number $m.Parts[1]),(Format-Number $m.Parts[2]),(Format-Number $m.Parts[3]),(Format-Number $m.Parts[4]))
}

Write-Output ''
Write-Output '|ID|Name|Probability|Per share|Weighted contribution|'
Write-Output '|---|---|---:|---:|---:|'
foreach($m in $Models.Values){Write-Output ("|{0}|{1}|{2}|{3}|{4}|" -f $m.Id,$m.Name,(Format-Percent $m.Probability 0),(Format-Number $m.PerShare 2),(Format-Number ($m.Probability*$m.PerShare) 2))}
Write-Output ("|Total||{0}||{1}|" -f (Format-Percent $probabilitySum 0),(Format-Number $weightedValue 2))
