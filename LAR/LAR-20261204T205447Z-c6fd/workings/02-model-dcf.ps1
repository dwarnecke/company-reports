param([switch]$Initial, [switch]$NoFiles)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD millions unless specified. Monetary forecasts are nominal.
# Historical inputs: LAR 6-K Q3 2026, Ex. 99.1 notes 4, 7, 8, 13, 23.
# Debt updates: Exar December 2 prospectus, pp. 37-38, 47; CNV December 3 placement.
[decimal]$Treasury = '0.0508'
[decimal]$ERP = '0.0462'
[decimal]$Shares = '173.1'
[decimal]$g = '0.02'
[decimal]$Inflation = '0.02'
$ValuationDate = [datetime]'2026-12-04'
[decimal]$ExarShare = '0.448'
[decimal]$PpgShare = '0.33'
[decimal]$FundingShare = '0.49'
[decimal]$ExarBookEquity = '515.371'
[decimal]$SepExarThirdParty = '357.570'
[decimal]$SepExarShareholder = '845.291'
[decimal]$SepLARLoan = '295.995'
[decimal]$SepRepoPledge = '111.6'
[decimal]$SepParentDebtBook = '428.309'
[decimal]$SepRestrictedProceeds = '180'
[decimal]$SepParentCash = '312.332'
[decimal]$RepurchaseIncludingInterest = '199.343'
[decimal]$SubsequentLoanReceipt = '13.692'
[decimal]$LegacyPrincipal = '58.750'
[decimal]$ParentDebtAfterPayment = '180'
[decimal]$ExarForeignBankDraw = '32'
[decimal]$ExarBondRepurchase = '3.1'
[decimal]$ExarRelatedRepayments = '52.189'
[decimal]$ExarRelatedDraw = '1.2'
[decimal]$OpeningMineCash = '75.461'
[decimal]$OpeningMineFixed = '1290'
[decimal]$OpeningMineWC = '175'
[decimal]$OpeningParentFixed = '0.670'
[decimal]$OpeningParentWC = '-8.7'
[decimal]$OpeningParentOther = '1.4'
[decimal]$OpeningPpgProperties = '480.068'
[decimal]$ParentMinCash = '30'
[decimal]$QuarterFromOctoberStart = '92'
[decimal]$DecemberStubDays = '27'
[decimal]$FollowingYearDays = '338'
[decimal]$FY26Output = '38'
[decimal]$NineMonthProduction = '28.49'
[decimal]$FY27Output = '39.2'
[decimal]$DecemberStubRealPrice = '15000'
[decimal]$Fiscal27RealPrice = '15200'
[decimal]$ExarFinance = '0.065'
[decimal]$PpgFinance = '0.085'
[decimal]$ParentFinance = '0.06'
[decimal]$GanfengCoupon = '0.04'
[decimal]$IntercompanyCoupon = '0.086'
[decimal]$LegacyTax = '0.35'
[decimal]$ExpansionTax = '0.25'
[decimal]$SwissTax = '0.12'
[decimal]$TransferLeakage = '0.035'
[decimal]$PpgWC = '0.24'
[decimal]$LegacyDA = '1600'
[decimal]$ExpansionLife = '25'
[decimal]$ParentDA = '0.5'
[decimal]$ParentCapex = '0.5'
[decimal]$LegacySustaining = '29'
[decimal]$ImpairedSustaining = '32'
[decimal]$ExpansionSustainPerT = '600'
[decimal]$PpgSustainPerT = '500'
[decimal]$Stage2FullCapital = '1170'
[decimal]$StarterCapital = '235'
[decimal]$PpgBuildCapital = '1300'
[decimal]$ExarUnitVariable = '3790'
[decimal]$ExarSiteFixed = '80'
[decimal]$ExpansionUnitVariable = '3350'
[decimal]$PpgUnitVariable = '3500'
[decimal]$NewFixedPerKtDesigned = '1.8'
[decimal]$PpgFixed = '75'
[decimal]$RoyaltyAndDutiesLegacy = '0.040'
[decimal]$RoyaltyNew = '0.025'
[decimal]$ImpairVariableFactor = '1.22'
[decimal]$ImpairFixedExtra = '5'
[decimal]$ParentOverhead = '31'

