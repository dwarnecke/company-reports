param([switch]$Export)
$ErrorActionPreference = 'Stop'

# Import only the existing input deck. This script does not call the model's
# calendar, cash-flow, sensitivity, balance sheet, or valuation functions.
$modelText = Get-Content -Raw (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$inputStart = $modelText.IndexOf('$riskFree =')
$inputEnd = $modelText.IndexOf('function Get-PathValue')
if ($inputStart -lt 0 -or $inputEnd -le $inputStart) { throw 'Missing model input deck' }
. ([scriptblock]::Create($modelText.Substring($inputStart, $inputEnd - $inputStart)))

$sourceCash = [decimal]3536
$sourceSecurities = [decimal]2796
$sourceConsumerLoans = [decimal]8244 + 1393 + 364
$sourceOtherFinancial = [decimal]518
$sourceDeposits = [decimal]12733
$sourceLinked = [decimal]569 + 352 + 73
$sourceCorporateDebt = [decimal]457 + 100 + 177
$sourceNci = [decimal]231
$sourceCommonEquity = [decimal]2363
$sourceSettlement = [decimal]522 - 484 - 1007
$sourceFixed = [decimal]24 + 323
$sourceOtherNet = [decimal]535 + 25 - 393
$sourceGoodwill = [decimal]659
$nextRate = [decimal]0.0498 + [decimal]0.0462
$auditShares = ([decimal]380844527 + 3695727 + 1994972) / 1000000
$auditDebtShare = $sourceCorporateDebt / ($sourceCorporateDebt + $sourceCommonEquity + $sourceNci)
$auditTerminalGrowth = [decimal]0.03
$auditExcess = [decimal]0
$auditCreditStress = @([decimal]1,1,1.20,1.08,1,1,1,1,1,1)
$sourcePaidSubscribersM = [decimal]2.6
$sourceActiveConsumersM = [decimal]122
$sourceSubscriptionRunRate = [decimal]178
$sourceSubscriptionRevenue = [decimal]43
$sourceConsumerServiceRevenue = [decimal]141
$sourceQuarterGmv = [decimal]36053
$settlementEscrow = [decimal]16
$paidSubscriberBase = $sourcePaidSubscribersM/$sourceActiveConsumersM
$annualSubscriptionArpu = $sourceSubscriptionRunRate/$sourcePaidSubscribersM
$nonsubFeeAnchor = ($sourceConsumerServiceRevenue-$sourceSubscriptionRevenue)/$sourceQuarterGmv
$sekPerUsd = [decimal]10.54092
$bankRwa = [decimal]91168.526 / $sekPerUsd
$bankOwnFunds = [decimal]16852.824 / $sekPerUsd
$bankCapitalBuffers = [decimal]0.035
$subordinationPremium = [decimal]0.0222 - [decimal]0.0120
$mrelTotalOpeningGap = ([decimal]0.2104+$bankCapitalBuffers)*$bankRwa-$bankOwnFunds
$mrelSubOpeningGap = ([decimal]0.1854+$bankCapitalBuffers)*$bankRwa-$bankOwnFunds
$adjustedQuarterCost = [decimal]429 - 110
$reportedSeptFinance = $sourceCash + $sourceSecurities + $sourceConsumerLoans + $sourceOtherFinancial - $sourceDeposits - $sourceLinked
$estimateDecFinance = [decimal]6100 + 4250 + 530 + 6400 - 12950 - 1050
$estimateDecSettlement = $sourceSettlement * ([decimal]106353 + 43600) / 145053
$estimateDecFixed = $sourceFixed + [decimal]9 - 19
$valuationQuarterFraction = [decimal]80 / 92
$openingAudit = @{
    Finance=$reportedSeptFinance + ($estimateDecFinance-$reportedSeptFinance)*$valuationQuarterFraction
    Work=$sourceSettlement + ($estimateDecSettlement-$sourceSettlement)*$valuationQuarterFraction
    Fixed=$sourceFixed + ($estimateDecFixed-$sourceFixed)*$valuationQuarterFraction
    Debt=$sourceCorporateDebt; LossPool=[decimal]850; Other=$sourceOtherNet
}
$sourceInvestment = $reportedSeptFinance + $sourceSettlement + $sourceFixed + $sourceOtherNet + $sourceGoodwill
if ($sourceInvestment -ne $sourceCommonEquity + $sourceNci + $sourceCorporateDebt) { throw 'September filing does not reconcile' }
$probCheck = [decimal]0
foreach ($id in $scenarios.Keys) { $probCheck += [decimal]$scenarios[$id].Probability }
if ($probCheck -ne 1 -or $nextRate -ne [decimal]0.096 -or $auditShares -ne $shares) { throw 'Opening input mismatch' }
$check = [decimal]1.1
$check *= [decimal]1.1
if ([decimal]121 / $check -ne [decimal]100) { throw 'Discount factor unit check failed' }

function Read-Curve($Values, [int]$YearIndex) {
    $anchor = 0
    $weight = [decimal]$YearIndex / 5
    if ($YearIndex -gt 5) { $anchor = 1; $weight = [decimal]($YearIndex-5) / 4 }
    return [decimal]$Values[$anchor]*(1-$weight) + [decimal]$Values[$anchor+1]*$weight
}

function New-AuditPath([string]$Id, [decimal]$CreditFactor, [bool]$MembershipFix) {
    $sc = $scenarios[$Id]
    $startingVolume = [decimal]106353 + 43600
    $priorLoans = [decimal]6100 + 4250
    $priorFair = [decimal]4250
    $priorLinked = [decimal]1050
    $priorInvolved = [decimal]530
    $priorCash = [decimal]6400
    $priorDeposits = [decimal]12950
    $volume = $startingVolume
    $people = [decimal]123
    $driverKeys = @('Fair','Full','Direct','Merchant','ShortRetain','FairRetain','FairDays','Liquidity','FairYield','Deposits','LiquidityYield','Tech','Marketing','Service','General','DA','Capex','WC','RiskCapital','DepositSavings','CreditBase','DebtRate','UsProfitShare','Subsidy','Fee')
    # Quarter inputs and full-year closing stock deliberately use distinct bases.
    # Normalized EBIT = guided adjusted EBIT - SBC - D&A - old-pool gain + debt interest reclassification.
    $rows = @(@{
        Calendar=2026; Revenue=[decimal]1057-15; Ebit=[decimal]110-51-19-15+15; GMV=[decimal]43600; DA=[decimal]19; Capex=[decimal]9
        Loan=$priorLoans; FairLoan=$priorFair; Deposit=$priorDeposits; Linked=$priorLinked; Cash=$priorCash; Involved=$priorInvolved
        Finance=$estimateDecFinance; Work=$estimateDecSettlement
    })
    if ($adjustedQuarterCost -ne 319 -or $rows[0].Ebit -ne 40) { throw 'Quarter bridge mismatch' }

    for ($idx = 0; $idx -lt 10; $idx++) {
        $p = @{}
        foreach ($key in $driverKeys) { $p[$key] = Read-Curve $sc[$key] $idx }
        $customerGrowth = 1 + [decimal]$sc.Users[$idx]
        $volume = $volume * $customerGrowth * (1 + [decimal]$sc.Frequency[$idx]) * [decimal]1.022
        $people *= $customerGrowth
        $laterVolume = $volume * (1 - $p.Fair - $p.Full)
        $fairVolume = $volume * $p.Fair
        $payNowVolume = $volume * $p.Full

        $retainedShort = $laterVolume * ($p.ShortRetain * 27 / 365)
        $retainedFair = $fairVolume * ($p.FairRetain * $p.FairDays / 365)
        $held = $retainedShort + $retainedFair
        $residualAssets = $held * [decimal]0.052
        $assetFunding = $held * [decimal]0.097
        $riskExposure = $retainedShort * [decimal]0.66 + $retainedFair * [decimal]0.87 + $residualAssets * [decimal]0.90 + $volume * [decimal]0.012
        $capitalTarget = $riskExposure * $p.RiskCapital + $volume * [decimal]0.0083
        $deposits = ($held + $residualAssets - $assetFunding - $capitalTarget) / (1 - $p.Liquidity)
        $cash = $deposits * $p.Liquidity
        $cashYield = ($cash + $priorCash) / 2 * $p.LiquidityYield
        $netFundingBook = $held + $residualAssets + $cash - ($deposits + $assetFunding)

        $merchant = (1 - $p.Direct) * $p.Merchant * ($laterVolume * [decimal]0.0162 + $payNowVolume * [decimal]0.0063 + $fairVolume * $p.Subsidy)
        $directCard = $volume * $p.Direct * [decimal]0.0065
        $nonSubscriptionRate = $p.Fee
        $subscriberPenetration = [decimal]0.004
        $subscriptionArpu = [decimal]72
        if ($MembershipFix) {
            $nonSubscriptionRate *= $nonsubFeeAnchor/[decimal]0.0034
            $subscriberPenetration = $paidSubscriberBase
            $subscriptionArpu = $annualSubscriptionArpu
        }
        $subscription = $subscriptionArpu * $people * ($subscriberPenetration + ($p.Direct-[decimal]0.15)*[decimal]0.050)
        $service = $volume * $nonSubscriptionRate + $subscription
        $advertising = $people * ([decimal]1.75 + ($p.Direct - [decimal]0.15) * [decimal]3.5)
        $loanYield = ($retainedFair + $priorFair) / 2 * $p.FairYield + ($residualAssets + $priorInvolved) / 2 * [decimal]0.035 + $laterVolume * [decimal]0.00085
        $loanSales = $fairVolume * (1 - $p.FairRetain) * [decimal]0.85 * [decimal]0.0105
        $revenue = $merchant + $directCard + $service + $advertising + $loanYield + $cashYield + $loanSales

        $creditShock = [decimal]$auditCreditStress[$idx]
        if ($Id -eq 'E' -and $idx -in @(1,2,3)) { $creditShock += [decimal]0.13 }
        $credit = $p.CreditBase * $creditShock * $CreditFactor * ($laterVolume * $p.ShortRetain * [decimal]0.005 / [decimal]0.74 + $fairVolume * $p.FairRetain * [decimal]0.014 / [decimal]0.62)
        $processing = $volume * ([decimal]0.00615 + ($p.Direct-[decimal]0.15)*[decimal]0.0029 - [decimal]0.000035*$idx)
        $funding = ($priorDeposits+$deposits) /2 * $p.Deposits + ($priorLinked+$assetFunding)/2 * [decimal]0.054 + $laterVolume*(1-$p.ShortRetain)*[decimal]0.0015/[decimal]0.26 + 40 + $volume*([decimal]0.00015-$p.DepositSavings)
        # Functional overhead rates include SBC. They are charged in full here.
        $overheads = $revenue * ($p.Tech+$p.Marketing+$p.Service+$p.General+$p.DA)
        $rows += @{
            Calendar=2027+$idx; Revenue=$revenue; Ebit=$revenue-$processing-$credit-$funding-$overheads; GMV=$volume
            DA=$revenue*$p.DA; Capex=$revenue*$p.Capex; Cash=$cash; Loan=$held; FairLoan=$retainedFair; Involved=$residualAssets
            Deposit=$deposits; Linked=$assetFunding; Finance=$netFundingBook; Work=-$volume*$p.WC; UsShare=$p.UsProfitShare; CorporateRate=$p.DebtRate; Subscription=$subscription; ConsumerService=$service
        }
        $priorFair=$retainedFair; $priorCash=$cash; $priorInvolved=$residualAssets; $priorDeposits=$deposits; $priorLinked=$assetFunding
    }
    return ,$rows
}

function Get-AuditTax([decimal]$Profit, [decimal]$UsShare, [decimal]$Pool, [int]$Period) {
    $taxable = [math]::Max([decimal]0, $Profit)
    $used = [math]::Min($Pool, $taxable * (1-$UsShare) * [decimal]0.65)
    $taxLeak = [decimal]8 * [math]::Max(0,4-$Period)
    return @{ Tax=($taxable-$used)*[decimal]0.25+$taxLeak; Pool=$Pool-$used }
}

function Get-AuditValue([string]$Id, [decimal]$Rate, [bool]$DropMoat, [bool]$TaxFloor, [string]$Policy, [decimal]$CreditFactor=1, [bool]$MembershipFix=$false, [bool]$ApplyMrel=$false, [bool]$EscrowPaid=$false) {
    if ($Id -eq 'F') {
        $recoverable = [decimal]6332*[decimal]0.985 + [decimal]10001*[decimal]0.85 + [decimal]518*[decimal]0.75 + [decimal]522*[decimal]0.90 + [decimal]584*[decimal]0.45
        $unfloored = ($recoverable - [decimal]16345 - 200) / $auditShares
        return [pscustomobject]@{ID=$Id; Unfloored=$unfloored; Value=0; RecoveryAssets=$recoverable; Probability=[decimal]$scenarios[$Id].Probability}
    }
    $path = New-AuditPath $Id $CreditFactor $MembershipFix
    $fixed = $openingAudit.Fixed
    $debt = $openingAudit.Debt
    $other = $openingAudit.Other
    if ($EscrowPaid) { $other += $settlementEscrow }
    $lastFin = $openingAudit.Finance
    $lastWc = $openingAudit.Work
    $lossBalance = $openingAudit.LossPool
    $commonBook = $lastFin+$lastWc+$fixed+$other+$sourceGoodwill-$debt-$sourceNci
    $factor = [decimal]1
    $pvCash = [decimal]0
    $lastRestricted = [decimal]0
    $priorLoan = $sourceConsumerLoans
    $saved = $null
    $annual = [System.Collections.Generic.List[object]]::new()

    for ($year = 1; $year -le 10; $year++) {
        $closingYear = 2026 + $year
        $before = $path[$year-1]
        $after = $path[$year]
        $priorYearDays = [decimal](365 + [int][datetime]::IsLeapYear($closingYear-1))
        if ($year -eq 1) { $priorYearDays = [decimal]92 }
        $thisYearDays = [decimal](365 + [int][datetime]::IsLeapYear($closingYear))
        $oldWeight = 12 / $priorYearDays
        $closingWeight = ($thisYearDays-12) / $thisYearDays
        $flow=@{}
        foreach ($key in @('Revenue','Ebit','GMV','DA','Capex')) { $flow[$key] = $before[$key]*$oldWeight + $after[$key]*$closingWeight }
        $stock=@{}
        foreach ($key in @('Finance','Work','Loan','Deposit','Linked','Cash','Involved')) { $stock[$key] = $before[$key] + ($after[$key]-$before[$key])*$closingWeight }

        if ($year -eq 6) { $saved=@{ Op=$flow.Ebit/$flow.Revenue; Work=$stock.Work/$flow.Revenue; DA=$flow.DA/$flow.Revenue; Capex=$flow.Capex/$flow.Revenue } }
        if ($year -gt 6 -and $Policy -eq 'Ratios') {
            $flow.Ebit = $flow.Revenue * $saved.Op
            $stock.Work = $flow.Revenue * $saved.Work
            $flow.DA = $flow.Revenue * $saved.DA
            $flow.Capex = $flow.Revenue * $saved.Capex
        }
        $fixed += $flow.Capex - $flow.DA
        $deltaOther = $settlementEscrow * [int]($year -eq 1 -and !$EscrowPaid)
        $other += $deltaOther
        $wcInvestment = $stock.Work-$lastWc
        $financialInvestment = $stock.Finance-$lastFin+$deltaOther
        $investment = $flow.Capex-$flow.DA+$wcInvestment+$financialInvestment
        $borrowing = $investment*$auditDebtShare
        if ($Policy -eq 'NoBorrow' -or ($Id -eq 'E' -and $year -in @(2,3,4,5) -and $borrowing -gt 0)) { $borrowing = [decimal]0 }
        $borrowing = [math]::Max(-$debt,$borrowing)
        $restricted = [decimal]0
        $mrelCost = [decimal]0
        $mrelTotal = [decimal]0
        $mrelSub = [decimal]0
        if ($ApplyMrel -and $year -ge 4) {
            # Scale current Bank exposure per consolidated retained-loan dollar.
            # Existing debt can be refinanced into eligible Bank notes.
            $mrelTotal = $mrelTotalOpeningGap * $stock.Loan/$sourceConsumerLoans
            $mrelSub = $mrelSubOpeningGap * $stock.Loan/$sourceConsumerLoans
            $mrelCost = [math]::Min($debt,$mrelSubOpeningGap*$priorLoan/$sourceConsumerLoans)*$subordinationPremium
            if ($year -eq 4) { $mrelCost *= $closingWeight }
            # Owners fund any residual requirement when qualifying debt is insufficient.
            $restricted = [math]::Max([decimal]0,$mrelTotal-($debt+$borrowing))
            $deltaRestricted = $restricted-$lastRestricted
            $financialInvestment += $deltaRestricted
            $investment += $deltaRestricted
        }
        $debtInterest = $debt * $after.CorporateRate + $mrelCost
        $taxes = Get-AuditTax ($flow.Ebit-$debtInterest) $after.UsShare $lossBalance $year
        $lossBalance = $taxes.Pool
        $netIncome = $flow.Ebit - $debtInterest - $taxes.Tax - 22
        $debt += $borrowing
        $owner = $netIncome-$investment+$borrowing
        $commonBook += $netIncome-$owner
        $assetsNet = $stock.Cash+$stock.Loan+$stock.Involved+$stock.Work+$fixed+$other+$sourceGoodwill+$restricted
        $bookCheck = $assetsNet - $stock.Deposit - $stock.Linked - $debt - $sourceNci - $commonBook
        if ([math]::Abs([decimal]$bookCheck) -gt [decimal]0.0000001) { throw "Independent balance fails for $Id year $year" }
        $factor *= 1+$Rate
        $pvCash += $owner/$factor
        $annual.Add([pscustomobject]@{
            ID=$Id; P=$year; Date=('{0}-12-19' -f $closingYear); GMV=$flow.GMV; Revenue=$flow.Revenue; EBIT=$flow.Ebit; Interest=$debtInterest; Tax=$taxes.Tax; NI=$netIncome
            DA=$flow.DA; Capex=$flow.Capex; WC=$wcInvestment; OtherInvestment=$financialInvestment; Investment=$investment; Borrow=$borrowing; Owner=$owner; DF=$factor
            AssetsNet=$assetsNet; Deposits=$stock.Deposit; Linked=$stock.Linked; Debt=$debt; NCI=$sourceNci; CommonBook=$commonBook; BalanceError=$bookCheck
            MrelTotal=$mrelTotal; MrelSub=$mrelSub; MrelCost=$mrelCost; MrelCapital=$restricted
            CalendarSubscription=$after.Subscription; CalendarConsumerService=$after.ConsumerService
        })
        $lastWc=$stock.Work; $lastFin=$stock.Finance
        $lastRestricted=$restricted
        $priorLoan=$stock.Loan
    }

    $p10=$annual[9]
    $terminalRevenue=$p10.Revenue*(1+$auditTerminalGrowth)
    $terminalEbit=$p10.EBIT*(1+$auditTerminalGrowth)
    $terminalInterest=$p10.Debt*$path[10].CorporateRate
    if ($ApplyMrel) {
        $terminalInterest += [math]::Min([decimal]$p10.Debt,[decimal]$p10.MrelSub)*$subordinationPremium
    }
    $terminalPretax=$terminalEbit-$terminalInterest
    $terminalBase=$terminalPretax
    $terminalOpTaxBase=$terminalEbit
    if ($TaxFloor) {
        $terminalBase=[math]::Max([decimal]0,$terminalPretax)
        $terminalOpTaxBase=[math]::Max([decimal]0,$terminalEbit)
    }
    $terminalTax=[decimal]0.25*$terminalBase
    $terminalNI=$terminalPretax-$terminalTax-[decimal]22.66
    $nopat=$terminalEbit-[decimal]0.25*$terminalOpTaxBase
    $return=$Rate
    if ($Id -eq 'A' -and !$DropMoat) { $return=[decimal]0.115 }
    $terminalInvestment=$nopat*$auditTerminalGrowth/$return
    $terminalBorrow=$terminalInvestment*$auditDebtShare
    if ($Policy -eq 'NoBorrow') { $terminalBorrow=[decimal]0 }
    $terminalOwner=$terminalNI-$terminalInvestment+$terminalBorrow
    $tv=$terminalOwner/($Rate-$auditTerminalGrowth)
    $pvTerminal=$tv/$factor
    $raw=($pvCash+$pvTerminal+$auditExcess)/$auditShares
    return [pscustomobject]@{
        ID=$Id; Value=[math]::Max([decimal]0,$raw); Unfloored=$raw; Probability=[decimal]$scenarios[$Id].Probability; Annual=$annual
        ForecastPV=$pvCash; TerminalPV=$pvTerminal; TV=$tv; P5=$annual[4].Revenue; P10=$p10.Revenue; R=$return; Reinvest=$auditTerminalGrowth/$return
        TerminalRevenue=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalInterest=$terminalInterest; TerminalTax=$terminalTax; TerminalNI=$terminalNI; TerminalNOPAT=$nopat
        TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner; TerminalFactor=$factor
    }
}

$modeled = Import-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv')
$modeledPeriods = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
$compareFields = [ordered]@{GMV='GMV';Revenue='Revenue';EBIT='OpIncome';Interest='Interest';Tax='Tax';NI='CommonIncome';DA='DA';Capex='Capex';WC='WCInvestment';OtherInvestment='OtherInvestment';Investment='NetInvestment';Borrow='Borrow';Owner='OwnerCash';AssetsNet='OperatingAssetsNet';Deposits='Deposits';Linked='Linked';Debt='Debt';CommonBook='CommonBook'}
$prior = @{}; $moatOnly = @{}; $membershipOnly = @{}; $afterMrel = @{}; $correct = @{}; $sens = @{}
$weightedOld=[decimal]0; $weightedMoat=[decimal]0; $weightedMembership=[decimal]0; $weightedMrel=[decimal]0; $weightedNew=[decimal]0
foreach ($id in $scenarios.Keys) {
    $prior[$id] = Get-AuditValue $id $nextRate $false $false 'Base'
    $moatOnly[$id] = Get-AuditValue $id $nextRate $true $true 'Base'
    $membershipOnly[$id] = Get-AuditValue $id $nextRate $true $true 'Base' 1 $true
    $afterMrel[$id] = Get-AuditValue $id $nextRate $true $true 'Base' 1 $true $true
    $correct[$id] = Get-AuditValue $id $nextRate $true $true 'Base' 1 $true $true $true
    $sens[$id] = @{
        Low=(Get-AuditValue $id ($nextRate-[decimal]0.01) $true $true 'Base' 1 $true $true $true).Value
        High=(Get-AuditValue $id ($nextRate+[decimal]0.01) $true $true 'Base' 1 $true $true $true).Value
        NoBorrow=(Get-AuditValue $id $nextRate $true $true 'NoBorrow' 1 $true $true $true).Value
        Ratios=(Get-AuditValue $id $nextRate $true $true 'Ratios' 1 $true $true $true).Value
    }
    $expected = $modeled | Where-Object ID -eq $id
    if ([math]::Abs([decimal]($prior[$id].Unfloored-[decimal]$expected.Unfloored)) -gt [decimal]0.0000001) { throw "Cannot reproduce original value for $id" }
    if ($id -ne 'F') {
        $expectedRows = @($modeledPeriods | Where-Object ID -eq $id)
        for ($i = 0; $i -lt 10; $i++) {
            $actual = $prior[$id].Annual[$i]
            foreach ($field in $compareFields.Keys) {
                $difference = [decimal]$actual.$field - [decimal]$expectedRows[$i].($compareFields[$field])
                if ([math]::Abs($difference) -gt [decimal]0.0000001) { throw "Original $id P$($i+1) $field did not reproduce" }
            }
        }
    }
    $weightedOld += $prior[$id].Value*$prior[$id].Probability
    $weightedMoat += $moatOnly[$id].Value*$moatOnly[$id].Probability
    $weightedMembership += $membershipOnly[$id].Value*$membershipOnly[$id].Probability
    $weightedNew += $correct[$id].Value*$correct[$id].Probability
    $weightedMrel += $afterMrel[$id].Value*$afterMrel[$id].Probability
}

# Report an example of the negative terminal tax defect separately from base valuation.
$oldStress = Get-AuditValue 'E' $nextRate $false $false 'Base' ([decimal]1.19)
$fixedStress = Get-AuditValue 'E' $nextRate $false $true 'Base' ([decimal]1.19)
'At 1.19x credit costs, E terminal cash taxes {0:F3} prior, {1:F3} corrected; floored E values {2:F2} and {3:F2}' -f $oldStress.TerminalTax,$fixedStress.TerminalTax,$oldStress.Value,$fixedStress.Value

$auditTable = foreach ($id in $scenarios.Keys) {
    $old=$prior[$id]; $new=$correct[$id]; $s=$sens[$id]
    [pscustomobject]@{
        ID=$id; Name=$scenarios[$id].Name; Probability=$new.Probability; Old=$old.Value; AfterMoat=$moatOnly[$id].Value
        AfterMembership=$membershipOnly[$id].Value; RawAfterMembership=$membershipOnly[$id].Unfloored
        AfterMrel=$afterMrel[$id].Value; RawAfterMrel=$afterMrel[$id].Unfloored; Value=$new.Value; Raw=$new.Unfloored
        P5=$new.P5; P10=$new.P10; Low=$s.Low; High=$s.High; NoBorrow=$s.NoBorrow; Ratios=$s.Ratios
        R=$new.R; Reinvest=$new.Reinvest; TerminalRevenue=$new.TerminalRevenue; TerminalEbit=$new.TerminalEbit; TerminalInterest=$new.TerminalInterest
        TerminalTax=$new.TerminalTax; TerminalNI=$new.TerminalNI; TerminalNOPAT=$new.TerminalNOPAT; TerminalInvestment=$new.TerminalInvestment
        TerminalBorrow=$new.TerminalBorrow; TerminalOwner=$new.TerminalOwner; TV=$new.TV; ForecastPV=$new.ForecastPV; TerminalPV=$new.TerminalPV; DF=$new.TerminalFactor
    }
}
$auditTable | Select-Object ID,Probability,@{n='Old';e={'{0:F5}' -f $_.Old}},@{n='Value';e={'{0:F5}' -f $_.Value}},@{n='Unfloored';e={'{0:F5}' -f $_.Raw}},@{n='P5';e={'{0:F0}' -f $_.P5}},@{n='P10';e={'{0:F0}' -f $_.P10}},@{n='Low';e={'{0:F2}' -f $_.Low}},@{n='High';e={'{0:F2}' -f $_.High}},@{n='NoBorrow';e={'{0:F2}' -f $_.NoBorrow}},@{n='Ratios';e={'{0:F2}' -f $_.Ratios}} | Format-Table -AutoSize
$weightedPrinted = [decimal]0
foreach ($row in $auditTable) { $weightedPrinted += $row.Probability * [math]::Round([decimal]$row.Value, 2, [MidpointRounding]::AwayFromZero) }
if ([math]::Round($weightedNew,2) -ne [math]::Round($weightedPrinted,2)) { throw 'Printed-weighted mismatch' }
'Old weighted {0:F8}; after-moat {1:F8}; corrected weighted {2:F8}; weighted from printed components {3:F8}; discount rate {4:P2}; debt share {5:P6}' -f $weightedOld,$weightedMoat,$weightedNew,$weightedPrinted,$nextRate,$auditDebtShare
'After membership {0:F8}; MREL effect {1:F8}; escrow effect {2:F8}; September risk-weighted gross total gap {3:F3}; September gross subordinated gap {4:F3}' -f $weightedMembership,($weightedMrel-$weightedMembership),($weightedNew-$weightedMrel),$mrelTotalOpeningGap,$mrelSubOpeningGap
if ($Export) {
    $auditTable | Export-Csv (Join-Path $PSScriptRoot '03-refute-valuations.csv') -NoTypeInformation
    $pRows = foreach ($id in $scenarios.Keys) { if ($id -ne 'F') { $correct[$id].Annual } }
    $pRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-forecast.csv') -NoTypeInformation
    $elements = foreach ($row in $auditTable) {
        $name = ConvertTo-Json -InputObject $row.Name -Compress
        '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $name,$row.Probability,('{0:F2}' -f $row.Value)
    }
    $json = "[`n" + ($elements -join ",`n") + "`n]"
    $parsed = ConvertFrom-Json $json
    if ($parsed.Count -ne 6) { throw 'Unexpected JSON structure' }
    for ($idx=0; $idx -lt $parsed.Count; $idx++) {
        $fields = @($parsed[$idx].PSObject.Properties.Name)
        if (($fields -join ',') -ne 'name,probability,fair_value' -or $parsed[$idx].name -ne $auditTable[$idx].Name -or [decimal]$parsed[$idx].probability -ne $auditTable[$idx].Probability -or [decimal]$parsed[$idx].fair_value -ne [math]::Round([decimal]$auditTable[$idx].Value,2)) { throw 'JSON and outcome table do not match' }
    }
    $json | Set-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding ASCII
}
