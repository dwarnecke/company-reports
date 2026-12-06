$ErrorActionPreference = 'Stop'
$baseline = Join-Path $PSScriptRoot '02-model-dcf.ps1'
# Range bounds drawn from the historical and comparable evidence summarized in the pre-search note.
$ranges = @(
    @('G','.020','.034','2% inflation only to 2% plus 1.4% real workflow growth'),
    @('R','.105','.20','Near hurdle to observed acquisition-inclusive return'),
    @('Eng','-.017','.023','Shared engineering scale to product reinvestment intensity above FY26'),
    @('Distribution','-.024','.029','Accountant-led and installed base mix to Intuit historical marketing intensity'),
    @('Online','-.040','.037','Weak volume as prices rise to multi-cohort installed business growth'),
    @('TaxYield','-.032','.032','Blended offer pressure to assists receiving a material price premium'),
    @('Attach','-.040','.045','Independent payment and workforce rivals to rapid connected-services adoption'),
    @('Direct','-.08','.12','Scale in hosting and service versus manual assurance, funding and routing cost'),
    @('Tax','.217','.275','Statutory plus state and adjustments to trailing-with-discretes expense'),
    @('Capex','-.003','.008','FY25 intensity to reinvestment around higher FY24 intensity plus compute'),
    @('WC','-.025','.038','Subscription prepayments to lower float and longer enterprise collections'),
    @('Sale','2.60','3.60','Buyer equity and transaction costs, tax basis and cash proceeds'),
    @('Acq','.001','.012','Light acquisition years to include closer to higher recent purchase activity'),
    @('Cash','.60','1.60','Different operational buffers around payroll and tax season'),
    @('SBC','.057','.102','Dilution expense compressed by scale to annual FY26/FY25 expense burden'),
    @('Refi','.0495','.074','June 2031 issuance coupon to stressed borrowing cost')
)
$results = foreach ($item in $ranges) {
    $low = & $baseline -Output object -Test $item[0] -InputValue ([decimal]$item[1])
    $high = & $baseline -Output object -Test $item[0] -InputValue ([decimal]$item[2])
    [pscustomobject]@{Test=$item[0]; InputLow=$item[1]; InputHigh=$item[2]; WeightedLow=$low.Weighted; WeightedHigh=$high.Weighted; Change=[math]::Abs([decimal]($low.Weighted-$high.Weighted)); Basis=$item[3]}
}
$results | Sort-Object Change -Descending
