$ErrorActionPreference = 'Stop'

# USD millions. FIS FY25 10-K, statements of earnings and cash flows.
# September 2026 10-Q, statements of earnings and cash flows, for the nine-month columns.
# Cash uses in the input are positive except for working-capital components,
# which retain the sign in the statement of cash flows.
$periods = [ordered]@{
    FY25 = @{ Revenue=10677; EBIT=1741; NetIncome=385; ParentNetIncome=382; ContinuingParent=382; DA=1883; PPE=154; Software=835; SBC=181; MA=573; CFO=2608; Trade=-246; Related=44; Settlement=14; Prepaid=-135; Contracts=-469; DeferredRevenue=64; Payables=218; Impairment=18; NetInterest=367; OtherInvesting=98 }
    FY24 = @{ Revenue=10127; EBIT=1709; NetIncome=1453; ParentNetIncome=1450; ContinuingParent=787; DA=1737; PPE=97; Software=720; SBC=186; MA=514; CFO=2175; Trade=-94; Related=-84; Settlement=2; Prepaid=-205; Contracts=-509; DeferredRevenue=31; Payables=72; Impairment=52; NetInterest=250; OtherInvesting=91 }
    FY23 = @{ Revenue=9831; EBIT=1447; NetIncome=-6648; ParentNetIncome=-6655; ContinuingParent=502; DA=1744; PPE=115; Software=665; SBC=120; MA=202; CFO=2078; Trade=341; Related=0; Settlement=-3; Prepaid=-155; Contracts=-418; DeferredRevenue=29; Payables=91; Impairment=113; NetInterest=621; OtherInvesting=24 }
    YTD26 = @{ Revenue=10126; EBIT=1590; NetIncome=2956; ParentNetIncome=2954; ContinuingParent=2954; DA=1969; PPE=142; Software=657; SBC=146; MA=7859; CFO=2183; Trade=-76; Related=39; Settlement=3; Prepaid=-169; Contracts=-292; DeferredRevenue=-88; Payables=-238; Impairment=104; NetInterest=596; OtherInvesting=63 }
    YTD25 = @{ Revenue=7865; EBIT=1212; NetIncome=-126; ParentNetIncome=-128; ContinuingParent=-128; DA=1415; PPE=135; Software=530; SBC=136; MA=574; CFO=1850; Trade=59; Related=50; Settlement=4; Prepaid=-1; Contracts=-304; DeferredRevenue=-37; Payables=-101; Impairment=4; NetInterest=279; OtherInvesting=66 }
}
$shortDebt = [decimal]3904
$longDebt = [decimal]16865
$cash = [decimal]740
$basicShares = [decimal]515470244
$incrementalDilution = [decimal]1000000
$worldpayEquityMethodFY25 = [decimal](-526)
$worldpayEquityMethodYTD26 = [decimal]2214
$worldpayEquityMethodYTD25 = [decimal](-692)

if (([decimal]120 + [decimal]110 - [decimal]100) -ne [decimal]130) { throw 'Bridge check failed.' }
$ttm = @{}
foreach ($line in $periods.FY25.Keys) {
    $ttm[$line] = [decimal]$periods.FY25[$line] + [decimal]$periods.YTD26[$line] - [decimal]$periods.YTD25[$line]
}
$periods['TTM'] = $ttm
foreach ($period in 'TTM','FY25','FY24','FY23','YTD26','YTD25') {
    $v = $periods[$period]
    $capex = [decimal]$v.PPE + [decimal]$v.Software
    $workingCapital = -([decimal]$v.Trade + [decimal]$v.Prepaid + [decimal]$v.DeferredRevenue + [decimal]$v.Payables)
    $allWorkingCapital = $workingCapital - [decimal]$v.Related - [decimal]$v.Settlement - [decimal]$v.Contracts
    [pscustomobject]@{
        Period=$period; Revenue=$v.Revenue; EBIT=$v.EBIT; NetIncome=$v.NetIncome; ParentNetIncome=$v.ParentNetIncome
        ContinuingParent=$v.ContinuingParent; DA=$v.DA; PPE=$v.PPE; Software=$v.Software; CashCapex=$capex
        CoreWC=$workingCapital; TotalWC=$allWorkingCapital; DeferredContractCashUse=-[decimal]$v.Contracts
        SBC=$v.SBC; MACash=$v.MA; OtherInvesting=$v.OtherInvesting; CFO=$v.CFO; Impairment=$v.Impairment
        NetInterest=$v.NetInterest; GAAPCoverage=[decimal]::Round(([decimal]$v.EBIT / [decimal]$v.NetInterest),2)
    } | Format-List | Out-String
}
"Gross debt ($ millions): $($shortDebt + $longDebt)"
"Net debt before debt-like items ($ millions): $($shortDebt + $longDebt - $cash)"
"Diluted share proxy (shares): $($basicShares + $incrementalDilution)"
$equityMethodTTM = $worldpayEquityMethodFY25 + $worldpayEquityMethodYTD26 - $worldpayEquityMethodYTD25
"Continuing TTM parent earnings before equity-method line (USD m): $($ttm.ContinuingParent - $equityMethodTTM)"
