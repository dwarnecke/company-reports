# RKLB stage 03 model. All monetary amounts are USD millions; shares are millions.
# Inputs are declared here so later stages can change and rerun them.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[datetime]$ValuationDate = '2026-11-09'
[decimal]$Treasury10Y = 0.0488
[decimal]$ImpliedErp = 0.0420
[decimal]$Hurdle = $Treasury10Y + $ImpliedErp
[decimal]$Shares = 691.848784
[decimal]$ExcessAssets = 1353.849

# 2026-09-30 opening capital: funded debt and debt-like leases.
[decimal]$ConvertibleNotes = 1.289
[decimal]$OtherBorrowing = 1.716
[decimal]$FinanceLeaseNonCurrent = 14.374
[decimal]$FinanceLeaseCurrentEstimate = 1.231
[decimal]$OpeningDebt = $ConvertibleNotes + $OtherBorrowing + $FinanceLeaseNonCurrent + $FinanceLeaseCurrentEstimate
[decimal]$OpeningEquity = 5802.570
[decimal]$OpeningInvestedCapital = $OpeningEquity + $OpeningDebt - $ExcessAssets
[decimal]$BaselineL = $OpeningDebt / $OpeningInvestedCapital

# Operating balance-sheet components at 2026-09-30.
[decimal]$OpeningPpe = 410.083 + 12.155 # PPE plus finance-lease ROU assets
[decimal]$OpeningNwc = (118.311 + 124.361 + 280.885 + 121.413) - (85.150 + 19.285 + 45.068 + 423.580 + 41.035)
[decimal]$OpeningOtherCapital = $OpeningInvestedCapital - $OpeningPpe - $OpeningNwc

# Close-path financing evidence: $2.1bn Iridium gross debt remains. The $3bn cash-use
# floor is already withheld from excess assets, so only EV less that committed cash is
# added to invested capital in the closing rebase.
[decimal]$AcquiredDebt = 2100.000
[decimal]$IridiumEnterpriseValue = 8100.000
[decimal]$CommittedCashAlreadyInCapital = 3000.000
[decimal]$AcquiredCapitalRebase = $IridiumEnterpriseValue - $CommittedCashAlreadyInCapital
[decimal]$AcquiredPpeRebase = 2100.000
[decimal]$CloseL = ($OpeningDebt + $AcquiredDebt) / ($OpeningInvestedCapital + $AcquiredCapitalRebase)
[decimal]$CloseStub = 131 / 365 # assumed 2027-07-01 close through P1 end

function DArr([double[]]$Values) {
    [decimal[]]$result = @()
    foreach ($v in $Values) { $result += [decimal]$v }
    return ,$result
}

function New-Config {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability, [bool]$Close,
        [decimal[]]$Launch, [decimal[]]$Space, [decimal[]]$Neutron, [decimal[]]$Iridium,
        [decimal[]]$Missions, [decimal[]]$GrossMargin, [decimal[]]$EbitMargin,
        [decimal[]]$DaRate, [decimal[]]$CapexRate, [decimal[]]$NwcRate,
        [decimal[]]$SbcRate, [decimal[]]$TaxRate, [decimal[]]$DebtRate,
        [decimal]$TerminalGrowth, [int]$EventPeriod = 0
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; Close=$Close
        Launch=$Launch; Space=$Space; Neutron=$Neutron; Iridium=$Iridium; Missions=$Missions
        GrossMargin=$GrossMargin; EbitMargin=$EbitMargin; DaRate=$DaRate; CapexRate=$CapexRate
        NwcRate=$NwcRate; SbcRate=$SbcRate; TaxRate=$TaxRate; DebtRate=$DebtRate
        TerminalGrowth=$TerminalGrowth; EventPeriod=$EventPeriod
    }
}

