$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Source inputs in CNY millions unless stated otherwise. Stage 03 is only
# parsed for the published scenario data literals. Its code is never run.
$UsdBillionInCny = 6708d
$Treasury = 0.0493d
$Premium = 0.0441d
$DilutedAdrBillions = 9.125d
$Odds = [ordered]@{ A=0.55d; B=0.20d; C=0.15d; D=0.09d; E=0.01d }
$Parent = 0.975d
$RequiredCash = 0.05d
$AnchorPeriods = @(1,2,4,6,10)
$CaseFile = Join-Path $PSScriptRoot '03-model-dcf.ps1'

# Tencent Q3 2026, FY2025 results and September 2025. Annual figures
# used as an independent check on the Q4 construction.
$Nine26 = @(608579,345609,193798,182508,177727,34763,21221,166153,156713,20228,16500)
$Four25 = @(194371,108289,60338,59089,58260,9550,8553,19632,66475,7210,5922)
$Annual25 = @(751766,422593,241562,229801,224842,32799,33229,79198,303052,31859,25660)
$Nine25 = @(557395,314304,181224,170712,166582,23249,24676,59566,236577,24649,19738)
$Metrics = @('Revenue','Gross profit','EBIT','Net income','Parent income','Depreciation','Amortization','Capex','CFO','SBC','Equity SBC')
$ReportedCashCapexQ3 = @(22400,37000,59300,65100)
$ReportedMediaQ3 = @(8100,5900,5000,4600)
$ReportedLeasePaidQ3 = @(2000,1800,2200,2000)
$PublishedFcf = @(34000,56700,-13800,-69100)
$Business9m = @(140300,56300,96250,124785,147826,30000,6000,7118)
$BusinessQ4 = @(42400,20000,31500,47500,54500,12600,2550,2400)
$Q4SegmentGM = @(0.63d,0.53d,0.49d,-0.20d)
$Q4Expense = @(0.060d,0.160d,0.056d)
$Q4CashCapex = 70000d
$Q4Da = 21500d
$Q4Lease = 2100d
$Q4Other = 6200d
$StubTax = 0.18d
$StubInterest = 0.035d
$StubDistributionsUsd = 0.20d

$Sep26PPE = @(242500,21881,19188,23003,958,199993)
$Sep26WCAssets = @(50062,727,323370,8406)
$Sep26WCLiabs = @(199176,92438,11643,19313,5474,131394)
# Matched research WC proxy excludes restricted cash, LT payables and CIT.
$Sep25WcProxy = @(52357,550,127572,-128749,-83354,-4601,-125891)
$Sep26WcProxy = @(50062,727,323370,-199176,-92438,-5474,-131394)
$NetOperatingTax = 34286d - 20790d
$SepTreasury = 525727d
$SepDebt = 380101d + 159328d + 20210d
$SepEquity = 1297944d
$OnshoreLessRestricted = 164736d - 6977d
$ListedMark = 505400d
$PrivateMark = 397200d
$OtherNetFinancialClaims = 8906d - 5341d

# October pricing supplement paragraph 5(ii), by tranche. Debt service
# uses nominal amounts. Proceeds are after commissions and before expenses.
$OctFaceUsd = 1.8d
$OctFaceCny = 26000d
$OctCashUsd = @(1.293617d,0.4969d)
$OctCashCny = @(19930d,5964d)

# Meta FY2024 and FY2025 Forms 10-K. Income and funding in USD millions.
$MetaBaseCapital = @(147812d,192024d)
$MetaFinanceLease = @(709d,1184d)
$MetaEbit = 83276d
$MetaPreTax = 85932d
$MetaTax = 25474d
$ExpectedPublished = @{ A=67.35d; B=75.46d; C=58.55d; D=43.17d; E=0d }

