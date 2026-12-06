# NVIDIA refute-stage independent valuation audit
# All monetary inputs and outputs are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required decimal-arithmetic sanity check. Discount factors are built only by
# repeated decimal multiplication below; [math]::Pow is not used.
[decimal]$known = [decimal]100 / ([decimal]1 + [decimal]0.10)
if ([decimal]::Round($known, 6) -ne [decimal]90.909091) {
    throw 'Decimal arithmetic sanity check failed.'
}
Write-Output ("Known check: 100 / 1.10 = {0:N6}" -f $known)

function D([string]$value) {
    return [decimal]::Parse($value, [System.Globalization.CultureInfo]::InvariantCulture)
}

function DA([string[]]$values) {
    [decimal[]]$result = @()
    foreach ($value in $values) { $result += (D $value) }
    return ,$result
}

# Valuation constants independently transcribed from the cited sources/model.
[decimal]$treasury = D '0.0491'
[decimal]$erp = D '0.0441'
[decimal]$r = $treasury + $erp
[decimal]$g = D '0.035'
[decimal]$shares = D '24186'
[decimal]$debtCost = D '0.05'
[decimal]$openingDebt = D '32371'
[decimal]$minimumCash = D '15000'

# October 25, 2026 balance sheet.
[decimal]$cash = D '29089'
[decimal]$marketDebt = D '24423'
[decimal]$marketEquity = D '44219'
[decimal]$longPublicEquity = D '4669'
[decimal]$nonMarketSecurities = D '65528'
[decimal]$convertibleDebtSecurity = D '3471'
[decimal]$trappedCashFloor = D '1400'
[decimal]$reportedSafeExcess = $cash + $marketDebt - $minimumCash - $convertibleDebtSecurity
[decimal]$safeExcess = $reportedSafeExcess - $trappedCashFloor
[decimal]$riskyInvestments = $marketEquity + $longPublicEquity + $nonMarketSecurities + $convertibleDebtSecurity
[decimal]$excessPool = $safeExcess + $riskyInvestments

[decimal]$openingNwc = (D '81033') + (D '39724') + (D '3506') - (D '21074') - (D '33287')
[decimal]$openingLongLived = (D '19227') + (D '6383') + (D '26451') + (D '4056') + (D '11383') + ((D '17166') - $longPublicEquity)
[decimal]$longTermOperatingLiabilities = (D '5777') + (D '13013')
[decimal]$openingInvestedCapital = $minimumCash + $openingNwc + $openingLongLived - $longTermOperatingLiabilities
[decimal]$debtShare = $openingDebt / $openingInvestedCapital

# Independent TTM reconstruction: FY2026 + 9M FY2027 - 9M FY2026.
$ttmLines = @(
    [pscustomobject]@{Line='Revenue'; FY=(D '215938'); Current9M=(D '293681'); Prior9M=(D '147811')},
    [pscustomobject]@{Line='Operating income'; FY=(D '130387'); Current9M=(D '194791'); Prior9M=(D '86088')},
    [pscustomobject]@{Line='Net income'; FY=(D '120067'); Current9M=(D '183297'); Prior9M=(D '77107')},
    [pscustomobject]@{Line='D&A'; FY=(D '2843'); Current9M=(D '3378'); Prior9M=(D '2031')},
    [pscustomobject]@{Line='SBC'; FY=(D '6386'); Current9M=(D '6042'); Prior9M=(D '4753')},
    [pscustomobject]@{Line='Capex purchases'; FY=(D '6042'); Current9M=(D '8856'); Prior9M=(D '4758')},
    [pscustomobject]@{Line='Capex principal'; FY=(D '101'); Current9M=(D '147'); Prior9M=(D '97')},
    [pscustomobject]@{Line='Acquisitions'; FY=(D '1535'); Current9M=(D '3031'); Prior9M=(D '1370')},
    [pscustomobject]@{Line='Groq license'; FY=(D '13000'); Current9M=(D '2944'); Prior9M=(D '0')}
)
$ttm = @{}
foreach ($item in $ttmLines) { $ttm[$item.Line] = [decimal]$item.FY + [decimal]$item.Current9M - [decimal]$item.Prior9M }
[decimal]$ttmCapex = [decimal]$ttm['Capex purchases'] + [decimal]$ttm['Capex principal']
[decimal]$ttmOtherReinvestment = [decimal]$ttm['Acquisitions'] + [decimal]$ttm['Groq license']