# The initial settings are frozen for comparison. Update final and ranges below.
$InitialInputs = @{
    Price = [decimal]14000; Cost = [decimal]5900; ExarCapex = $Stage2FullCapital
    PpgCapex = $PpgBuildCapital; ExarVolume = [decimal]78; PpgVolume = [decimal]47
    R = [decimal]'0.12'; ExarDebtRate = $ExarFinance; WC = [decimal]'0.28'
    G = $g; Tax = $ExpansionTax; GAndA = $ParentOverhead; CashMin = $ParentMinCash
    PpgStake = $PpgShare; DVolume = [decimal]24; DCost = $ImpairVariableFactor
    Sustain = [decimal]1; LegacyUnitDA = $LegacyDA; Leakage = $TransferLeakage
    PpgCost = [decimal]5100; Trough = [decimal]8000; StubPrice = $DecemberStubRealPrice
    PpgDebtRate = $PpgFinance; CorpRefiRate = $ParentFinance; DistressPpg = [decimal]75
    VariableDuties = $false
    StarterCapital = $StarterCapital; StarterVolume = [decimal]48
}
$FinalInputs = $InitialInputs.Clone()
$FinalInputs.GAndA = [decimal]'36.5'
$FinalInputs.ExarVolume = [decimal]76
$FinalInputs.StubPrice = [decimal]13000
$FinalInputs.VariableDuties = $true
$Ranges = [ordered]@{
    Price = @(12000,17000); Cost = @(5400,7100); ExarCapex = @(1000,1450)
    PpgCapex = @(1100,1750); ExarVolume = @(70,83); PpgVolume = @(35,50)
    R = @([decimal]'0.097',[decimal]'0.15'); ExarDebtRate = @([decimal]'0.05',[decimal]'0.09')
    WC = @([decimal]'0.20',[decimal]'0.38'); G = @([decimal]'0.01',[decimal]'0.025')
    Tax = @([decimal]'0.25',[decimal]'0.35'); GAndA = @(27,40); CashMin = @(23,45)
    PpgStake = @([decimal]'0.25',[decimal]'0.33'); DVolume = @(20,30)
    DCost = @([decimal]'1.12',[decimal]'1.32'); StarterCapital = @(175,315)
    StarterVolume = @(43,50); Sustain = @([decimal]'0.82',[decimal]'1.25')
    LegacyUnitDA = @(1400,1850); Leakage = @([decimal]0,[decimal]'0.07')
    PpgCost = @(5000,7600); Trough = @(6750,10000); StubPrice = @(12500,16850)
    PpgDebtRate = @([decimal]'0.06',[decimal]'0.10'); CorpRefiRate = @([decimal]'0.04',[decimal]'0.08')
    DistressPpg = @(25,175)
}
$Paths = [ordered]@{
    A = @{ Name = 'Jujuy Expansion'; P = [decimal]'0.40' }
    B = @{ Name = 'Two Basin Build'; P = [decimal]'0.25' }
    C = @{ Name = 'Modular Ceiling'; P = [decimal]'0.25' }
    D = @{ Name = 'Impaired Brine'; P = [decimal]'0.07' }
    E = @{ Name = 'Creditor Restructuring'; P = [decimal]'0.03' }
}
# P5/P10 comparisons use constant December 2026 USD.
$ResearchEndpoints = @{ A = @(215.040,489.216); B = @(215.040,706.356); C = @(215.040,301.056); D = @(107.520,150.528) }
$LegacyShipment = @([decimal]0,40,40,39,39,39,39,39,39,39)
$FullShipment = @(0,40,45,48,48,53,60,68,77,78)
$ModularShipment = @(0,40,45,48,48,48,48,48,48,48)
$ImpairedShipment = @(0,34,28,24,24,24,24,24,24,24)
$PpgShipment = @(0,0,0,0,0,0,8,25,45.5,47)
$FullCapexReference = @(40,75,105,30,45,170,250,250,205,0)
$ModularCapexReference = @(40,75,105,15,0,0,0,0,0,0)
$PpgCapexReference = @(0,0,35,15,230,450,350,150,70,0)
$ImpairedExtraCapex = @(0,12,14,8,5,0,0,0,0,0)
$RealPrices = @(0,14600,11000,8000,10000,12500,14750,15250,14000,14000)
$CostIndex = @([decimal]'1.00',[decimal]'1.01',[decimal]'1.02',[decimal]'1.03',[decimal]'1.02',[decimal]'1.01',[decimal]'1.00',[decimal]'1.00',[decimal]'1.00',[decimal]'1.00')
[decimal]$EExarSale = '300'
[decimal]$EExarCash = '40'
[decimal]$EExarPledgeRecovery = '85'
[decimal]$EExarClaims = '412.947'
[decimal]$ESaleCosts = '20'
[decimal]$EParentGuarantee = '35'
[decimal]$EParentNonDebt = '8.7'
[int]$ERecoveryYear = 2

