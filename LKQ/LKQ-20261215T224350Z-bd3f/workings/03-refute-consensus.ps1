$ErrorActionPreference = 'Stop'
$shares = [decimal]253.287035
$stub = [decimal]16 / 92
$actualNineSales = [decimal]10196
$actualNineNI = [decimal]187
$actualNineAdjusted = [decimal]468
$salesQ4Weight = [decimal]3312 / 13651
$earningsQ4Weight = [decimal]150 / 777
$consensus = @(
  @{Name='S&P reported-style'; Revenue=@(13383,13436,13397); NI=@(254.9,478.8,592); ActualNine=$actualNineNI}
  @{Name='Tenet alternate'; Revenue=@(13380,13440,13400); NI=@(564,589.3,681.8); ActualNine=$actualNineAdjusted}
)
$values = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$schedules = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$knownProbability = [decimal]0
foreach($v in $values){if($v.ID -ne 'G'){$knownProbability += [decimal]$v.P}}
if((([decimal]120+([decimal]1/4)*(100-120))) -ne 115){throw 'Stub calculation failed'}
$rows = @(for($period=1;$period -le 2;$period++){
  $group = @($schedules | Where-Object Period -eq $period)
  $a = $group | Where-Object ID -eq 'A'
  $knownSales = $knownNI = [decimal]0
  foreach($row in $group){
    $p = [decimal]($values | Where-Object ID -eq $row.ID).P
    $knownSales += $p * [decimal]$row.Revenue
    $knownNI += $p * [decimal]$row.NI
  }
  [pscustomobject]@{Period=$period; Series='Model A'; Revenue=[decimal]$a.Revenue; NI=[decimal]$a.NI; EPS=[decimal]$a.NI/$shares}
  [pscustomobject]@{Period=$period; Series='Model probability-weighted operating cases'; Revenue=$knownSales/$knownProbability; NI=$knownNI/$knownProbability; EPS=$knownNI/($knownProbability*$shares)}
  [pscustomobject]@{Period=$period; Series='Model 98% known contribution'; Revenue=$knownSales; NI=$knownNI; EPS=$knownNI/$shares}
  foreach($view in $consensus){
    $fySales = [decimal]$view.Revenue[$period]
    $fyNI = [decimal]$view.NI[$period]
    $priorYear = $period - 1
    $q4PriorSales = [decimal]$view.Revenue[$priorYear]*$salesQ4Weight
    $q4PriorNI = [decimal]$view.NI[$priorYear]*$earningsQ4Weight
    if($period -eq 1){
      $q4PriorSales = [decimal]$view.Revenue[0] - $actualNineSales
      $q4PriorNI = [decimal]$view.NI[0] - $view.ActualNine
    }
    $sales = $fySales + $stub*($q4PriorSales - $fySales*$salesQ4Weight)
    $ni = $fyNI + $stub*($q4PriorNI - $fyNI*$earningsQ4Weight)
    $scale = ($sales - [decimal]$a.Revenue)*[decimal]$a.NI/[decimal]$a.Revenue
    $gap = $ni - [decimal]$a.NI
    [pscustomobject]@{Period=$period; Series=$view.Name; Revenue=$sales; NI=$ni; EPS=$ni/$shares; Gap=$gap; Scale=$scale; BasisPlusMargin=$gap-$scale}
  }
})
$rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$rows | Format-Table Period,Series,@{n='Sales'; e={$_.Revenue.ToString('F2')}},@{n='NI'; e={$_.NI.ToString('F2')}},@{n='EPS'; e={$_.EPS.ToString('F2')}},@{n='Gap'; e={if($null -ne $_.Gap){$_.Gap.ToString('F2')}}},@{n='Scale'; e={if($null -ne $_.Scale){$_.Scale.ToString('F2')}}},@{n='Basis+Margin'; e={if($null -ne $_.BasisPlusMargin){$_.BasisPlusMargin.ToString('F2')}}} -AutoSize