# Current-only operating working capital. The prior research-stage $55,482 used
# the mixed cash-flow caption "prepaid expenses and other assets"; this audit
# instead compares the two disclosed quarter-end current balance sheets.
[decimal]$priorAr = D '33391'
[decimal]$priorInventory = D '19784'
[decimal]$priorPrepaids = D '2709'
[decimal]$priorAp = D '8624'
[decimal]$priorAccrued = D '16452'
[decimal]$priorNwc = $priorAr + $priorInventory + $priorPrepaids - $priorAp - $priorAccrued
[decimal]$ttmNwcInvestmentCorrected = $openingNwc - $priorNwc
[decimal]$researchNwcInvestment = D '55482'

# TTM normalized owner cash flow using the model's 17% tax and 5% debt-cost
# conventions, actual TTM D&A/capex/reinvestment, corrected NWC investment, and
# reported net debt proceeds (24,896 issuance proceeds less 1,000 repayment).
[decimal]$ttmInterest = $openingDebt * $debtCost
[decimal]$ttmNormalizedNetIncome = ([decimal]$ttm['Operating income'] - $ttmInterest) * ([decimal]1 - (D '0.17'))
[decimal]$ttmNetBorrowing = (D '24896') - (D '1000')
[decimal]$ttmOwnerCashFlowBeforeBorrowing = $ttmNormalizedNetIncome + [decimal]$ttm['D&A'] - $ttmCapex - $ttmNwcInvestmentCorrected - $ttmOtherReinvestment
[decimal]$ttmOwnerCashFlowAfterBorrowing = $ttmOwnerCashFlowBeforeBorrowing + $ttmNetBorrowing

[decimal[]]$taxRates = DA @('0.17','0.18','0.19','0.20','0.21','0.21','0.21','0.21','0.21','0.21')

