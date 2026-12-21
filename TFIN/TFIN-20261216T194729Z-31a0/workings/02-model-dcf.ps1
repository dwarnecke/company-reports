param(
    [string]$OverrideName,
    [decimal]$OverrideValue,
    [decimal]$RateShift = 0,
    [switch]$NoBorrowing,
    [switch]$FreezeRatios,
    [switch]$RangeRun,
    [switch]$Save,
    [switch]$Quiet
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Get-DecimalPower([decimal]$Factor,[int]$Periods) {
    $power = [decimal]1
    for ($period = 0; $period -lt $Periods; $period++) { $power *= $Factor }
    $power
}

function Get-AnchorValue($Anchors,[int]$Year) {
    for ($i=1; $i -lt $anchorTimes.Count; $i++) {
        if ($Year -le $anchorTimes[$i]) {
            $low = $anchorTimes[$i-1]
            $weight = ([decimal]$Year - $low) / ($anchorTimes[$i] - $low)
            if ($Year -eq 9) { $weight = .62d }
            return [decimal]$Anchors[$i-1] + $weight * ([decimal]$Anchors[$i] - [decimal]$Anchors[$i-1])
        }
    }
    throw "Year $Year has no anchor."
}

function Get-StartState($Inputs) {
    $days = $pastQuarter
    $loans = @{}
    foreach ($name in @('Core','Warehouse','Factor','Quick','ACL','Liquidity','WarehouseD','Float','NonintCore')) {
        $loans[$name] = $sep[$name] + ($q4[$name]-$sep[$name])*$days
    }
    $separateNetFinancial = $sep.NetFinancial + $days * $Inputs.RiskCapital *
        (($q4.Core-$sep.Core) + ($q4.Warehouse-$sep.Warehouse)*.75d +
        ($q4.Factor-$sep.Factor) + ($q4.Quick-$sep.Quick)) / (1d-$leverage)
    $ppe = $sep.PPE + ($q4.PPECapex-$q4.PPEDA)*$days
    $software = $sep.Software + ($q4.SWCapex-$q4.SWDA)*$days
    $intangibles = $sep.Intangibles-$q4.Amort*$days
    $ic = $separateNetFinancial + $ppe + $software + $intangibles + $sep.Goodwill + $sep.WC
    $newDebt = $leverage * ($ic-$baseIC)
    $grossLoans = $loans.Core + $loans.Warehouse + $loans.Factor + $loans.Quick
    $deposits = $grossLoans-$loans.ACL+$loans.Liquidity-$separateNetFinancial
    $pretax = ($q4.Bank+$q4.Factoring+$q4.Payments+$q4.Intelligence-$q4.Expense-$q4.Provision-
       $openingDebt*$q4.ParentRate*92d/365d)*$days
    $stubTax = $pretax * $Inputs.Tax
    $pref = $preferredAnnual * 77d/365d
    $stubNet = $pretax-$stubTax-$pref
    $retainedCash = $stubNet-($ic-$baseIC)+$newDebt
    $ic += $retainedCash
    $loans.Liquidity += $retainedCash
    $separateNetFinancial += $retainedCash
    [pscustomobject]@{
        Core=$loans.Core; Warehouse=$loans.Warehouse; Factor=$loans.Factor; Quick=$loans.Quick
        ACL=$loans.ACL; Liquidity=$loans.Liquidity; WarehouseD=$loans.WarehouseD; Float=$loans.Float
        NonintCore=$loans.NonintCore; PPE=$ppe; Software=$software; Intangibles=$intangibles
        WC=$sep.WC; OtherAssets=$sep.OtherAssets; OtherLiab=$sep.OtherLiab; NetFinancial=$separateNetFinancial
        IC=$ic; Debt=$openingDebt+$newDebt; Common=$ic-$preferred-$openingDebt-$newDebt
        Deposits=$deposits; InterestBearing=$deposits-$loans.WarehouseD-$loans.Float-$loans.NonintCore
        CashRetained=$retainedCash; StubIncome=$stubNet
        RWA=$openRiskAssets+($loans.Core-$sep.Core)+($loans.Warehouse-$sep.Warehouse)*.75d+($loans.Factor-$sep.Factor)+($loans.Quick-$sep.Quick)
        Preferred=$preferred; ProfitReference=([decimal]4*($q4.Bank+$q4.Factoring+$q4.Payments+$q4.Intelligence))
    }
}

function Use-NOL([decimal[]]$Pools,[decimal]$Pretax,[decimal]$Fraction) {
    $remaining = [math]::Max($Pretax,0d)
    $used = [decimal]0
    for ($i=0; $i -lt $Pools.Count; $i++) {
        $taken = [math]::Min($remaining,[math]::Min($Pools[$i],$annualNOLCaps[$i]*$Fraction))
        $Pools[$i] -= $taken
        $remaining -= $taken
        $used += $taken
    }
    $used
}

function Get-GoingConcern($ID,$Inputs,[decimal]$Discount,[bool]$BlockDebt,[bool]$HoldRatios) {
    $spec = $case[$ID]
    $rtn = $Discount
    if ($ID -eq 'A') { $rtn = [math]::Max($Inputs.AReturn,$Discount) }
    $past = Get-StartState $Inputs
    $start = $past
    $balances = [System.Collections.Generic.List[object]]::new()
    $nols = [decimal[]]$startNOL.Clone()
    $df = [decimal]1
    $pv = [decimal]0
    $hold = $null
    for ($year=1; $year -le 10; $year++) {
        $idx = $year-1
        $u = @{}
        foreach ($name in $spec.Keys) {
            if ($spec[$name] -is [array]) { $u[$name] = Get-AnchorValue $spec[$name] $year }
        }
        $mixChange = ([decimal]$year-1d)/9d
        $part = [decimal]1
        $stub = [decimal]0
        if ($year -eq 1) { $part = $p1FYWeight; $stub = $stubQuarter }
        $factorCount = $u.FactorCount*$cycleVolume[$idx]*(1d+($Inputs.FactorVolumes-1d)*$mixChange)
        $factorFace = $u.FactorFace*$cyclePrice[$idx]
        $factorRate = $u.FactorFee+$Inputs.FactorFeeShift*$mixChange
        $facePurchased = $factorCount*$factorFace
        $paidCount = $u.Paid*$cycleVolume[$idx]*(1d+($Inputs.PaymentVolumes-1d)*$mixChange)
        $auditCount = $u.Audit*$cycleVolume[$idx]*(1d+($Inputs.PaymentVolumes-1d)*$mixChange)
        $paidFee = $u.PaidFee*(1d+($Inputs.PaymentPrice-1d)*$mixChange)
        $auditFee = $u.AuditFee*(1d+($Inputs.PaymentPrice-1d)*$mixChange)
        $walletYield = 665d+140d*$mixChange
        $walletIncome = $u.Wallet*$walletYield/1000000d
        $apiRevenue = $u.API
        if ($ID -eq 'A') { $apiRevenue *= 1d+($Inputs.PartnerRevenue-1d)*$mixChange }
        $factorGross = $facePurchased*$factorRate + $factorCount*.83d
        $paymentsFees = $paidCount*$paidFee+$auditCount*$auditFee+$walletIncome
        $intelligenceAnnual = $u.Subs*$u.SubPrice/1000000d+$apiRevenue
        $factorEnd = $facePurchased*36d/365d
        $quickEnd = $u.Quick*$cycleVolume[$idx]
        $warehouseEnd = $u.Warehouse
        $coreEnd = $u.Core
        $warehouseDepositEnd = $u.WarehouseD
        $floatEnd = $u.Float*$cycleVolume[$idx]
        if ($year -eq 1) {
            $factorEnd = $q4.Factor+($factorEnd-$q4.Factor)*$part
            $quickEnd = $q4.Quick+($quickEnd-$q4.Quick)*$part
            $warehouseEnd = $q4.Warehouse+($warehouseEnd-$q4.Warehouse)*$part
            $coreEnd = $q4.Core+($coreEnd-$q4.Core)*$part
            $warehouseDepositEnd = $q4.WarehouseD+($warehouseDepositEnd-$q4.WarehouseD)*$part
            $floatEnd = $q4.Float+($floatEnd-$q4.Float)*$part
        }
        $grossLoans = $coreEnd+$warehouseEnd+$factorEnd+$quickEnd
        $avgCore = ($past.Core+$coreEnd)/2d
        $avgWarehouse = ($past.Warehouse+$warehouseEnd)/2d
        $avgFactor = ($past.Factor+$factorEnd)/2d
        $avgQuick = ($past.Quick+$quickEnd)/2d
        $avgFloat = ($past.Float+$floatEnd)/2d
        $avgWarehouseD = ($past.WarehouseD+$warehouseDepositEnd)/2d
        $acl = $grossLoans*$aclPct[$idx]
        # Tangible liquidity reserve plus matched warehouse/settlement surplus.
        $liquidity = $grossLoans*.072d+[math]::Max($warehouseDepositEnd-$warehouseEnd,0d)*.47d+$floatEnd*.19d+35d
        $coreDemand = 1058.286d*($coreEnd/$sep.Core)
        $financialRwaChange = ($coreEnd-$sep.Core)+.75d*($warehouseEnd-$sep.Warehouse)+($factorEnd-$sep.Factor)+($quickEnd-$sep.Quick)
        $stressBuffer = 0d
        if ($year -eq 3 -or $year -eq 4) { $stressBuffer = 30d }
        if ($year -eq 5) { $stressBuffer = 15d }
        $netFinancial = $sep.NetFinancial+$financialRwaChange*$Inputs.RiskCapital/(1d-$leverage)+$stressBuffer
        $deposits = $grossLoans-$acl+$liquidity-$netFinancial
        $interestBearing = $deposits-$warehouseDepositEnd-$floatEnd-$coreDemand
        if ($interestBearing -lt 0) { throw "$ID period $year has impossible deposit mix." }
        $avgIB = ($past.InterestBearing+$interestBearing)/2d
        $avgLiquidity = ($past.Liquidity+$liquidity)/2d
        $fundingRate = .029d+(.20d*($shortYield[$idx]-.040d))+$Inputs.FundingShift*$mixChange
        $factorFunding = $avgFactor*$fundingRate
        $quickFunding = $avgQuick*$fundingRate
        $floatCredit = $avgFloat*$shortYield[$idx]
        $ibFunding = $avgIB*($depositRate[$idx]+$Inputs.FundingShift*$mixChange)+.0125d*
            (.15d*$avgIB+.30d*[math]::Max($avgIB-(2300d+.25d*($avgCore-$sep.Core)),0d))
        $warehouseRebate = [math]::Max($avgWarehouseD-$avgWarehouse,0d)*[math]::Max($shortYield[$idx]-.003d,0d)
        $bankFees = 26d*($avgCore/$sep.Core)
        $bankAnnual = $avgCore*($bookCoreYield[$idx]+$Inputs.CoreYieldShift*$mixChange)+
            $avgWarehouse*.0512d+($avgLiquidity-65d)*$shortYield[$idx]-
            $ibFunding-$warehouseRebate+$factorFunding+$quickFunding-$floatCredit+$bankFees
        $factorAnnual = $factorGross-$factorFunding
        $paymentsAnnual = $paymentsFees+$avgQuick*.078d-$quickFunding+$floatCredit
        $bankRev = $bankAnnual*$part+$q4.Bank*$stub
        $factorRev = $factorAnnual*$part+$q4.Factoring*$stub
        $paymentsRev = $paymentsAnnual*$part+$q4.Payments*$stub
        $intelRev = $intelligenceAnnual*$part+$q4.Intelligence*$stub
        $revenue = $bankRev+$factorRev+$paymentsRev+$intelRev
        if ($year -eq 1) {
            $fiscal2027Revenue = $bankAnnual+$factorAnnual+$paymentsAnnual+$intelligenceAnnual
            $fiscal2027Transportation = $factorAnnual+$paymentsAnnual+$intelligenceAnnual
        }
        $ppCap = $u.CapPPE*$part+$q4.PPECapex*$stub
        $swCap = $u.CapSW*(1d+($Inputs.SoftwareCapex-1d)*$mixChange)*$part+$q4.SWCapex*$stub
        $ppDA = ($past.PPE*.100d+$u.CapPPE*.24d)*$part+$q4.PPEDA*$stub
        $swDA = ($past.Software*.207d+$u.CapSW*.176d)*$part+$q4.SWDA*$stub
        $amort = [math]::Min($past.Intangibles,($amortSchedule[$idx]*$part+$q4.Amort*$stub))
        $wc = $structuralOtherNet+$revenue*$u.WCRatio*(1d+($Inputs.WC-1d)*$mixChange)
        $freeze = $HoldRatios -and $year -gt $preFadeYear
        if ($freeze) {
            $ppCap=$hold.PPECapRatio*$revenue
            $swCap=$hold.SWCapRatio*$revenue
            $ppDA=$hold.PPEDARatio*$revenue
            $swDA=[math]::Max($hold.DARatio*$revenue-$ppDA-$amort,0d)
            $wc=$structuralOtherNet+$hold.WCRatio*$revenue
        }
        $da = $ppDA+$swDA+$amort
        $ppe = $past.PPE+$ppCap-$ppDA
        $software = $past.Software+$swCap-$swDA
        $intangibles = $past.Intangibles-$amort
        $depositGrowth = $deposits/$sep.Deposits
        $opLiab = $sep.OtherLiab*$depositGrowth
        $opAssets = $wc+$opLiab
        $investment = ($ppCap+$swCap-$da)+($wc-$past.WC)+($netFinancial-$past.NetFinancial)
        $debtDraw = $investment*$leverage
        if ($BlockDebt) { $debtDraw=0d }
        $debtEnd = $past.Debt+$debtDraw
        $bankCostAnnual = $u.BankFixed+.0055d*($avgCore+$avgWarehouse)
        $factorCostAnnual = $u.FactorFixed+$factorCount*$u.FactorUnit
        $paymentCostAnnual = $u.PayFixed+.44d*($paidCount+.60d*$auditCount)+$u.PayCostShare*$paymentsAnnual+3.5d+.00020d*$u.Wallet
        $intelCostAnnual = $u.IntelFixed+.32d*$intelligenceAnnual
        $corpAnnual = $u.CorpFixed+$Inputs.CorporateCostShift*$mixChange
        $opexWeights = [decimal[]]@(.295d,.185d,.170d,.065d,.285d)
        $bankOpex = $bankCostAnnual*$part+($ppDA+$swDA)*.26d+$amort*.10d+$q4.Expense*$stub*$opexWeights[0]
        $factorOpex = $factorCostAnnual*$part+($ppDA+$swDA)*.14d+$amort*.04d+$q4.Expense*$stub*$opexWeights[1]
        $paymentOpex = $paymentCostAnnual*$part+($ppDA+$swDA)*.29d+$amort*.32d+$q4.Expense*$stub*$opexWeights[2]
        $intelOpex = $intelCostAnnual*$part+($ppDA+$swDA)*.07d+$amort*.49d+$q4.Expense*$stub*$opexWeights[3]
        $corpOpex = $corpAnnual*$part+($ppDA+$swDA)*.24d+$amort*.05d+$q4.Expense*$stub*$opexWeights[4]
        # The full-quarter stub expense allocation already includes its D&A.
        $corpOpex -= ($q4.PPEDA+$q4.SWDA+$q4.Amort)*$stub
        $writeoffsBank=($avgCore+$avgWarehouse)*$lossBank[$idx]*$Inputs.CreditLoss
        $writeoffsFact=$avgFactor*$lossFactor[$idx]*$Inputs.CreditLoss
        $writeoffsPay=$avgQuick*$lossQuick[$idx]*$Inputs.CreditLoss
        $reserveChange=$acl-$past.ACL
        $provisionBank=$writeoffsBank*$part+$reserveChange*($coreEnd+$warehouseEnd)/$grossLoans+3.1d*$stub
        $provisionFact=$writeoffsFact*$part+$reserveChange*$factorEnd/$grossLoans+2.2d*$stub
        $provisionPay=$writeoffsPay*$part+$reserveChange*$quickEnd/$grossLoans+.3d*$stub
        $provision=$provisionBank+$provisionFact+$provisionPay
        $opex=$bankOpex+$factorOpex+$paymentOpex+$intelOpex+$corpOpex
        $operating=$revenue-$opex-$provision
        if ($freeze) {
            $corpOpex += $operating-$revenue*$hold.OpMargin
            $opex=$bankOpex+$factorOpex+$paymentOpex+$intelOpex+$corpOpex
            $operating=$revenue*$hold.OpMargin
        }
        $interest = $past.Debt*(($parentRate[$idx]+$Inputs.DebtRateShift)*$part+$q4.ParentRate*$stub*92d/365d)
        $pretax = $operating-$interest
        $nolUsed = Use-NOL $nols $pretax ($part+$stub*92d/365d)
        $tax = [math]::Max($pretax,0d)*$Inputs.Tax-.21d*$nolUsed
        $net = $pretax-$tax-$preferredAnnual
        $owner = $net-$investment+$debtDraw
        $common = $past.Common + $net - $owner
        $assets = $grossLoans-$acl+$liquidity+$ppe+$software+$intangibles+$sep.Goodwill+$opAssets
        $capital = $deposits+$opLiab+$debtEnd+$preferred+$common
        $balanceError = $assets-$capital
        if ([math]::Abs($balanceError) -gt .00000001d) { throw "$ID P$year unbalanced by $balanceError" }
        $rwa = $openRiskAssets+$financialRwaChange+($ppe+$software-$sep.PPE-$sep.Software)
        $cet1 = $common-$sep.Goodwill-$intangibles+26.05d
        $df /= 1d+$Discount
        $pv += $owner*$df
        $row = [pscustomobject][ordered]@{
            ID=$ID; Year=$year; Date=([datetime]'2026-12-16').AddYears($year).ToString('yyyy-MM-dd')
            Bank=$bankRev; Factoring=$factorRev; Payments=$paymentsRev; Intelligence=$intelRev; Revenue=$revenue
            BankOpex=$bankOpex; FactorOpex=$factorOpex; PaymentOpex=$paymentOpex; IntelOpex=$intelOpex; CorpOpex=$corpOpex
            BankOp=$bankRev-$bankOpex-$provisionBank; FactoringOp=$factorRev-$factorOpex-$provisionFact
            PaymentsOp=$paymentsRev-$paymentOpex-$provisionPay; IntelligenceOp=$intelRev-$intelOpex
            SBCIncluded=14.7d + ($opex-400d)*.041d
            CashOpex=$opex-$da-(14.7d+($opex-400d)*.041d); Opex=$opex; Provision=$provision
            Operating=$operating; OpMargin=$operating/$revenue; ParentInterest=$interest; Pretax=$pretax; Tax=$tax; NOL=$nolUsed
            PrefDiv=$preferredAnnual; Net=$net; DA=$da; Capex=$ppCap+$swCap; PPECapex=$ppCap; SWCapex=$swCap
            WCInvestment=$wc-$past.WC; OtherInvestment=$netFinancial-$past.NetFinancial; TotalInvestment=$investment; Borrowing=$debtDraw
            OwnerCF=$owner; Discount=$df; PV=$owner*$df
            Core=$coreEnd; Warehouse=$warehouseEnd; Factor=$factorEnd; Quick=$quickEnd
            GrossLoans=$grossLoans; ACL=$acl; Liquidity=$liquidity; PPE=$ppe; Software=$software; Intangibles=$intangibles
            Goodwill=$sep.Goodwill; OtherAssets=$opAssets; Assets=$assets; Deposits=$deposits; WarehouseD=$warehouseDepositEnd
            Float=$floatEnd; NonintCore=$coreDemand; InterestBearing=$interestBearing; OtherLiab=$opLiab
            Debt=$debtEnd; Preferred=$preferred; Common=$common; IC=$past.IC+$investment; BalanceError=$balanceError
            WC=$wc; NetFinancial=$netFinancial; RWA=$rwa; CET1=$cet1; CET1Ratio=$cet1/$rwa
            FactorCount=$factorCount; FactorFace=$factorFace; FactorRate=$factorRate; PaidCount=$paidCount
            PaidFee=$paidFee; AuditCount=$auditCount; AuditFee=$auditFee; Wallet=$u.Wallet
            Subs=$u.Subs; SubPrice=$u.SubPrice; API=$apiRevenue
        }
        if ($year -eq 1) {
            $fiscal2027Opex = ($opex-$q4.Expense*$stub)/$part
            $fiscal2027Net = ($net-($q4.Bank+$q4.Factoring+$q4.Payments+$q4.Intelligence-$q4.Expense-$q4.Provision-
                $past.Debt*$q4.ParentRate*92d/365d)*(1d-$Inputs.Tax)*$stub+$preferredAnnual*$stub*92d/365d)/$part
        }
        if ($year -eq $preFadeYear) {
            $hold = @{
               OpMargin=$row.OpMargin; PPECapRatio=$ppCap/$revenue; SWCapRatio=$swCap/$revenue
               PPEDARatio=$ppDA/$revenue; DARatio=$da/$revenue; WCRatio=($wc-$structuralOtherNet)/$revenue
            }
        }
        $balances.Add($row)
        $past=$row
    }
    $termRev = $past.Revenue*(1d+$Inputs.Growth)
    $termOperating = $termRev*$past.OpMargin
    $termNopat = $termOperating*(1d-$Inputs.Tax)
    $termInterest = $past.Debt*($parentRate[9]+$Inputs.DebtRateShift)
    $termNet = ($termOperating-$termInterest)*(1d-$Inputs.Tax)-$preferredAnnual
    $termInvestment = $termNopat*$Inputs.Growth/$rtn
    $termBorrow = $termInvestment*$leverage
    if ($BlockDebt) { $termBorrow=0d }
    $termOwner = $termNet-$termInvestment+$termBorrow
    $termValue = $termOwner/($Discount-$Inputs.Growth)
    $raw = ($pv+$termValue*$df+$excessAssets)/$shares
    $growth10 = $past.Revenue/$balances[8].Revenue-1d
    [pscustomobject]@{
        ID=$ID; Name=$spec.Name; Probability=$spec.Probability; Rows=$balances; Opening=$start; Unfloored=$raw
        Value=[math]::Max($raw,0d); PVFlows=$pv; PVTerminal=$termValue*$df; TerminalValue=$termValue
        R=$rtn; ReinvestRate=$Inputs.Growth/$rtn; Growth10=$growth10; TerminalRevenue=$termRev
        TerminalOperating=$termOperating; NOPAT=$termNopat; TerminalInterest=$termInterest
        TerminalNet=$termNet; TerminalInvestment=$termInvestment; TerminalBorrow=$termBorrow; TerminalOwner=$termOwner
        Fiscal27Revenue=$fiscal2027Revenue; Fiscal27Transport=$fiscal2027Transportation
        Fiscal27Opex=$fiscal2027Opex; Fiscal27Net=$fiscal2027Net
    }
}

function Get-Distress([decimal]$Discount) {
    $r=$distress
    $cash = $sep.Liquidity*$r.LiquidityRecovery
    $core = $sep.Core*$r.CoreRecovery
    $warehouse = $sep.Warehouse*$r.WarehouseRecovery
    $factor = $sep.Factor*$r.FactorRecovery
    $quick = $sep.Quick*$r.QuickRecovery
    $other = $sep.PPE*$r.PPERecovery+$sep.Software*$r.SoftwareRecovery+$sep.OtherAssets*$r.OtherRecovery
    $assetRecovery=$cash+$core+$warehouse+$factor+$quick+$other+$r.FranchiseBid
    $faceDebt=121.031d
    $waterfall = $assetRecovery-$sep.Deposits-$sep.OtherLiab-$r.RunoffCost-$faceDebt-$preferred
    $df = 1d/(Get-DecimalPower (1d+$Discount) $r.Year)
    $raw = $waterfall*$df/$shares
    [pscustomobject]@{
        ID='D'; Name=$r.Name; Probability=$r.Probability; Unfloored=$raw; Value=[math]::Max($raw,0d)
        CashProceeds=$cash; CoreProceeds=$core; WarehouseProceeds=$warehouse
        FactorProceeds=$factor; QuickProceeds=$quick; OtherProceeds=$other
        AssetRecovery=$assetRecovery; DebtClaim=$faceDebt; GrossCommon=$waterfall
        PVFlows=0d; PVTerminal=0d; DispositionYear=$r.Year
    }
}

function Invoke-Model($Inputs,[decimal]$Discount,[bool]$BlockDebt,[bool]$HoldRatios) {
    $outcomes = @(
        foreach ($id in $case.Keys) { Get-GoingConcern $id $Inputs $Discount $BlockDebt $HoldRatios }
        Get-Distress $Discount
    )
    $weighted=[decimal]0
    $probability=[decimal]0
    foreach ($outcome in $outcomes) {
        $weighted += $outcome.Value*$outcome.Probability
        $probability += $outcome.Probability
    }
    if ($probability -ne 1d) { throw 'Probabilities do not sum to one.' }
    [pscustomobject]@{Weighted=$weighted; Outcomes=$outcomes}
}

if ((100d/(Get-DecimalPower 1.1d 2)) -ne (100d/1.21d)) { throw 'Known discount calculation failed.' }
if ($OverrideName) {
    if (-not $base.Contains($OverrideName)) { throw "Unknown input $OverrideName" }
    $base[$OverrideName]=$OverrideValue
}
$rate = $treasury+$erp+$RateShift
$result = Invoke-Model $base $rate ([bool]$NoBorrowing) ([bool]$FreezeRatios)
if ($RangeRun) {
    $tests = foreach ($key in $ranges.Keys) {
        $values=$ranges[$key]
        $lowInputs=$base.Clone()
        $highInputs=$base.Clone()
        $lowInputs[$key]=$values[0]
        $highInputs[$key]=$values[1]
        $lo=(Invoke-Model $lowInputs $rate $false $false).Weighted
        $hi=(Invoke-Model $highInputs $rate $false $false).Weighted
        [pscustomobject]@{Assumption=$key; Base=$base[$key]; Low=$values[0]; High=$values[1]; LowValue=$lo; HighValue=$hi; Span=[math]::Abs($lo-$hi)}
    }
    $tests = @($tests | Sort-Object Span -Descending)
    if ($Save) { $tests | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-range-runs.csv') -NoTypeInformation }
    $tests | Format-Table -AutoSize
}
if ($Save) {
    $restricted = @(
       (Invoke-Model $base ($rate-.01d) $false $false),
       (Invoke-Model $base ($rate+.01d) $false $false),
       (Invoke-Model $base $rate $true $false),
       (Invoke-Model $base $rate $false $true)
    )
    $sensitivity = for ($i=0; $i -lt $result.Outcomes.Count; $i++) {
         [pscustomobject]@{ID=$result.Outcomes[$i].ID; Minus100=$restricted[0].Outcomes[$i].Value
            Plus100=$restricted[1].Outcomes[$i].Value; NoBorrow=$restricted[2].Outcomes[$i].Value
            PreFade=$restricted[3].Outcomes[$i].Value}
    }
    $sensitivity | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -NoTypeInformation
    foreach ($item in $result.Outcomes) {
        if ($item.Rows) {
            $item.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$($item.ID)-schedule.csv") -NoTypeInformation
        }
    }
    $result | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-results.json') -Encoding utf8
}
if (-not $Quiet) {
    'r={0} g={1} L={2} opening capital={3} weighted value={4:F4}' -f $rate,$base.Growth,$leverage,$baseIC,$result.Weighted
    $result.Outcomes | Select-Object ID,Name,Probability,@{n='Value';e={'{0:F3}' -f $_.Value}},
        @{n='Unfloored';e={'{0:F3}' -f $_.Unfloored}},@{n='P5';e={if($_.Rows){'{0:F1}' -f $_.Rows[4].Revenue}}},
        @{n='P10';e={if($_.Rows){'{0:F1}' -f $_.Rows[9].Revenue}}},@{n='Growth10';e={if($_.Rows){'{0:P2}' -f $_.Growth10}}},
        @{n='OM10';e={if($_.Rows){'{0:P2}' -f $_.Rows[9].OpMargin}}} | Format-Table -AutoSize
}

