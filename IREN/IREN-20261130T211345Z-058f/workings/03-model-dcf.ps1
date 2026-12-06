param([switch]$Markdown)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

$DiscountRate = $TreasuryYield + $EquityRiskPremium
$testFactor = [decimal]1
for ($year = 0; $year -lt 2; $year++) { $testFactor *= [decimal]1.10 }
if (([decimal]121 / $testFactor) -ne 100) { throw 'Decimal discount factor check failed.' }

$DebtShare = $DebtSeptember / ($DebtSeptember + $EquitySeptember)
$extraDebt = $DisclosureBridge.DisclosedDraw + $DisclosureBridge.EstimatedFurtherDraw - $DisclosureBridge.EstimatedPrincipalRepayment
$preValuationOperatingCash = $DisclosureBridge.NetIncome + $DisclosureBridge.Depreciation - $DisclosureBridge.CoreWorkingCapital
$availableCash = $SpareCashSeptember + $DisclosureBridge.EscrowRelease + $DisclosureBridge.AtmGross -
    $DisclosureBridge.AtmFees + $DisclosureBridge.IssuanceReceivable + $extraDebt - $DisclosureBridge.CashCapex -
    $DisclosureBridge.Deposits + $DisclosureBridge.AdvanceCash + $preValuationOperatingCash
$excessAssets = [math]::Max([decimal]0, $availableCash - $OperatingCash) + $AssetsHeldForSaleValue
$Opening = [ordered]@{
    Ppe = $PpeSeptember + $DisclosureBridge.CashCapex - $DisclosureBridge.Depreciation
    Intangibles = $IntangiblesSeptember
    CoreWc = $CoreWorkingCapitalSeptember + $DisclosureBridge.CoreWorkingCapital
    Advances = $AdvanceSeptember + $DisclosureBridge.AdvanceCash
    Deposits = $DepositsSeptember + $DisclosureBridge.Deposits
    Restricted = $RestrictedSeptember - $DisclosureBridge.EscrowRelease
    CapexPayable = $CapexPayableSeptember
    Debt = $DebtSeptember + $extraDebt
}
$openingFacilityCip = $Opening.Ppe - $GpuInUseAtNovember - $BuildingInUseAtNovember - $GpuCipAtNovember

function Get-InvestedAssets($Balance) {
    $Balance.Ppe + $Balance.Intangibles + $Balance.CoreWc + $Balance.Deposits + $Balance.Restricted +
        $OperatingCash + $Goodwill + $OtherOperatingNet - $Balance.Advances - $Balance.CapexPayable
}

function New-Cohort([decimal]$Cost, [decimal]$Life, [decimal]$FirstYear) {
    [pscustomobject]@{ Cost = $Cost; Life = $Life; First = $FirstYear; Book = $Cost }
}

function Get-Depreciation($Cohorts) {
    $total = [decimal]0
    foreach ($cohort in $Cohorts) {
        $charge = [math]::Min($cohort.Book, $cohort.Cost / $cohort.Life * $cohort.First)
        $cohort.Book -= $charge
        $cohort.First = [decimal]1
        $total += $charge
    }
    $total
}

