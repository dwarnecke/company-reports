# UNH report-stage presentation checks. Inputs are copied from the reviewed record.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
function ReportDec([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }

[decimal]$known = (ReportDec '100') * ((ReportDec '1') + (ReportDec '0.10'))
if ($known -ne (ReportDec '110')) { throw 'Decimal arithmetic test failed.' }

[decimal]$consolidatedRevenue = ReportDec '447567'
$segments = @(
    [pscustomobject]@{Name='UnitedHealthcare';Revenue=ReportDec '344903';PriorRevenue=ReportDec '298208';OperatingIncome=ReportDec '9425'},
    [pscustomobject]@{Name='Optum Health';Revenue=ReportDec '101957';PriorRevenue=ReportDec '105358';OperatingIncome=ReportDec '-278'},
    [pscustomobject]@{Name='Optum Insight';Revenue=ReportDec '19417';PriorRevenue=ReportDec '18757';OperatingIncome=ReportDec '2624'},
    [pscustomobject]@{Name='Optum Rx';Revenue=ReportDec '154726';PriorRevenue=ReportDec '133231';OperatingIncome=ReportDec '7193'}
)
foreach ($segment in $segments) {
    [decimal]$share = $segment.Revenue / $consolidatedRevenue
    [decimal]$growth = ($segment.Revenue / $segment.PriorRevenue) - (ReportDec '1')
    [decimal]$margin = $segment.OperatingIncome / $segment.Revenue
    Write-Output ("{0}|share {1:P1}|growth {2:P1}|margin {3:P1}" -f $segment.Name,$share,$growth,$margin)
}

$outcomes = @(
    [pscustomobject]@{Name='Integrated compounding';Probability=ReportDec '0.17';Value=ReportDec '482.74'},
    [pscustomobject]@{Name='Selective normalization';Probability=ReportDec '0.44';Value=ReportDec '344.04'},
    [pscustomobject]@{Name='Public-program squeeze';Probability=ReportDec '0.22';Value=ReportDec '155.81'},
    [pscustomobject]@{Name='Forced separation';Probability=ReportDec '0.10';Value=ReportDec '175.70'},
    [pscustomobject]@{Name='Trust-led erosion';Probability=ReportDec '0.065';Value=ReportDec '15.56'},
    [pscustomobject]@{Name='Parent restructuring';Probability=ReportDec '0.005';Value=ReportDec '0.00'}
)
[decimal]$probability = 0
[decimal]$weighted = 0
foreach ($outcome in $outcomes) {
    $probability += $outcome.Probability
    $weighted += $outcome.Probability * $outcome.Value
}
if ($probability -ne (ReportDec '1')) { throw 'Probability check failed.' }
Write-Output ("Probability {0}; weighted from final table {1}" -f $probability,$weighted)
Write-Output ("Quote 407.46 vs range {0} to {1}; weighted {2}" -f (($outcomes | Measure-Object Value -Minimum).Minimum),(($outcomes | Measure-Object Value -Maximum).Maximum),$weighted)