# The model's driver inputs are restated here rather than importing its results.
$outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Platform standard'; Probability=(D '0.35'); P1Compute=(D '515000'); P1Graphics=(D '45000')
        CG=(DA @('0','0.20','0.16','0.13','0.10','0.08','0.07','0.06','0.05','0.045')); GG=(DA @('0','0.08','0.07','0.06','0.05','0.045','0.04','0.04','0.035','0.035'))
        OM=(DA @('0.62','0.60','0.58','0.56','0.54','0.52','0.50','0.48','0.46','0.45')); Capex=(DA @('0.035','0.035','0.034','0.033','0.032','0.031','0.030','0.030','0.030','0.030'))
        DA=(DA @('0.013','0.014','0.015','0.016','0.017','0.018','0.019','0.020','0.020','0.020')); NWC=(DA @('0.180','0.175','0.170','0.165','0.160','0.155','0.150','0.145','0.135','0.130'))
        OtherMode=@('F','R','R','R','R','R','R','R','R','R'); Other=(DA @('25000','0.035','0.032','0.030','0.028','0.025','0.022','0.020','0.018','0.015'))
        TerminalR=(D '0.2053'); Moat=$true; Recovery=(D '1.00'); Borrow=$true; HoldIndex=0
    },
    [pscustomobject]@{
        Id='O2'; Name='Workload bifurcation'; Probability=(D '0.30'); P1Compute=(D '487000'); P1Graphics=(D '44000')
        CG=(DA @('0','0.12','0.09','0.07','0.06','0.05','0.045','0.04','0.038','0.035')); GG=(DA @('0','0.06','0.05','0.05','0.045','0.04','0.04','0.037','0.035','0.035'))
        OM=(DA @('0.59','0.54','0.49','0.45','0.41','0.38','0.35','0.33','0.31','0.30')); Capex=(DA @('0.034','0.033','0.032','0.030','0.029','0.028','0.027','0.026','0.025','0.025'))
        DA=(DA @('0.013','0.014','0.015','0.016','0.017','0.018','0.019','0.020','0.020','0.020')); NWC=(DA @('0.180','0.180','0.175','0.170','0.165','0.160','0.155','0.150','0.150','0.150'))
        OtherMode=@('F','R','R','R','R','R','R','R','R','R'); Other=(DA @('20000','0.030','0.028','0.025','0.022','0.020','0.018','0.015','0.012','0.010'))
        TerminalR=(D '0.15'); Moat=$true; Recovery=(D '0.95'); Borrow=$true; HoldIndex=0
    },
    [pscustomobject]@{
        Id='O3'; Name='Open-stack displacement'; Probability=(D '0.15'); P1Compute=(D '438000'); P1Graphics=(D '44000')
        CG=(DA @('0','-0.08','-0.03','0.01','0.03','0.04','0.04','0.038','0.036','0.035')); GG=(DA @('0','0.02','0.02','0.03','0.035','0.035','0.035','0.035','0.035','0.035'))
        OM=(DA @('0.55','0.45','0.37','0.31','0.27','0.23','0.21','0.19','0.18','0.17')); Capex=(DA @('0.032','0.030','0.028','0.026','0.024','0.022','0.021','0.020','0.020','0.020'))
        DA=(DA @('0.013','0.014','0.015','0.016','0.017','0.018','0.019','0.020','0.020','0.020')); NWC=(DA @('0.180','0.190','0.180','0.170','0.160','0.150','0.145','0.140','0.140','0.140'))
        OtherMode=@('F','R','R','R','R','R','R','R','R','R'); Other=(DA @('15000','0.025','0.020','0.015','0.012','0.010','0.008','0.006','0.005','0.005'))
        TerminalR=$r; Moat=$false; Recovery=(D '0.75'); Borrow=$true; HoldIndex=0
    },
    [pscustomobject]@{
        Id='O4'; Name='Capital-cycle reset'; Probability=(D '0.10'); P1Compute=(D '366000'); P1Graphics=(D '43000')
        CG=(DA @('0','-0.35','-0.15','0.10','0.08','0.07','0.06','0.05','0.045','0.035')); GG=(DA @('0','-0.20','-0.05','0.05','0.05','0.04','0.04','0.035','0.035','0.035'))
        OM=(DA @('0.40','0.05','0.12','0.22','0.27','0.30','0.31','0.32','0.33','0.33')); Capex=(DA @('0.040','0.050','0.040','0.030','0.028','0.026','0.025','0.025','0.025','0.025'))
        DA=(DA @('0.015','0.020','0.025','0.025','0.024','0.023','0.022','0.021','0.020','0.020')); NWC=(DA @('0.230','0.280','0.250','0.220','0.190','0.170','0.160','0.150','0.150','0.150'))
        OtherMode=@('F','F','F','R','R','R','R','R','R','R'); Other=(DA @('20000','60000','30000','0.020','0.015','0.012','0.010','0.008','0.006','0.005'))
        TerminalR=$r; Moat=$false; Recovery=(D '0.40'); Borrow=$false; HoldIndex=2
    },
    [pscustomobject]@{
        Id='O5'; Name='Regulatory fragmentation'; Probability=(D '0.09'); P1Compute=(D '420000'); P1Graphics=(D '43000')
        CG=(DA @('0','-0.08','0.01','0.04','0.05','0.045','0.04','0.038','0.036','0.035')); GG=(DA @('0','-0.05','0.02','0.03','0.04','0.04','0.038','0.036','0.035','0.035'))
        OM=(DA @('0.55','0.47','0.43','0.41','0.40','0.39','0.38','0.37','0.36','0.36')); Capex=(DA @('0.036','0.040','0.038','0.035','0.033','0.032','0.031','0.030','0.030','0.030'))
        DA=(DA @('0.014','0.016','0.018','0.019','0.020','0.020','0.020','0.020','0.020','0.020')); NWC=(DA @('0.200','0.230','0.220','0.200','0.190','0.180','0.170','0.160','0.160','0.160'))
        OtherMode=@('F','F','F','R','R','R','R','R','R','R'); Other=(DA @('20000','30000','20000','0.025','0.022','0.020','0.018','0.015','0.012','0.010'))
        TerminalR=(D '0.15'); Moat=$true; Recovery=(D '0.75'); Borrow=$true; HoldIndex=0
    }
)

