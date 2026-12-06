$ErrorActionPreference = 'Stop'

# refute_calc independently rebuilds the Model schedules from model_calc's
# stated drivers. Capture its text while retaining its functions and objects.
$discard = . .\refute_calc.ps1

function RDec([string]$x) { return [decimal]$x }
function RF2([decimal]$x) { return ('{0:N2}' -f $x) }
function RF3([decimal]$x) { return ('{0:N3}' -f $x) }
function RF6([decimal]$x) { return ('{0:N6}' -f $x) }

# Required constrained-PowerShell arithmetic check.
$smoke = RDec '1'
1..2 | ForEach-Object { $smoke = $smoke * ((RDec '1') + (RDec '.10')) }
"SMOKE|$smoke"

function Review-Outcome($o) {
    $central = Audit-Outcome $o $false $false $false $false
    $leaseAssets = RDec '20.130'
    $leasePVExplicit = RDec '0'
    $correctedPVExplicit = RDec '0'
    $changedRows = @()

    for ($i=0; $i -lt 10; $i++) {
        $row = $central.Rows[$i]
        if ($i -eq 0) {
            $newLeaseAssets = $leaseAssets * ($row.CCB / $base.CCB)
        } else {
            $newLeaseAssets = $leaseAssets * ((RDec '1') + $o.CCB[$i])
        }
        if ($o.Resolution -and $i -ge 1) { $newLeaseAssets = RDec '0' }
        $netLeaseInvestment = $newLeaseAssets - $leaseAssets
        if ($netLeaseInvestment -lt 0) { $netLeaseInvestment = RDec '0' }
        $correctedOCF = $row.OCF - $netLeaseInvestment
        $leasePV = $netLeaseInvestment * $row.DF
        $correctedPV = $correctedOCF * $row.DF
        $leasePVExplicit += $leasePV
        $correctedPVExplicit += $correctedPV
        $changedRows += @{
            T=$i+1; End=$ends[$i]; OriginalOCF=$row.OCF; LeaseInvestment=$netLeaseInvestment
            CorrectedOCF=$correctedOCF; DF=$row.DF; CorrectedPV=$correctedPV
            LeaseAssets=$newLeaseAssets
        }
        $leaseAssets = $newLeaseAssets
    }

    $originalTerminalOCF = RDec '0'
    $terminalLeaseInvestment = RDec '0'
    $correctedTerminalOCF = RDec '0'
    $correctedPVTerminal = RDec '0'
    $leasePVTerminal = RDec '0'
    if (-not $o.Resolution) {
        $last = $central.Rows[9]
        $terminalManaged = $last.Managed * ((RDec '1') + $o.G)
        $terminalStat = $terminalManaged * ((RDec '1') - $fte)
        $terminalExpense = $terminalManaged * $o.Exp[9]
        $terminalProvision = $terminalManaged * $o.Prov[9]
        $terminalPretax = $terminalStat - $terminalExpense - $terminalProvision
        $terminalTax = $terminalPretax * $o.Tax[9]
        $terminalNI = $terminalPretax - $terminalTax - (RDec '1.22')
        $terminalDA = $terminalStat * $o.DA[9]
        $terminalCapex = $terminalDA
        $terminalRWA = $last.RWA * ((RDec '1') + $o.G)
        $terminalCapital = ($terminalRWA - $last.RWA) * $o.Target[9]
        $originalTerminalOCF = $terminalNI + $terminalDA - $terminalCapex - $terminalCapital
        $terminalLeaseInvestment = $leaseAssets * $o.G
        $correctedTerminalOCF = $originalTerminalOCF - $terminalLeaseInvestment
        $correctedTerminalValue = $correctedTerminalOCF / ($r - $o.G)
        $correctedPVTerminal = $correctedTerminalValue * $last.DF
        $leasePVTerminal = ($terminalLeaseInvestment / ($r - $o.G)) * $last.DF
    }

    $unfloored = ($correctedPVExplicit + $correctedPVTerminal) / $shares
    $floored = $unfloored
    if ($floored -lt 0) { $floored = RDec '0' }
    return @{
        Rows=$changedRows; Original=$central.Floor; Corrected=$floored; Unfloored=$unfloored
        LeasePVExplicit=$leasePVExplicit; LeasePVTerminal=$leasePVTerminal
        CorrectedPVExplicit=$correctedPVExplicit; CorrectedPVTerminal=$correctedPVTerminal
        OriginalTerminalOCF=$originalTerminalOCF; TerminalLeaseInvestment=$terminalLeaseInvestment
        CorrectedTerminalOCF=$correctedTerminalOCF
    }
}

