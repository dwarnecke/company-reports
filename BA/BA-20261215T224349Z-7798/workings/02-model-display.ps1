$ErrorActionPreference = 'Stop'
$model = & (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Mode Raw
function Pair([decimal]$a,[decimal]$b) { '{0:F2} / {1:F2}' -f $a,$b }
foreach ($c in $model.Cases | Where-Object ID -ne D) {
    "### $($c.ID)"
    '| P | 737 | 787/777/767 | Prices N/W | BCA sales/EBIT | BDS prod/dev/support | BDS EBIT | BGS comm/gov | BGS EBIT | Corp/elim | Sales | EBIT (%) |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $c.Schedule) {
        '| {0} | {1:F0} | {2:F0}/{3:F0}/{4:F0} | {5:F1}/{6:F1} | {7} | {8:F1}/{9:F1}/{10:F1} | {11:F2} | {12} | {13:F2} | {14} | {15:F2} | {16:P1} |' -f $x.P,$x.N,$x.B787Units,$x.B777Units,$x.B767Units,$x.NP,$x.WP,(Pair $x.BCA $x.BCAOI),$x.Prod,$x.Dev,$x.Support,$x.BDSOI,(Pair $x.Commercial $x.Gov),$x.BGSOI,(Pair $x.Corp $x.Elim),$x.Revenue,$x.Margin
    }
    ''
    '| P | EBIT | Interest | Cash tax | Pref. | Common NI | D&A | Capex | WC inv. | Other inv. | Net borrowing | FCFE | PV |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $c.Schedule) {
        '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} | {12:F2} |' -f $x.P,$x.EBIT,$x.Interest,$x.Tax,$x.Pref,$x.NI,$x.DA,$x.Capex,$x.WCI,$x.OtherInvestment,$x.Borrowing,$x.FCFE,$x.PV
    }
    ''
    '| P | Receivables and other current | Inventory | Payables and accrued | Advances | WC | Op. cash | PP&E | Other op. net | IC | Debt | Op. equity |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $c.Schedule) {
        '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} |' -f $x.P,$x.AROther,$x.Inventory,$x.APAccrued,$x.Advances,$x.WC,$x.Cash,$x.PPE,$x.Other,$x.IC,$x.Debt,$x.Equity
    }
    ''
}
'### Terminal'
'| ID | Revenue | EBIT | Interest | Tax | NI | NOPAT | Capex | DA | WC | Other investment | Net investment | New borrowing | FCFE | TV | PV terminal | PV explicit | PV remaining tax savings |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($c in $model.Cases | Where-Object ID -ne D) {
    '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} | {12:F2} | {13:F2} | {14:F2} | {15:F2} | {16:F2} | {17:F2} |' -f $c.ID,$c.TerminalRevenue,$c.TerminalEBIT,$c.TerminalInterest,$c.TerminalTax,$c.TerminalNI,$c.NOPAT,$c.TerminalCapex,$c.TerminalDA,$c.TerminalWC,$c.TerminalOther,$c.TerminalInvestment,$c.TerminalBorrow,$c.TerminalFCFE,$c.TerminalValue,$c.TerminalPV,$c.ExplicitPV,$c.RemainingShieldPV
}
