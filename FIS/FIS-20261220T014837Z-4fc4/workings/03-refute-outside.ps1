# Rescale published outside views to the run's share denominator only, leaving operating hypotheses untouched.
$RunShares=516.470244
$Guru=@{Balance=16038.0; BookFactor=0.8; FCF=3497.92; FCFMultiple=9.5203515959648; Shares=517.0}
$Low=@{Five=10.17; Ten=19.06; Shares=515.71}
$Run=[pscustomobject]@{
    GuruPublishedBasis=($Guru.Balance*$Guru.BookFactor+$Guru.FCF*$Guru.FCFMultiple)/$Guru.Shares
    GuruRunBasis=($Guru.Balance*$Guru.BookFactor+$Guru.FCF*$Guru.FCFMultiple)/$RunShares
    GuruBookComponent=$Guru.Balance*$Guru.BookFactor/$RunShares
    Vendor5RunBasis=$Low.Five*$Low.Shares/$RunShares
    Vendor10RunBasis=$Low.Ten*$Low.Shares/$RunShares
}
$Run | Format-List
