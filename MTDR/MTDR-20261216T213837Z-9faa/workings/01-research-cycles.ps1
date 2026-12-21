$cycles = @(
    @{Name='2022–24'; Output0=657106.127d; Output1=448628.928d; Revenue=@(3058.025d,2806.785d,3504.981d); EBIT=@(1759.270d,1209.322d,1434.698d)}
    @{Name='2018–20'; Output0=346041.595d; Output1=224643.696d; Revenue=@(899.599d,983.670d,862.126d); EBIT=@(363.271d,235.480d,-521.499d)}
    @{Name='2014–16'; Output0=396337.468d; Output1=193283.388d; Revenue=@(432.249d,318.033d,264.422d); EBIT=@(180.331d,-806.662d,-177.167d)}
)
foreach ($cycle in $cycles) {
    $margins = for ($i=0; $i -lt $cycle.EBIT.Count; $i++) { $cycle.EBIT[$i] / $cycle.Revenue[$i] }
    [decimal]$sum = 0
    foreach ($margin in $margins) { $sum += $margin }
    '{0}: industry decline {1:P1}, company start {2:P1}, end {3:P1}, arithmetic average {4:P1}' -f $cycle.Name,($cycle.Output1/$cycle.Output0-1d),$margins[0],$margins[-1],($sum/$margins.Count)
}

