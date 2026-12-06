# Berkshire Hathaway refute-stage independent audit and corrected DCF
# Valuation date: 2026-11-14. Units: USD millions except ratios and per-share values.

$ErrorActionPreference = 'Stop'

$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }

# Rate inputs, primary-source observations available at the valuation date.
$treasury10y = [decimal]5.15 / [decimal]100
$impliedErp = [decimal]4.41 / [decimal]100
$r = $treasury10y + $impliedErp

# Independently re-entered filing facts for the TTM check: FY25 + 9M26 - 9M25.
$ttmInputs = [ordered]@{
    Revenue       = @([decimal]371444,[decimal]301130,[decimal]277212)
    NetIncome     = @([decimal]66968,[decimal]57885,[decimal]47769)
    DA            = @([decimal]13476,[decimal]10693,[decimal]9927)
    Capex         = @([decimal]20927,[decimal]16137,[decimal]14725)
    WCInvestment  = @([decimal]-2355,[decimal]-766,[decimal]-464)
    NetBorrowing  = @([decimal]3026,[decimal]-96,[decimal]452)
    Acquisitions  = @([decimal]1074,[decimal]16205,[decimal]918)
}

function Get-Ttm([decimal[]]$v) { return $v[0] + $v[1] - $v[2] }

$ttm = [ordered]@{}
foreach ($key in $ttmInputs.Keys) { $ttm[$key] = Get-Ttm $ttmInputs[$key] }
$mechanicalOwnerCash = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WCInvestment - $ttm.Acquisitions + $ttm.NetBorrowing

function Get-Fade {
    param([decimal]$P1,[decimal]$P5,[decimal]$P10,[int]$Period,[bool]$HoldP5)
    if ($Period -le 5) { return $P1 + ($P5 - $P1) * [decimal]($Period - 1) / [decimal]4 }
    if ($HoldP5) { return $P5 }
    return $P5 + ($P10 - $P5) * [decimal]($Period - 5) / [decimal]5
}

function Get-GrowthPath([decimal]$P2,[decimal]$P10) {
    [decimal[]]$path = @([decimal]0)
    foreach ($p in 2..10) { $path += $P2 + ($P10 - $P2) * [decimal]($p - 2) / [decimal]8 }
    return ,$path
}

function Get-Margins([decimal[]]$Insurance,[decimal[]]$BNSF,[decimal[]]$BHE,[decimal[]]$Manufacturing,[decimal[]]$Service,[decimal[]]$McLane,[decimal[]]$Pilot) {
    return [ordered]@{Insurance=$Insurance;BNSF=$BNSF;BHE=$BHE;Manufacturing=$Manufacturing;Service=$Service;McLane=$McLane;Pilot=$Pilot}
}

$segments = @('Insurance','BNSF','BHE','Manufacturing','Service','McLane','Pilot')
$runRateRevenue = [ordered]@{Insurance=[decimal]89740;BNSF=[decimal]27668;BHE=[decimal]31080;Manufacturing=[decimal]96004;Service=[decimal]47916;McLane=[decimal]49308;Pilot=[decimal]64580}
$runRateTotal = [decimal]406296

$commonEquity = [decimal]761368
$reportedDebt = [decimal]130783
$bhfcFunding = [decimal]18181
$otherSubsidiaryDebt = [decimal]7141
$modelFinancingDebt = $reportedDebt - $bhfcFunding
$correctedFinancingDebt = $reportedDebt - $bhfcFunding - $otherSubsidiaryDebt
$modelExcessAssets = [decimal]695527
$insuranceFloat = [decimal]178500
$investmentDtl = [decimal]48411
$regulatoryDeposits = [decimal]5500
$correctedExcessAssets = $modelExcessAssets - $insuranceFloat - $investmentDtl - $regulatoryDeposits
$shares = [decimal]2124519594
$nciRate = [decimal]0.004
$taxRate = [decimal]0.22
$fixedAssets0 = [decimal]39534 + [decimal]187746 + [decimal]19063
$loans0 = [decimal]30700
$interestRates = @([decimal]0.042,[decimal]0.044,[decimal]0.046,[decimal]0.048,[decimal]0.050,[decimal]0.050,[decimal]0.050,[decimal]0.050,[decimal]0.050,[decimal]0.050)

