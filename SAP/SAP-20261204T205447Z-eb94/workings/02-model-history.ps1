# Reported income statements and cash flows. SAP amounts are EUR millions.
$source = [ordered]@{
    'SAP FY25 cash taxes divided by EBT' = @(2198d,10270d)
    'SAP 9M26 cash taxes divided by EBT' = @(2063d,8755d)
    'SAP TTM cash taxes divided by EBT' = @((2198d+2063d-1280d),(10270d+8755d-7715d))
    'SAP 9M26 effective tax' = @(2331d,8755d)
    'SAP FY25 R&D / sales' = @(6633d,36800d)
    'SAP 9M26 R&D / sales' = @(5411d,29703d)
    'SAP 9M26 selling / sales' = @(6738d,29703d)
    'SAP FY25 selling / sales' = @(8879d,36800d)
    'SAP 9M26 cloud cost / cloud revenue' = @(4867d,18911d)
    'SAP 9M26 service cost / service revenue' = @(2304d,3055d)
    'Workday Oct 2026 Q3 selling / sales' = @(737d,2705d)
    'ServiceNow FY25 selling / sales' = @(4388d,13278d)
    'ServiceNow FY25 R&D / sales' = @(2960d,13278d)
    'ServiceNow FY25 subscription cost / subscription sales' = @(2569d,12883d)
    'Oracle FY26 cloud/software selling / cloud/software revenue' = @(7212d,58530d)
    'Salesforce FY26 R&D / sales' = @(5993d,41525d)
    'Adobe FY25 R&D / sales' = @(4294d,23769d)
    'Intuit FY26 R&D / sales' = @(3376d,21448d)
}
foreach ($entry in $source.GetEnumerator()) { '{0}: {1:P2}' -f $entry.Key, ($entry.Value[0]/$entry.Value[1]) }
$fx = 1.0801d
$fy26Eur = @(25.791d,.895d,9.742d,4.235d)
foreach ($amount in $fy26Eur) { 'FY26 component USD {0:N3}bn [EUR {1:N3}bn]' -f ($amount*$fx),$amount }
'FY26 USD {0:N3}bn' -f (($fy26Eur[0]+$fy26Eur[1]+$fy26Eur[2]+$fy26Eur[3])*$fx)