function Invoke-Scenario($Path, [decimal]$Rate, [string]$Mode, $FreezeAt = $null) {
    $ppeCohorts = @((New-Cohort $GpuInUseAtNovember 4.5 1), (New-Cohort $BuildingInUseAtNovember 18 1))
    $softwareCohorts = @()
    $openingAssets = Get-InvestedAssets $Opening
    $previous = $Opening
    $openingEquity = $openingAssets - $Opening.Debt
    $previousEquity = $openingEquity
    $oldConvertible = $ConvertibleSeptember
    $factor = [decimal]1
    $presentCashFlow = [decimal]0
    $taxLoss = $StartingTaxLoss
    $unclaimedInterest = $StartingDisallowedInterest
    $previousRevenue = [decimal]0
    $hostingPriceNow = $HostingPrice

    $rows = for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $ms = $Path.Ms[$i]
        $nv = $Path.Nv[$i]
        $mw = $Path.Mw[$i]
        $capex = $Path.Capex[$i]
        $mining = [decimal]0
        if ($period -eq 1) {
            $ms = $Path.P1Ms[0] + $Path.P1Ms[1]
            $nv = $Path.P1Nv[0] + $Path.P1Nv[1]
            $mw = ($Path.P1Mw[0] * 7 + $Path.P1Mw[1] * 5) / 12
            $capex = $Path.P1Capex[0] + $Path.P1Capex[1]
            $mining = $MiningRevenue
        }
        $otherCloud = $mw * $Path.Price[$i] / 1000
        $cloud = $ms + $nv + $otherCloud
        $hosting = $Path.Hosting[$i] * $hostingPriceNow / 1000
        $hostingPriceNow *= 1 + $HostingEscalator
        $revenue = $cloud + $mining + $hosting
        $revenueGrowth = [decimal]0
        if ($previousRevenue -gt 0) { $revenueGrowth = $revenue / $previousRevenue - 1 }

        $capexPayable = $capex * $CapexPayableRatio
        $ppeAdditions = $capex + $capexPayable - $previous.CapexPayable
        if ($period -le 2) {
            $portion = $Path.CipFirstYear
            if ($period -eq 2) { $portion = 1 - $portion }
            $ppeCohorts += New-Cohort ($GpuCipAtNovember * $portion) $GpuLife 0.5
            $ppeCohorts += New-Cohort ($openingFacilityCip * $portion) $BuildingLife 0.5
        }
        $gpuAdditions = $ppeAdditions * $Path.GpuMix[$i]
        $ppeCohorts += New-Cohort $gpuAdditions $GpuLife 0.5
        $ppeCohorts += New-Cohort ($ppeAdditions - $gpuAdditions) $BuildingLife 0.5
        $ppeDep = Get-Depreciation $ppeCohorts
        $softwareInvestment = $revenue * $Path.Software
        $softwareCohorts += New-Cohort $softwareInvestment $NewSoftwareLife 0.5
        $intangibleDa = (Get-Depreciation $softwareCohorts) + $OpeningIntangibleAmortization[$i]
        $da = $ppeDep + $intangibleDa

        $direct = $cloud * $Path.Direct[$i] + $hosting * $HostingDirectCost + $mining * $MiningDirectCost
        $sga = $Path.Fixed[$i] + $revenue * $Path.Variable
        $rd = $revenue * $Path.Rd
        $sbc = [math]::Max($revenue * $Path.Sbc, $SbcFloor[$i])
        $ebit = $revenue - $direct - $sga - $rd - $sbc - $da
        $coreWc = $revenue * $Path.CoreWc[$i]
        $advances = $Path.Advances[$i]

        if ($Mode -eq 'Frozen' -and $period -gt $Path.Fade) {
            $capex = $FreezeAt.Capex / $FreezeAt.Revenue * $revenue
            $capexPayable = $capex * $CapexPayableRatio
            $ppeAdditions = $capex + $capexPayable - $previous.CapexPayable
            $da = $FreezeAt.Da / $FreezeAt.Revenue * $revenue
            $ppeDep = $da - $intangibleDa
            $ebit = $revenue * $FreezeAt.Margin
            $sga = $revenue - $direct - $rd - $sbc - $da - $ebit
            $coreWc = $FreezeAt.CoreWc / $FreezeAt.Revenue * $revenue
            $advances = $FreezeAt.Advances / $FreezeAt.Revenue * $revenue
        }

        $interest = $oldConvertible * $ConvertibleCoupon + ($previous.Debt - $oldConvertible) * $Path.LoanRate
        $oldConvertible -= $ConvertibleRefi[$i]
        $deductionCapacity = [math]::Max([decimal]0, ($ebit + $da) * $InterestDeductibilityEbitda)
        $deductedInterest = [math]::Min($interest + $unclaimedInterest, $deductionCapacity)
        $unclaimedInterest += $interest - $deductedInterest
        $taxBase = $ebit - $deductedInterest
        $tax = [decimal]0
        if ($taxBase -gt 0) {
            $lossUsed = [math]::Min($taxLoss, $taxBase * $LossUseLimit)
            $tax = ($taxBase - $lossUsed) * $TaxRate
            $taxLoss -= $lossUsed
        } else {
            $taxLoss += -$taxBase * $NewLossUsability
        }
        $ni = $ebit - $interest - $tax

        $balance = [ordered]@{
            Ppe = $previous.Ppe + $ppeAdditions - $ppeDep
            Intangibles = $previous.Intangibles + $softwareInvestment - $intangibleDa
            CoreWc = $coreWc
            Advances = $advances
            Deposits = $Path.Deposits[$i]
            Restricted = $previous.Restricted - $Path.CashRelease[$i]
            CapexPayable = $capexPayable
            Debt = [decimal]0
        }
        $wc = ($balance.CoreWc - $balance.Advances) - ($previous.CoreWc - $previous.Advances)
        $otherReinvestment = $softwareInvestment + $balance.Deposits - $previous.Deposits + $balance.Restricted - $previous.Restricted
        $netInvestment = $capex - $da + $wc + $otherReinvestment
        $borrowing = [math]::Min($Path.LoanLimit[$i], $DebtShare * $netInvestment)
        if ($Mode -eq 'NoNewDebt') { $borrowing = [decimal]0 }
        $balance.Debt = $previous.Debt + $borrowing
        $ownerFlow = $ni + $da - $capex - $wc - $otherReinvestment + $borrowing
        $equity = $previousEquity + $ni - $ownerFlow
        $assets = Get-InvestedAssets $balance
        if ([math]::Abs($assets - $balance.Debt - $equity) -gt [decimal]0.00000001) {
            throw "Operating balance does not reconcile for $($Path.Name) at year $period."
        }
        $factor *= 1 + $Rate
        $pv = $ownerFlow / $factor
        $presentCashFlow += $pv
        [pscustomobject]@{
            Year = $period; End = $ValuationDate.AddYears($period).ToString('yyyy-MM-dd');
            Ms = $ms; Nv = $nv; OtherMw = $mw; OtherCloud = $otherCloud; HostingMw = $Path.Hosting[$i];
            Hosting = $hosting; Mining = $mining; Revenue = $revenue; Growth = $revenueGrowth;
            Direct = $direct; Sga = $sga; Rd = $rd; Sbc = $sbc; Da = $da; Ebit = $ebit; Margin = $ebit / $revenue;
            Interest = $interest; Tax = $tax; Ni = $ni; Nol = $taxLoss; InterestCarry = $unclaimedInterest;
            Capex = $capex; Wc = $wc; Other = $otherReinvestment; NetInv = $netInvestment; Borrow = $borrowing;
            Flow = $ownerFlow; Pv = $pv; Ppe = $balance.Ppe; Intangible = $balance.Intangibles; CoreWc = $coreWc;
            Advances = $advances; Deposits = $balance.Deposits; Restricted = $balance.Restricted;
            CapexAp = $balance.CapexPayable; Assets = $assets; Debt = $balance.Debt; Equity = $equity
        }
        $previous = $balance
        $previousEquity = $equity
        $previousRevenue = $revenue
    }

    $last = $rows[-1]
    $growth = $Path.Growth
    $return = $Path.Return
    if ($return -eq 0) { $return = $Rate }
    $terminalRevenue = $last.Revenue * (1 + $growth)
    $terminalEbit = $terminalRevenue * $last.Margin
    $terminalNopat = $terminalEbit - [math]::Max([decimal]0, $terminalEbit) * $TaxRate
    $terminalInterest = $last.Debt * $Path.LoanRate
    $terminalDeductedInterest = [math]::Min($terminalInterest, ($terminalEbit + $last.Da * (1 + $growth)) * $InterestDeductibilityEbitda)
    $terminalNi = $terminalEbit - $terminalInterest - [math]::Max([decimal]0, $terminalEbit - $terminalDeductedInterest) * $TaxRate
    $terminalInvestment = $growth / $return * $terminalNopat
    $terminalBorrowing = $DebtShare * $terminalInvestment
    if ($Mode -eq 'NoNewDebt') { $terminalBorrowing = [decimal]0 }
    $terminalFlow = $terminalNi - $terminalInvestment + $terminalBorrowing
    $terminal = $terminalFlow / ($Rate - $growth)
    $pvTerminal = $terminal / $factor
    $equityRaw = $presentCashFlow + $pvTerminal + $excessAssets
    [pscustomobject]@{
        Schedule = $rows; Growth = $growth; R = $return; ReinvestPct = $growth / $return;
        TerminalRevenue = $terminalRevenue; TerminalEbit = $terminalEbit; Nopat = $terminalNopat;
        TerminalInterest = $terminalInterest; TerminalNi = $terminalNi; TerminalInvest = $terminalInvestment;
        TerminalBorrow = $terminalBorrowing; TerminalFlow = $terminalFlow; Terminal = $terminal;
        PvFlow = $presentCashFlow; PvTerminal = $pvTerminal; RawEquity = $equityRaw;
        RawPerShare = $equityRaw / $DilutedShares; PerShare = [math]::Max([decimal]0, $equityRaw / $DilutedShares)
    }
}

