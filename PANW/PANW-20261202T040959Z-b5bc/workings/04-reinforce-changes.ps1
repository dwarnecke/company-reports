param([switch]$Detailed)
$ErrorActionPreference = 'Stop'
$modelPath = Join-Path $PSScriptRoot '04-reinforce-dcf.ps1'
$evidenceInputs = @{
    CompanyRevenue = [decimal[]]@('4.2561','5.5015','6.8927','8.0275','9.2215')
    CompanyEquityExpense = [decimal[]]@('0.9269','1.0134','1.0873','1.0787','1.3001')
    ServiceNowRevenue = [decimal]'13.278'
    ServiceNowEquityExpense = [decimal]'1.955'
    AdobeRevenue = [decimal]'23.769'
    AdobeEquityExpense = [decimal]'1.942'
    NetworkSales = [decimal[]]@('1.904','2.282')
    NetworkGross = [decimal[]]@('1.560','1.818')
    FortinetProduct = [decimal[]]@('559.3','765.0')
    FortinetService = [decimal[]]@('1165.6','1313.4')
}
function Read-Results([hashtable]$Overrides) {
    $byId = @{}
    $command = @{ ResultObjects = $true }
    if ($null -ne $Overrides) { $command.Overrides = $Overrides }
    foreach ($row in (& $modelPath @command)) {
        if ($row -isnot [string]) { $byId[$row.Id] = $row }
    }
    if ($byId.Count -ne 6) { throw 'Expected five outcomes and a weighted result.' }
    return $byId
}
function Write-DeltaTable($OldRows, $NewRows, [string[]]$Fields, [string]$Id) {
    Write-Output ('| ID / P | ' + ($Fields -join ' | ') + ' |')
    Write-Output ('|---|' + (('--:|' * $Fields.Count)))
    for ($i=1; $i -lt $NewRows.Count; $i++) {
        $old = $OldRows[$i]
        $new = $NewRows[$i]
        $values = foreach ($field in $Fields) {
            $delta = switch ($field) {
                Network { $new.Segments[0] - $old.Segments[0] }
                Growth { ($new.Growth - $old.Growth) * 100 }
                Margin { ($new.Margin - $old.Margin) * 100 }
                default { $new.$field - $old.$field }
            }
            $delta.ToString('0.000;-0.000;0.000', [cultureinfo]::InvariantCulture)
        }
        Write-Output ('| {0}{1} | {2} |' -f $Id,$new.Year,($values -join ' | '))
    }
}
$before = Read-Results @{}
$afterN2 = Read-Results @{ SellingCostRetention = [decimal]'0.75' }
$final = Read-Results $null
Write-Output ('Weighted before / after N2 / after N4: {0:F4} / {1:F4} / {2:F4}' -f $before.Weighted.Value,$afterN2.Weighted.Value,$final.Weighted.Value)
foreach ($id in 'A','B','C','D','E') {
    Write-Output ('{0}: probability {1:F2}; before / after N2 / after N4: {2:F4} / {3:F4} / {4:F4}' -f
        $id,$final[$id].Probability,$before[$id].Result.Value,$afterN2[$id].Result.Value,$final[$id].Result.Value)
}
foreach ($id in 'A','B','D') {
    $start = $before[$id].Result
    $end = $final[$id].Result
    if ($start.Rows[0].OwnerCF -ne $end.Rows[0].OwnerCF -or $start.Rows[0].Revenue -ne $end.Rows[0].Revenue) {
        throw "Unexpected period-one movement for $id"
    }
    Write-Output ('{0}: ending EBIT margin {1:P5}; ending Network {2:F4}; terminal other {3:P5}; PV owner CF {4:F5}, PV terminal {5:F5}' -f
        $id,$end.Rows[-1].Margin,$end.Rows[-1].Segments[0],$end.SteadyOtherRate,$end.PV,$end.PVTV)
    if ($Detailed) {
        Write-DeltaTable $start.Rows $end.Rows @('Network','Growth','Gross','Sales','RD','GA','SBC','EBIT','Margin','Interest','Tax','CashTax','NI') $id
        Write-DeltaTable $start.Rows $end.Rows @('DA','Capex','WC','OtherInv','NetInv','Borrow','OwnerCF','PV','Cash','NWC','PPE','OtherNet','IC','Debt','Equity') $id
    } else {
        Write-DeltaTable $start.Rows $end.Rows @('Network','Sales','EBIT','NI','NetInv','Borrow','OwnerCF','PV','IC','Debt') $id
    }
}
if ($before.C.Result.Value -ne $final.C.Result.Value -or $before.E.Result.Unfloored -ne $final.E.Result.Unfloored) {
    throw 'Value changed for an outcome outside the adopted evidence findings.'
}
for ($i=0; $i -lt $evidenceInputs.CompanyRevenue.Count; $i++) {
    Write-Output ('PANW FY{0} P&L equity compensation/revenue: {1:P4}' -f
        (21 + $i),($evidenceInputs.CompanyEquityExpense[$i]/$evidenceInputs.CompanyRevenue[$i]))
}
Write-Output ('P&L equity compensation/revenue, ServiceNow {0:P4}, Adobe {1:P4}' -f
    ($evidenceInputs.ServiceNowEquityExpense/$evidenceInputs.ServiceNowRevenue),
    ($evidenceInputs.AdobeEquityExpense/$evidenceInputs.AdobeRevenue))
Write-Output ('PANW Network adjusted gross margin, Q1 FY26 / Q1 FY27: {0:P4} / {1:P4}' -f
    ($evidenceInputs.NetworkGross[0]/$evidenceInputs.NetworkSales[0]),($evidenceInputs.NetworkGross[1]/$evidenceInputs.NetworkSales[1]))
Write-Output ('Fortinet quarter product / service growth: {0:P4} / {1:P4}' -f
    ($evidenceInputs.FortinetProduct[1]/$evidenceInputs.FortinetProduct[0]-1),
    ($evidenceInputs.FortinetService[1]/$evidenceInputs.FortinetService[0]-1))
