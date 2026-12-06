# Independent TSLA refute-stage reconstruction as of 2026-11-09.
# Units are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function DecArray([string]$Text) {
    $c = [System.Globalization.CultureInfo]::InvariantCulture
    return [decimal[]]($Text.Split(',') | ForEach-Object { [decimal]::Parse($_.Trim(), $c) })
}
function Fmt([decimal]$Value, [int]$Places = 2) {
    return $Value.ToString("N$Places", [System.Globalization.CultureInfo]::InvariantCulture)
}
function MaxDec([decimal]$A, [decimal]$B) { if ($A -gt $B) { return $A }; return $B }
function AbsDec([decimal]$A) { if ($A -lt 0) { return -$A }; return $A }

# Required decimal-arithmetic check.
$quarter = [decimal]1 / [decimal]4
if ($quarter -ne [decimal]0.25) { throw 'Decimal arithmetic check failed.' }

# Rate, balance-sheet and valuation inputs re-entered from the cited primary data.
$treasury10Y = [decimal]0.0488
$erp = [decimal]0.0441
$hurdle = $treasury10Y + $erp
$shares = [decimal]3969.757946
$excessAssets = [decimal]34043
$openingDebt = [decimal]6224
$openingIC = [decimal]62070
$debtShare = $openingDebt / $openingIC
$openingNWC = [decimal]-14150
$baseRevenue = [decimal]103570
$taxRate = [decimal]0.25
$nciRatio = [decimal]0.0005
$wcFactor = [decimal]0.10
$financeBookFactor = [decimal]0.0525
$assetBackedNotes = [decimal]3299
$financeAssetBook = [decimal](4047 + 238 + 438 + 42 + 675)
$absFundedShare = $assetBackedNotes / $financeAssetBook
$originalOtherFactor = $financeBookFactor * ([decimal]1 - $absFundedShare)

# Q3 annualized interest income allocated pro rata to the $15bn operating-liquidity balance.
$q3InterestIncome = [decimal]445
$liquidAssets = [decimal]45447
$operatingCash = [decimal]15000
$operatingCashInterest = ($q3InterestIncome * [decimal]4) * ($operatingCash / $liquidAssets)

# TTM baseline reconstruction: FY2025 + 9M2026 - 9M2025.
$baseline = [ordered]@{
    Revenue = @([decimal]94827,[decimal]78669,[decimal]69926)
    CommonNI = @([decimal]3794,[decimal]2378,[decimal]2954)
    DA = @([decimal]6148,[decimal]5061,[decimal]4505)
    CashCapex = @([decimal]8527,[decimal]13014,[decimal]6134)
    WCInvestment = @([decimal]-642,[decimal]-4368,[decimal]-856)
    SBC = @([decimal]2825,[decimal]3346,[decimal]1871)
    DebtProceeds = @([decimal]5586,[decimal]5834,[decimal]4232)
    DebtRepayments = @([decimal]5546,[decimal]4954,[decimal]4798)
}

$baselineRows = @()
foreach ($key in $baseline.Keys) {
    $v = $baseline[$key]
    $ttm = $v[0] + $v[1] - $v[2]
    $baselineRows += [pscustomobject]@{ Line=$key; FY2025=$v[0]; YTD2026=$v[1]; YTD2025=$v[2]; TTM=$ttm }
}
$ttmNI = ($baselineRows | Where-Object Line -eq 'CommonNI').TTM
$ttmDA = ($baselineRows | Where-Object Line -eq 'DA').TTM
$ttmCashCapex = ($baselineRows | Where-Object Line -eq 'CashCapex').TTM
$ttmWC = ($baselineRows | Where-Object Line -eq 'WCInvestment').TTM
$ttmDebtProceeds = ($baselineRows | Where-Object Line -eq 'DebtProceeds').TTM
$ttmDebtRepayments = ($baselineRows | Where-Object Line -eq 'DebtRepayments').TTM
$ttmFinanceLeaseAdditions = [decimal]98
$ttmFinanceLeaseNetBorrowing = [decimal]16
$ttmOwnerCash = $ttmNI + $ttmDA - ($ttmCashCapex + $ttmFinanceLeaseAdditions) - $ttmWC + ($ttmDebtProceeds - $ttmDebtRepayments + $ttmFinanceLeaseNetBorrowing)