function Write-Table($Rows, [string[]]$Fields, [int]$Places = 2) {
    if (-not $Markdown) {
        $Rows | Select-Object $Fields | Format-Table -AutoSize | Out-String -Width 220
        return
    }
    '| ' + ($Fields -join ' | ') + ' |'
    '| ' + (($Fields | ForEach-Object { '---' }) -join ' | ') + ' |'
    foreach ($row in $Rows) {
        $cells = foreach ($field in $Fields) {
            $value = $row.$field
            if ($value -is [decimal]) { $value.ToString("F$Places", [cultureinfo]::InvariantCulture) }
            else { [string]$value }
        }
        '| ' + ($cells -join ' | ') + ' |'
    }
}

'Opening balance and model constants (USD bn except rates and USD/share)'
[pscustomobject]@{
    Treasury = $TreasuryYield; Erp = $EquityRiskPremium; Rate = $DiscountRate; L = $DebtShare;
    UnrestrictedCash = $availableCash; OperatingCash = $OperatingCash; ExcessAssets = $excessAssets;
    SharesBn = $DilutedShares; LeverageDebt = $DebtSeptember; LeverageEquity = $EquitySeptember;
    OperatingInvestedAssets = (Get-InvestedAssets $Opening); PreValuationOperatingCash = $preValuationOperatingCash;
    OpeningDebt = $Opening.Debt; OpeningEquity = (Get-InvestedAssets $Opening) - $Opening.Debt;
    HistoricRoic25 = $HistoricEbit[0] * (1 - $TaxRate) / (($HistoricGrossCapital[0] + $HistoricGrossCapital[1]) / 2);
    HistoricRoic26 = $HistoricEbit[1] / (($HistoricGrossCapital[1] + $HistoricGrossCapital[2]) / 2);
    HistoricAdjustedRoic25 = $HistoricAdjustedEbit[0] * (1 - $TaxRate) / (($HistoricGrossCapital[0] + $HistoricGrossCapital[1]) / 2);
    HistoricAdjustedRoic26 = $HistoricAdjustedEbit[1] / (($HistoricGrossCapital[1] + $HistoricGrossCapital[2]) / 2);
    EquinixCashReturnAfterMaintenance = ($EquinixStabilizedCashGrossProfit - $EquinixStabilizedMaintenance) / $EquinixStabilizedPpe;
    EquinixAdjustedBenchmark = (($EquinixStabilizedCashGrossProfit - $EquinixStabilizedMaintenance) / $EquinixStabilizedPpe -
        $ComputeOverheadAndObsolescenceHaircut) * (1 - $TaxRate);
    DigitalRealtyAfterTaxBenchmark = $DigitalRealtyPreTaxYield * (1 - $TaxRate);
    HostComparableUsdMillionsPerMw = $HostBenchmarkRevenue * 1000 / $HostBenchmarkMw
} | Format-List | Out-String