$configs = @(
    (New-Config -Id 'O1' -Name 'Integrated platform' -Probability 0.34 -Close $true `
        -Launch (DArr @(250,295,339.25,380,418,451,478,502,522,538)) `
        -Space (DArr @(930,1097.4,1262.0,1413.5,1555,1679,1780,1869,1944,2002)) `
        -Neutron (DArr @(0,70,142.8,218.5,297.1,378.5,462.8,550.1,640.7,734.5)) `
        -Iridium (DArr @(373.0,1099,1167,1242,1323,1405,1466,1531,1594,1642)) `
        -Missions (DArr @(0,1,2,3,4,5,6,7,8,9)) `
        -GrossMargin (DArr @(0.42,0.50,0.51,0.52,0.525,0.53,0.535,0.54,0.54,0.54)) `
        -EbitMargin (DArr @(-0.11,-0.04,0,0.03,0.055,0.075,0.085,0.095,0.10,0.105)) `
        -DaRate (DArr @(0.11,0.15,0.145,0.14,0.135,0.13,0.12,0.115,0.11,0.105)) `
        -CapexRate (DArr @(0.13,0.115,0.105,0.095,0.22,0.20,0.1614,0.11,0.09,0.131)) `
        -NwcRate (DArr @(0.08,0.075,0.07,0.065,0.06,0.06,0.06,0.06,0.06,0.06)) `
        -SbcRate (DArr @(0.065,0.06,0.055,0.05,0.045,0.042,0.04,0.038,0.035,0.035)) `
        -TaxRate (DArr @(0.19,0.19,0.20,0.21,0.22,0.22,0.22,0.22,0.22,0.22)) `
        -DebtRate (DArr @(0.06,0.06,0.06,0.0625,0.0625,0.06,0.06,0.06,0.06,0.06)) `
        -TerminalGrowth 0.03),
    (New-Config -Id 'O2' -Name 'Organic launch prime' -Probability 0.08 -Close $false `
        -Launch (DArr @(250,295,339.25,380,418,451,478,502,522,538)) `
        -Space (DArr @(930,1088,1240,1376,1500,1605,1701,1786,1857,1898)) `
        -Neutron (DArr @(0,70,142.8,218.5,297.1,378.5,462.8,550.1,640.7,734.5)) `
        -Iridium (DArr @(0,0,0,0,0,0,0,0,0,0)) `
        -Missions (DArr @(0,1,2,3,4,5,6,7,8,9)) `
        -GrossMargin (DArr @(0.35,0.36,0.37,0.38,0.39,0.40,0.41,0.42,0.43,0.44)) `
        -EbitMargin (DArr @(-0.23,-0.16,-0.09,-0.03,0.02,0.055,0.075,0.095,0.105,0.115)) `
        -DaRate (DArr @(0.08,0.08,0.075,0.07,0.065,0.06,0.06,0.06,0.06,0.06)) `
        -CapexRate (DArr @(0.15,0.16,0.145,0.125,0.11,0.08,0.075,0.075,0.075,0.088)) `
        -NwcRate (DArr @(0.14,0.135,0.13,0.125,0.12,0.115,0.11,0.105,0.10,0.10)) `
        -SbcRate (DArr @(0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.04)) `
        -TaxRate (DArr @(0,0,0,0,0.10,0.15,0.18,0.20,0.21,0.22)) `
        -DebtRate (DArr @(0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06)) `
        -TerminalGrowth 0.03),
    (New-Config -Id 'O3' -Name 'Network integrator' -Probability 0.46 -Close $true `
        -Launch (DArr @(250,290,325,351,369,384,396,406,414,422)) `
        -Space (DArr @(930,1070,1198,1318,1423,1523,1614,1695,1763,1816)) `
        -Neutron (DArr @(0,35,70,70,35,20,20,25,30,35)) `
        -Iridium (DArr @(373.0,1099,1167,1242,1323,1405,1466,1531,1594,1642)) `
        -Missions (DArr @(0,0,1,1,1,0,0,1,1,1)) `
        -GrossMargin (DArr @(0.42,0.51,0.52,0.53,0.535,0.54,0.545,0.55,0.55,0.555)) `
        -EbitMargin (DArr @(-0.11,-0.05,-0.01,0.015,0.03,0.045,0.055,0.065,0.07,0.075)) `
        -DaRate (DArr @(0.11,0.15,0.145,0.14,0.135,0.13,0.12,0.115,0.11,0.10)) `
        -CapexRate (DArr @(0.125,0.105,0.095,0.085,0.21,0.19,0.1386,0.10,0.085,0.125)) `
        -NwcRate (DArr @(0.08,0.075,0.07,0.065,0.06,0.06,0.06,0.06,0.06,0.06)) `
        -SbcRate (DArr @(0.065,0.06,0.055,0.05,0.045,0.042,0.04,0.038,0.035,0.035)) `
        -TaxRate (DArr @(0.19,0.19,0.20,0.21,0.22,0.22,0.22,0.22,0.22,0.22)) `
        -DebtRate (DArr @(0.06,0.06,0.06,0.0625,0.0625,0.06,0.06,0.06,0.06,0.06)) `
        -TerminalGrowth 0.025),
    (New-Config -Id 'O4' -Name 'Aerospace retrenchment' -Probability 0.09 -Close $false `
        -Launch (DArr @(250,280,308,330,347,361,372,379,387,395)) `
        -Space (DArr @(930,1042,1136,1215,1276,1327,1367,1394,1422,1450)) `
        -Neutron (DArr @(0,35,70,70,35,20,20,25,30,35)) `
        -Iridium (DArr @(0,0,0,0,0,0,0,0,0,0)) `
        -Missions (DArr @(0,0,1,1,1,0,0,1,1,1)) `
        -GrossMargin (DArr @(0.35,0.36,0.37,0.38,0.39,0.40,0.41,0.42,0.425,0.43)) `
        -EbitMargin (DArr @(-0.23,-0.15,-0.08,-0.02,0.015,0.035,0.045,0.055,0.06,0.065)) `
        -DaRate (DArr @(0.08,0.08,0.075,0.07,0.065,0.06,0.057,0.055,0.055,0.055)) `
        -CapexRate (DArr @(0.15,0.13,0.10,0.08,0.07,0.065,0.065,0.065,0.068,0.072)) `
        -NwcRate (DArr @(0.14,0.135,0.13,0.125,0.12,0.115,0.11,0.105,0.10,0.10)) `
        -SbcRate (DArr @(0.08,0.075,0.07,0.06,0.055,0.05,0.045,0.04,0.04,0.035)) `
        -TaxRate (DArr @(0,0,0,0,0.10,0.15,0.18,0.20,0.21,0.22)) `
        -DebtRate (DArr @(0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06)) `
        -TerminalGrowth 0.02),
    (New-Config -Id 'O5' -Name 'Financial restructuring' -Probability 0.03 -Close $true `
        -Launch (DArr @(240,250,250,225,0,0,0,0,0,0)) `
        -Space (DArr @(900,930,930,850,0,0,0,0,0,0)) `
        -Neutron (DArr @(0,25,40,0,0,0,0,0,0,0)) `
        -Iridium (DArr @(373,1099,1167,1100,0,0,0,0,0,0)) `
        -Missions (DArr @(0,0,1,0,0,0,0,0,0,0)) `
        -GrossMargin (DArr @(0.40,0.45,0.45,0.42,0,0,0,0,0,0)) `
        -EbitMargin (DArr @(-0.18,-0.15,-0.18,-0.25,0,0,0,0,0,0)) `
        -DaRate (DArr @(0.11,0.15,0.15,0.14,0,0,0,0,0,0)) `
        -CapexRate (DArr @(0.16,0.18,0.20,0.24,0,0,0,0,0,0)) `
        -NwcRate (DArr @(0.09,0.08,0.08,0.10,0,0,0,0,0,0)) `
        -SbcRate (DArr @(0.08,0.075,0.07,0.07,0,0,0,0,0,0)) `
        -TaxRate (DArr @(0,0,0,0,0,0,0,0,0,0)) `
        -DebtRate (DArr @(0.06,0.06,0.06,0.065,0,0,0,0,0,0)) `
        -TerminalGrowth 0 -EventPeriod 4)
)

