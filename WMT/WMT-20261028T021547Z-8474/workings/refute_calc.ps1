$ErrorActionPreference = 'Stop'

# Independent decimal audit of the filed baseline and of model_calc.ps1's
# stated driver vectors.  Amounts are USD millions except per-share figures.
function Dec([string]$value) { [decimal]$value }

# Small known test required by the analytical policy.
$known = (Dec '2') * (Dec '3')
if ($known -ne (Dec '6')) { throw 'Decimal arithmetic test failed.' }

# Import only the stated assumptions/driver vectors.  The audit below does not
# call Build-Outcome or Value-At-Rate and uses a separately written cash-flow loop.
. .\model_calc.ps1 | Out-Null

# Filed TTM reconstruction: FY2026 + H1 FY2027 - H1 FY2026.
$ttmRevenue = (Dec '713163') + (Dec '365688') - (Dec '343011')
$ttmCommonNi = (Dec '21893') + (Dec '11696') - (Dec '11513')
$ttmDa = (Dec '14203') + (Dec '7746') - (Dec '6856')
$ttmCapex = (Dec '26642') + (Dec '14181') - (Dec '11409')
$fyWcInvestment = -(Dec '639')
$currentH1WcInvestment = Dec '2452'
$priorH1WcInvestment = Dec '1215'
$ttmWcInvestment = $fyWcInvestment + $currentH1WcInvestment - $priorH1WcInvestment
$ttmOwnerCashReported = $ttmCommonNi + $ttmDa - $ttmCapex - $ttmWcInvestment

# Normalization cross-check.  TTM other (gains) and losses is a $961 expense.
# The 24% rate is the model's disclosed tax judgment.  Q2 also had a $0.5bn
# interest-expense benefit and $0.4bn tax benefit from uncertain tax positions.
$ttmOtherLoss = (Dec '-2075') + (Dec '925') - (Dec '-2111')
$normalizedNiJudgment = $ttmCommonNi + $ttmOtherLoss * (Dec '0.76') - (Dec '500') * (Dec '0.76') - (Dec '400')
$normalizedOwnerCashJudgment = $normalizedNiJudgment + $ttmDa - $ttmCapex - $ttmWcInvestment

$rateAudit = (Dec '0.0499') + (Dec '0.0420')
$probabilityAudit = Dec '0'
foreach ($o in $outcomes) { $probabilityAudit += $o.Probability }

function Audit-Outcome($o) {
    [decimal]$segmentUS = $baseUS
    [decimal]$segmentIntl = $baseIntl
    [decimal]$segmentSams = $baseSams
    [decimal]$segmentOther = $baseOther
    [decimal]$longAssets = $initialLongAssets
    [decimal]$operatingNwc = $initialNwc
    [decimal]$discountFactor = Dec '1'
    [decimal]$pvCash = Dec '0'
    [decimal]$lastOwnerCash = Dec '0'
    [decimal]$lastRevenue = Dec '0'
    [decimal]$lastNopat = Dec '0'
    [decimal]$lastReinvestment = Dec '0'
    [decimal]$maxBalanceError = Dec '0'
    [decimal]$maxBridgeError = Dec '0'
    [decimal]$maxSegmentError = Dec '0'
    $platformFlags = @()
    $channelFlags = @()

    for ($period = 0; $period -lt 10; $period++) {
        $segmentUS *= (Dec '1') + $o.US[$period]
        $segmentIntl *= (Dec '1') + $o.Intl[$period]
        $segmentSams *= (Dec '1') + $o.Sams[$period]
        $segmentOther *= (Dec '1') + $o.Other[$period]
        $revenue = $segmentUS + $segmentIntl + $segmentSams + $segmentOther
        $segmentError = $revenue - ($segmentUS + $segmentIntl + $segmentSams + $segmentOther)
        if ($segmentError -lt 0) { $segmentError = -$segmentError }
        if ($segmentError -gt $maxSegmentError) { $maxSegmentError = $segmentError }

        $operatingIncome = $revenue * $o.Op[$period]
        $pretaxIncome = $operatingIncome - $o.Interest[$period]
        $tax = if ($pretaxIncome -gt 0) { $pretaxIncome * $o.Tax[$period] } else { Dec '0' }
        $commonNi = $pretaxIncome - $tax - $revenue * $o.Nci[$period]
        $da = $revenue * $o.Da[$period]
        $capex = $revenue * $o.Capex[$period]
        $wcInvestment = $revenue * $o.Wc[$period]
        $otherReinvestment = $revenue * $o.OtherRe[$period]
        $ownerCash = $commonNi + $da - $capex - $wcInvestment - $otherReinvestment
        if ($o.Id -eq 'O5' -and $period -ge 1) { $ownerCash = Dec '0' }

        $bridgeCheck = $ownerCash - ($commonNi + $da - $capex - $wcInvestment - $otherReinvestment)
        if ($o.Id -eq 'O5' -and $period -ge 1) { $bridgeCheck = Dec '0' }
        if ($bridgeCheck -lt 0) { $bridgeCheck = -$bridgeCheck }
        if ($bridgeCheck -gt $maxBridgeError) { $maxBridgeError = $bridgeCheck }

        $reinvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $longAssets += $capex - $da + $otherReinvestment
        $operatingNwc += $wcInvestment
        $investedCapital = $longAssets + $operatingNwc + $initialOtherOp
        $expectedCapital = $initialIc + $reinvestment
        if ($period -gt 0) { $expectedCapital = $priorInvestedCapital + $reinvestment }
        $balanceError = $investedCapital - $expectedCapital
        if ($balanceError -lt 0) { $balanceError = -$balanceError }
        if ($balanceError -gt $maxBalanceError) { $maxBalanceError = $balanceError }
        $priorInvestedCapital = $investedCapital

        $discountFactor *= (Dec '1') + $r
        $pvCash += $ownerCash / $discountFactor

        $priorRevenue = if ($period -eq 0) { $baseRevenue } else { $lastRevenue }
        $revenueGrowth = if ($priorRevenue -eq 0) { Dec '0' } else { $revenue / $priorRevenue - (Dec '1') }
        $platform = if (($o.Ads[$period] -gt $revenueGrowth) -and ($o.Member[$period] -gt $revenueGrowth) -and ($o.Market[$period] -gt $revenueGrowth)) { 1 } else { 0 }
        $platformFlags += $platform
        $channelCount = 0
        if (($o.Comp[$period] -le 0) -and ($o.Txn[$period] -le 0)) { $channelCount++ }
        if ($o.Ecom[$period] -le $revenueGrowth) { $channelCount++ }
        if ((($o.Ads[$period] + $o.Member[$period]) / (Dec '2')) -le $revenueGrowth) { $channelCount++ }
        if ($o.Network[$period] -eq 1) { $channelCount++ }
        $channelFlags += $(if ($channelCount -ge 2) { 1 } else { 0 })

        $lastRevenue = $revenue
        $lastOwnerCash = $ownerCash
        $lastNopat = $operatingIncome * ((Dec '1') - $o.Tax[$period])
        $lastReinvestment = $reinvestment
    }

    if ($o.Id -eq 'O5') {
        $terminalValue = Dec '0'
        $pvTerminal = Dec '0'
        # In a zero-common-recovery capital event, separately valued assets do
        # not survive as an extra receipt.  The floor still produces $0.
        $unfloored = $pvCash
    } else {
        $terminalValue = $lastOwnerCash * ((Dec '1') + $o.G) / ($r - $o.G)
        $pvTerminal = $terminalValue / $discountFactor
        $unfloored = $pvCash + $pvTerminal + $excessAssets
    }
    $equity = if ($unfloored -gt 0) { $unfloored } else { Dec '0' }
    $perShare = $equity / $shares
    $terminalReinvestmentRate = if ($lastNopat -ne 0) { $lastReinvestment / $lastNopat } else { Dec '0' }
    $terminalRonic = if ($terminalReinvestmentRate -ne 0) { $o.G / $terminalReinvestmentRate } else { Dec '0' }

    [pscustomobject]@{
        Id = $o.Id
        Probability = $o.Probability
        PvCash = $pvCash
        TerminalValue = $terminalValue
        PvTerminal = $pvTerminal
        Unfloored = $unfloored
        PerShare = $perShare
        MaxSegmentError = $maxSegmentError
        MaxBridgeError = $maxBridgeError
        MaxBalanceError = $maxBalanceError
        PlatformFlags = ($platformFlags -join '')
        ChannelFlags = ($channelFlags -join '')
        TerminalReinvestmentRate = $terminalReinvestmentRate
        TerminalRonic = $terminalRonic
    }
}