$dates = @('2027-11-09','2028-11-09','2029-11-09','2030-11-09','2031-11-09','2032-11-09','2033-11-09','2034-11-09','2035-11-09','2036-11-09')
$standardDebtRates = DecArray '0.030,0.040,0.050,0.055,0.055,0.055,0.055,0.055,0.055,0.055'
$zeros = DecArray '0,0,0,0,0,0,0,0,0,0'

function PathInputs {
    param([string]$Id)
    switch ($Id) {
        'A' { return @{
            Id='A'; Name='Physical AI'; Probability=[decimal]0.22; G=[decimal]0.035; CombinationPeriod=0
            Deliveries=DecArray '1.85,2.10,2.45,2.85,3.25,3.65,4.00,4.25,4.45,4.58'; AutoK=DecArray '43,42.5,42,41.5,41,40.8,40.5,40.3,40.2,40.1'
            ServicesB=DecArray '18,21,25,30,36,43,50,57,63,66'; EnergyGWh=DecArray '60,75,92,110,130,150,170,190,207,215'; EnergyPriceM=DecArray '245,240,235,230,228,225,223,221,220,219'; AIRevenueB=DecArray '0.5,2,6,15,30,50,75,100,125,137'
            AutoGM=DecArray '0.17,0.175,0.18,0.185,0.19,0.195,0.20,0.20,0.20,0.20'; ServicesGM=DecArray '0.18,0.19,0.20,0.21,0.22,0.23,0.24,0.245,0.25,0.25'; EnergyGM=DecArray '0.28,0.28,0.28,0.28,0.275,0.275,0.27,0.27,0.27,0.27'; AIGM=DecArray '0.20,0.25,0.35,0.45,0.52,0.56,0.58,0.59,0.60,0.60'
            OpexRatio=DecArray '0.15,0.15,0.15,0.145,0.14,0.13,0.12,0.115,0.11,0.105'; DAB=DecArray '8,10,12.5,15,18,21,23,24,25,25'; CapexB=DecArray '24,28,32,36,40,44,47,48,47,46'; DebtRate=$standardDebtRates
            RobotaxisM=DecArray '0,0.02,0.08,0.20,0.45,0.80,1.20,1.70,2.30,3.00'; BotsM=DecArray '0.01,0.05,0.15,0.35,0.70,1.20,2.00,3.00,4.20,5.50'
        }}
        'E' { return @{
            Id='E'; Name='Energy Leader'; Probability=[decimal]0.18; G=[decimal]0.0275; CombinationPeriod=0
            Deliveries=DecArray '1.75,1.75,1.72,1.70,1.68,1.66,1.65,1.64,1.63,1.62'; AutoK=DecArray '42.5,42,41.5,41,40.8,40.6,40.4,40.3,40.2,40'
            ServicesB=DecArray '18,19,20,21,22,23,24,25,26,27'; EnergyGWh=DecArray '65,85,110,140,175,210,245,275,295,307'; EnergyPriceM=DecArray '245,240,235,230,226,223,220,218,216,214'; AIRevenueB=DecArray '0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1,1.1'
            AutoGM=DecArray '0.17,0.165,0.16,0.155,0.15,0.145,0.14,0.135,0.13,0.13'; ServicesGM=DecArray '0.18,0.18,0.185,0.19,0.195,0.20,0.20,0.20,0.20,0.20'; EnergyGM=DecArray '0.28,0.285,0.29,0.295,0.30,0.305,0.31,0.315,0.32,0.32'; AIGM=DecArray '0.20,0.25,0.30,0.35,0.40,0.40,0.40,0.40,0.40,0.40'
            OpexRatio=DecArray '0.14,0.135,0.13,0.125,0.12,0.115,0.11,0.108,0.106,0.105'; DAB=DecArray '7.8,8.8,9.8,10.8,11.8,12.8,13.8,14.8,15.8,16.8'; CapexB=DecArray '20,20,19,18,18,18.5,19,19.5,20,20.5'; DebtRate=$standardDebtRates
            RobotaxisM=$zeros; BotsM=DecArray '0,0.01,0.02,0.03,0.04,0.05,0.06,0.07,0.08,0.09'
        }}
        { $_ -in @('C','X') } { return @{
            Id=$Id; Name=if($Id -eq 'X'){'SpaceX Combination'}else{'Core Electrification'}; Probability=if($Id -eq 'X'){[decimal]0.06}else{[decimal]0.36}; G=[decimal]0.0225; CombinationPeriod=if($Id -eq 'X'){4}else{0}
            Deliveries=DecArray '1.80,1.90,2.02,2.15,2.28,2.40,2.50,2.58,2.64,2.68'; AutoK=DecArray '43,42.5,42,41.5,41.2,41,40.8,40.6,40.5,40.4'
            ServicesB=DecArray '18,19.5,21,22.5,24,25.5,27,28.5,29.5,30.2'; EnergyGWh=DecArray '58,68,79,90,102,114,125,136,146,151'; EnergyPriceM=DecArray '245,240,236,233,231,229,227,226,225,224'; AIRevenueB=DecArray '0.1,0.2,0.3,0.5,0.7,1,1.3,1.7,2.2,2.6'
            AutoGM=DecArray '0.17,0.17,0.172,0.174,0.176,0.178,0.18,0.182,0.184,0.185'; ServicesGM=DecArray '0.18,0.185,0.19,0.195,0.20,0.205,0.21,0.215,0.22,0.22'; EnergyGM=DecArray '0.28,0.275,0.27,0.265,0.26,0.255,0.25,0.25,0.25,0.25'; AIGM=DecArray '0.20,0.25,0.30,0.35,0.40,0.40,0.40,0.40,0.40,0.40'
            OpexRatio=DecArray '0.145,0.14,0.135,0.13,0.125,0.12,0.115,0.11,0.107,0.105'; DAB=DecArray '7.5,8,8.5,9,9.5,10,10.5,11,11.5,12'; CapexB=DecArray '17,16,15,14,13.5,13.5,13.5,13.8,14.2,14.6'; DebtRate=$standardDebtRates
            RobotaxisM=DecArray '0,0,0.01,0.02,0.04,0.06,0.08,0.10,0.12,0.15'; BotsM=DecArray '0,0.01,0.02,0.04,0.06,0.08,0.10,0.12,0.15,0.18'
        }}
        'O' { return @{
            Id='O'; Name='Strategic Overreach'; Probability=[decimal]0.16; G=[decimal]0.005; CombinationPeriod=0
            Deliveries=DecArray '1.65,1.50,1.35,1.25,1.20,1.18,1.17,1.17,1.18,1.19'; AutoK=DecArray '41,40,39,38,37.5,37,36.5,36.2,36,35.8'
            ServicesB=DecArray '17,16.5,16,15.5,15,14.7,14.5,14.4,14.4,14.5'; EnergyGWh=DecArray '58,62,65,68,70,72,74,76,78,80'; EnergyPriceM=DecArray '240,235,230,225,220,216,212,208,204,200'; AIRevenueB=DecArray '0.2,0.5,1,1.5,2,2.5,3,3.5,4,4.5'
            AutoGM=DecArray '0.15,0.14,0.13,0.12,0.115,0.11,0.105,0.102,0.10,0.10'; ServicesGM=DecArray '0.15,0.15,0.15,0.15,0.15,0.15,0.15,0.15,0.15,0.15'; EnergyGM=DecArray '0.25,0.24,0.23,0.22,0.21,0.20,0.19,0.19,0.18,0.18'; AIGM=DecArray '-0.50,-0.30,-0.10,0,0.05,0.10,0.12,0.15,0.18,0.20'
            OpexRatio=DecArray '0.16,0.165,0.17,0.175,0.175,0.17,0.16,0.15,0.135,0.11'; DAB=DecArray '8,9,10.5,12,13.5,14.5,15,15,14.5,14'; CapexB=DecArray '25,27,28,28,26,24,22,20,18,14.1'; DebtRate=DecArray '0.04,0.05,0.06,0.065,0.07,0.075,0.08,0.085,0.09,0.09'
            RobotaxisM=$zeros; BotsM=DecArray '0,0.01,0.02,0.03,0.04,0.05,0.06,0.07,0.08,0.09'
        }}
        default { throw "Unknown path $Id" }
    }
}