# The after-tax acquisition-accounting charge is omitted from segment profit.
# P1-P4 scale the Q3 annualized $444m charge by Berkshire's filed total-intangible
# amortization schedule (2027 $1.6bn; 2028 $1.4bn; 2029 $1.4bn; 2030 $1.3bn,
# versus 2026 $1.7bn). Later periods are a labeled straight-line run-off judgment.
$acqAccountingAfterTax = @(
    [decimal]418,[decimal]366,[decimal]366,[decimal]340,[decimal]290,
    [decimal]240,[decimal]190,[decimal]140,[decimal]90,[decimal]40
)

$outcomes = @(
    [pscustomobject]@{
        ID='W1';Name='Deployment engine';Probability=[decimal]0.25;TerminalG=[decimal]0.035
        P1=[ordered]@{Insurance=[decimal]92500;BNSF=[decimal]28500;BHE=[decimal]32000;Manufacturing=[decimal]101000;Service=[decimal]49500;McLane=[decimal]50000;Pilot=[decimal]63000}
        Growth=[ordered]@{Insurance=(Get-GrowthPath .045 .035);BNSF=(Get-GrowthPath .045 .035);BHE=(Get-GrowthPath .060 .035);Manufacturing=(Get-GrowthPath .070 .035);Service=(Get-GrowthPath .060 .035);McLane=(Get-GrowthPath .025 .035);Pilot=(Get-GrowthPath .030 .035)}
        Margins=(Get-Margins @(.090,.085,.080) @(.365,.365,.360) @(.225,.220,.205) @(.180,.185,.180) @(.100,.105,.100) @(.014,.015,.015) @(.012,.013,.012))
        Capex=@([decimal]0.060,[decimal]0.063,[decimal]0.060);DA=@([decimal]0.0365,[decimal]0.036,[decimal]0.036);WC=@([decimal]-0.05,[decimal]-0.05,[decimal]-0.05);LoanGrowth=@([decimal]0.060,[decimal]0.050,[decimal]0.035);TaxCredit=@([decimal]2500,[decimal]1500,[decimal]0)
        Special=@([decimal]-1900,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0);TerminalSpecial=[decimal]0
    },
    [pscustomobject]@{
        ID='W2';Name='Disciplined continuity';Probability=[decimal]0.50;TerminalG=[decimal]0.030
        P1=[ordered]@{Insurance=[decimal]91000;BNSF=[decimal]28000;BHE=[decimal]31800;Manufacturing=[decimal]99000;Service=[decimal]48800;McLane=[decimal]49300;Pilot=[decimal]61000}
        Growth=[ordered]@{Insurance=(Get-GrowthPath .030 .030);BNSF=(Get-GrowthPath .038 .030);BHE=(Get-GrowthPath .045 .030);Manufacturing=(Get-GrowthPath .042 .030);Service=(Get-GrowthPath .040 .030);McLane=(Get-GrowthPath .020 .030);Pilot=(Get-GrowthPath .025 .030)}
        Margins=(Get-Margins @(.075,.070,.065) @(.355,.350,.345) @(.215,.205,.190) @(.170,.170,.165) @(.095,.095,.090) @(.013,.013,.013) @(.010,.010,.010))
        Capex=@([decimal]0.0575,[decimal]0.060,[decimal]0.058);DA=@([decimal]0.0365,[decimal]0.0355,[decimal]0.035);WC=@([decimal]0,[decimal]0,[decimal]0);LoanGrowth=@([decimal]0.040,[decimal]0.035,[decimal]0.030);TaxCredit=@([decimal]2500,[decimal]1200,[decimal]0)
        Special=@([decimal]-1900,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0);TerminalSpecial=[decimal]0
    },
    [pscustomobject]@{
        ID='W3';Name='Capital drag';Probability=[decimal]0.18;TerminalG=[decimal]0.020
        P1=[ordered]@{Insurance=[decimal]89000;BNSF=[decimal]27000;BHE=[decimal]31300;Manufacturing=[decimal]95000;Service=[decimal]47500;McLane=[decimal]48000;Pilot=[decimal]60000}
        Growth=[ordered]@{Insurance=(Get-GrowthPath .015 .020);BNSF=(Get-GrowthPath .025 .020);BHE=(Get-GrowthPath .030 .020);Manufacturing=(Get-GrowthPath .015 .020);Service=(Get-GrowthPath .020 .020);McLane=(Get-GrowthPath .010 .020);Pilot=(Get-GrowthPath .015 .020)}
        Margins=(Get-Margins @(.040,.030,.030) @(.330,.320,.310) @(.180,.160,.150) @(.140,.140,.140) @(.085,.080,.080) @(.012,.011,.011) @(.007,.006,.006))
        Capex=@([decimal]0.053,[decimal]0.052,[decimal]0.050);DA=@([decimal]0.037,[decimal]0.034,[decimal]0.033);WC=@([decimal]0.05,[decimal]0.05,[decimal]0.05);LoanGrowth=@([decimal]0.010,[decimal]0.010,[decimal]0.020);TaxCredit=@([decimal]2000,[decimal]800,[decimal]0)
        Special=@([decimal]-1900,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0);TerminalSpecial=[decimal]0
    },
    [pscustomobject]@{
        ID='W4';Name='Liability fracture';Probability=[decimal]0.07;TerminalG=[decimal]0.015
        P1=[ordered]@{Insurance=[decimal]87000;BNSF=[decimal]27000;BHE=[decimal]30000;Manufacturing=[decimal]94000;Service=[decimal]47000;McLane=[decimal]48000;Pilot=[decimal]60000}
        Growth=[ordered]@{Insurance=@([decimal]0,[decimal]-0.02,[decimal]0,[decimal]0.01,[decimal]0.02,[decimal]0.02,[decimal]0.018,[decimal]0.016,[decimal]0.015,[decimal]0.015);BNSF=(Get-GrowthPath .010 .015);BHE=@([decimal]0,[decimal]-0.02,[decimal]0,[decimal]0.01,[decimal]0.02,[decimal]0.02,[decimal]0.018,[decimal]0.016,[decimal]0.015,[decimal]0.015);Manufacturing=(Get-GrowthPath .005 .015);Service=(Get-GrowthPath .010 .015);McLane=(Get-GrowthPath .005 .015);Pilot=(Get-GrowthPath .005 .015)}
        Margins=(Get-Margins @(-.100,-.020,.010) @(.320,.300,.300) @(.080,.100,.120) @(.130,.120,.130) @(.080,.075,.075) @(.010,.009,.010) @(.005,.004,.005))
        Capex=@([decimal]0.060,[decimal]0.055,[decimal]0.050);DA=@([decimal]0.038,[decimal]0.035,[decimal]0.034);WC=@([decimal]0.15,[decimal]0.10,[decimal]0.05);LoanGrowth=@([decimal]-0.020,[decimal]0,[decimal]0.015);TaxCredit=@([decimal]1000,[decimal]300,[decimal]0)
        Special=@([decimal]7215,[decimal]7000,[decimal]5000,[decimal]3000,[decimal]1500,[decimal]500,[decimal]500,[decimal]500,[decimal]500,[decimal]500);TerminalSpecial=[decimal]500
    }
)

