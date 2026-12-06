Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# AMZN refute-stage independent baseline reconstruction. USD millions.
if (([decimal]7 / [decimal]2) -ne [decimal]3.5) { throw 'Decimal arithmetic control failed.' }

$fy25 = [ordered]@{ Revenue=[decimal]716924; NetIncome=[decimal]77670; DA=[decimal]65756; Capex=[decimal]131819; OpIncome=[decimal]79975; SBC=[decimal]19467; Inventory=[decimal]-3002; Receivables=[decimal]-7333; OtherAssets=[decimal]-15632; Payables=[decimal]11231; Accrued=[decimal]-5019; Unearned=[decimal]-214; NetBorrowing=[decimal]9661 }
$nine26 = [ordered]@{ Revenue=[decimal]584069; NetIncome=[decimal]113587; DA=[decimal]59882; Capex=[decimal]175670; OpIncome=[decimal]79389; SBC=[decimal]15476; Inventory=[decimal]-4712; Receivables=[decimal]-16081; OtherAssets=[decimal]-13165; Payables=[decimal]2207; Accrued=[decimal]-13911; Unearned=[decimal]3355; NetBorrowing=[decimal]111848 }
$nine25 = [ordered]@{ Revenue=[decimal]503538; NetIncome=[decimal]56478; DA=[decimal]46285; Capex=[decimal]92297; OpIncome=[decimal]54998; SBC=[decimal]15070; Inventory=[decimal]-6103; Receivables=[decimal]-1855; OtherAssets=[decimal]-10412; Payables=[decimal]166; Accrued=[decimal]-11012; Unearned=[decimal]-23; NetBorrowing=[decimal]-2630 }

function Wc-Investment($x) {
    return -[decimal]($x.Inventory + $x.Receivables + $x.OtherAssets + $x.Payables + $x.Accrued + $x.Unearned)
}

$ttm = [ordered]@{}
foreach ($key in @('Revenue','NetIncome','DA','Capex','OpIncome','SBC','NetBorrowing')) {
    $ttm[$key] = [decimal]($fy25[$key] + $nine26[$key] - $nine25[$key])
}
$wc25 = Wc-Investment $fy25
$wc26 = Wc-Investment $nine26
$wcNine25 = Wc-Investment $nine25
$ttmWc = $wc25 + $wc26 - $wcNine25
$otherReinvestment = [decimal]3841 + [decimal]63753 - [decimal]2438
$ownerCashBeforeOther = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttmWc + $ttm.NetBorrowing
$ownerCashAfterOther = $ownerCashBeforeOther - $otherReinvestment

Write-Output 'LINE|FY2025|9M2026|9M2025|TTM'
foreach ($key in @('Revenue','NetIncome','DA','Capex','OpIncome','SBC','NetBorrowing')) {
    Write-Output ("{0}|{1}|{2}|{3}|{4}" -f $key,$fy25[$key],$nine26[$key],$nine25[$key],$ttm[$key])
}
Write-Output ("WorkingCapitalInvestment|{0}|{1}|{2}|{3}" -f $wc25,$wc26,$wcNine25,$ttmWc)
Write-Output ("OWNER_CASH|NI={0}|DA={1}|Capex={2}|WC={3}|NetBorrow={4}|BeforeOther={5}|Other={6}|AfterOther={7}" -f $ttm.NetIncome,$ttm.DA,$ttm.Capex,$ttmWc,$ttm.NetBorrowing,$ownerCashBeforeOther,$otherReinvestment,$ownerCashAfterOther)

# The model's PP&E roll used total cash-flow D&A. The filing separately reports
# PP&E depreciation/amortization, allowing the classification error to be measured.
$fy25PpeDa = [decimal]41900
$nine26PpeDa = [decimal]41845
$nine25PpeDa = [decimal]29747
$ttmPpeDa = $fy25PpeDa + $nine26PpeDa - $nine25PpeDa
$ttmNonPpeDa = $ttm.DA - $ttmPpeDa
Write-Output ("DA_CLASSIFICATION|CashFlowDA={0}|PPE_DA={1}|NonPPE_DA={2}" -f $ttm.DA,$ttmPpeDa,$ttmNonPpeDa)

# Recheck r and capital/share bridges from stated inputs.
$r = [decimal]0.0515 + [decimal]0.0441
$investedCapital = ([decimal]1243390 - [decimal]342321) - (([decimal]1243390 - [decimal]613601) - [decimal]205488)
$leverage = [decimal]205488 / $investedCapital
$shares = [decimal]10813.138306 + [decimal]132
Write-Output ("CONSTANTS|r={0}|IC={1}|L={2}|Shares={3}" -f $r,$investedCapital,$leverage,$shares)