function Add-Decimal {
    param([decimal[]]$Amounts)
    $Result = 0d
    foreach ($Amount in $Amounts) { $Result += $Amount }
    return $Result
}
function Usd-Bn {
    param([decimal]$Amount)
    return $Amount / $UsdBillionInCny
}
function Absolute {
    param([decimal]$Amount)
    if ($Amount -lt 0d) { return -$Amount }
    return $Amount
}
function Read-DriverLiterals {
    $Tokens = $null
    $Errors = $null
    $Syntax = [System.Management.Automation.Language.Parser]::ParseFile($CaseFile,[ref]$Tokens,[ref]$Errors)
    if ($Errors.Count -ne 0) { throw 'Could not parse the model assumption file.' }
    $Assignment = $Syntax.Find({
        param($Node)
        $Node -is [System.Management.Automation.Language.AssignmentStatementAst] -and
        $Node.Left.Extent.Text -eq '$Cases'
    }, $false)
    return $Assignment.Right.Expression.Child.SafeGetValue()
}
function Interpolate-Rate {
    param([decimal[]]$Data,[int]$Year)
    for ($k = 0; $k -lt $AnchorPeriods.Count - 1; $k++) {
        $From = $AnchorPeriods[$k]
        $To = $AnchorPeriods[$k + 1]
        if ($Year -le $To) {
            return ($Data[$k] * ($To - $Year) + $Data[$k + 1] * ($Year - $From)) / ($To - $From)
        }
    }
    throw 'Period missing from the driver schedule.'
}
function Growth-Factor {
    param([string]$Packed,[int]$Year)
    $Volume = @()
    $Yield = @()
    foreach ($Pair in $Packed.Split(' ')) {
        $Parts = $Pair.Split(':')
        $Volume += [decimal]$Parts[0]
        $Yield += [decimal]$Parts[1]
    }
    $V = Interpolate-Rate $Volume $Year
    $Y = Interpolate-Rate $Yield $Year
    return (100d + $V) * (100d + $Y) / 10000d
}
function Segment-Totals {
    param([decimal[]]$Items)
    return @(
        ($Items[0]+$Items[1]+$Items[2]),
        $Items[3],
        ($Items[4]+$Items[5]+$Items[6]),
        $Items[7]
    )
}
function Get-Gross {
    param([decimal[]]$Sales,[decimal[]]$Ratios)
    $Result = 0d
    for ($i = 0; $i -lt 4; $i++) { $Result += $Sales[$i] * $Ratios[$i] }
    return $Result
}

$Rate = $Treasury + $Premium
$MiniFactor = 1d
for ($i=0; $i -lt 2; $i++) { $MiniFactor *= 1.10d }
if (121d / $MiniFactor -ne 100d -or $Rate -ne 0.0934d) { throw 'Known arithmetic failed.' }
if ((Add-Decimal @($Odds.Values)) -ne 1d) { throw 'Odds must add to one.' }
$Trailing = @{}
for ($i=0; $i -lt $Metrics.Count; $i++) {
    $Amount = [decimal]$Nine26[$i] + [decimal]$Four25[$i]
    $Alternative = [decimal]$Annual25[$i] + [decimal]$Nine26[$i] - [decimal]$Nine25[$i]
    if ($Amount -ne $Alternative) { throw "Trailing $($Metrics[$i]) fails the source reconciliation." }
    $Trailing[$Metrics[$i]] = $Amount
    'Trailing {0}: CNYm {1:F0}, USDbn {2:F6}' -f $Metrics[$i],$Amount,(Usd-Bn $Amount)
}
'Trailing total D&A {0:F6}, actual cash capex {1:F6}, media cash {2:F6}, leases paid {3:F6}, company FCF {4:F6}' -f
    (Usd-Bn ($Trailing.Depreciation+$Trailing.Amortization)),
    (Usd-Bn (Add-Decimal $ReportedCashCapexQ3)),(Usd-Bn (Add-Decimal $ReportedMediaQ3)),
    (Usd-Bn (Add-Decimal $ReportedLeasePaidQ3)),(Usd-Bn (Add-Decimal $PublishedFcf))

$Pool = (Add-Decimal $Sep26WcProxy) - (Add-Decimal $Sep25WcProxy)
$SepWC = (Add-Decimal $Sep26WCAssets) - (Add-Decimal $Sep26WCLiabs)
$SepFixed = Add-Decimal $Sep26PPE
$Leverage = $SepDebt / ($SepDebt + $SepEquity)
$QuarterSales = Add-Decimal $BusinessQ4
$QuarterGross = Get-Gross (Segment-Totals $BusinessQ4) $Q4SegmentGM
$QuarterEbit = $QuarterGross - $QuarterSales * (Add-Decimal $Q4Expense)