function New-AuditSchedule {
    param(
        $Config,
        [decimal]$ExcessAssets,
        [decimal]$FinancingDebt,
        [bool]$RemoveWashingtonGrossProceeds,
        [bool]$IncludeAcquisitionAccounting,
        [bool]$HoldP5,
        [bool]$UseBorrowing,
        [bool]$CapW1Manufacturing
    )
    $investedCapital = $commonEquity + $FinancingDebt - $ExcessAssets
    $debtShare = $FinancingDebt / $investedCapital
    $otherOperatingCapital = $investedCapital - $fixedAssets0 - $loans0 + $bhfcFunding
    $fixedAssets = $fixedAssets0
    $loans = $loans0
    $funding = $bhfcFunding
    $openingDebt = $FinancingDebt
    $priorRevenue = $runRateTotal
    $revenue = [ordered]@{}
    foreach ($s in $segments) { $revenue[$s] = [decimal]0 }
    $rows = @()

    foreach ($p in 1..10) {
        foreach ($s in $segments) {
            if ($p -eq 1) { $revenue[$s] = [decimal]$Config.P1[$s] }
            else {
                $growth = if ($HoldP5 -and $p -gt 5) { [decimal]$Config.Growth[$s][4] } else { [decimal]$Config.Growth[$s][$p-1] }
                $revenue[$s] *= ([decimal]1 + $growth)
            }
        }
        $totalRevenue = [decimal]0
        $ebit = [decimal]0
        foreach ($s in $segments) {
            $m = $Config.Margins[$s]
            $margin = Get-Fade $m[0] $m[1] $m[2] $p $HoldP5
            if ($CapW1Manufacturing -and $Config.ID -eq 'W1' -and $s -eq 'Manufacturing') { $margin = [decimal]0.164 }
            $totalRevenue += $revenue[$s]
            $ebit += $revenue[$s] * $margin
        }
        $capexRatio = Get-Fade $Config.Capex[0] $Config.Capex[1] $Config.Capex[2] $p $HoldP5
        $daRatio = Get-Fade $Config.DA[0] $Config.DA[1] $Config.DA[2] $p $HoldP5
        $wcCoeff = Get-Fade $Config.WC[0] $Config.WC[1] $Config.WC[2] $p $HoldP5
        $loanGrowth = Get-Fade $Config.LoanGrowth[0] $Config.LoanGrowth[1] $Config.LoanGrowth[2] $p $HoldP5
        $taxCredit = Get-Fade $Config.TaxCredit[0] $Config.TaxCredit[1] $Config.TaxCredit[2] $p $HoldP5
        $interest = $openingDebt * $interestRates[$p-1]
        $pretax = $ebit - $interest
        $tax = $pretax * $taxRate - $taxCredit
        if ($tax -lt [decimal]0) { $tax = [decimal]0 }
        $preNci = $pretax - $tax
        $nci = if ($preNci -gt [decimal]0) { $preNci * $nciRate } else { [decimal]0 }
        $acqExpense = if ($IncludeAcquisitionAccounting) { $acqAccountingAfterTax[$p-1] } else { [decimal]0 }
        $netIncome = $preNci - $nci - $acqExpense
        $da = $totalRevenue * $daRatio
        $capex = $totalRevenue * $capexRatio
        $wc = ($totalRevenue - $priorRevenue) * $wcCoeff
        $endingLoans = $loans * ([decimal]1 + $loanGrowth)
        $endingFunding = $funding * ([decimal]1 + $loanGrowth)
        $assetFundingReinvestment = ($endingLoans - $loans) - ($endingFunding - $funding)
        $special = [decimal]$Config.Special[$p-1]
        if ($RemoveWashingtonGrossProceeds -and $p -eq 1) { $special += [decimal]1900 }
        $otherReinvestment = $assetFundingReinvestment + $special
        $netInvestment = $capex - $da + $wc + $otherReinvestment
        $netBorrowing = if ($UseBorrowing) { $debtShare * $netInvestment } else { [decimal]0 }
        $ownerCash = $netIncome + $da - $capex - $wc - $otherReinvestment + $netBorrowing
        $fixedAssets += $capex - $da
        $otherOperatingCapital += $wc + $special
        $loans = $endingLoans
        $funding = $endingFunding
        $investedCapital += $netInvestment
        $endingDebt = $openingDebt + $netBorrowing
        $operatingEquity = $investedCapital - $endingDebt
        $nopat = $ebit * ([decimal]1 - $taxRate) + $taxCredit - $acqExpense
        $balanceCheck = ($fixedAssets + $loans - $funding + $otherOperatingCapital) - $investedCapital
        $financingCheck = ($endingDebt + $operatingEquity) - $investedCapital
        $rows += [pscustomobject]@{Period=$p;EndDate=(Get-Date '2026-11-14').AddYears($p).ToString('yyyy-MM-dd');Revenue=$totalRevenue;EBIT=$ebit;Interest=$interest;Tax=$tax;NetIncome=$netIncome;DA=$da;Capex=$capex;WC=$wc;OtherReinvestment=$otherReinvestment;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;InvestedCapital=$investedCapital;Debt=$endingDebt;OperatingEquity=$operatingEquity;NOPAT=$nopat;BalanceCheck=$balanceCheck;FinancingCheck=$financingCheck;AcquisitionAccounting=$acqExpense}
        $priorRevenue = $totalRevenue
        $openingDebt = $endingDebt
    }

    $terminalRevenue = [decimal]0
    $terminalEbit = [decimal]0
    foreach ($s in $segments) {
        $growth = if ($HoldP5) { [decimal]$Config.Growth[$s][4] } else { [decimal]$Config.TerminalG }
        $tr = $revenue[$s] * ([decimal]1 + $growth)
        $m = $Config.Margins[$s]
        $margin = if ($HoldP5) { [decimal]$m[1] } else { [decimal]$m[2] }
        if ($CapW1Manufacturing -and $Config.ID -eq 'W1' -and $s -eq 'Manufacturing') { $margin = [decimal]0.164 }
        $terminalRevenue += $tr
        $terminalEbit += $tr * $margin
    }
    $terminalGrowth = $terminalRevenue / $rows[-1].Revenue - [decimal]1
    $tCapexRatio = if ($HoldP5) { [decimal]$Config.Capex[1] } else { [decimal]$Config.Capex[2] }
    $tDaRatio = if ($HoldP5) { [decimal]$Config.DA[1] } else { [decimal]$Config.DA[2] }
    $tWcCoeff = if ($HoldP5) { [decimal]$Config.WC[1] } else { [decimal]$Config.WC[2] }
    $tLoanGrowth = if ($HoldP5) { [decimal]$Config.LoanGrowth[1] } else { [decimal]$Config.TerminalG }
    $tInterest = $openingDebt * $interestRates[-1]
    $tPretax = $terminalEbit - $tInterest
    $tTax = $tPretax * $taxRate
    if ($tTax -lt [decimal]0) { $tTax = [decimal]0 }
    $tPreNci = $tPretax - $tTax
    $tNci = if ($tPreNci -gt [decimal]0) { $tPreNci * $nciRate } else { [decimal]0 }
    $tNetIncome = $tPreNci - $tNci
    $tDa = $terminalRevenue * $tDaRatio
    $tCapex = $terminalRevenue * $tCapexRatio
    $tWc = ($terminalRevenue - $rows[-1].Revenue) * $tWcCoeff
    $tEndingLoans = $loans * ([decimal]1 + $tLoanGrowth)
    $tEndingFunding = $funding * ([decimal]1 + $tLoanGrowth)
    $tOther = ($tEndingLoans - $loans) - ($tEndingFunding - $funding) + [decimal]$Config.TerminalSpecial
    $tNetInvestment = $tCapex - $tDa + $tWc + $tOther
    $tNetBorrowing = if ($UseBorrowing) { $debtShare * $tNetInvestment } else { [decimal]0 }
    $tOwnerCash = $tNetIncome + $tDa - $tCapex - $tWc - $tOther + $tNetBorrowing
    $tNopat = $terminalEbit * ([decimal]1 - $taxRate)
    $tInvestedCapital = $investedCapital + $tNetInvestment
    $tReinvestmentRate = $tNetInvestment / $tNopat
    $tImpliedRonc = if ($tReinvestmentRate -ne [decimal]0) { $terminalGrowth / $tReinvestmentRate } else { [decimal]0 }
    $tBsDenominator = $tInvestedCapital - $rows[-1].InvestedCapital
    $tBsRonc = if ($tBsDenominator -ne [decimal]0) { ($tNopat - $rows[-1].NOPAT) / $tBsDenominator } else { [decimal]0 }
    $terminal = [pscustomobject]@{Revenue=$terminalRevenue;Growth=$terminalGrowth;EBIT=$terminalEbit;Interest=$tInterest;Tax=$tTax;NetIncome=$tNetIncome;DA=$tDa;Capex=$tCapex;WC=$tWc;OtherReinvestment=$tOther;NetInvestment=$tNetInvestment;NetBorrowing=$tNetBorrowing;OwnerCash=$tOwnerCash;NOPAT=$tNopat;InvestedCapital=$tInvestedCapital;ReinvestmentRate=$tReinvestmentRate;ImpliedRONC=$tImpliedRonc;BalanceSheetRONC=$tBsRonc}
    return [pscustomobject]@{Config=$Config;Rows=$rows;Terminal=$terminal;ExcessAssets=$ExcessAssets;FinancingDebt=$FinancingDebt;InvestedCapital0=($commonEquity+$FinancingDebt-$ExcessAssets);DebtShare=$debtShare}
}