$BaseRate = $Treasury + $ERP
$ParentCashBeforeMaturity = $SepParentCash - $RepurchaseIncludingInterest + $SubsequentLoanReceipt
$ParentCashAfterMaturity = $ParentCashBeforeMaturity - $LegacyPrincipal
$ExarInvestedCapital = $ExarBookEquity + $SepExarThirdParty + $SepExarShareholder - $SepRepoPledge
$InvestedCapital = $ExarShare * $ExarInvestedCapital + $OpeningPpgProperties + $ParentMinCash + $OpeningParentFixed + $OpeningParentWC + $OpeningParentOther
$LatestNetFinancingDebt = $SepParentDebtBook - $SepRestrictedProceeds + $ExarShare * ($SepExarThirdParty - $SepRepoPledge + $SepExarShareholder) - $SepLARLoan
$L = $LatestNetFinancingDebt / $InvestedCapital
$ExarOpeningExternal = $ExarShare * ($SepExarThirdParty - $SepRepoPledge + $ExarForeignBankDraw - $ExarBondRepurchase)
$LARSubLoan = $SepLARLoan - $SubsequentLoanReceipt
$ExarSubLoan = $SepExarShareholder - $ExarRelatedRepayments + $ExarRelatedDraw
$NetPartnerDebt = $ExarShare * $ExarSubLoan - $LARSubLoan
$StaticOther = $ExarShare * ($ExarInvestedCapital - $OpeningMineCash - $OpeningMineFixed - $OpeningMineWC) + $OpeningPpgProperties + $OpeningParentOther

if ([decimal]110 / ([decimal]1 + [decimal]'0.10') -ne [decimal]100) { throw 'Decimal discount check failed.' }
[decimal]$probability = 0
foreach ($pathInfo in $Paths.Values) { $probability += $pathInfo.P }
if ($probability -ne 1) { throw 'Probability sum differs from one.' }

function Get-CashTax([decimal]$Taxable, [decimal]$Rate, [decimal]$OpeningLoss) {
    $remaining = $OpeningLoss - $Taxable
    [pscustomobject]@{
        Tax = [math]::Max([decimal]0, -$remaining) * $Rate
        Loss = [math]::Max([decimal]0, $remaining)
    }
}