function Get-DiscountFactors([decimal]$Rate) {
    [decimal[]]$factors = @()
    [decimal]$factor = 1
    1..10 | ForEach-Object {
        $factor = $factor * (1 + $Rate)
        $factors += $factor
    }
    return ,$factors
}

function Build-Outcome {
    param([pscustomobject]$Config, [decimal]$DiscountRate, [bool]$ZeroBorrow = $false, [bool]$PreFadeTerminal = $false)

    $factors = Get-DiscountFactors $DiscountRate
    [decimal]$debt = $OpeningDebt
    [decimal]$ic = $OpeningInvestedCapital
    [decimal]$ppe = $OpeningPpe
    [decimal]$nwc = $OpeningNwc
    [decimal]$pvCash = 0
    $rows = @()
    [decimal]$lenderShare = if ($Config.Close) { $CloseL } else { $BaselineL }

    for ($i=0; $i -lt 10; $i++) {
        [int]$period = $i + 1
        [datetime]$endDate = $ValuationDate.AddYears($period)
        [bool]$postEvent = ($Config.EventPeriod -gt 0 -and $period -gt $Config.EventPeriod)

        if ($postEvent) {
            $rows += [pscustomobject]@{Period=$period; EndDate=$endDate; Launch=0; Space=0; Neutron=0; Iridium=0; Revenue=0; GrossProfit=0; Ebit=0; Interest=0; Pretax=0; Tax=0; NetIncome=0; Sbc=0; DA=0; Capex=0; NwcInvestment=0; OtherReinvestment=0; NetInvestment=0; NetBorrowing=0; OwnerCash=0; PvOwnerCash=0; Nwc=$nwc; Ppe=$ppe; OtherCapital=($ic-$ppe-$nwc); InvestedCapital=$ic; Debt=$debt; OperatingEquity=($ic-$debt); Event=1 }
            continue
        }

        [decimal]$revenue = $Config.Launch[$i] + $Config.Space[$i] + $Config.Neutron[$i] + $Config.Iridium[$i]
        [decimal]$grossProfit = $revenue * $Config.GrossMargin[$i]
        [decimal]$ebit = $revenue * $Config.EbitMargin[$i]
        [decimal]$interestDebt = $debt
        if ($Config.Close -and $period -eq 1) { $interestDebt += $AcquiredDebt * $CloseStub }
        [decimal]$interest = $interestDebt * $Config.DebtRate[$i]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $Config.TaxRate[$i] } else { 0 }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$sbc = $revenue * $Config.SbcRate[$i]
        [decimal]$da = $revenue * $Config.DaRate[$i]
        [decimal]$capex = $revenue * $Config.CapexRate[$i]
        [decimal]$nwcEnd = $revenue * $Config.NwcRate[$i]
        [decimal]$nwcInvestment = $nwcEnd - $nwc
        [decimal]$otherReinvestment = 0
        [decimal]$netInvestment = $capex - $da + $nwcInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($ZeroBorrow) { 0 } else { $lenderShare * $netInvestment }
        [decimal]$ownerCash = $netIncome + $da - $capex - $nwcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$pv = $ownerCash / $factors[$i]
        $pvCash += $pv

        [decimal]$acquiredCapital = if ($Config.Close -and $period -eq 1) { $AcquiredCapitalRebase } else { 0 }
        [decimal]$acquiredPpe = if ($Config.Close -and $period -eq 1) { $AcquiredPpeRebase } else { 0 }
        [decimal]$acquiredDebt = if ($Config.Close -and $period -eq 1) { $AcquiredDebt } else { 0 }
        $ic = $ic + $acquiredCapital + $netInvestment
        $ppe = $ppe + $acquiredPpe + $capex - $da
        $nwc = $nwcEnd
        $debt = $debt + $acquiredDebt + $netBorrowing
        [decimal]$otherCapital = $ic - $ppe - $nwc

        $rows += [pscustomobject]@{Period=$period; EndDate=$endDate; Launch=$Config.Launch[$i]; Space=$Config.Space[$i]; Neutron=$Config.Neutron[$i]; Iridium=$Config.Iridium[$i]; Revenue=$revenue; GrossProfit=$grossProfit; Ebit=$ebit; Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; Sbc=$sbc; DA=$da; Capex=$capex; NwcInvestment=$nwcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; PvOwnerCash=$pv; Nwc=$nwc; Ppe=$ppe; OtherCapital=$otherCapital; InvestedCapital=$ic; Debt=$debt; OperatingEquity=($ic-$debt); Event=($(if ($Config.EventPeriod -eq $period) {1} else {0})) }
    }

    [decimal]$terminalCash = 0
    [decimal]$terminalValue = 0
    [decimal]$pvTerminal = 0
    [decimal]$terminalRevenue = 0
    [decimal]$terminalNetInvestment = 0
    [decimal]$terminalNopat = 0
    [decimal]$nopat10 = 0
    [decimal]$reinvestmentRate = 0
    [decimal]$formulaRonic = 0
    [decimal]$balanceSheetRonic = 0

    if ($Config.EventPeriod -eq 0) {
        $last = $rows[9]
        [int]$ratioIndex = if ($PreFadeTerminal) { 7 } else { 9 }
        $terminalRevenue = $last.Revenue * (1 + $Config.TerminalGrowth)
        [decimal]$terminalEbit = $terminalRevenue * $Config.EbitMargin[$ratioIndex]
        [decimal]$terminalInterest = $last.Debt * $Config.DebtRate[$ratioIndex]
        [decimal]$terminalPretax = $terminalEbit - $terminalInterest
        [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $Config.TaxRate[$ratioIndex] } else { 0 }
        [decimal]$terminalNi = $terminalPretax - $terminalTax
        [decimal]$terminalDa = $terminalRevenue * $Config.DaRate[$ratioIndex]
        [decimal]$terminalCapex = $terminalRevenue * $Config.CapexRate[$ratioIndex]
        [decimal]$terminalNwc = $terminalRevenue * $Config.NwcRate[$ratioIndex]
        [decimal]$terminalWcInvestment = $terminalNwc - $last.Nwc
        $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWcInvestment
        [decimal]$terminalNetBorrowing = if ($ZeroBorrow) { 0 } else { $lenderShare * $terminalNetInvestment }
        $terminalCash = $terminalNi + $terminalDa - $terminalCapex - $terminalWcInvestment + $terminalNetBorrowing
        $terminalValue = $terminalCash / ($DiscountRate - $Config.TerminalGrowth)
        $pvTerminal = $terminalValue / $factors[9]
        $terminalNopat = $terminalEbit * (1 - $Config.TaxRate[$ratioIndex])
        $nopat10 = $last.Ebit * (1 - $Config.TaxRate[9])
        if ($terminalNopat -ne 0) { $reinvestmentRate = $terminalNetInvestment / $terminalNopat }
        if ($reinvestmentRate -ne 0) { $formulaRonic = $Config.TerminalGrowth / $reinvestmentRate }
        if ($terminalNetInvestment -ne 0) { $balanceSheetRonic = ($terminalNopat - $nopat10) / $terminalNetInvestment }
    }

    [decimal]$unflooredEquity = $pvCash + $pvTerminal + $ExcessAssets
    [decimal]$reportedEquity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { 0 }
    [decimal]$perShare = $reportedEquity / $Shares

    [pscustomobject]@{
        Config=$Config; Rows=$rows; LenderShare=$lenderShare; PvCash=$pvCash
        TerminalRevenue=$terminalRevenue; TerminalCash=$terminalCash; TerminalValue=$terminalValue
        PvTerminal=$pvTerminal; TerminalNetInvestment=$terminalNetInvestment; TerminalNopat=$terminalNopat
        ReinvestmentRate=$reinvestmentRate; FormulaRonic=$formulaRonic; BalanceSheetRonic=$balanceSheetRonic
        UnflooredEquity=$unflooredEquity; ReportedEquity=$reportedEquity; PerShare=$perShare
    }
}