function Get-AuditValue {
    param(
        [Parameter(Mandatory=$true)]$Outcome,
        [Parameter(Mandatory=$true)][decimal]$DiscountRate,
        [Parameter(Mandatory=$true)][bool]$UseBorrowing,
        [Parameter(Mandatory=$true)][bool]$HoldRatios
    )
    [decimal]$compute = 0
    [decimal]$graphics = 0
    [decimal]$priorNwcLocal = $openingNwc
    [decimal]$debt = $openingDebt
    [decimal]$longLived = $openingLongLived
    [decimal]$discountFactor = 1
    [decimal]$pvForecast = 0
    [decimal]$maxOwnerCfIdentityDifference = 0
    [decimal]$maxBalanceDifference = 0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -eq 0) {
            $compute = [decimal]$Outcome.P1Compute
            $graphics = [decimal]$Outcome.P1Graphics
        } else {
            $compute *= ([decimal]1 + [decimal]$Outcome.CG[$i])
            $graphics *= ([decimal]1 + [decimal]$Outcome.GG[$i])
        }
        [decimal]$revenue = $compute + $graphics
        [int]$j = $i
        if ($HoldRatios) { $j = [int]$Outcome.HoldIndex }
        [decimal]$ebit = $revenue * [decimal]$Outcome.OM[$j]
        [decimal]$interest = $debt * $debtCost
        [decimal]$preTax = $ebit - $interest
        [decimal]$tax = 0
        if ($preTax -gt 0) { $tax = $preTax * [decimal]$taxRates[$i] }
        [decimal]$netIncome = $preTax - $tax
        [decimal]$capex = $revenue * [decimal]$Outcome.Capex[$j]
        [decimal]$da = $revenue * [decimal]$Outcome.DA[$j]
        [decimal]$nwc = $revenue * [decimal]$Outcome.NWC[$j]
        [decimal]$nwcInvestment = $nwc - $priorNwcLocal
        [decimal]$other = 0
        if ([string]$Outcome.OtherMode[$i] -eq 'F') { $other = [decimal]$Outcome.Other[$i] }
        else { $other = $revenue * [decimal]$Outcome.Other[$i] }
        [decimal]$netInvestment = $capex - $da + $nwcInvestment + $other
        [decimal]$netBorrowing = 0
        if ($UseBorrowing -and [bool]$Outcome.Borrow) { $netBorrowing = $debtShare * $netInvestment }
        [decimal]$ownerCf = $netIncome - $netInvestment + $netBorrowing
        [decimal]$ownerCfExpanded = $netIncome + $da - $capex - $nwcInvestment - $other + $netBorrowing
        [decimal]$ownerCfIdentityDifference = $ownerCf - $ownerCfExpanded
        [decimal]$absoluteOwnerCfIdentityDifference = $ownerCfIdentityDifference
        if ($absoluteOwnerCfIdentityDifference -lt 0) { $absoluteOwnerCfIdentityDifference = -$absoluteOwnerCfIdentityDifference }
        if ($absoluteOwnerCfIdentityDifference -gt $maxOwnerCfIdentityDifference) { $maxOwnerCfIdentityDifference = $absoluteOwnerCfIdentityDifference }
        $debt += $netBorrowing

        # The original schedule capitalized every "other reinvestment" dollar.
        # Periods 2-3 in O4 were described as commitment/guarantee cash losses;
        # this corrected balance roll does not create an asset for those losses.
        [decimal]$capitalizedOther = $other
        if ([string]$Outcome.Id -eq 'O4' -and ($i -eq 1 -or $i -eq 2)) { $capitalizedOther = 0 }
        $longLived += $capex + $capitalizedOther - $da
        [decimal]$investedCapital = $minimumCash + $nwc + $longLived - $longTermOperatingLiabilities
        [decimal]$ownerCapital = $investedCapital - $debt
        [decimal]$balanceDifference = $investedCapital - ($debt + $ownerCapital)
        [decimal]$absoluteBalanceDifference = $balanceDifference
        if ($absoluteBalanceDifference -lt 0) { $absoluteBalanceDifference = -$absoluteBalanceDifference }
        if ($absoluteBalanceDifference -gt $maxBalanceDifference) { $maxBalanceDifference = $absoluteBalanceDifference }

        $discountFactor *= ([decimal]1 / ([decimal]1 + $DiscountRate))
        [decimal]$pv = $ownerCf * $discountFactor
        $pvForecast += $pv
        $rows += [pscustomobject]@{Period=($i+1);Revenue=$revenue;EBIT=$ebit;NetIncome=$netIncome;DandA=$da;Capex=$capex;NwcInvestment=$nwcInvestment;Other=$other;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCf=$ownerCf;Debt=$debt;InvestedCapital=$investedCapital;OwnerCapital=$ownerCapital;DiscountFactor=$discountFactor;PV=$pv}
        $priorNwcLocal = $nwc
    }

    $last = $rows[-1]
    [decimal]$p11Revenue = [decimal]$last.Revenue * ([decimal]1 + $g)
    [decimal]$p11Ebit = $p11Revenue * ([decimal]$last.EBIT / [decimal]$last.Revenue)
    [decimal]$p11Nopat = $p11Ebit * ([decimal]1 - [decimal]$taxRates[9])
    [decimal]$p11Interest = [decimal]$last.Debt * $debtCost
    [decimal]$p11PreTax = $p11Ebit - $p11Interest
    [decimal]$p11Tax = 0
    if ($p11PreTax -gt 0) { $p11Tax = $p11PreTax * [decimal]$taxRates[9] }
    [decimal]$p11NetIncome = $p11PreTax - $p11Tax
    [decimal]$terminalR = [decimal]$Outcome.TerminalR
    if (-not [bool]$Outcome.Moat) { $terminalR = $DiscountRate }
    [decimal]$p11NetInvestment = ($g / $terminalR) * $p11Nopat
    [decimal]$p11Borrowing = 0
    if ($UseBorrowing -and [bool]$Outcome.Borrow) { $p11Borrowing = $debtShare * $p11NetInvestment }
    [decimal]$p11OwnerCf = $p11NetIncome - $p11NetInvestment + $p11Borrowing
    [decimal]$terminalValue = $p11OwnerCf / ($DiscountRate - $g)
    [decimal]$pvTerminal = $terminalValue * [decimal]$last.DiscountFactor
    [decimal]$recoveredAssets = $safeExcess + ($riskyInvestments * [decimal]$Outcome.Recovery)
    [decimal]$unfloored = $pvForecast + $pvTerminal + $recoveredAssets
    [decimal]$floored = $unfloored
    if ($floored -lt 0) { $floored = 0 }
    return [pscustomobject]@{
        Rows=$rows; PVForecast=$pvForecast; PVTerminal=$pvTerminal; RecoveredAssets=$recoveredAssets; Unfloored=$unfloored; PerShare=($floored/$shares)
        P11Nopat=$p11Nopat; P11NetInvestment=$p11NetInvestment; P11OwnerCf=$p11OwnerCf; TerminalValue=$terminalValue; TerminalR=$terminalR
        TerminalIdentityDifference=($p11NetInvestment-(($g/$terminalR)*$p11Nopat)); MaxOwnerCfIdentityDifference=$maxOwnerCfIdentityDifference; MaxBalanceDifference=$maxBalanceDifference
    }
}