function Build-Path {
    param(
        [hashtable]$PathSpec,
        [decimal]$OtherFactor,
        [bool]$IncludeOperatingCashInterest,
        [bool]$ForceTerminalReturnToHurdle,
        [bool]$HoldP6RatiosThroughFade
    )

    $rows = @()
    $previousRevenue = $baseRevenue
    $debt = $openingDebt
    $ic = $openingIC
    $nwc = $openingNWC
    $discount = [decimal]1
    $pvExplicit = [decimal]0
    $cumulativeOwnerCash = [decimal]0
    $p6OpMargin = [decimal]0
    $p6DARatio = [decimal]0
    $p6CapexRatio = [decimal]0
    $maxBalanceResidual = [decimal]0

    for ($i=0; $i -lt 10; $i++) {
        $autoRevenue = $PathSpec.Deliveries[$i] * $PathSpec.AutoK[$i] * [decimal]1000
        $servicesRevenue = $PathSpec.ServicesB[$i] * [decimal]1000
        $energyRevenue = $PathSpec.EnergyGWh[$i] * $PathSpec.EnergyPriceM[$i]
        $aiRevenue = $PathSpec.AIRevenueB[$i] * [decimal]1000
        $revenue = $autoRevenue + $servicesRevenue + $energyRevenue + $aiRevenue
        $grossProfit = $autoRevenue*$PathSpec.AutoGM[$i] + $servicesRevenue*$PathSpec.ServicesGM[$i] + $energyRevenue*$PathSpec.EnergyGM[$i] + $aiRevenue*$PathSpec.AIGM[$i]
        $rawOperatingIncome = $grossProfit - $revenue*$PathSpec.OpexRatio[$i]
        $rawDA = $PathSpec.DAB[$i] * [decimal]1000
        $rawCapex = $PathSpec.CapexB[$i] * [decimal]1000

        if ($i -eq 5) {
            $p6OpMargin = $rawOperatingIncome / $revenue
            $p6DARatio = $rawDA / $revenue
            $p6CapexRatio = $rawCapex / $revenue
        }
        if ($HoldP6RatiosThroughFade -and $i -ge 6) {
            $operatingIncome = $revenue * $p6OpMargin
            $da = $revenue * $p6DARatio
            $capex = $revenue * $p6CapexRatio
        } else {
            $operatingIncome = $rawOperatingIncome
            $da = $rawDA
            $capex = $rawCapex
        }

        $financialInterest = $debt * $PathSpec.DebtRate[$i]
        $cashInterest = if ($IncludeOperatingCashInterest) { $operatingCashInterest } else { [decimal]0 }
        $preTax = $operatingIncome - $financialInterest + $cashInterest
        $tax = if ($preTax -gt 0) { $preTax*$taxRate } else { [decimal]0 }
        $nci = $revenue*$nciRatio
        $commonNI = $preTax - $tax - $nci
        $wc = ($revenue-$previousRevenue)*$wcFactor
        $other = ($revenue-$previousRevenue)*$OtherFactor
        $netInvestment = $capex-$da+$wc+$other
        $netBorrowing = $debtShare*$netInvestment
        $ownerCash = $commonNI+$da-$capex-$wc-$other+$netBorrowing
        $cumulativeOwnerCash += $ownerCash
        $ic += $netInvestment
        $debt += $netBorrowing
        $nwc += $wc
        $longAssets = $ic-$nwc
        $ownerCapital = $ic-$debt
        $balanceResidual = (AbsDec ($ic-($debt+$ownerCapital))) + (AbsDec ($ic-($nwc+$longAssets)))
        if ($balanceResidual -gt $maxBalanceResidual) { $maxBalanceResidual=$balanceResidual }
        $discount *= ([decimal]1+$hurdle)
        $pv = $ownerCash/$discount
        $pvExplicit += $pv

        $energyGP = $energyRevenue*$PathSpec.EnergyGM[$i]
        $aiGP = $aiRevenue*$PathSpec.AIGM[$i]
        $energyGPShare = if($grossProfit-ne0){$energyGP/$grossProfit}else{[decimal]0}
        $aiRevenueShare = if($revenue-ne0){$aiRevenue/$revenue}else{[decimal]0}
        $aiGPShare = if($grossProfit-ne0){$aiGP/$grossProfit}else{[decimal]0}
        $rows += [pscustomobject]@{
            Period=$i+1; Date=$dates[$i]; Revenue=$revenue; GrossProfit=$grossProfit; OperatingIncome=$operatingIncome
            OperatingMargin=$operatingIncome/$revenue; CommonNI=$commonNI; DA=$da; Capex=$capex; WC=$wc; Other=$other
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerMargin=$ownerCash/$revenue
            CumOwnerCash=$cumulativeOwnerCash; InvestedCapital=$ic; Debt=$debt; NWC=$nwc; LongAssets=$longAssets
            NOPAT=$operatingIncome*([decimal]1-$taxRate); EnergyGPShare=$energyGPShare; AIRevenueShare=$aiRevenueShare; AIGPShare=$aiGPShare
            RobotaxisM=$PathSpec.RobotaxisM[$i]; BotsM=$PathSpec.BotsM[$i]
            AISharePass=[int](($aiRevenueShare-ge[decimal]0.20)-or($aiGPShare-ge[decimal]0.30))
            PositiveOwnerPass=[int]($ownerCash-gt0); NegativeOwnerPass=[int]($ownerCash-lt0)
            CombinationPass=[int](($PathSpec.CombinationPeriod-gt0)-and(($i+1)-ge$PathSpec.CombinationPeriod))
            CorporateBorrowPass=[int]($netBorrowing-gt0)
        }
        $previousRevenue=$revenue
    }

    $last=$rows[9]
    $termRevenue=$last.Revenue*([decimal]1+$PathSpec.G)
    $termOperatingIncome=$termRevenue*$last.OperatingMargin
    $termNOPAT=$termOperatingIncome*([decimal]1-$taxRate)
    $termCashInterest=if($IncludeOperatingCashInterest){$operatingCashInterest}else{[decimal]0}
    $termPreTaxBeforeCash=$termOperatingIncome-$last.Debt*$PathSpec.DebtRate[9]
    $termTaxBeforeCash=if($termPreTaxBeforeCash-gt0){$termPreTaxBeforeCash*$taxRate}else{[decimal]0}
    $termNIBeforeCash=$termPreTaxBeforeCash-$termTaxBeforeCash-$termRevenue*$nciRatio
    $termPreTax=$termPreTaxBeforeCash+$termCashInterest
    $termTax=if($termPreTax-gt0){$termPreTax*$taxRate}else{[decimal]0}
    $termNI=$termPreTax-$termTax-$termRevenue*$nciRatio
    $termDA=$last.DA*([decimal]1+$PathSpec.G)
    $termCapex=$last.Capex*([decimal]1+$PathSpec.G)
    $termWC=($termRevenue-$last.Revenue)*$wcFactor
    $termOther=($termRevenue-$last.Revenue)*$OtherFactor
    $termNetInvestment=$termCapex-$termDA+$termWC+$termOther
    if($ForceTerminalReturnToHurdle){
        $termNetInvestment=$termNOPAT*($PathSpec.G/$hurdle)
        $termCapex=$termNetInvestment+$termDA-$termWC-$termOther
    }
    $termNetBorrowing=$debtShare*$termNetInvestment
    $termOwnerCash=$termNI+$termDA-$termCapex-$termWC-$termOther+$termNetBorrowing
    $termOwnerCashBeforeCash=$termNIBeforeCash+$termDA-$termCapex-$termWC-$termOther+$termNetBorrowing
    $incrementalCashIncome=$termOwnerCash-$termOwnerCashBeforeCash
    # Operating cash is held flat, so its interest is a level perpetuity, not a g-growing stream.
    $terminalValue=$termOwnerCashBeforeCash/($hurdle-$PathSpec.G)+$incrementalCashIncome/$hurdle
    $pvTerminal=$terminalValue/$discount
    $unfloored=($pvExplicit+$pvTerminal+$excessAssets)/$shares
    $perShare=MaxDec ([decimal]0) $unfloored
    $reinvestmentRate=if($termNOPAT-ne0){$termNetInvestment/$termNOPAT}else{[decimal]0}
    $impliedReturn=if($reinvestmentRate-ne0){$PathSpec.G/$reinvestmentRate}else{[decimal]0}
    $balanceSheetMarginalReturn=if($termNetInvestment-ne0){($termNOPAT-$last.NOPAT)/$termNetInvestment}else{[decimal]0}

    $late=$rows[7..9]
    $aiShareYears=@($late|Where-Object{$_.AISharePass-eq1}).Count
    $aiScale=($last.RobotaxisM-ge1)-or($last.BotsM-ge1)
    $positiveYears=@($late|Where-Object{$_.PositiveOwnerPass-eq1}).Count
    $energyYears=@($late|Where-Object{($_.EnergyGPShare-ge[decimal]0.50)-and($_.PositiveOwnerPass-eq1)}).Count
    $negativeYears=@($late|Where-Object{$_.NegativeOwnerPass-eq1}).Count
    $borrowYears=@($late|Where-Object{$_.CorporateBorrowPass-eq1}).Count

    return [pscustomobject]@{
        Id=$PathSpec.Id; Name=$PathSpec.Name; Probability=$PathSpec.Probability; Rows=$rows; G=$PathSpec.G
        PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; Unfloored=$unfloored; PerShare=$perShare
        TermRevenue=$termRevenue; TermOperatingMargin=$last.OperatingMargin; TermNOPAT=$termNOPAT; TermDA=$termDA
        TermCapex=$termCapex; TermWC=$termWC; TermOther=$termOther; TermNetInvestment=$termNetInvestment
        TermNetBorrowing=$termNetBorrowing; TermOwnerCash=$termOwnerCash; ReinvestmentRate=$reinvestmentRate
        ImpliedReturn=$impliedReturn; BalanceSheetMarginalReturn=$balanceSheetMarginalReturn
        MaxBalanceResidual=$maxBalanceResidual; APass=[int](($aiScale-or($aiShareYears-ge2))-and($positiveYears-ge2))
        EPass=[int]($energyYears-ge2); OPass=[int](($last.CumOwnerCash-lt0)-and(($negativeYears-ge2)-or($borrowYears-ge1)))
        CombinationPass=$last.CombinationPass; AIShareYears=$aiShareYears; PositiveYears=$positiveYears
        EnergyYears=$energyYears; NegativeYears=$negativeYears; BorrowYears=$borrowYears
    }
}