function F2($Value) { return ([decimal]$Value).ToString('0.00') }
function P1($Value) { return (([decimal]$Value) * 100).ToString('0.0') + '%' }

$results = @()
foreach ($cfg in $configs) {
    $base = Build-Outcome -Config $cfg -DiscountRate $Hurdle
    $zero = Build-Outcome -Config $cfg -DiscountRate $Hurdle -ZeroBorrow $true
    $lowRate = Build-Outcome -Config $cfg -DiscountRate ($Hurdle - 0.01)
    $highRate = Build-Outcome -Config $cfg -DiscountRate ($Hurdle + 0.01)
    $preFade = Build-Outcome -Config $cfg -DiscountRate $Hurdle -PreFadeTerminal $true
    $results += [pscustomobject]@{Base=$base; Zero=$zero; LowRate=$lowRate; HighRate=$highRate; PreFade=$preFade}
}

Write-Output ("CONSTANTS r={0} Treasury={1} ERP={2} shares={3} excess={4} debt={5} IC={6} L={7} closeL={8}" -f (P1 $Hurdle),(P1 $Treasury10Y),(P1 $ImpliedErp),(F2 $Shares),(F2 $ExcessAssets),(F2 $OpeningDebt),(F2 $OpeningInvestedCapital),(P1 $BaselineL),(P1 $CloseL))