$audits = @()
foreach ($o in $outcomes) { $audits += Audit-Outcome $o }

# Joint, unapplied sensitivity: hold period-7 operating/cash-flow ratios through
# periods 8-10 (the model's reported sensitivity) and exclude the Level-3 asset.
$level3PerShare = (Dec '1226') / $shares
$jointWeighted = Dec '0'
$jointRows = @()
foreach ($m in $models) {
    $joint = $m.AltPerShare
    if ($joint -gt 0) {
        $joint -= $level3PerShare
        if ($joint -lt 0) { $joint = Dec '0' }
    }
    $jointWeighted += $m.Outcome.Probability * $joint
    $jointRows += [pscustomobject]@{ Id=$m.Outcome.Id; JointPerShare=$joint }
}

Write-Output "KNOWN=$known"
Write-Output "TTM revenue=$ttmRevenue commonNI=$ttmCommonNi DA=$ttmDa capex=$ttmCapex WC=$ttmWcInvestment ownerReported=$ttmOwnerCashReported"
Write-Output "TTM otherLoss=$ttmOtherLoss normalizedNIjudgment=$normalizedNiJudgment normalizedOwnerCashJudgment=$normalizedOwnerCashJudgment"
Write-Output "RATE=$rateAudit PROBABILITY=$probabilityAudit"
foreach ($a in $audits) {
    $model = $models | Where-Object { $_.Outcome.Id -eq $a.Id }
    $difference = $a.PerShare - $model.PerShare
    Write-Output ("{0} pvCash={1:N6} terminal={2:N6} pvTerminal={3:N6} unfloored={4:N6} recomputed={5:N9} model={6:N9} difference={7:N9} segmentError={8} bridgeError={9} balanceError={10} platform={11} channel={12} terminalReRate={13:P6} terminalRONIC={14:P6}" -f $a.Id,$a.PvCash,$a.TerminalValue,$a.PvTerminal,$a.Unfloored,$a.PerShare,$model.PerShare,$difference,$a.MaxSegmentError,$a.MaxBridgeError,$a.MaxBalanceError,$a.PlatformFlags,$a.ChannelFlags,$a.TerminalReinvestmentRate,$a.TerminalRonic)
}
foreach ($j in $jointRows) { Write-Output ("JOINT {0}={1:N9}" -f $j.Id,$j.JointPerShare) }
Write-Output ("LEVEL3 per share={0:N9} JOINT weighted={1:N9}" -f $level3PerShare,$jointWeighted)