function Get-AuditValue($Schedule,[decimal]$Rate) {
    $factor = [decimal]1
    $pvExplicit = [decimal]0
    foreach ($row in $Schedule.Rows) { $factor *= ([decimal]1 + $Rate); $pvExplicit += $row.OwnerCash / $factor }
    $terminalValue = $Schedule.Terminal.OwnerCash / ($Rate - $Schedule.Terminal.Growth)
    $pvTerminal = $terminalValue / $factor
    $equityValue = $pvExplicit + $pvTerminal + $Schedule.ExcessAssets
    if ($equityValue -lt [decimal]0) { $equityValue = [decimal]0 }
    return [pscustomobject]@{PVExplicit=$pvExplicit;PVTerminal=$pvTerminal;TerminalValue=$terminalValue;EquityValue=$equityValue;PerShare=($equityValue*[decimal]1000000/$shares)}
}

function Get-CaseResults {
    param([string]$Name,[decimal]$ExcessAssets,[decimal]$FinancingDebt,[bool]$RemoveSale,[bool]$IncludeAcq,[bool]$CapW1Manufacturing)
    $result = @()
    foreach ($o in $outcomes) {
        $schedule = New-AuditSchedule $o $ExcessAssets $FinancingDebt $RemoveSale $IncludeAcq $false $true $CapW1Manufacturing
        $value = Get-AuditValue $schedule $r
        $noBorrowSchedule = New-AuditSchedule $o $ExcessAssets $FinancingDebt $RemoveSale $IncludeAcq $false $false $CapW1Manufacturing
        $noBorrowValue = Get-AuditValue $noBorrowSchedule $r
        $noFadeSchedule = New-AuditSchedule $o $ExcessAssets $FinancingDebt $RemoveSale $IncludeAcq $true $true $CapW1Manufacturing
        $noFadeValue = Get-AuditValue $noFadeSchedule $r
        $result += [pscustomobject]@{Case=$Name;Outcome=$o;Schedule=$schedule;Value=$value;NoBorrowValue=$noBorrowValue;NoFadeValue=$noFadeValue;Minus100=(Get-AuditValue $schedule ($r-[decimal]0.01));Plus100=(Get-AuditValue $schedule ($r+[decimal]0.01))}
    }
    return ,$result
}

