# Published outside assumptions. These data never flow into the operating DCF.
$OutsideDate=[datetime]'2026-11-23'
$AuditDate=[datetime]'2026-12-19'
$OutsideSharesM=532.9
$AuditSharesM=533.84772
$OutsideOwnerCash10B=4.902
$OutsideR=.0744
$OutsideG=.030
$AuditR=.096
$AuditG=.032
$Horiz=10
$BearRevenueB=20.799
$BearNetMargin=.10
$BearSharesM=540
$BearMultiple=9
$BearHurdle=.19
$BearHorizon=5

$originalTerminal=$OutsideOwnerCash10B*(1+$OutsideG)/($OutsideR-$OutsideG)
$rebasedTerminal=$OutsideOwnerCash10B*(1+$AuditG)/($AuditR-$AuditG)
[pscustomobject]@{
    DateDifference=($AuditDate-$OutsideDate).Days
    OutsideBullShareOnly=159.60*$OutsideSharesM/$AuditSharesM
    OutsideBaseShareOnly=106.04*$OutsideSharesM/$AuditSharesM
    OutsideTerminalValue=$originalTerminal
    RebasedTerminalValue=$rebasedTerminal
    OutsideTerminalPVShare=(1000*$originalTerminal/([math]::Pow(1+$OutsideR,$Horiz)*$OutsideSharesM))
    RebasedTerminalPVShare=(1000*$rebasedTerminal/([math]::Pow(1+$AuditR,$Horiz)*$AuditSharesM))
    DownsideExit=(1000*$BearRevenueB*$BearNetMargin*$BearMultiple/$BearSharesM)
    DownsideExitPV=(1000*$BearRevenueB*$BearNetMargin*$BearMultiple/($BearSharesM*[math]::Pow(1+$BearHurdle,$BearHorizon)))
} | Format-List
