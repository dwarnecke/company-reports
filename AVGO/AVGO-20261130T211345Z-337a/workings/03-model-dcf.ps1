# AVGO owner cash flow, 30 Nov 2026. Amounts in USD billions, shares in billions.
# Run without switches for all results, or pass -Outcome A to inspect an individual case.
param([ValidateSet('A','B','C','D','E','F','All')][string]$Outcome = 'All')
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

[decimal]$testFactor = 1
for ($testYear = 0; $testYear -lt 2; $testYear++) { $testFactor *= [decimal]1.10 }
if ($testFactor -ne [decimal]1.21 -or ([decimal]121 / $testFactor) -ne [decimal]100) {
    throw 'Known two-period discounted cash flow calculation failed.'
}
if ($discountRate -ne [decimal]0.0934) { throw 'Check published discount-rate inputs.' }
function Assert-Close([decimal]$Difference, [string]$Message) {
    if ($Difference -gt [decimal]0.000000001 -or $Difference -lt [decimal]-0.000000001) {
        throw "$Message Difference: $Difference"
    }
}

[decimal]$monthCount = 12
[decimal]$augCurrent = [decimal]$aug.Receivables + [decimal]$aug.Inventory + [decimal]$aug.OtherCurrentAssets -
    [decimal]$aug.Payables - [decimal]$aug.EmployeePayables - [decimal]$aug.OtherCurrentLiabilities + [decimal]$aug.InterestPayable
[decimal]$augOther = [decimal]$aug.OtherAssets - [decimal]$aug.OtherLiabilities
[decimal]$latestIC = [decimal]$aug.Equity + [decimal]$aug.Debt + [decimal]$aug.InterestPayable - ([decimal]$aug.Cash - [decimal]$aug.OperatingCash)
[decimal]$L = [decimal]$aug.Debt / $latestIC
[decimal]$augOperatingIC = $augCurrent + [decimal]$aug.OperatingCash + [decimal]$aug.PPE + [decimal]$aug.Intangibles + [decimal]$aug.Goodwill + $augOther
Assert-Close ($augOperatingIC - $latestIC) 'Filed balance sheet does not reconcile'
$bridgeNovember.IntangibleAmort = [decimal]$existingAmortization[0] / $monthCount

function Get-Bridge([hashtable]$Stub) {
    [decimal]$ebit = [decimal]$Stub.Revenue * [decimal]$Stub.AdjustedOperatingMargin - [decimal]$Stub.SBC -
        [decimal]$Stub.IntangibleAmort - [decimal]$Stub.OtherOperatingCharge
    [decimal]$pretax = $ebit - [decimal]$Stub.Interest
    [decimal]$taxCash = $pretax * [decimal]$Stub.TaxRate
    [decimal]$netIncome = $pretax - $taxCash
    [decimal]$cashFromOps = $netIncome + [decimal]$Stub.SBC + [decimal]$Stub.IntangibleAmort +
        [decimal]$Stub.Depreciation - [decimal]$Stub.WorkingCapitalUse - [decimal]$Stub.OpeningInterestSettled
    [decimal]$cashChange = $cashFromOps - [decimal]$Stub.Capex - [decimal]$Stub.Dividends -
        [decimal]$Stub.Buybacks - [decimal]$Stub.PrincipalPaid - [decimal]$Stub.StrategicEquityPurchase
    [pscustomobject]@{EBIT=$ebit; NetIncome=$netIncome; CashTax=$taxCash; CFO=$cashFromOps; CashChange=$cashChange}
}
$stubQ4 = Get-Bridge $bridgeQ4
$stubNov = Get-Bridge $bridgeNovember
[decimal]$valuationCash = [decimal]$aug.Cash + $stubQ4.CashChange + $stubNov.CashChange
[decimal]$valuationDebt = [decimal]$aug.Debt - [decimal]$bridgeQ4.PrincipalPaid - [decimal]$bridgeNovember.PrincipalPaid
[decimal]$valuationPPE = [decimal]$aug.PPE + [decimal]$bridgeQ4.Capex + [decimal]$bridgeNovember.Capex -
    [decimal]$bridgeQ4.Depreciation - [decimal]$bridgeNovember.Depreciation