$FY26 = @()
$Dec26 = @()
for ($i=0; $i -lt 8; $i++) {
    $FY26 += [decimal]$Business9m[$i] + [decimal]$BusinessQ4[$i]
    $Dec26 += [decimal]$BusinessQ4[$i] / 3d
}
$NovRevenue = $Trailing.Revenue + ((Add-Decimal $FY26) - $Trailing.Revenue) * 2d / 3d
$OldCoreWC = $SepWC - $Pool
$NovCoreWC = $OldCoreWC * ($NovRevenue / $Trailing.Revenue)
$NovMinCash = $RequiredCash * $NovRevenue
$NovWC = $NovCoreWC + $Pool + $NovMinCash
$NovFixed = $SepFixed + ($Q4CashCapex + $Q4Lease + $Q4Other - $Q4Da) * 2d / 3d
$OpeningOperatingCapital = $NovWC + $NovFixed + $NetOperatingTax
$Face = $OctFaceCny + $OctFaceUsd * $UsdBillionInCny
$NetProceeds = (Add-Decimal $OctCashCny) + (Add-Decimal $OctCashUsd) * $UsdBillionInCny
$OpeningDebt = $SepDebt + $Face
$StubNetIncome = ($QuarterEbit * 2d / 3d - ($SepDebt + $Face/2d) * $StubInterest / 6d) * (1d-$StubTax)
$StubCash = $StubNetIncome + ($Q4Da - $Q4CashCapex - $Q4Lease - $Q4Other) * 2d / 3d - ($NovCoreWC - $OldCoreWC)
$OpeningTreasuryBefore = $SepTreasury + $Face + $StubCash - $StubDistributionsUsd*$UsdBillionInCny
$CashRestriction = $OnshoreLessRestricted + $NovMinCash
$CashBefore = $OpeningTreasuryBefore - $CashRestriction
$CashAfter = $CashBefore + $NetProceeds - $Face
$BrokeragePortfolio = 0.85d*$ListedMark + 0.60d*$PrivateMark - $OtherNetFinancialClaims
$ExcessBefore = $CashBefore*$Parent + $BrokeragePortfolio
$ExcessAfter = $CashAfter*$Parent + $BrokeragePortfolio

'Rate {0:P2} | L {1:P6} | Q4 sales {2:F4} | opening op capital {3:F4} | pool {4:F4} | stub cash {5:F6}' -f
    $Rate,$Leverage,(Usd-Bn $QuarterSales),(Usd-Bn $OpeningOperatingCapital),(Usd-Bn $Pool),(Usd-Bn $StubCash)
'Bond face {0:F9}; net {1:F9}; opening cash {2:F9} -> {3:F9}; opening debt {4:F9}; excess {5:F9} -> {6:F9}' -f
    (Usd-Bn $Face),(Usd-Bn $NetProceeds),(Usd-Bn $OpeningTreasuryBefore),(Usd-Bn ($OpeningTreasuryBefore+$NetProceeds-$Face)),
    (Usd-Bn $OpeningDebt),(Usd-Bn $ExcessBefore),(Usd-Bn $ExcessAfter)
$AuditCases = Read-DriverLiterals