$summary = foreach ($id in $Paths.Keys) {
    $path = $Paths[$id]
    $base = Invoke-Scenario $path $DiscountRate 'Base'
    $low = Invoke-Scenario $path ($DiscountRate - [decimal]0.01) 'Rate'
    $high = Invoke-Scenario $path ($DiscountRate + [decimal]0.01) 'Rate'
    $noDebt = Invoke-Scenario $path $DiscountRate 'NoNewDebt'
    $frozen = Invoke-Scenario $path $DiscountRate 'Frozen' $base.Schedule[$path.Fade - 1]
    $results = [pscustomobject]@{
        ID = $id; Name = $path.Name; Probability = $path.Probability; PerShare = $base.PerShare; Raw = $base.RawPerShare;
        Minus100 = $low.PerShare; Plus100 = $high.PerShare; NoNewDebt = $noDebt.PerShare; Frozen = $frozen.PerShare;
        Minus100Raw = $low.RawPerShare; Plus100Raw = $high.RawPerShare; NoNewDebtRaw = $noDebt.RawPerShare; FrozenRaw = $frozen.RawPerShare;
        Growth10 = $base.Schedule[-1].Growth; Margin10 = $base.Schedule[-1].Margin;
        Growth = $base.Growth; R = $base.R; ReinvestPct = $base.ReinvestPct;
        PvFlow = $base.PvFlow; PvTerminal = $base.PvTerminal; RawEquity = $base.RawEquity;
        TrRevenue = $base.TerminalRevenue; TrEbit = $base.TerminalEbit; Nopat = $base.Nopat; TrInt = $base.TerminalInterest;
        TrNi = $base.TerminalNi; TrInv = $base.TerminalInvest; TrBorrow = $base.TerminalBorrow; TrFcf = $base.TerminalFlow;
        Terminal = $base.Terminal
    }
    $earlyRevenue = $path.P1Ms[0] + $path.P1Nv[0] + $path.P1Mw[0] * $path.Price[0] / 1000 * 7 / 12 + $MiningRevenue
    $lateRevenue = $path.P1Ms[1] + $path.P1Nv[1] + $path.P1Mw[1] * $path.Price[0] / 1000 * 5 / 12
    [pscustomobject]@{
        Results = $results; Schedule = $base.Schedule; FrozenBasis = $base.Schedule[$path.Fade - 1];
        PeriodOneBuild = [pscustomobject]@{
            ID = $id; DecToJunRevenue = $earlyRevenue; JulToNovRevenue = $lateRevenue;
            DecToJunCapex = $path.P1Capex[0]; JulToNovCapex = $path.P1Capex[1];
            RemainingFY27CapexFromSeptember = $DisclosureBridge.CashCapex + $path.P1Capex[0]
        }
    }
}