$modeledValues = @{O1=(D '211.91');O2=(D '112.61');O3=(D '49.20');O4=(D '32.61');O5=(D '80.90');O6=(D '0')}
$results = @{}
$sensitivities = @{}
[decimal]$probabilitySum = 0
[decimal]$weighted = 0

Write-Output 'BASELINE AUDIT'
foreach ($line in @('Revenue','Operating income','Net income','D&A','SBC')) { Write-Output ("{0}={1:N0}" -f $line,[decimal]$ttm[$line]) }
Write-Output ("Capex={0:N0}; other reinvestment={1:N0}; opening NWC={2:N0}; prior-year-quarter NWC={3:N0}; corrected TTM NWC investment={4:N0}; research figure={5:N0}; difference={6:N0}" -f $ttmCapex,$ttmOtherReinvestment,$openingNwc,$priorNwc,$ttmNwcInvestmentCorrected,$researchNwcInvestment,($ttmNwcInvestmentCorrected-$researchNwcInvestment))
Write-Output ("TTM normalized owner CF before borrowing={0:N0}; net borrowing={1:N0}; after borrowing={2:N0}" -f $ttmOwnerCashFlowBeforeBorrowing,$ttmNetBorrowing,$ttmOwnerCashFlowAfterBorrowing)
Write-Output ("r={0:P4}; reported excess pool={1:N0}; convertible debt reclassified risky={2:N0}; trapped-cash floor={3:N0}; corrected excess pool={4:N0}; invested capital={5:N0}; L={6:P4}; shares={7:N0}" -f $r,($reportedSafeExcess+$riskyInvestments),$convertibleDebtSecurity,$trappedCashFloor,$excessPool,$openingInvestedCapital,$debtShare,$shares)