function Calculate-Case {
    param([hashtable]$Inputs,[decimal]$Discount,[decimal]$Excess,[int]$FreezeAt=0,[switch]$NoIncrementalDebt)
    $LoanFraction = $Leverage
    if ($NoIncrementalDebt) { $LoanFraction = 0d }
    $PV = 0d
    $DiscountFactor = 1d
    $AnnualRows = @()
    $Product = $null
    $Debt = $OpeningDebt
    $Equity = $OpeningOperatingCapital - $OpeningDebt
    $WC = $NovWC
    $Fixed = $NovFixed
    $Capital = $OpeningOperatingCapital
    $LastSales = $NovRevenue
    $LastPool = $Pool
    for ($Year=1; $Year -le 10; $Year++) {
        $SalesPieces = @()
        for ($j=0; $j -lt 8; $j++) {
            $Factor = Growth-Factor $Inputs.Growth[$j] $Year
            if ($Year -eq 1) { $SalesPieces += $FY26[$j]*$Factor - $Dec26[$j]*($Factor-1d) }
            else { $SalesPieces += $Product[$j]*$Factor }
        }
        $Product = $SalesPieces
        $Sales = Add-Decimal $Product
        $Groups = Segment-Totals $Product
        $Ratios = @()
        foreach ($Key in @('VasGM','AdsGM','FinGM','OtherGM')) {
            $Ratios += (Interpolate-Rate $Inputs[$Key] $Year) / 100d
        }
        $CostRatio = 0d
        foreach ($Key in @('Sales','RD','OH')) { $CostRatio += (Interpolate-Rate $Inputs[$Key] $Year) / 100d }
        $Gross = Get-Gross $Groups $Ratios
        $OperatingExpense = $CostRatio*$Sales
        $Dna = $Sales*(Interpolate-Rate $Inputs.DA $Year)/100d
        $OrdinaryCapex = $Sales*(Interpolate-Rate $Inputs.CashCapex $Year)/100d
        $Leases = $Sales*(Interpolate-Rate $Inputs.Lease $Year)/100d
        $ContentAndDeals = $Sales*((Interpolate-Rate $Inputs.Media $Year)+(Interpolate-Rate $Inputs.Acq $Year))/100d
        if ($Year -eq 1) {
            $DecSales = $QuarterSales/3d
            $DecGroup = Segment-Totals $Dec26
            $Gross += $QuarterGross/3d - (Get-Gross $DecGroup $Ratios)
            $OperatingExpense += $DecSales*((Add-Decimal $Q4Expense)-$CostRatio)
            $Dna = $Q4Da/3d + $Dna*($Sales-$DecSales)/$Sales
            $OrdinaryCapex = ($Q4CashCapex*4d + [decimal]$Inputs.CashCapexFY27*11d)/12d
            $Leases = $Q4Lease/3d + $Leases*($Sales-$DecSales)/$Sales
            $ContentAndDeals = $Q4Other/3d + $ContentAndDeals*($Sales-$DecSales)/$Sales
        }
        $Ebit = $Gross - $OperatingExpense
        $PoolBalance = $Pool*(Interpolate-Rate $Inputs.Pool $Year)
        $WCEnd = $Sales*((Interpolate-Rate $Inputs.WC $Year)/100d + $RequiredCash) + $PoolBalance
        $AllCapex = $OrdinaryCapex + $Leases + ($LastPool-$PoolBalance)*[decimal]$Inputs.PoolToFixed
        if ($FreezeAt -gt 0 -and $Year -gt $FreezeAt) {
            $Anchor = $AnnualRows[$FreezeAt-1]
            $Ebit = $Sales*$Anchor.Margin
            $Dna = $Sales*$Anchor.DnaRate
            $AllCapex = $Sales*$Anchor.CapexRate
            $WCEnd = $Sales*$Anchor.WcRate
        }
        $Tax = (Interpolate-Rate $Inputs.Tax $Year)/100d
        $NetIncome = ($Ebit-$Debt*[decimal]$Inputs.Interest)*(1d-$Tax)
        $FixedEnd = $Fixed + $AllCapex + $ContentAndDeals - $Dna
        $NewCapital = $NetOperatingTax + $FixedEnd + $WCEnd
        $Investment = $NewCapital - $Capital
        $Borrowing = $LoanFraction*$Investment
        $CashToGroupOwners = $NetIncome - $Investment + $Borrowing
        $LineCash = ($NetIncome + $Dna - $AllCapex - ($WCEnd-$WC) - $ContentAndDeals + $Borrowing) * $Parent
        $Cash = $CashToGroupOwners*$Parent
        if ((Absolute ($Cash-$LineCash)) -gt 0.000001d) { throw "Period $Year cash flow fails to reconcile." }
        $Debt += $Borrowing
        $Equity += $NetIncome-$CashToGroupOwners
        if ((Absolute ($Debt+$Equity-$NewCapital)) -gt 0.000001d) { throw "Period $Year does not balance." }
        $DiscountFactor *= 1d/(1d+$Discount)
        $PV += $Cash*$DiscountFactor
        $AnnualRows += [pscustomobject]@{
            Year=$Year; Sales=$Sales; Groups=$Groups; Growth=($Sales/$LastSales-1d)
            EBIT=$Ebit; Margin=($Ebit/$Sales); Tax=$Tax; Nopat=($Ebit*(1d-$Tax))
            DnaRate=($Dna/$Sales); CapexRate=($AllCapex/$Sales); WcRate=($WCEnd/$Sales)
            Cash=$Cash; Capital=$NewCapital; Debt=$Debt; CashCapex=$OrdinaryCapex
            GrossCapex=$AllCapex; WorkingCapital=$WCEnd; Equity=$Equity
        }
        $Fixed=$FixedEnd
        $WC=$WCEnd
        $Capital=$NewCapital
        $LastPool=$PoolBalance
        $LastSales=$Sales
    }
    $Last = $AnnualRows[-1]
    $G = [decimal]$Inputs.G
    $R = [decimal]$Inputs.R
    if ($R -eq 0d) { $R=$Discount }
    $T11 = $Last.EBIT*(1d+$G)
    $Nopat = $T11*(1d-$Last.Tax)
    $RequiredInvestment = $Nopat*$G/$R
    $TnetIncome = ($T11-$Debt*[decimal]$Inputs.Interest)*(1d-$Last.Tax)
    $TerminalCash = ($TnetIncome-(1d-$LoanFraction)*$RequiredInvestment)*$Parent
    $TerminalPV = $TerminalCash*$DiscountFactor/($Discount-$G)
    $Raw = (Usd-Bn ($PV+$TerminalPV+$Excess))/$DilutedAdrBillions
    return [pscustomobject]@{
        Rows=$AnnualRows; PV=$PV; TerminalPV=$TerminalPV; TerminalCF=$TerminalCash
        Nopat=$Nopat; Investment=$RequiredInvestment; Rate=$Discount; R=$R; G=$G
        FutureBorrow=$RequiredInvestment*$LoanFraction; Raw=$Raw; Value=[math]::Max(0d,$Raw)
    }
}

