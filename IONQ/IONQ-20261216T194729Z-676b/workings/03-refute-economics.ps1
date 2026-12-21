$current = Import-Csv ./03-refute-recomputed-schedules.csv
$end = Import-Csv ./03-refute-recomputed-values.csv
foreach ($id in 'A','B','C','D') {
  $f = @($current | Where-Object ID -eq $id)
  $low = $f[0]
  $last = $f[-1]
  $p5 = $f[4]
  [decimal]$cum=0; [decimal]$trough=0
  foreach ($a in $f) {
    $cum += [decimal]$a.OCF
    if ($cum -lt $trough) { $trough=$cum }
  }
  $p0=($f | Where-Object {[decimal]$_.OCF -gt 0} | Select-Object -First 1).P
  $increment = ([decimal]$last.EBIT-[decimal]$p5.EBIT)/([decimal]$last.Revenue-[decimal]$p5.Revenue)
  '{0} first OCF {1:F2}; P1 WC investment {2:F2}; high cash needs {3:F2}; positive period {4}; end margin {5:P2}; end capex {6:P2}; end DA {7:P2}; incremental EBIT P5-end {8:P2}; pre-fade {9:P2}; P1 annual SBC {10:N2}' -f $id,[decimal]$low.OCF,[decimal]$low.WCI,-$trough,$p0,[decimal]$last.Margin,([decimal]$last.Capex/[decimal]$last.Revenue),([decimal]$last.DA/[decimal]$last.Revenue),$increment,[decimal]$f[($(if($id -in 'A','B'){9}else{6}))].Margin,[decimal]$low.SBC
}