function Build-Distress {
    $opIncome=DecArray '-8000,-10000'; $da=DecArray '7000,5000'; $capex=DecArray '12000,4000'; $wc=DecArray '-4000,-3000'
    $pv=[decimal]0; $df=[decimal]1; $cum=[decimal]0
    for($i=0;$i-lt2;$i++){
        $ni=$opIncome[$i]-$openingDebt*[decimal]0.08
        $owner=$ni+$da[$i]-$capex[$i]-$wc[$i]
        $cum+=$owner; $df*=([decimal]1+$hurdle); $pv+=$owner/$df
    }
    return [pscustomobject]@{Id='D';Name='Financial Distress';Probability=[decimal]0.02;PVExplicit=$pv;PVTerminal=[decimal]0;Unfloored=$pv/$shares;PerShare=[decimal]0;CumOwnerCash=$cum}
}

$ids=@('X','A','E','O','C')
$original=@{}
$afterDoubleCount=@{}
$afterCashInterest=@{}
$corrected=@{}
$fullPreFade=@{}
foreach($id in $ids){
    $pathSpec=PathInputs $id
    $original[$id]=Build-Path $pathSpec $originalOtherFactor $false $false $false
    $afterDoubleCount[$id]=Build-Path $pathSpec ([decimal]0) $false $false $false
    $afterCashInterest[$id]=Build-Path $pathSpec ([decimal]0) $true $false $false
    $force=($id -in @('A','E'))
    $corrected[$id]=Build-Path $pathSpec ([decimal]0) $true $force $false
    $fullPreFade[$id]=Build-Path $pathSpec $originalOtherFactor $false $false $true
}
$distress=Build-Distress