$BeforeWeighted = 0d
$AfterWeighted = 0d
$OldFreezeWeighted = 0d
$NewFreezeWeighted = 0d
foreach ($Id in @('A','B','C','D')) {
    $Inputs = $AuditCases[$Id]
    $Before = Calculate-Case $Inputs $Rate $ExcessBefore
    $After = Calculate-Case $Inputs $Rate $ExcessAfter
    $NoMoatInputs = $Inputs.Clone()
    $NoMoatInputs.R = $Rate
    $NoMoat = Calculate-Case $NoMoatInputs $Rate $ExcessAfter
    $Plus = Calculate-Case $Inputs ($Rate+0.01d) $ExcessAfter
    $Minus = Calculate-Case $Inputs ($Rate-0.01d) $ExcessAfter
    $NoLoans = Calculate-Case $Inputs $Rate $ExcessAfter -NoIncrementalDebt
    $OldFreeze = Calculate-Case $Inputs $Rate $ExcessBefore -FreezeAt 2
    $NewFreeze = Calculate-Case $Inputs $Rate $ExcessAfter -FreezeAt 1
    '  P1 no-new-debt common flow {0:F6}; P10 ad share {1:P4}; R=r diagnostic {2:F6}' -f (Usd-Bn $NoLoans.Rows[0].Cash),($Before.Rows[-1].Groups[1]/$Before.Rows[-1].Sales),$NoMoat.Value
    if ([decimal]::Round($Before.Value,2) -ne $ExpectedPublished[$Id]) { throw "Published cents differ for $Id." }
    $Weight = [decimal]$Odds[$Id]
    $BeforeWeighted += $Before.Value*$Weight
    $AfterWeighted += $After.Value*$Weight
    $OldFreezeWeighted += $OldFreeze.Value*$Weight
    $NewFreezeWeighted += $NewFreeze.Value*$Weight
    $P1 = $Before.Rows[0]
    $P2 = $Before.Rows[1]
    $P10 = $Before.Rows[-1]
    'Case {0} | replication {1:F9} | corrected {2:F9} | change {3:F9} | weighted {4:F9}' -f
        $Id,$Before.Value,$After.Value,($After.Value-$Before.Value),(($After.Value-$Before.Value)*$Weight)
    '  P1 rev {0:F4}, cash capex {1:F4}, gross capex {2:P4}, owner CF {3:F4}, equity {4:F4}' -f
        (Usd-Bn $P1.Sales),(Usd-Bn $P1.CashCapex),$P1.CapexRate,(Usd-Bn $P1.Cash),(Usd-Bn $P1.Equity)
    '  P2 cash capex {0:F4}, gross capex {1:P4}; P10 growth {2:P4}, margin {3:P4}; P1-P10 incremental EBIT/revenue {4:P4}, NOPAT/capital {5:P4}' -f
        (Usd-Bn $P2.CashCapex),$P2.CapexRate,$P10.Growth,$P10.Margin,
        (($P10.EBIT-$P1.EBIT)/($P10.Sales-$P1.Sales)),(($P10.Nopat-$P1.Nopat)/($P10.Capital-$P1.Capital))
    '  P1 freeze inputs margin {0:P4}, capex {1:P4}, D&A {2:P4}, WC {3:P4}' -f $P1.Margin,$P1.CapexRate,$P1.DnaRate,$P1.WcRate
    '  Explicit PV {0:F6}, terminal PV {1:F6}, NOPAT {2:F6}, net invest {3:F6}, borrowing {4:F6}, P11 FCFE {5:F6}, g/R {6:P4}' -f
        (Usd-Bn $Before.PV),(Usd-Bn $Before.TerminalPV),(Usd-Bn $Before.Nopat),(Usd-Bn $Before.Investment),
        (Usd-Bn $Before.FutureBorrow),(Usd-Bn $Before.TerminalCF),($Before.G/$Before.R)
    '  Corrected sensitivities -100 {0:F9}, +100 {1:F9}, no new debt {2:F9}, P1 hold {3:F9}; old P2 hold {4:F9}' -f
        $Minus.Value,$Plus.Value,$NoLoans.Value,$NewFreeze.Value,$OldFreeze.Value
}