foreach ($set in $results) {
    $result = $set.Base
    $cfg = $result.Config
    Write-Output ''
    Write-Output ("## {0} {1}" -f $cfg.Id,$cfg.Name)
    Write-Output '|P|End|Launch|Space|Neutron|Iridium|Revenue|Gross profit|EBIT|Interest|Tax|Net income|SBC memo|'
    Write-Output '|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $result.Rows) {
        Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|" -f $row.Period,$row.EndDate.ToString('yyyy-MM-dd'),(F2 $row.Launch),(F2 $row.Space),(F2 $row.Neutron),(F2 $row.Iridium),(F2 $row.Revenue),(F2 $row.GrossProfit),(F2 $row.Ebit),(F2 $row.Interest),(F2 $row.Tax),(F2 $row.NetIncome),(F2 $row.Sbc))
    }
    Write-Output '|P|Net income|D&A|Capex|WC investment|Other reinvestment|Net investment|Net borrowing|Owner cash|OC margin|PV owner cash|'
    Write-Output '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $result.Rows) {
        [decimal]$margin = if ($row.Revenue -ne 0) { $row.OwnerCash / $row.Revenue } else { 0 }
        Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|" -f $row.Period,(F2 $row.NetIncome),(F2 $row.DA),(F2 $row.Capex),(F2 $row.NwcInvestment),(F2 $row.OtherReinvestment),(F2 $row.NetInvestment),(F2 $row.NetBorrowing),(F2 $row.OwnerCash),(P1 $margin),(F2 $row.PvOwnerCash))
    }
    Write-Output '|P|NWC|Net PPE|Other operating capital|Invested capital|Debt|Operating equity|'
    Write-Output '|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $result.Rows) {
        Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|" -f $row.Period,(F2 $row.Nwc),(F2 $row.Ppe),(F2 $row.OtherCapital),(F2 $row.InvestedCapital),(F2 $row.Debt),(F2 $row.OperatingEquity))
    }
    Write-Output ("VALUATION pvCash={0} terminalRevenue={1} terminalCash={2} terminalValue={3} pvTerminal={4} unflooredEquity={5} reportedEquity={6} perShare={7} zeroBorrowPerShare={8} rate8={9} rate10={10} preFadePerShare={11} reinvestRate={12} formulaRONIC={13} bsRONIC={14}" -f (F2 $result.PvCash),(F2 $result.TerminalRevenue),(F2 $result.TerminalCash),(F2 $result.TerminalValue),(F2 $result.PvTerminal),(F2 $result.UnflooredEquity),(F2 $result.ReportedEquity),(F2 $result.PerShare),(F2 $set.Zero.PerShare),(F2 $set.LowRate.PerShare),(F2 $set.HighRate.PerShare),(F2 $set.PreFade.PerShare),(P1 $result.ReinvestmentRate),(P1 $result.FormulaRonic),(P1 $result.BalanceSheetRonic))

    Write-Output '|P|Restructuring event|No-event pass|Control value|Control-branch pass|External missions|Neutron-branch pass|Outcome pass|'
    Write-Output '|---:|---:|---:|---:|---:|---:|---:|---:|'
    [bool]$successBranch = ($cfg.Id -eq 'O1' -or $cfg.Id -eq 'O2')
    for ($i=0; $i -lt 10; $i++) {
        [int]$period = $i + 1
        [int]$eventValue = if ($cfg.Id -eq 'O5' -and $period -ge $cfg.EventPeriod) { 1 } else { 0 }
        [int]$noEventPass = if ($eventValue -eq 0) { 1 } else { 0 }
        [int]$controlValue = if ($cfg.Close) { 1 } else { 0 }
        [int]$controlPass = if ($cfg.Id -eq 'O5') { 1 } elseif (($cfg.Id -eq 'O1' -or $cfg.Id -eq 'O3') -and $controlValue -eq 1) { 1 } elseif (($cfg.Id -eq 'O2' -or $cfg.Id -eq 'O4') -and $controlValue -eq 0) { 1 } else { 0 }
        [int]$neutronPass = 1
        if ($period -ge 4 -and $cfg.Id -ne 'O5') {
            if ($successBranch) { $neutronPass = if ($cfg.Missions[3] -ge 3) { 1 } else { 0 } }
            else { $neutronPass = if ($cfg.Missions[3] -lt 3) { 1 } else { 0 } }
        }
        [int]$outcomePass = if ($cfg.Id -eq 'O5') { $eventValue } else { if ($noEventPass -eq 1 -and $controlPass -eq 1 -and $neutronPass -eq 1) { 1 } else { 0 } }
        Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|" -f $period,$eventValue,$noEventPass,$controlValue,$controlPass,(F2 $cfg.Missions[$i]),$neutronPass,$outcomePass)
    }
}