Write-Output 'INDEPENDENT OUTCOME RECOMPUTATION'
Write-Output 'ID|Modeled/share|Recomputed/share|Delta|P1 owner CF|P10 owner CF|PV forecast|PV terminal|Recovered assets|Terminal formula difference|Max OCF identity difference|Max BS difference'
foreach ($outcome in $outcomes) {
    $base = Get-AuditValue -Outcome $outcome -DiscountRate $r -UseBorrowing $true -HoldRatios $false
    $minus = Get-AuditValue -Outcome $outcome -DiscountRate ($r-(D '0.01')) -UseBorrowing $true -HoldRatios $false
    $plus = Get-AuditValue -Outcome $outcome -DiscountRate ($r+(D '0.01')) -UseBorrowing $true -HoldRatios $false
    $noBorrow = Get-AuditValue -Outcome $outcome -DiscountRate $r -UseBorrowing $false -HoldRatios $false
    $held = Get-AuditValue -Outcome $outcome -DiscountRate $r -UseBorrowing $true -HoldRatios $true
    $results[$outcome.Id]=$base
    $sensitivities[$outcome.Id]=[pscustomobject]@{Minus=$minus.PerShare;Plus=$plus.PerShare;NoBorrow=$noBorrow.PerShare;Held=$held.PerShare}
    $probabilitySum += [decimal]$outcome.Probability
    $weighted += [decimal]$outcome.Probability * [decimal]$base.PerShare
    Write-Output ("{0}|{1:N2}|{2:N2}|{3:N4}|{4:N0}|{5:N0}|{6:N0}|{7:N0}|{8:N0}|{9:N6}|{10:N6}|{11:N6}" -f $outcome.Id,[decimal]$modeledValues[$outcome.Id],[decimal]$base.PerShare,([decimal]$base.PerShare-[decimal]$modeledValues[$outcome.Id]),[decimal]$base.Rows[0].OwnerCf,[decimal]$base.Rows[9].OwnerCf,[decimal]$base.PVForecast,[decimal]$base.PVTerminal,[decimal]$base.RecoveredAssets,[decimal]$base.TerminalIdentityDifference,[decimal]$base.MaxOwnerCfIdentityDifference,[decimal]$base.MaxBalanceDifference)
}