[decimal]$valuationIntangibles = [decimal]$aug.Intangibles - [decimal]$bridgeQ4.IntangibleAmort - [decimal]$bridgeNovember.IntangibleAmort
[decimal]$valuationWC = $augCurrent + [decimal]$bridgeQ4.WorkingCapitalUse + [decimal]$bridgeNovember.WorkingCapitalUse + [decimal]$aug.OperatingCash
[decimal]$cashExcess = $valuationCash - [decimal]$aug.OperatingCash
[decimal]$stakeCost = $bridgeNovember.StrategicEquityPurchase
[decimal]$initialInvestedCapital = $valuationWC + $valuationPPE + $valuationIntangibles + [decimal]$aug.Goodwill + $augOther

function Get-Forecast([hashtable]$Case, [decimal]$Rate, [bool]$Borrow, [bool]$HoldRatios) {
    $p = $common.Clone()
    foreach ($key in $Case.Overrides.Keys) { $p[$key] = $Case.Overrides[$key] }
    [decimal]$G = $Case.G
    [decimal]$R = $Rate
    [decimal]$explicitR = $discountRate
    if ($null -ne $Case.R) { $R = $Case.R; $explicitR = $Case.R }
    [decimal]$effectiveL = 0
    if ($Borrow) { $effectiveL = $L }
    if ($G -ge $Rate -or $G -ge $R) { throw 'Terminal growth exceeds allowed rates.' }
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    [decimal]$debt = $valuationDebt
    [decimal]$ppe = $valuationPPE
    [decimal]$intangible = $valuationIntangibles
    [decimal]$workingCapital = $valuationWC
    [decimal]$other = $augOther
    [decimal]$programAssets = 0
    [decimal]$strategicAssets = 0
    [decimal]$equity = $initialInvestedCapital - $valuationDebt
    [decimal]$lastRevenue = 0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        $part = @{}
        foreach ($line in $novemberRevenue.Keys) {
            [decimal]$startMonth = [decimal]$p[$line][$i] / $monthCount
            if ($i -eq 0) { $startMonth = [decimal]$novemberRevenue[$line] }
            [decimal]$endMonth = [decimal]$p[$line][$i+1] / $monthCount
            $part[$line] = [decimal]$p[$line][$i] - $startMonth + $endMonth
        }
        [decimal]$semiRevenue = $part.XPU + $part.Network + $part.OtherSemi
        [decimal]$softwareRevenue = $part.VCF + $part.OtherSoftware
        [decimal]$revenue = $semiRevenue + $softwareRevenue
        [decimal]$growth = 0
        if ($lastRevenue -gt 0) { $growth = $revenue / $lastRevenue - 1 }
        [decimal]$semiGross = $part.XPU * [decimal]$p.XpuGross[$i] + $part.Network * [decimal]$p.NetworkGross[$i] +
            $part.OtherSemi * [decimal]$p.LegacyGross[$i]
        [decimal]$softGross = $part.VCF * [decimal]$p.VcfGross[$i] + $part.OtherSoftware * [decimal]$p.OtherSoftwareGross[$i]
        [decimal]$gross = $semiGross + $softGross
        [decimal]$research = $fixedResearch + $fixedResearchStep * [decimal]$i +
            $semiRevenue * [decimal]$p.RDSemi[$i] + $softwareRevenue * [decimal]$p.RDSoftware[$i]
        [decimal]$overhead = $semiRevenue * $semiSalesOverhead + $softwareRevenue * $softwareSalesOverhead
        [decimal]$sbc = $sbcBase + $sbcSlope * ($revenue - $sbcBaseSales)
        [decimal]$cashCharge = [decimal]$p.OperatingCharges[$i]
        [decimal]$creditLoss = $p.CreditLoss[$i]
        [decimal]$amort = ([decimal]$existingAmortization[$i] * 11 + [decimal]$existingAmortization[$i+1]) / $monthCount
        [decimal]$capex = $revenue * [decimal]$p.Capex[$i]
        [decimal]$depreciation = $ppe * $depreciationOnOpeningPPE + $capex * $depreciationOnNewCapex
        [decimal]$cashOperating = $revenue * $operatingCashToSales
        [decimal]$closingWC = $revenue * [decimal]$p.WC[$i] + $cashOperating
        [decimal]$ebit = $gross - $research - $overhead - $sbc - $cashCharge - $creditLoss - $amort

        if ($HoldRatios -and $i -gt 6) {
            $snapshot = $rows[6]
            $ebit = $snapshot.Margin * $revenue
            $capex = $snapshot.Capex / $snapshot.Revenue * $revenue
            $depreciation = $snapshot.DA / $snapshot.Revenue * $revenue
            $closingWC = $snapshot.WorkingCapital / $snapshot.Revenue * $revenue
        }
        [decimal]$da = $depreciation + $amort
        [decimal]$interestCash = $debt * [decimal]$p.Interest[$i]
        [decimal]$pretax = $ebit - $interestCash
        [decimal]$incomeTax = ($pretax + $creditLoss) * [decimal]$tax[$i]
        [decimal]$netIncome = $pretax - $incomeTax
        [decimal]$nopat = $ebit - ($ebit + $creditLoss) * [decimal]$tax[$i]
        [decimal]$wcUse = $closingWC - $workingCapital
        [decimal]$advance = $p.Advances[$i]
        [decimal]$legacyTax = $taxSettlement[$i]
        [decimal]$organicInvestment = $capex - $da + $wcUse + $advance + $legacyTax
        [decimal]$newStrategicInvestment = 0
        if ([decimal]$capitalTransition[$i] -gt 0) {
            [decimal]$capitalGap = ($G / $explicitR) * $nopat - $organicInvestment
            if ($capitalGap -gt 0) { $newStrategicInvestment = [decimal]$capitalTransition[$i] * $capitalGap }
        }
        [decimal]$otherInvestment = $advance + $legacyTax + $newStrategicInvestment
        [decimal]$netInvestment = $capex - $da + $wcUse + $otherInvestment
        [decimal]$newDebt = $effectiveL * $netInvestment
        [decimal]$ownerCash = $netIncome - $netInvestment + $newDebt
        $ppe += $capex - $depreciation
        $intangible -= $amort
        Assert-Close ($amort - [decimal]$existingAmortization[$i] * 11 / $monthCount -
            [decimal]$existingAmortization[$i+1] / $monthCount) 'Amortization timing mismatch'
        $workingCapital = $closingWC
        $other += $legacyTax
        $programAssets += $advance
        $strategicAssets += $newStrategicInvestment
        [decimal]$openingDebt = $debt
        $debt += $newDebt
        $equity += $netIncome - $ownerCash
        [decimal]$operatingIC = $workingCapital + $ppe + $intangible + [decimal]$aug.Goodwill + $other + $programAssets + $strategicAssets
        Assert-Close ($operatingIC - $debt - $equity) "Operating balance sheet does not balance in year $($i+1)."
        if ($debt -lt 0 -or $ppe -lt 0 -or $programAssets -lt 0) { throw 'Projected operating balance is negative.' }
        $discountFactor *= 1 + $Rate
        [decimal]$presentValue = $ownerCash / $discountFactor
        $pvExplicit += $presentValue
        $rows += [pscustomobject]@{
            P=$i+1; End=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            XPU=$part.XPU; Network=$part.Network; OtherSemi=$part.OtherSemi; VCF=$part.VCF; OtherSoftware=$part.OtherSoftware
            SemiRevenue=$semiRevenue; SoftwareRevenue=$softwareRevenue; Revenue=$revenue; Growth=$growth
            Gross=$gross; Research=$research; Overhead=$overhead; SBC=$sbc; Charges=$cashCharge; CreditLoss=$creditLoss
            DirectSoftwareContribution=$softGross - $softwareRevenue * ([decimal]$p.RDSoftware[$i] + $softwareSalesOverhead)
            Amort=$amort; EBIT=$ebit; Margin=$ebit/$revenue; Tax=$incomeTax; Interest=$interestCash; NI=$netIncome; NOPAT=$nopat
            DA=$da; Capex=$capex; WCUse=$wcUse; TaxSettlement=$legacyTax; Advance=$advance; NewStrategic=$newStrategicInvestment
            OtherInvestment=$otherInvestment; NetInvestment=$netInvestment; Borrowing=$newDebt
            OwnerCash=$ownerCash; PV=$presentValue; Factor=1/$discountFactor
            OperatingCash=$cashOperating; WorkingCapital=$workingCapital; PPE=$ppe; Intangible=$intangible
            OtherOperating=$other; ProgramAssets=$programAssets; StrategicAssets=$strategicAssets
            IC=$operatingIC; OpeningDebt=$openingDebt; Debt=$debt; Equity=$equity
        }
        $lastRevenue = $revenue
    }

    $last = $rows[9]
    [decimal]$terminalRevenue = $last.Revenue * (1 + $G)
    [decimal]$terminalEBIT = $last.Margin * $terminalRevenue
    [decimal]$terminalNOPAT = $terminalEBIT * (1 - [decimal]$tax[9])
    [decimal]$terminalInterest = $last.Debt * [decimal]$p.Interest[9]
    [decimal]$terminalNI = ($terminalEBIT - $terminalInterest) * (1 - [decimal]$tax[9])
    [decimal]$terminalInvestment = ($G / $R) * $terminalNOPAT
    [decimal]$terminalBorrow = $effectiveL * $terminalInvestment
    [decimal]$terminalCash = $terminalNI - $terminalInvestment + $terminalBorrow
    [decimal]$terminalValue = $terminalCash / ($Rate - $G)
    [decimal]$pvTerminal = $terminalValue / $discountFactor
    [decimal]$excess = $cashExcess + $stakeCost * [decimal]$p.AnthropicStakeRecovery
    [decimal]$unfloored = ($pvExplicit + $pvTerminal + $excess) / $shares
    [decimal]$floored = $unfloored
    if ($floored -lt 0) { $floored = 0 }
    [decimal]$p10Diff = $last.Growth - $G
    if ($p10Diff -gt [decimal]0.02 -or $p10Diff -lt [decimal]-0.02) { throw 'Period 10 growth is too far from terminal growth.' }
    Assert-Close $last.Intangible 'Existing intangible assets did not fully amortize.'
    Assert-Close $last.ProgramAssets 'Net retained funding did not wind down.'
    [pscustomobject]@{
        Rows=$rows; R=$R; G=$G; Reinvest=$G/$R; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT
        TerminalNOPAT=$terminalNOPAT; TerminalInterest=$terminalInterest; TerminalNI=$terminalNI; TerminalInvestment=$terminalInvestment
        TerminalBorrow=$terminalBorrow; TerminalCash=$terminalCash; TerminalValue=$terminalValue
        PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; Excess=$excess; Raw=$unfloored; Value=$floored
    }
}

