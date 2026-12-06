# November USD notes prospectus, Concurrent Securities Offering, and October preferred prospectus, Dividends.
$preferredCount = [decimal]0.014375
$preferredMidConversion = ([decimal]1.3620+[decimal]1.6000)/2
$fullCoupon = [decimal]16.25*$preferredCount
$initialCoupon = [decimal]19.1389*$preferredCount
$auditedPreferredDividend = @(($initialCoupon+3*$fullCoupon),(4*$fullCoupon),(3*$fullCoupon),0,0,0,0,0,0,0)
$auditedQ4Costs = [decimal]177-[decimal]127.077
$auditedQ4RlLoss = [decimal]18.5-[decimal]12.775
$auditSteps = [ordered]@{
    F1=@{
        PreferredSize=[decimal]1.15; AddShares=$preferredCount*$preferredMidConversion-$preferredConversion
        AddPreference=[decimal]1.875; NetPreferredCash=[decimal]12.458375-[decimal]0.004+[decimal]1.869
    }
    F2=@{Preferred=$true}
    F3=@{GrossPpe=$true}
    F4=@{NetBondCash=[decimal]14.9+[decimal]8.96*[decimal]1.0801; ContractForward=[decimal]0.046*[decimal]622.91875}
    F5=@{Guidance=$true}
}
