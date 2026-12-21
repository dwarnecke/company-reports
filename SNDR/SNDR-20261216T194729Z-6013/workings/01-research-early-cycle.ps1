$ErrorActionPreference = 'Stop'
# S-1/A March 2017 and 2017 Form 10-K, USD millions, 2014 through 2017.
$years = 2014,2015,2016,2017
$revenue = [decimal[]]@('3940.576','3959.372','4045.736','4383.6')
$ebit = [decimal[]]@('239.351','260.240','290.405','280.3')
$transportCapex = [decimal[]]@('463.795','441.764','422.142','388.5')
$otherCapex = [decimal[]]@('23.904','41.020','37.002','33.4')
$saleProceeds = [decimal[]]@('61.538','70.356','52.045','70.0')
$receivables = [decimal[]]@('-63.489','-14.095','1.149','-64.4')
$otherAssets = [decimal[]]@('-2.586','-0.009','-4.930','1.4')
$payables = [decimal[]]@('5.448','32.441','-0.552','16.0')
$otherLiabilities = [decimal[]]@('13.214','26.188','-19.194','-2.0')
$leases = [decimal[]]@('91.706','124.476','88.378','110.1')
$leaseReceiptsAndProceeds = [decimal[]]@('43.091','57.017','63.481','61.0')
$truckBillPeak = [decimal]'726.4'
$truckBillTrough = [decimal]'676.2'
$truckSalesPeak = [decimal]278400
$truckSalesTrough = [decimal]215700
$sumMargins = [decimal]0

if (([decimal]'5.1' - [decimal]'2.1') -ne [decimal]3) { throw 'Known subtraction failed.' }
for ($i = 0; $i -lt $years.Count; $i++) {
    $gross = $transportCapex[$i] + $otherCapex[$i]
    $workingCapital = -($receivables[$i] + $otherAssets[$i] + $payables[$i] + $otherLiabilities[$i])
    $margin = $ebit[$i] / $revenue[$i]
    if ($i -in 1,2) { $sumMargins += $margin }
    "{0}: Gross capex {1:N1}; net capex {2:N1}; working capital investment {3:N1}; lease purchases less both cash receipts and proceeds {4:N1}; operating margin {5:P2}" -f $years[$i], $gross, ($gross - $saleProceeds[$i]), $workingCapital, ($leases[$i] - $leaseReceiptsAndProceeds[$i]), $margin
}
"FY15-16 margin average {0:P2}; ATA truck bill decline {1:P2}; heavy truck retail decline {2:P2}" -f ($sumMargins/[decimal]2), ($truckBillTrough/$truckBillPeak-[decimal]1), ($truckSalesTrough/$truckSalesPeak-[decimal]1)