$review = @{}
$probability = RDec '0'
$weightedExact = RDec '0'
$weightedDisplayed = RDec '0'
$weightedBefore = RDec '0'
$weightedJointAfterLease = RDec '0'
$uniqueIDs = @{}
$pairCount = 0
foreach ($o in $outcomes) {
    $x = Review-Outcome $o
    $review[$o.ID] = $x
    $probability += $o.Prob
    $weightedBefore += $o.Prob * $x.Original
    $weightedExact += $o.Prob * $x.Corrected
    $displayed = [decimal](RF2 $x.Corrected)
    $weightedDisplayed += $o.Prob * $displayed
    $jointAfterLease = $audit[$o.ID].Joint.Floor - (($x.LeasePVExplicit + $x.LeasePVTerminal) / $shares)
    if ($jointAfterLease -lt 0) { $jointAfterLease = RDec '0' }
    $weightedJointAfterLease += $o.Prob * $jointAfterLease
    $uniqueIDs[$o.ID] = $true
    "REVIEW|$($o.ID)|BEFORE=$(RF6 $x.Original)|LEASE_PV_EXPLICIT=$(RF6 $x.LeasePVExplicit)|LEASE_PV_TERMINAL=$(RF6 $x.LeasePVTerminal)|PV_EXPLICIT=$(RF6 $x.CorrectedPVExplicit)|PV_TERMINAL=$(RF6 $x.CorrectedPVTerminal)|AFTER=$(RF6 $x.Corrected)|REFUTE=$(RF6 $audit[$o.ID].Corrected)|DIFF=$(RF6 ($x.Corrected-$audit[$o.ID].Corrected))|TERMINAL_OCF_BEFORE=$(RF6 $x.OriginalTerminalOCF)|TERMINAL_LEASE=$(RF6 $x.TerminalLeaseInvestment)|TERMINAL_OCF_AFTER=$(RF6 $x.CorrectedTerminalOCF)"
}

for ($i=0; $i -lt ($outcomes.Count-1); $i++) {
    for ($j=$i+1; $j -lt $outcomes.Count; $j++) { $pairCount++ }
}

"TOTAL|PROBABILITY=$(RF6 $probability)|WEIGHTED_BEFORE=$(RF6 $weightedBefore)|WEIGHTED_EXACT=$(RF6 $weightedExact)|WEIGHTED_CHANGE=$(RF6 ($weightedExact-$weightedBefore))|WEIGHTED_DISPLAYED=$(RF6 $weightedDisplayed)|ROUNDED=$(RF2 $weightedExact)|IDS=$($uniqueIDs.Count)|PAIRS=$pairCount"
"LEFT_SENSITIVITY|JOINT_AFTER_LEASE=$(RF6 $weightedJointAfterLease)|DELTA=$(RF6 ($weightedJointAfterLease-$weightedExact))"

$ttmRevenue = (RDec '182.447') + (RDec '157.355') - (RDec '136.649')
$ttmCommonNI = (RDec '55.681') + (RDec '52.065') - (RDec '43.204')
$ttmDA = (RDec '8.821') + (RDec '4.681') - (RDec '4.240')
"BASELINE|REVENUE=$(RF3 $ttmRevenue)|COMMON_NI=$(RF3 $ttmCommonNI)|DA=$(RF3 $ttmDA)|RATE=$(RF6 $r)|SHARES=$(RF3 $shares)"

$factor = RDec '1'
for ($i=0; $i -lt 10; $i++) {
    $factor = $factor * ((RDec '1') + $r)
    "DISCOUNT|$($i+1)|$($ends[$i])|FACTOR=$(RF6 $factor)|DF=$(RF6 ((RDec '1')/$factor))"
}

foreach ($o in $outcomes) {
    foreach ($z in $review[$o.ID].Rows) {
        "SCHEDULE|$($o.ID)|$($z.T)|$($z.End)|ORIGINAL_OCF=$(RF3 $z.OriginalOCF)|LEASE_INVESTMENT=$(RF3 $z.LeaseInvestment)|CORRECTED_OCF=$(RF3 $z.CorrectedOCF)|DF=$(RF6 $z.DF)|CORRECTED_PV=$(RF3 $z.CorrectedPV)"
    }
}
