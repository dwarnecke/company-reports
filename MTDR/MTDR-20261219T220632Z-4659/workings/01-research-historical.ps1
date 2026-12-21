$ErrorActionPreference = 'Stop'

# $000, Matador 2016 10-K pp. F-4/F-6; 2019 10-K pp. F-5/F-7;
# 2020 and 2022 10-K statements of operations and cash flows and adjusted EBITDA reconciliations.
# Each line contains year, revenue, EBIT, consolidated net income, DD&A,
# cash capex components, working-capital/operating asset investment, SBC addback,
# and separately reported cash acquisitions. Earlier years include land in capex.
$years = @(
    @{Year=2014; Revenue=432249; Ebit=180331; Net=110754; DA=134737; Spend=@(560849,9152); WC=5978; SBC=5524; Acquisition=@(0)},
    @{Year=2015; Revenue=318033; Ebit=-806662; Net=-679524; DA=178847; Spend=@(432715,64499); WC=-8980; SBC=9450; Acquisition=@(24028)},
    @{Year=2016; Revenue=264422; Ebit=-177167; Net=-97057; DA=122048; Spend=@(379067,74845); WC=-1809; SBC=12362; Acquisition=@(0)},
    @{Year=2017; Revenue=544276; Ebit=160841; Net=138007; DA=177502; Spend=@(699445,115128,5688); WC=25058; SBC=16654; Acquisition=@(0)},
    @{Year=2018; Revenue=899599; Ebit=363271; Net=299764; DA=265142; Spend=@(704947,163222,2562); WC=-64429; SBC=17200; Acquisition=@(652855)},
    @{Year=2019; Revenue=983670; Ebit=235480; Net=122982; DA=350540; Spend=@(679395,192035,3701); WC=34517; SBC=18505; Acquisition=@(50766)},
    @{Year=2020; Revenue=862126; Ebit=-521499; Net=-553560; DA=361831; Spend=@(471087,234359,2200); WC=23078; SBC=13625; Acquisition=@(72809)},
    @{Year=2021; Revenue=1662981; Ebit=793076; Net=640636; DA=344905; Spend=@(431136,63359,376); WC=982; SBC=9039; Acquisition=@(238609)},
    @{Year=2022; Revenue=3058025; Ebit=1759270; Net=1286317; DA=466348; Spend=@(771830,80051,1213); WC=117935; SBC=15123; Acquisition=@(155074,75816)}
)

function Add-Amounts([decimal[]]$amounts) {
    [decimal]$sum = 0
    foreach ($amount in $amounts) { $sum += $amount }
    return $sum
}
if ((Add-Amounts @(1.1, 2.2)) -ne [decimal]3.3) { throw 'Decimal addition check failed.' }

'| FY | Revenue | EBIT | Net income | DD&A | Cash capex | Operating asset investment | SBC addback | Separately reported cash acquisition |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($row in $years) {
    $values = @($row.Revenue,$row.Ebit,$row.Net,$row.DA,(Add-Amounts $row.Spend),$row.WC,$row.SBC,(Add-Amounts $row.Acquisition))
    $columns = $values | ForEach-Object { '{0:N3}' -f ([decimal]$_ / 1000) }
    '| {0} | {1} |' -f $row.Year, ($columns -join ' | ')
}
