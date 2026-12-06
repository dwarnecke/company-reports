$ErrorActionPreference = 'Stop'

# SPCX report presentation calculations.
# Inputs come only from the saved analysis, except the required November 13,
# 2026 regular-session close. USD billions except per-share amounts.

function D([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }

[decimal]$known=D '1'
1..2 | ForEach-Object {$known*=D '1.10'}
if($known -ne (D '1.21')){throw 'Decimal test failed'}

$segments=@(
 [pscustomobject]@{Name='Space';Revenue=D '4.086';Prior=D '3.796';OperatingIncome=D '-0.657'},
 [pscustomobject]@{Name='Connectivity';Revenue=D '11.387';Prior=D '7.599';OperatingIncome=D '4.423'},
 [pscustomobject]@{Name='AI/SI';Revenue=D '3.201';Prior=D '2.620';OperatingIncome=D '-6.355'}
)
[decimal]$totalRevenue=D '18.674'
foreach($s in $segments){
 $s | Add-Member NoteProperty Share ($s.Revenue/$totalRevenue)
 $s | Add-Member NoteProperty Growth ($s.Revenue/$s.Prior-(D '1'))
 $s | Add-Member NoteProperty Margin ($s.OperatingIncome/$s.Revenue)
}

$outcomes=@(
 [pscustomobject]@{Name='Integrated flywheel';P=D '.15';V=D '52.18'},
 [pscustomobject]@{Name='Terrestrial platform';P=D '.38';V=D '21.36'},
 [pscustomobject]@{Name='Connectivity refuge';P=D '.29';V=D '22.26'},
 [pscustomobject]@{Name='Tesla combination';P=D '.06';V=D '21.36'},
 [pscustomobject]@{Name='Capital impairment';P=D '.10';V=D '3.92'},
 [pscustomobject]@{Name='Financing reorganization';P=D '.02';V=D '0.00'}
)
[decimal]$pTotal=D '0';[decimal]$weighted=D '0'
foreach($o in $outcomes){$pTotal+=$o.P;$weighted+=$o.P*$o.V}
if($pTotal -ne (D '1')){throw 'Probability total failed'}

[decimal]$quote=D '139.11'
[decimal]$maxValue=($outcomes | Measure-Object V -Maximum).Maximum
[decimal]$quoteVsWeighted=$quote-$weighted
[decimal]$quoteVsMax=$quote-$maxValue

Write-Output ("DECIMAL TEST {0:N2}" -f $known)
Write-Output 'SEGMENTS'
$segments | Format-Table Name,@{N='Share';E={"{0:P4}" -f $_.Share}},@{N='Growth';E={"{0:P4}" -f $_.Growth}},@{N='Margin';E={"{0:P4}" -f $_.Margin}} -AutoSize | Out-String | Write-Output
Write-Output ("OUTCOMES probability={0:N9}; weighted from cent values={1:N4}; nearest dollar={2:N0}" -f $pTotal,$weighted,$weighted)
Write-Output ("QUOTE={0:N2}; quote less weighted={1:N4}; quote less maximum outcome={2:N2}; range=0 to {3:N2}" -f $quote,$quoteVsWeighted,$quoteVsMax,$maxValue)