Write-Table ($summary | ForEach-Object { $_.PeriodOneBuild }) @('ID','DecToJunRevenue','JulToNovRevenue','DecToJunCapex','JulToNovCapex','RemainingFY27CapexFromSeptember') 3

foreach ($outcome in $summary) {
    $outcome.Results | Format-List | Out-String
    Write-Table $outcome.Schedule @('Year','Ms','Nv','OtherMw','OtherCloud','HostingMw','Hosting','Mining','Revenue','Direct','Sga','Rd','Sbc','Da','Ebit','Margin','Interest','Tax','Ni')
    Write-Table $outcome.Schedule @('Year','Capex','Wc','Other','NetInv','Borrow','Flow','Pv','Nol','InterestCarry')
    Write-Table $outcome.Schedule @('Year','Ppe','Intangible','CoreWc','Advances','Deposits','Restricted','CapexAp','Assets','Debt','Equity')
}

$recoveries = [ordered]@{
    UnrestrictedCash = $availableCash * $RecoveryAssetFactors.UnrestrictedCash
    RestrictedCash = $Opening.Restricted * $RecoveryAssetFactors.RestrictedCash
    InstalledGpu = $GpuInUseAtNovember * $RecoveryAssetFactors.InstalledGpu
    GpuCip = $GpuCipAtNovember * $RecoveryAssetFactors.GpuCip
    InstalledSites = $BuildingInUseAtNovember * $RecoveryAssetFactors.InstalledFacility
    SiteCip = $openingFacilityCip * $RecoveryAssetFactors.FacilityCip
    OtherWorkingAssets = ([decimal]0.435 + $DisclosureBridge.CoreWorkingCapital) * $RecoveryAssetFactors.OtherWorkingAssets
    DevelopmentDeposits = $Opening.Deposits * $RecoveryAssetFactors.DevelopmentDeposits
    NetIntangibles = $Opening.Intangibles * $RecoveryAssetFactors.Intangibles
    AssetsHeldForSale = $AssetsHeldForSaleValue
}
$claims = [ordered]@{
    DebtAndFinanceLeases = $Opening.Debt
    CapexAndCorePayables = $Opening.CapexPayable + [decimal]0.169
    AdvanceCureOrRefund = $Opening.Advances * $RecoveryAdvanceClaim
    OtherPriorityClaims = $RecoveryOtherClaims
    ProcessCosts = $RecoveryCosts
}
$recovered = [decimal]0
foreach ($value in $recoveries.Values) { $recovered += $value }
$owed = [decimal]0
foreach ($value in $claims.Values) { $owed += $value }
$recoveryEquity = $recovered - $owed
$recoveryRawPerShare = $recoveryEquity / (1 + $DiscountRate) / $DilutedShares
$recoveryPerShare = [math]::Max([decimal]0, $recoveryRawPerShare)
'E - Creditor Restructuring, one-period waterfall'
[pscustomobject]$recoveries | Format-List | Out-String
[pscustomobject]$claims | Format-List | Out-String
[pscustomobject]@{
    TotalRecovery = $recovered; TotalClaims = $owed; EquityBeforeFloor = $recoveryEquity;
    RawPerShare = $recoveryRawPerShare; PerShare = $recoveryPerShare;
    Minus100Raw = $recoveryEquity / (1 + $DiscountRate - [decimal]0.01) / $DilutedShares;
    Plus100Raw = $recoveryEquity / (1 + $DiscountRate + [decimal]0.01) / $DilutedShares
} | Format-List | Out-String

$weighted = $RecoveryProbability * $recoveryPerShare
$probability = $RecoveryProbability
foreach ($outcome in $summary) {
    $weighted += $outcome.Results.Probability * $outcome.Results.PerShare
    $probability += $outcome.Results.Probability
}
if ($probability -ne [decimal]1) { throw 'Probabilities do not sum to one.' }
"Weighted USD per share: $weighted"