[decimal]$weighted = 0
foreach ($set in $results) { $weighted += $set.Base.Config.Probability * $set.Base.PerShare }
Write-Output ''
Write-Output ("WEIGHTED perShare={0}" -f (F2 $weighted))

# Mechanical audits.
[decimal]$probabilityTotal = 0
foreach ($cfg in $configs) { $probabilityTotal += $cfg.Probability }
if ($probabilityTotal -ne 1) { throw "Probability total is $probabilityTotal" }
foreach ($set in $results) {
    foreach ($row in $set.Base.Rows) {
        if ([math]::Abs([double](($row.Launch + $row.Space + $row.Neutron + $row.Iridium) - $row.Revenue)) -gt 0.000001) { throw "Revenue audit failed $($set.Base.Config.Id) P$($row.Period)" }
        if ($row.Revenue -ne 0) {
            [decimal]$bridge = $row.NetIncome + $row.DA - $row.Capex - $row.NwcInvestment - $row.OtherReinvestment + $row.NetBorrowing
            if ([math]::Abs([double]($bridge - $row.OwnerCash)) -gt 0.000001) { throw "Owner-cash audit failed $($set.Base.Config.Id) P$($row.Period)" }
        }
    }
}
Write-Output ("AUDIT probabilityTotal={0} revenueBridges=PASS ownerCashBridges=PASS" -f $probabilityTotal.ToString('0.000000000'))