$case0 = Get-CaseResults 'Original recomputation' $modelExcessAssets $modelFinancingDebt $false $false $false
$case1 = Get-CaseResults 'R1 net portfolio liabilities' $correctedExcessAssets $modelFinancingDebt $false $false $false
$case2 = Get-CaseResults 'R2 remove gross sale proceeds' $correctedExcessAssets $modelFinancingDebt $true $false $false
$case3 = Get-CaseResults 'R3 restore acquisition accounting' $correctedExcessAssets $modelFinancingDebt $true $true $false
$case4 = Get-CaseResults 'R4 remove double-counted debt' $correctedExcessAssets $correctedFinancingDebt $true $true $false
$w1MarginSensitivity = Get-CaseResults 'W1 manufacturing 16.4%' $modelExcessAssets $modelFinancingDebt $false $false $true

function Get-Weighted($case,[string]$property) {
    $sum = [decimal]0
    foreach ($item in $case) { $sum += [decimal]$item.Outcome.Probability * [decimal]$item.$property.PerShare }
    return $sum
}

"Known decimal test: 2 + 3 = $known"
"Rate: $treasury10y + $impliedErp = $r"
"Probability total: $(($outcomes | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum)"
"TTM and mechanical bridge"
[pscustomobject]@{Revenue=$ttm.Revenue;NetIncome=$ttm.NetIncome;DA=$ttm.DA;Capex=$ttm.Capex;WCInvestment=$ttm.WCInvestment;NetBorrowing=$ttm.NetBorrowing;Acquisitions=$ttm.Acquisitions;MechanicalOwnerCash=$mechanicalOwnerCash} | Format-List
"Asset and financing corrections"
[pscustomobject]@{ModelExcessAssets=$modelExcessAssets;LessFloat=$insuranceFloat;LessInvestmentDTL=$investmentDtl;LessRegulatoryDeposits=$regulatoryDeposits;CorrectedExcessAssets=$correctedExcessAssets;ModelFinancingDebt=$modelFinancingDebt;CorrectedFinancingDebt=$correctedFinancingDebt;ModelIC=($commonEquity+$modelFinancingDebt-$modelExcessAssets);R1IC=($commonEquity+$modelFinancingDebt-$correctedExcessAssets);CorrectedIC=($commonEquity+$correctedFinancingDebt-$correctedExcessAssets);ModelL=($modelFinancingDebt/($commonEquity+$modelFinancingDebt-$modelExcessAssets));R1L=($modelFinancingDebt/($commonEquity+$modelFinancingDebt-$correctedExcessAssets));CorrectedL=($correctedFinancingDebt/($commonEquity+$correctedFinancingDebt-$correctedExcessAssets))} | Format-List