$modeled=[ordered]@{D=[decimal]0;X=[decimal]25.96;A=[decimal]115.69;E=[decimal]24.48;O=[decimal]0;C=[decimal]25.96}
$reportedPreFade=[ordered]@{X=[decimal]19.16;A=[decimal]36.09;E=[decimal]15.90;O=[decimal]0;C=[decimal]19.16}

$probabilities=[ordered]@{D=[decimal]0.02;X=[decimal]0.06;A=[decimal]0.22;E=[decimal]0.18;O=[decimal]0.16;C=[decimal]0.36}
$probabilityTotal=[decimal]0
foreach($p in $probabilities.Values){$probabilityTotal+=$p}

function Weighted([hashtable]$Paths,[decimal]$DValue){
    $w=$probabilities.D*$DValue
    foreach($id in $ids){$w+=$probabilities[$id]*$Paths[$id].PerShare}
    return $w
}

$weightedOriginal=Weighted $original ([decimal]0)
$weightedDouble=Weighted $afterDoubleCount ([decimal]0)
$weightedCash=Weighted $afterCashInterest ([decimal]0)
$weightedCorrected=Weighted $corrected ([decimal]0)

"DECIMAL CHECK: 1 / 4 = $(Fmt $quarter 2)"
"RATE: $(Fmt $treasury10Y 4) + $(Fmt $erp 4) = $(Fmt $hurdle 4)"
"PROBABILITY TOTAL: $(Fmt $probabilityTotal 10)"
"OTHER REINVESTMENT FACTOR: $(Fmt $originalOtherFactor 10)"
"OPERATING CASH INTEREST, PRE-TAX: $(Fmt $operatingCashInterest 6)"
""
"TTM BASELINE"
"Line | FY2025 | 9M2026 | 9M2025 | TTM"
foreach($row in $baselineRows){"$($row.Line) | $(Fmt $row.FY2025 0) | $(Fmt $row.YTD2026 0) | $(Fmt $row.YTD2025 0) | $(Fmt $row.TTM 0)"}
"Owner cash: $(Fmt $ttmNI 0) + $(Fmt $ttmDA 0) - $(Fmt ($ttmCashCapex+$ttmFinanceLeaseAdditions) 0) - ($(Fmt $ttmWC 0)) + $(Fmt ($ttmDebtProceeds-$ttmDebtRepayments+$ttmFinanceLeaseNetBorrowing) 0) = $(Fmt $ttmOwnerCash 0)"
""
"INDEPENDENT RECOMPUTATION"
"ID | Modeled | Recomputed exact | Delta to displayed"
"D | 0.00 | $(Fmt $distress.PerShare 2) | 0.00 (unfloored $(Fmt $distress.Unfloored 6))"
foreach($id in $ids){"$id | $(Fmt $modeled[$id] 2) | $(Fmt $original[$id].PerShare 6) | $(Fmt ($original[$id].PerShare-$modeled[$id]) 6)"}
"Weighted from exact recomputation: $(Fmt $weightedOriginal 6)"
""
"CORRECTION WATERFALL"
"ID | Original | Remove duplicate reinvestment | Add operating-cash income | Enforce unsupported terminal return=r | Final"
foreach($id in $ids){
    "$id | $(Fmt $original[$id].PerShare 6) | $(Fmt $afterDoubleCount[$id].PerShare 6) | $(Fmt $afterCashInterest[$id].PerShare 6) | $(Fmt $corrected[$id].PerShare 6) | $(Fmt $corrected[$id].PerShare 2)"
}
"Weighted | $(Fmt $weightedOriginal 6) | $(Fmt $weightedDouble 6) | $(Fmt $weightedCash 6) | $(Fmt $weightedCorrected 6) | $(Fmt $weightedCorrected 2)"
""
"FINAL VALUATION RECONCILIATION"
"ID | PV explicit | PV terminal | Excess assets | Unfloored per share | Reported per share"
"D | $(Fmt $distress.PVExplicit 2) | 0.00 | 0.00 | $(Fmt $distress.Unfloored 6) | 0.000000"
foreach($id in $ids){
    $x=$corrected[$id]
    "$id | $(Fmt $x.PVExplicit 2) | $(Fmt $x.PVTerminal 2) | $(Fmt $excessAssets 2) | $(Fmt $x.Unfloored 6) | $(Fmt $x.PerShare 6)"
}
""
"FINDING EFFECTS (sequential)"
foreach($id in $ids){
    "$id duplicate=$(Fmt ($afterDoubleCount[$id].PerShare-$original[$id].PerShare) 6); cash=$(Fmt ($afterCashInterest[$id].PerShare-$afterDoubleCount[$id].PerShare) 6); terminal=$(Fmt ($corrected[$id].PerShare-$afterCashInterest[$id].PerShare) 6)"
}
"Weighted duplicate=$(Fmt ($weightedDouble-$weightedOriginal) 6); cash=$(Fmt ($weightedCash-$weightedDouble) 6); terminal=$(Fmt ($weightedCorrected-$weightedCash) 6)"
""
"TERMINAL AND BALANCE-SHEET CHECKS, FINAL CORRECTED"
"ID | Term NOPAT | Net investment | Reinvestment | g/reinvestment | Delta-NOPAT/delta-IC | Balance residual | A/E/O passes"
foreach($id in $ids){
    $x=$corrected[$id]
    "$id | $(Fmt $x.TermNOPAT 2) | $(Fmt $x.TermNetInvestment 2) | $(Fmt $x.ReinvestmentRate 6) | $(Fmt $x.ImpliedReturn 6) | $(Fmt $x.BalanceSheetMarginalReturn 6) | $(Fmt $x.MaxBalanceResidual 10) | $($x.APass)/$($x.EPass)/$($x.OPass)"
}
""
"PRE-FADE SENSITIVITY CHECK"
"ID | Reported terminal-only P6 sensitivity | Correct full P6-through-P10 sensitivity | Difference"
foreach($id in $ids){"$id | $(Fmt $reportedPreFade[$id] 2) | $(Fmt $fullPreFade[$id].PerShare 6) | $(Fmt ($fullPreFade[$id].PerShare-$reportedPreFade[$id]) 6)"}
$oldWeightedPreFade=[decimal]0; $newWeightedPreFade=[decimal]0
foreach($id in $ids){$oldWeightedPreFade+=$probabilities[$id]*$reportedPreFade[$id];$newWeightedPreFade+=$probabilities[$id]*$fullPreFade[$id].PerShare}
"Weighted | $(Fmt $oldWeightedPreFade 6) | $(Fmt $newWeightedPreFade 6) | $(Fmt ($newWeightedPreFade-$oldWeightedPreFade) 6)"
