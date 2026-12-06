$ErrorActionPreference = 'Stop'

# Report-format calculations from the reviewed schedules.
# Monetary inputs are USD millions; rates are decimals.
[decimal]$KnownTest = [decimal]1 / [decimal]8
if ($KnownTest -ne [decimal]0.125) { throw 'Decimal arithmetic test failed.' }

function D([string]$s) { [decimal]::Parse($s,[System.Globalization.CultureInfo]::InvariantCulture) }

$Outcomes = @(
    [pscustomobject]@{Name='Product Renewal'; Probability=D '0.30'; Value=D '181.205654377041'; Revenue=@((D '10601.849524');(D '13028.542070');(D '15554.725692');(D '16021.367462')); OwnerCash=@((D '1151.811905');(D '1610.309521');(D '1576.619518');(D '1600.586015'))}
    [pscustomobject]@{Name='International Pivot'; Probability=D '0.42'; Value=D '130.365337640208'; Revenue=@((D '10544.487303');(D '12136.983707');(D '14163.199577');(D '14588.095564')); OwnerCash=@((D '1002.907991');(D '1075.791133');(D '1160.112386');(D '1122.527819'))}
    [pscustomobject]@{Name='Managed Retreat'; Probability=D '0.26'; Value=D '59.636416869536'; Revenue=@((D '10006.576860');(D '8940.483811');(D '9366.307645');(D '9647.296875')); OwnerCash=@((D '1122.584049');(D '660.168664');(D '249.968239');(D '264.989917'))}
    [pscustomobject]@{Name='Financial Restructuring'; Probability=D '0.02'; Value=D '0'; Revenue=@((D '9433.864633');(D '0');(D '0');(D '0')); OwnerCash=@((D '-363.074434');(D '0');(D '0');(D '0'))}
)

[decimal]$ProbabilityTotal=($Outcomes|Measure-Object Probability -Sum).Sum
[decimal]$Weighted=($Outcomes|ForEach-Object{$_.Probability*$_.Value}|Measure-Object -Sum).Sum
Write-Output "CHECK|1/8=$KnownTest|probability=$ProbabilityTotal|weighted=$Weighted"
foreach($o in $Outcomes){
    $margins=@()
    for($i=0;$i -lt 4;$i++){
        $margins += if($o.Revenue[$i] -ne 0){$o.OwnerCash[$i]/$o.Revenue[$i]}else{$null}
    }
    Write-Output ("MARGIN|{0}|P1={1:P6}|P5={2:P6}|P10={3:P6}|Terminal={4:P6}" -f $o.Name,$margins[0],$margins[1],$margins[2],$margins[3])
}