'Known calculation passed, 121 discounted twice at 10% equals 100.'
'RATE {0:F4} + {1:F4} = {2:F4} | SHARES {3} | L {4} | FILED IC {5:F3}' -f $treasury,$erp,$discountRate,$shares,$L,$latestIC
'Bridge Q4 EBIT, NI, cash tax, CFO, cash change: {0:F3} | {1:F3} | {2:F3} | {3:F3} | {4:F3}' -f $stubQ4.EBIT,$stubQ4.NetIncome,$stubQ4.CashTax,$stubQ4.CFO,$stubQ4.CashChange
'Bridge Nov EBIT, NI, cash tax, CFO, cash change: {0:F3} | {1:F3} | {2:F3} | {3:F3} | {4:F3}' -f $stubNov.EBIT,$stubNov.NetIncome,$stubNov.CashTax,$stubNov.CFO,$stubNov.CashChange
'Open cash, excess cash, debt, WC, PPE, intangibles, other operating, IC, equity: {0:F3} | {1:F3} | {2:F3} | {3:F3} | {4:F3} | {5:F3} | {6:F3} | {7:F3} | {8:F3}' -f $valuationCash,$cashExcess,$valuationDebt,$valuationWC,$valuationPPE,$valuationIntangibles,$augOther,$initialInvestedCapital,($initialInvestedCapital-$valuationDebt)
[decimal]$guideSemi = [decimal]$guideFY26.NineMonthSemi + [decimal]$bridgeQ4.Revenue - [decimal]$guideFY26.Q4Software
[decimal]$guideSoft = [decimal]$guideFY26.NineMonthSoftware + [decimal]$guideFY26.Q4Software
'FY2026 guide bridge, sales/semi/AI/software: {0:F3} | {1:F3} | {2:F3} | {3:F3}' -f ($guideSemi+$guideSoft),$guideSemi,$guideFY26.FullYearAI,$guideSoft
foreach ($period in $historicalTax.Keys) {
    $h = $historicalTax[$period]
    'Tax {0}: GAAP {1:P2} / cash tax to pretax {2:P2}' -f $period,([decimal]$h.Provision/[decimal]$h.Pretax),([decimal]$h.CashTax/[decimal]$h.Pretax)
}
'TTM interest before extinguishment charges / average debt {0:P2}' -f (($ttmInterest-$ttmDebtExtinguishment)/(([decimal]$aug2025.Debt+[decimal]$aug.Debt)/2))
[decimal]$priorAugIC = [decimal]$aug2025.Equity + [decimal]$aug2025.Debt + [decimal]$aug2025.InterestPayable - [decimal]$aug2025.Cash + [decimal]$aug.OperatingCash
[decimal]$previousIC = 0
foreach ($period in $history.Keys) {
    $h = $history[$period]
    [decimal]$ic = [decimal]$h.Equity + [decimal]$h.Debt + [decimal]$h.InterestPayable - [decimal]$h.Cash + [decimal]$aug.OperatingCash
    [decimal]$normNOPAT = [decimal]$h.EBIT * (1 - [decimal]$tax[9])
    'History {0}: IC={1:F3} NOPAT@19%={2:F3} closing ROIC={3:P2}' -f $period,$ic,$normNOPAT,($normNOPAT/$ic)
    if ($previousIC -gt 0 -and $period -eq 'FY2025') { 'FY2025 average-balance ROIC={0:P2}' -f ($normNOPAT/(($previousIC+$ic)/2)) }
    if ($period -eq 'TTM') { 'Aug FY2025 capital {0:F3}, TTM average-balance ROIC {1:P2}' -f $priorAugIC,($normNOPAT/(($priorAugIC+$ic)/2)) }
    $previousIC = $ic
}
$results = [ordered]@{}
foreach ($id in $cases.Keys) {
    $base = Get-Forecast $cases[$id] $discountRate $true $false
    $lower = Get-Forecast $cases[$id] ($discountRate-[decimal]0.01) $true $false
    $higher = Get-Forecast $cases[$id] ($discountRate+[decimal]0.01) $true $false
    $unleveredIncrement = Get-Forecast $cases[$id] $discountRate $false $false
    $held = Get-Forecast $cases[$id] $discountRate $true $true
    $results[$id] = $base
    if ($Outcome -eq 'All' -or $Outcome -eq $id) {
        'OUTCOME {0}: {1}' -f $id,$cases[$id].Name
        'P|XPU|Netw|OtherSemi|VCF|OtherSW|Sales|Growth%|GP|RD|SGA|SBC|Charges|Loss|Amort|EBIT|EBIT%|Int|Tax|NI'
        foreach ($row in $base.Rows) {
            '{0}|{1:F2}|{2:F2}|{3:F2}|{4:F2}|{5:F2}|{6:F2}|{7:F2}|{8:F2}|{9:F2}|{10:F2}|{11:F2}|{12:F2}|{13:F2}|{14:F2}|{15:F2}|{16:F2}|{17:F2}|{18:F2}|{19:F2}' -f $row.P,$row.XPU,$row.Network,$row.OtherSemi,$row.VCF,$row.OtherSoftware,$row.Revenue,($row.Growth*100),$row.Gross,$row.Research,$row.Overhead,$row.SBC,$row.Charges,$row.CreditLoss,$row.Amort,$row.EBIT,($row.Margin*100),$row.Interest,$row.Tax,$row.NI
        }
        'P|DA|Capex|WCI|Advances|OldTax|Strategic|NetInv|DebtIssued|OCF|DF|PV|WC|PPE|AcqIntag|OtherOp|ProgAssets|StratAssets|IC|Debt|Equity'
        foreach ($row in $base.Rows) {
            '{0}|{1:F2}|{2:F2}|{3:F2}|{4:F2}|{5:F2}|{6:F2}|{7:F2}|{8:F2}|{9:F2}|{10:F5}|{11:F2}|{12:F2}|{13:F2}|{14:F2}|{15:F2}|{16:F2}|{17:F2}|{18:F2}|{19:F2}|{20:F2}' -f $row.P,$row.DA,$row.Capex,$row.WCUse,$row.Advance,$row.TaxSettlement,$row.NewStrategic,$row.NetInvestment,$row.Borrowing,$row.OwnerCash,$row.Factor,$row.PV,$row.WorkingCapital,$row.PPE,$row.Intangible,$row.OtherOperating,$row.ProgramAssets,$row.StrategicAssets,$row.IC,$row.Debt,$row.Equity
        }
        'Terminal g {0:P2}|R {1:P2}|Reinvest {2:P2}|Sales {3:F2}|EBIT {4:F2}|NOPAT {5:F2}|Interest {6:F2}|NI {7:F2}|Net investment {8:F2}|New debt {9:F2}|OCF {10:F2}|Value {11:F2}' -f $base.G,$base.R,$base.Reinvest,$base.TerminalRevenue,$base.TerminalEBIT,$base.TerminalNOPAT,$base.TerminalInterest,$base.TerminalNI,$base.TerminalInvestment,$base.TerminalBorrow,$base.TerminalCash,$base.TerminalValue
        'PV years 1-10 {0:F2}|PV terminal {1:F2}|Excess {2:F2}|Raw/share {3:F2}|Value/share {4:F2}|Minus100 {5:F2}|Plus100 {6:F2}|NoNewDebt {7:F2}|PreFade {8:F2}' -f $base.PVExplicit,$base.PVTerminal,$base.Excess,$base.Raw,$base.Value,$lower.Value,$higher.Value,$unleveredIncrement.Value,$held.Value
        $last = $base.Rows[9]
        'P10 direct software contribution {0:F2}|P10 direct software contribution / EBIT {1:P2}|P10 network / revenue {2:P2}|P10 D&A / revenue {3:P2}|P10 WC / revenue {4:P2}' -f $last.DirectSoftwareContribution,($last.DirectSoftwareContribution/$last.EBIT),($last.Network/$last.Revenue),($last.DA/$last.Revenue),($last.WorkingCapital/$last.Revenue)
    }
}