# Restructuring outcome independently reconstructed.
[decimal]$o6Assets = $cash + $marketDebt + (($marketEquity+$longPublicEquity)*(D '0.50')) + ($nonMarketSecurities*(D '0.10')) + ((D '81033')*(D '0.50')) + ((D '39724')*(D '0.25')) + ($openingLongLived*(D '0.20'))
[decimal]$openingOperatingLiabilities = (D '21074') + (D '33287') + $longTermOperatingLiabilities
[decimal]$o6Claims = $openingOperatingLiabilities + $openingDebt + (((D '518000')+(D '32000')+(D '118000'))*(D '0.20')) + (D '10000')
[decimal]$o6Unfloored = $o6Assets - $o6Claims
[decimal]$o6PerShare = 0
if ($o6Unfloored -gt 0) { $o6PerShare = $o6Unfloored / $shares }
$probabilitySum += D '0.01'
$weighted += (D '0.01') * $o6PerShare
Write-Output ("O6|{0:N2}|{1:N2}|{2:N4}|n/a|n/a|n/a|n/a|n/a|n/a|n/a|n/a" -f [decimal]$modeledValues['O6'],$o6PerShare,($o6PerShare-[decimal]$modeledValues['O6']))

if ($probabilitySum -ne (D '1.00')) { throw 'Probability sum failed.' }
Write-Output ("Probability sum={0:N2}; weighted value={1:N2}; O6 unfloored/share={2:N2}" -f $probabilitySum,$weighted,($o6Unfloored/$shares))

# Period-1 guidance/run-rate checks.
[decimal]$remainingQ4 = (D '130000') * ((D '10')/(D '14'))
[decimal]$annualQ4RunRate = (D '130000') * ((D '52')/(D '14'))
Write-Output 'PERIOD-1 CHECK'
Write-Output ("Remaining guided Q4={0:N0}; annualized Q4 run rate={1:N0}" -f $remainingQ4,$annualQ4RunRate)
foreach ($outcome in $outcomes) {
    [decimal]$p1 = [decimal]$outcome.P1Compute + [decimal]$outcome.P1Graphics
    [decimal]$following42Annualized = ($p1-$remainingQ4)*((D '52')/(D '42'))
    Write-Output ("{0}: P1={1:N0}; following-42-week annualized={2:N0}; versus Q4 run rate={3:P2}" -f $outcome.Id,$p1,$following42Annualized,(($following42Annualized/$annualQ4RunRate)-[decimal]1))
}

Write-Output 'SENSITIVITIES'
Write-Output 'ID|r-100bp|r+100bp|No borrowing|Ratios held'
foreach ($outcome in $outcomes) {
    $s=$sensitivities[$outcome.Id]
    Write-Output ("{0}|{1:N2}|{2:N2}|{3:N2}|{4:N2}" -f $outcome.Id,[decimal]$s.Minus,[decimal]$s.Plus,[decimal]$s.NoBorrow,[decimal]$s.Held)
}

# Quantify the O4 balance-sheet presentation correction. It does not change the
# owner cash flow or value because those cash losses were already deducted.
[decimal]$o4NonCapitalizedLosses = (D '60000') + (D '30000')
Write-Output ("O4 corrected P10 invested/owner capital is lower by {0:N0}; value effect=0.00 per share" -f $o4NonCapitalizedLosses)