$PortfolioRecoveries = 0.25d*$ListedMark + 0.10d*$PrivateMark
$PriorClaims = $OpeningDebt + $OtherNetFinancialClaims + 5d*$UsdBillionInCny
$OldRawE = (Usd-Bn ($CashBefore + $PortfolioRecoveries - $PriorClaims))/$DilutedAdrBillions
$NewRawE = (Usd-Bn ($CashAfter + $PortfolioRecoveries - $PriorClaims))/$DilutedAdrBillions
if ($OldRawE -ge 0d -or $NewRawE -ge 0d) { throw 'The audit recovery is no longer zero.' }
'Case E claims {0:F6} and assets {1:F6} -> {2:F6}; unfloored {3:F9} -> {4:F9}; common recovery 0' -f
    (Usd-Bn $PriorClaims),(Usd-Bn ($CashBefore+$PortfolioRecoveries)),(Usd-Bn ($CashAfter+$PortfolioRecoveries)),$OldRawE,$NewRawE
'Weighted {0:F9} -> {1:F9}; signed difference {2:F9}; old P2 hold {3:F9}, corrected P1 hold {4:F9}' -f
    $BeforeWeighted,$AfterWeighted,($AfterWeighted-$BeforeWeighted),$OldFreezeWeighted,$NewFreezeWeighted

$MetaAftTax = $MetaEbit*(1d-$MetaTax/$MetaPreTax)
$MetaOld = 2d*$MetaAftTax/(Add-Decimal $MetaBaseCapital)
$MetaRevised = 2d*$MetaAftTax/((Add-Decimal $MetaBaseCapital)+(Add-Decimal $MetaFinanceLease))
'Meta comparison old {0:P6}, including finance leases {1:P6}' -f $MetaOld,$MetaRevised