[decimal]$reorganizationReceipts = [decimal]$restructuring.CashRecovery +
    [decimal]$restructuring.SemiEBITDA * [decimal]$restructuring.SemiSaleMultiple +
    [decimal]$restructuring.SoftwareEBITDA * [decimal]$restructuring.SoftwareSaleMultiple
[decimal]$reorganizationClaims = $valuationDebt + [decimal]$restructuring.EmergencyRevolver +
    [decimal]$restructuring.NetGuaranteeClaims + [decimal]$restructuring.OtherContractClaims + [decimal]$restructuring.AdminClaims
[decimal]$liquidationRaw = $reorganizationReceipts - $reorganizationClaims
[decimal]$defaultFactor = 1
for ($i = 0; $i -lt $restructuring.Period; $i++) { $defaultFactor *= 1 + $discountRate }
[decimal]$defaultUnfloored = $liquidationRaw / $defaultFactor / $shares
[decimal]$defaultValue = $defaultUnfloored
if ($defaultValue -lt 0) { $defaultValue = 0 }
if ($Outcome -eq 'F' -or $Outcome -eq 'All') {
    'F recovery at P{0} | Receipts {1:F3} | Claims {2:F3} | Residual {3:F3} | Raw/share {4:F2} | Value/share {5:F2}' -f $restructuring.Period,$reorganizationReceipts,$reorganizationClaims,$liquidationRaw,$defaultUnfloored,$defaultValue
}
[decimal]$weightedValue = $defaultValue * [decimal]$restructuring.Probability
[decimal]$weight = $restructuring.Probability
foreach ($id in $cases.Keys) {
    $weight += [decimal]$cases[$id].Probability
    $weightedValue += [decimal]$cases[$id].Probability * [decimal]$results[$id].Value
}
if ($weight -ne 1) { throw 'Probabilities must sum to one.' }
'Probability-weighted value per share {0:F2}' -f $weightedValue