foreach ($case in @($case0,$case1,$case2,$case3,$case4)) {
    "Case: $($case[0].Case)"
    $case | ForEach-Object { [pscustomobject]@{ID=$_.Outcome.ID;Probability=$_.Outcome.Probability;PerShare=$_.Value.PerShare;PVExplicit=$_.Value.PVExplicit;PVTerminal=$_.Value.PVTerminal;NoBorrow=$_.NoBorrowValue.PerShare;NoFade=$_.NoFadeValue.PerShare;Minus100=$_.Minus100.PerShare;Plus100=$_.Plus100.PerShare;MaxBalanceCheck=(($_.Schedule.Rows | ForEach-Object {[math]::Abs([double]$_.BalanceCheck)} | Measure-Object -Maximum).Maximum);MaxFinancingCheck=(($_.Schedule.Rows | ForEach-Object {[math]::Abs([double]$_.FinancingCheck)} | Measure-Object -Maximum).Maximum)} } | Format-Table -AutoSize
    "Weighted per share: $(Get-Weighted $case 'Value')"
}

"Incremental finding effects in application order"
foreach ($i in 0..3) {
    $before = @($case0,$case1,$case2,$case3)[$i]
    $after = @($case1,$case2,$case3,$case4)[$i]
    "Finding R$($i+1)"
    foreach ($j in 0..3) { "$($before[$j].Outcome.ID): $($after[$j].Value.PerShare - $before[$j].Value.PerShare)" }
    "Weighted: $((Get-Weighted $after 'Value') - (Get-Weighted $before 'Value'))"
}

"Non-applied W1 manufacturing-margin sensitivity versus original"
$w1Base = ($case0 | Where-Object {$_.Outcome.ID -eq 'W1'}).Value.PerShare
$w1Sens = ($w1MarginSensitivity | Where-Object {$_.Outcome.ID -eq 'W1'}).Value.PerShare
"W1 effect: $($w1Sens-$w1Base)"
"Weighted effect: $(($w1Sens-$w1Base)*[decimal]0.25)"

"Corrected schedules"
foreach ($item in $case4) {
    "$($item.Outcome.ID) $($item.Outcome.Name)"
    $item.Schedule.Rows | Select-Object Period,EndDate,Revenue,EBIT,Interest,Tax,NetIncome,DA,Capex,WC,OtherReinvestment,NetBorrowing,OwnerCash,InvestedCapital,Debt,OperatingEquity,AcquisitionAccounting | Format-Table -AutoSize
    "Terminal"
    $item.Schedule.Terminal | Format-List
    "Value"
    $item.Value | Format-List
}