function Get-Case([string]$Id, [hashtable]$Settings, [decimal]$Rate, [string]$Mode) {
    [decimal]$leverage = $L
    if ($Mode -eq 'NoBorrow') { $leverage = 0 }
    [decimal]$discount = 1
    if ($Id -eq 'E') {
        $estateBeforeThirdParty = $EExarSale + $EExarCash + $EExarPledgeRecovery - $ESaleCosts
        $exarResidual = $estateBeforeThirdParty - $EExarClaims
        $exarLoanPool = [math]::Min($ExarSubLoan,[math]::Max([decimal]0,$exarResidual))
        $exarRecovery = $exarLoanPool*$LARSubLoan/$ExarSubLoan + $ExarShare*[math]::Max([decimal]0,$exarResidual-$exarLoanPool)
        $guaranteeDraw = [math]::Min($EParentGuarantee,[math]::Max([decimal]0,-$exarResidual)*$FundingShare)
        $equityClaim = $ParentCashBeforeMaturity + $Settings.DistressPpg + $exarRecovery - $LegacyPrincipal - $ParentDebtAfterPayment - $guaranteeDraw - $EParentNonDebt
        for ($year = 1; $year -le $ERecoveryYear; $year++) { $discount *= (1 + $Rate) }
        $raw = $equityClaim / $discount / $Shares
        return [pscustomobject]@{ Id=$Id; Raw=$raw; Value=[math]::Max([decimal]0,$raw); PvYears=$equityClaim/$discount; PvTerminal=0; Excess=0; TerminalCash=0; Return=0; Reinvest=0; Years=@(); GrossClaim=$equityClaim }
    }

    $isFull = $Id -in @('A','B')
    $isPpg = $Id -eq 'B'
    $impaired = $Id -eq 'D'
    $exarVolumes = $ModularShipment
    if ($isFull) { $exarVolumes = $FullShipment }
    if ($impaired) { $exarVolumes = $ImpairedShipment }

    $rows = New-Object System.Collections.Generic.List[object]
    [decimal]$factor = 1
    [decimal]$pv = 0
    [decimal]$mineDebt = $ExarOpeningExternal
    [decimal]$ppgDebt = 0
    [decimal]$corpDebt = $ParentDebtAfterPayment
    [decimal]$cash = $OpeningMineCash * $ExarShare + $Settings.CashMin
    [decimal]$fixed = $OpeningMineFixed * $ExarShare + $OpeningParentFixed
    [decimal]$wcMine = $OpeningMineWC
    [decimal]$wcPpg = 0
    [decimal]$wcCorp = $OpeningParentWC
    [decimal]$other = $StaticOther
    [decimal]$equity = $cash + $fixed + $ExarShare*$wcMine + $wcCorp + $other - $mineDebt - $corpDebt - $NetPartnerDebt
    [decimal]$accumStage2 = 0
    [decimal]$accumPpg = 0
    [decimal]$legacyLoss = 0
    [decimal]$newLoss = 0
    [decimal]$ppgLoss = 0
    [decimal]$priorRevenue = 0
    $preFade = $null

    $stubQty = ($FY26Output - $NineMonthProduction) * $DecemberStubDays / $QuarterFromOctoberStart
    $fy27Qty = $FY27Output * $FollowingYearDays / 365
    for ($i = 0; $i -lt 10; $i++) {
        $year = $i + 1
        $factor *= 1 + $Inflation
        $discount *= 1 + $Rate
        [decimal]$totalQty = $exarVolumes[$i]
        [decimal]$legacyQty = $LegacyShipment[$i]
        [decimal]$ppgQty = 0
        [decimal]$growthMine = 0
        [decimal]$growthPpg = 0
        [decimal]$realPrice = $RealPrices[$i]
        if ($year -eq 1) {
            $totalQty = $stubQty + $fy27Qty
            $legacyQty = $totalQty
            $realPrice = ($stubQty*$Settings.StubPrice + $fy27Qty*$Fiscal27RealPrice) / $totalQty
        }
        if ($year -eq 4) { $realPrice = $Settings.Trough }
        if ($year -ge 6) {
            $fade = [decimal]($year - 5) / 5
            $realPrice += ($Settings.Price - [decimal]14000) * $fade
            if ($isFull) { $totalQty += ($Settings.ExarVolume - [decimal]78) * $fade }
            if ($Id -eq 'C') { $totalQty += ($Settings.StarterVolume - [decimal]48) * $fade }
            if ($impaired) { $totalQty += ($Settings.DVolume - [decimal]24) * $fade }
        }
        if ($impaired) {
            $legacyQty = $totalQty
            $growthMine = [decimal]$ImpairedExtraCapex[$i] * $factor
        } elseif ($isFull) {
            $growthMine = [decimal]$FullCapexReference[$i] * $Settings.ExarCapex / $Stage2FullCapital * $factor
        } else {
            $growthMine = [decimal]$ModularCapexReference[$i] * $Settings.StarterCapital / $StarterCapital * $factor
        }
        if ($isPpg) {
            $ppgQty = [decimal]$PpgShipment[$i] * $Settings.PpgVolume / 47
            $growthPpg = [decimal]$PpgCapexReference[$i] * $Settings.PpgCapex / $PpgBuildCapital * $factor
        }

        $stage2Qty = $totalQty - $legacyQty
        $price = $realPrice * $factor
        $legacySales = $legacyQty * $price / 1000
        $stage2Sales = $stage2Qty * $price / 1000
        $ppgSales = $ppgQty * $price / 1000
        $revenue = $ExarShare*($legacySales + $stage2Sales) + $Settings.PpgStake*$ppgSales
        $basket = $Settings.Cost / [decimal]5900
        $legacyVariable = $ExarUnitVariable * $basket * $CostIndex[$i]
        $legacyFixed = $ExarSiteFixed * $basket
        if ($impaired -and $year -ge 2) {
            $legacyVariable *= $Settings.DCost
            $legacyFixed += $ImpairFixedExtra
        }
        $legacyLevy = $RoyaltyAndDutiesLegacy
        if ($Settings.VariableDuties) {
            $priceBracket = [math]::Min([decimal]1,[math]::Max([decimal]0,($realPrice-[decimal]8000)/9580))
            $legacyLevy = [decimal]'0.029' + [decimal]'0.024' * $priceBracket
        }
        $legacyCashCost = ($legacyQty*$legacyVariable/1000 + $legacyFixed)*$factor + $legacySales*$legacyLevy
        $stage2Fixed = [decimal]0
        if ($stage2Qty -gt 0) {
            # Fixed plant costs start as whole modules reach commissioning.
            $stage2Installed = [decimal]10
            if ($isFull -and $year -ge 6) { $stage2Installed = [math]::Min([decimal]45,$stage2Qty + [decimal]3) }
            $stage2Fixed = $stage2Installed * $NewFixedPerKtDesigned
        }
        $stage2CashCost = ($stage2Qty*$ExpansionUnitVariable*$basket/1000 + $stage2Fixed)*$factor + $stage2Sales*$RoyaltyNew
        $ppgCashCost = [decimal]0
        if ($ppgQty -gt 0) {
            $ppgCashCost = ($ppgQty*$PpgUnitVariable/1000 + $PpgFixed)*($Settings.PpgCost/[decimal]5100)*$factor + $ppgSales*$RoyaltyNew
        }
        $legacyDepr = $legacyQty*$Settings.LegacyUnitDA/1000*$factor
        $newDepr = [decimal]0
        $ppgDepr = [decimal]0
        if ($stage2Qty -gt 0) { $newDepr = ($accumStage2 + $growthMine/2) / $ExpansionLife }
        if ($ppgQty -gt 0) { $ppgDepr = ($accumPpg + $growthPpg/2) / $ExpansionLife }
        # G&A includes SBC. Corporate depreciation is shown separately.
        $corpDa = $ParentDA*$factor
        $corpFixedSpend = $ParentCapex*$factor
        $sbc = [decimal]'15.5' * $factor
        $corpExpense = $Settings.GAndA*$factor
        $legacyEbit = $legacySales - $legacyCashCost - $legacyDepr
        $stage2Ebit = $stage2Sales - $stage2CashCost - $newDepr
        $ppgEbit = $ppgSales - $ppgCashCost - $ppgDepr
        $corpEbit = -$corpExpense - $corpDa
        $keepLegacy = $LegacySustaining
        if ($impaired -and $year -ge 2) { $keepLegacy = $ImpairedSustaining }
        $mineCapex = ($keepLegacy + $stage2Qty*$ExpansionSustainPerT/1000)*$Settings.Sustain*$factor + $growthMine
        $ppgCapex = $ppgQty*$PpgSustainPerT/1000*$Settings.Sustain*$factor + $growthPpg
        $newMineWC = $Settings.WC * ($legacySales + $stage2Sales)
        $newPpgWC = $PpgWC * $ppgSales
        if ($isPpg -and $year -eq 6) { $newPpgWC = 12*$factor }
        $newCorpWC = $OpeningParentWC * $factor
        $newCash = ($OpeningMineCash*$ExarShare + $Settings.CashMin)*$factor

        if ($Mode -eq 'PreFade' -and $year -ge 9) {
            $legacyEbit = $preFade.LegacyMargin * $legacySales
            $stage2Ebit = $preFade.NewMargin * $stage2Sales
            $ppgEbit = $preFade.PpgMargin * $ppgSales
            $corpEbit = $preFade.CorpMargin * $revenue
            $legacyDepr = $preFade.LegacyDARatio * $legacySales
            $newDepr = $preFade.NewDARatio * $stage2Sales
            $ppgDepr = $preFade.PpgDARatio * $ppgSales
            $corpDa = $preFade.CorpDARatio * $revenue
            $mineCapex = $preFade.MineCapRatio * ($legacySales + $stage2Sales)
            $ppgCapex = $preFade.PpgCapRatio * $ppgSales
            $corpFixedSpend = $preFade.CorpCapRatio * $revenue
            $newMineWC = $preFade.MineWCRatio * ($legacySales + $stage2Sales)
            $newPpgWC = $preFade.PpgWCRatio * $ppgSales
            $newCorpWC = $preFade.CorpWCRatio * $revenue
        }
        if ($year -eq 8) {
            $newDenom = [math]::Max([decimal]1,$stage2Sales)
            $ppgDenom = [math]::Max([decimal]1,$ppgSales)
            $preFade = @{
                LegacyMargin=$legacyEbit/$legacySales; NewMargin=$stage2Ebit/$newDenom
                PpgMargin=$ppgEbit/$ppgDenom; CorpMargin=$corpEbit/$revenue
                LegacyDARatio=$legacyDepr/$legacySales; NewDARatio=$newDepr/$newDenom
                PpgDARatio=$ppgDepr/$ppgDenom; CorpDARatio=$corpDa/$revenue
                MineCapRatio=$mineCapex/($legacySales+$stage2Sales); PpgCapRatio=$ppgCapex/$ppgDenom
                CorpCapRatio=$corpFixedSpend/$revenue
                MineWCRatio=$newMineWC/($legacySales+$stage2Sales); PpgWCRatio=$newPpgWC/$ppgDenom
                CorpWCRatio=$newCorpWC/$revenue
            }
        }

        $exarInterest = $mineDebt/$ExarShare*$Settings.ExarDebtRate + $ExarSubLoan*$IntercompanyCoupon
        $ppgInterest = $ppgDebt*$Settings.PpgDebtRate
        $loanIncome = $LARSubLoan*$IntercompanyCoupon
        $corpRate = $GanfengCoupon
        if ($year -ge 7) { $corpRate = $Settings.CorpRefiRate }
        $corpInterest = $corpDebt * $corpRate
        if ($year -eq 1) { $corpInterest += $LegacyPrincipal*[decimal]'0.0175'*42/365 }
        $legacyPortion = $legacySales/($legacySales + $stage2Sales)
        $lt = Get-CashTax ($legacyEbit - $exarInterest*$legacyPortion) $LegacyTax $legacyLoss
        $nt = Get-CashTax ($stage2Ebit - $exarInterest*(1 - $legacyPortion)) $Settings.Tax $newLoss
        $pt = Get-CashTax ($ppgEbit - $ppgInterest/$Settings.PpgStake) $Settings.Tax $ppgLoss
        $legacyLoss = $lt.Loss
        $newLoss = $nt.Loss
        $ppgLoss = $pt.Loss
        $corpTax = [math]::Max([decimal]0,$corpEbit - $corpInterest + $loanIncome)*$SwissTax
        $mineAfterTax = $ExarShare*($legacyEbit + $stage2Ebit - $exarInterest - $lt.Tax - $nt.Tax)
        $ppgAfterTax = $Settings.PpgStake*($ppgEbit - $pt.Tax) - $ppgInterest
        $transferTax = [math]::Max([decimal]0,$mineAfterTax + $ppgAfterTax) * $Settings.Leakage
        $tax = $ExarShare*($lt.Tax + $nt.Tax) + $Settings.PpgStake*$pt.Tax + $corpTax + $transferTax
        $interest = $ExarShare*$exarInterest + $corpInterest + $ppgInterest - $loanIncome
        $ebit = $ExarShare*($legacyEbit + $stage2Ebit) + $Settings.PpgStake*$ppgEbit + $corpEbit
        $netIncome = $ebit - $interest - $tax
        $nopat = $ebit - $ExarShare*([math]::Max([decimal]0,$legacyEbit)*$LegacyTax + [math]::Max([decimal]0,$stage2Ebit)*$Settings.Tax) - $Settings.PpgStake*[math]::Max([decimal]0,$ppgEbit)*$Settings.Tax

        $capex = $ExarShare*$mineCapex + $Settings.PpgStake*$ppgCapex + $corpFixedSpend
        $da = $ExarShare*($legacyDepr + $newDepr) + $Settings.PpgStake*$ppgDepr + $corpDa
        $mineWCChange = $ExarShare*($newMineWC-$wcMine)
        $ppgWCChange = $Settings.PpgStake*($newPpgWC-$wcPpg)
        $corpWCChange = $newCorpWC-$wcCorp
        $wcInvestment = $mineWCChange + $ppgWCChange + $corpWCChange
        $extraFunding = [decimal]0
        if (-not $impaired) { $extraFunding = ($FundingShare-$ExarShare)*$growthMine*(1-$leverage) }
        $cashInvestment = $newCash - $cash
        $otherInvestment = $extraFunding + $cashInvestment
        $mineInvest = $ExarShare*($mineCapex - $legacyDepr - $newDepr) + $mineWCChange
        $ppgInvest = $Settings.PpgStake*($ppgCapex - $ppgDepr) + $ppgWCChange
        $corpInvest = $corpFixedSpend - $corpDa + $corpWCChange + $otherInvestment
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $mineBorrow = [math]::Max(-$mineDebt, $leverage*$mineInvest)
        $ppgBorrow = [math]::Max(-$ppgDebt, $leverage*$ppgInvest)
        $corpBorrow = [math]::Max(-$corpDebt, $leverage*$corpInvest)
        $borrowing = $mineBorrow + $ppgBorrow + $corpBorrow
        $ocf = $netIncome - $netInvestment + $borrowing

        $mineDebt += $mineBorrow
        $ppgDebt += $ppgBorrow
        $corpDebt += $corpBorrow
        $debt = $mineDebt + $ppgDebt + $corpDebt + $NetPartnerDebt
        $cash = $newCash
        $fixed += $capex - $da
        $other += $extraFunding
        $wcMine = $newMineWC
        $wcPpg = $newPpgWC
        $wcCorp = $newCorpWC
        $wc = $ExarShare*$wcMine + $Settings.PpgStake*$wcPpg + $wcCorp
        $equity += $netIncome - $ocf
        $balanceError = $fixed+$wc+$other+$cash-$debt-$equity
        if ([math]::Abs($balanceError) -gt [decimal]'0.00001') { throw "Balance sheet failure: $Id $Mode year $year ($balanceError)." }
        $accumStage2 += $growthMine
        $accumPpg += $growthPpg
        $periodPV = $ocf/$discount
        $pv += $periodPV
        $revenueGrowth = [decimal]0
        if ($priorRevenue -gt 0) { $revenueGrowth = $revenue/$priorRevenue - 1 }
        $priorRevenue = $revenue
        $rows.Add([pscustomobject][ordered]@{
            ID=$Id; Period=$year; End=$ValuationDate.AddYears($year).ToString('yyyy-MM-dd')
            ExarKt=$totalQty; LegacyKt=$legacyQty; PpgKt=$ppgQty; RealPrice=$realPrice
            ExarRevenue=($legacySales+$stage2Sales); PpgRevenue=$ppgSales; Revenue=$revenue
            RealRevenue=$revenue/$factor; Growth=$revenueGrowth; ExarEBIT=($legacyEbit+$stage2Ebit)
            PpgEBIT=$ppgEbit; CorpEBIT=$corpEbit; ExarCashCost=($legacyCashCost+$stage2CashCost)
            PpgCashCost=$ppgCashCost; Interest=$interest; Tax=$tax; EBIT=$ebit; Margin=$ebit/$revenue
            NetIncome=$netIncome; NOPAT=$nopat; DA=$da; Capex=$capex; DeltaWC=$wcInvestment
            OtherInvestment=$otherInvestment; SBC=$sbc; Borrow=$borrowing; OwnerCash=$ocf; PV=$periodPV
            Fixed=$fixed; WC=$wc; Other=$other; Cash=$cash; Debt=$debt; Equity=$equity
            BalanceError=$balanceError; ExarDebt=$mineDebt; PpgDebt=$ppgDebt; ParentDebt=$corpDebt
            LegacyEbit=$legacyEbit; NewEbit=$stage2Ebit; LegacyTax=$lt.Tax; Stage2Tax=$nt.Tax
        })
    }

    $last = $rows[9]
    [decimal]$newReturn = $Settings.R
    if ($impaired) { $newReturn = $Rate }
    $growth = $Settings.G
    if ($newReturn -le 0 -or $growth -ge $Rate) { throw 'Invalid terminal assumptions.' }
    $terminalNopat = $last.NOPAT * (1 + $growth)
    # Terminal expense on opening P11 balances; refinance at steady-state rates.
    $exarTermInterest = $mineDebt/$ExarShare*$Settings.ExarDebtRate + $ExarSubLoan*$IntercompanyCoupon
    $ppgTermInterest = $ppgDebt*$Settings.PpgDebtRate
    $corpTermInterest = $corpDebt*$Settings.CorpRefiRate
    $termLegacy = $last.LegacyEbit*(1+$growth)
    $termNew = $last.NewEbit*(1+$growth)
    $termPpg = $last.PpgEBIT*(1+$growth)
    $termCorp = $last.CorpEBIT*(1+$growth)
    $legacyShare = $last.LegacyKt/$last.ExarKt
    $termLegacyTax = [math]::Max([decimal]0,$termLegacy-$exarTermInterest*$legacyShare)*$LegacyTax
    $termNewTax = [math]::Max([decimal]0,$termNew-$exarTermInterest*(1-$legacyShare))*$Settings.Tax
    $termPpgTax = [math]::Max([decimal]0,$termPpg-$ppgTermInterest/$Settings.PpgStake)*$Settings.Tax
    $termExarNet = $ExarShare*($termLegacy+$termNew-$exarTermInterest-$termLegacyTax-$termNewTax)
    $termPpgNet = $Settings.PpgStake*($termPpg-$termPpgTax)-$ppgTermInterest
    $termCorpPreTax = $termCorp-$corpTermInterest+$LARSubLoan*$IntercompanyCoupon
    $termNet = $termExarNet+$termPpgNet+$termCorpPreTax - [math]::Max([decimal]0,$termCorpPreTax)*$SwissTax - [math]::Max([decimal]0,($termExarNet+$termPpgNet))*$Settings.Leakage
    $reinvest = $growth/$newReturn
    $terminalInvestment = $reinvest*$terminalNopat
    $terminalOwnerCash = $termNet-$terminalInvestment+$leverage*$terminalInvestment
    $terminalPV = $terminalOwnerCash/($Rate-$growth)/$discount
    $excess = [math]::Max([decimal]0,$ParentCashAfterMaturity-$Settings.CashMin)
    $raw = ($pv+$terminalPV+$excess)/$Shares
    [pscustomobject]@{
        Id=$Id; Raw=$raw; Value=[math]::Max([decimal]0,$raw); PvYears=$pv
        PvTerminal=$terminalPV; Excess=$excess; TerminalCash=$terminalOwnerCash
        TerminalNOPAT=$terminalNopat; TerminalNet=$termNet; TerminalInvestment=$terminalInvestment
        TerminalRevenue=$last.Revenue*(1+$growth); Return=$newReturn; Reinvest=$reinvest
        Years=$rows.ToArray(); FinalMargin=$last.Margin; FinalGrowth=$last.Growth
        GrossClaim=0
    }
}

function Get-Weighted([hashtable]$Settings) {
    [decimal]$weighted = 0
    foreach ($id in $Paths.Keys) {
        $case = Get-Case $id $Settings $BaseRate 'Base'
        $weighted += $Paths[$id].P*$case.Value
    }
    return $weighted
}

$active = $FinalInputs
$runLabel = 'final'
if ($Initial) { $active = $InitialInputs; $runLabel = 'initial' }
$valuation = foreach ($id in $Paths.Keys) {
    $base = Get-Case $id $active $BaseRate 'Base'
    $low = Get-Case $id $active ($BaseRate-[decimal]'0.01') 'Base'
    $high = Get-Case $id $active ($BaseRate+[decimal]'0.01') 'Base'
    $noBorrow = Get-Case $id $active $BaseRate 'NoBorrow'
    $preFadeRun = Get-Case $id $active $BaseRate 'PreFade'
    if ($id -ne 'E') {
        foreach ($endpoint in @(4,9)) {
            $anchor = if ($endpoint -eq 4) { 0 } else { 1 }
            $difference = $base.Years[$endpoint].RealRevenue/[decimal]$ResearchEndpoints[$id][$anchor]-1
            if ([math]::Abs($difference) -gt [decimal]'0.25') { throw "Base size outside research tolerance in $id P$($endpoint+1)." }
        }
    }
    [pscustomobject]@{ Id=$id; Name=$Paths[$id].Name; P=$Paths[$id].P; Base=$base; Minus=$low.Value; Plus=$high.Value; NoBorrow=$noBorrow.Value; PreFade=$preFadeRun.Value }
}
$screen = foreach ($key in $Ranges.Keys) {
    $lower = $active.Clone()
    $upper = $active.Clone()
    $lower[$key] = [decimal]$Ranges[$key][0]
    $upper[$key] = [decimal]$Ranges[$key][1]
    $left = Get-Weighted $lower
    $right = Get-Weighted $upper
    [pscustomobject]@{ Input=$key; Base=$active[$key]; Low=$lower[$key]; High=$upper[$key]; AtLow=$left; AtHigh=$right; Span=[math]::Abs($right-$left) }
}
$screen = $screen | Sort-Object Span -Descending
$summary = foreach ($item in $valuation) {
    $case = $item.Base
    $row = [ordered]@{ ID=$item.Id; Name=$item.Name; P=$item.P; Raw=$case.Raw; Value=$case.Value; PvYears=$case.PvYears; PvTerminal=$case.PvTerminal; Excess=$case.Excess; R=$case.Return; Reinvest=$case.Reinvest; TerminalCash=$case.TerminalCash; Minus=$item.Minus; Plus=$item.Plus; NoBorrow=$item.NoBorrow; PreFade=$item.PreFade }
    if ($item.Id -ne 'E') {
        $row.Margin=$case.FinalMargin; $row.Growth=$case.FinalGrowth
        $row.TerminalNOPAT=$case.TerminalNOPAT; $row.TerminalNet=$case.TerminalNet
        $row.TerminalInvestment=$case.TerminalInvestment; $row.TerminalRevenue=$case.TerminalRevenue
    }
    [pscustomobject]$row
}
[decimal]$mean = 0
foreach ($item in $valuation) { $mean += $item.P*$item.Base.Value }
'Run {0}; r={1:P4}; g={2:P2}; capital={3:N6}; debt for L={4:N6}; L={5:P6}; excess={6:N3}; weighted={7:N6}' -f $runLabel,$BaseRate,$active.G,$InvestedCapital,$LatestNetFinancingDebt,$L,$valuation[0].Base.Excess,$mean
'Opening forecast financing: Exar external {0:N3}; partner net {1:N3}; parent {2:N3}; E undiscounted waterfall {3:N3}' -f $ExarOpeningExternal,$NetPartnerDebt,$ParentDebtAfterPayment,$valuation[4].Base.GrossClaim
$summary | Format-Table ID,P,Raw,Value,PvYears,PvTerminal,Excess,Minus,Plus,NoBorrow,PreFade -AutoSize
$screen | Format-Table -AutoSize
if (-not $NoFiles) {
    $output = Join-Path $PSScriptRoot "02-model-$runLabel"
    $summary | Export-Csv -LiteralPath "$output-summary.csv" -NoTypeInformation
    $screen | Export-Csv -LiteralPath "$output-screen.csv" -NoTypeInformation
    foreach ($item in $valuation) {
        if ($item.Id -eq 'E') { continue }
        $item.Base.Years | Export-Csv -LiteralPath "$output-$($item.Id).csv" -NoTypeInformation
    }
}
