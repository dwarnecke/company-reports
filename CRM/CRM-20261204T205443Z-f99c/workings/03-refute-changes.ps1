$ErrorActionPreference='Stop'
$before=Import-Csv -LiteralPath '03-refute-annual.csv'
$after=Import-Csv -LiteralPath '03-refute-annual-corrected.csv'
$values=Import-Csv -LiteralPath '03-refute-sensitivities-corrected.csv'
$initial=Import-Csv -LiteralPath '03-refute-sensitivities.csv'
foreach($scenario in 'A','B','C','D'){
    $start=$before.Where({$_.Id -eq $scenario})
    $finish=$after.Where({$_.Id -eq $scenario})
    $five=$finish[4]; $ten=$finish[9]
    [pscustomobject]@{
        Id=$scenario; P1WC=$finish[0].WC; P1Borrow=$finish[0].DebtAdded; P1FCFE=$finish[0].OwnerCash
        P1Capital=$finish[0].Capital; P1Debt=$finish[0].Debt; P1Equity=$finish[0].Equity
        LaterInterestDelta=([decimal]$finish[1].Interest-[decimal]$start[1].Interest)
        P2NIDelta=([decimal]$finish[1].NetIncome-[decimal]$start[1].NetIncome)
        P3NIDelta=([decimal]$finish[2].NetIncome-[decimal]$start[2].NetIncome)
        LaterNIDelta=([decimal]$finish[9].NetIncome-[decimal]$start[9].NetIncome)
        P6to10Investment=([decimal]$ten.Capital-[decimal]$five.Capital)
        IncrementalEBIT=([decimal]$ten.EBIT-[decimal]$five.EBIT)
        IncrementalRevenue=([decimal]$ten.Revenue-[decimal]$five.Revenue)
        P10Debt=$ten.Debt; P10Equity=$ten.Equity
    } | Format-List
}
foreach($scenario in 'A','B','C','D','E'){
    $base=$initial.Where({$_.Id -eq $scenario})[0]
    $revised=$values.Where({$_.Id -eq $scenario})[0]
    [pscustomobject]@{
        Id=$scenario; Original=[decimal]::Round([decimal]$base.Value,2); Value=[decimal]::Round([decimal]$revised.Value,2)
        MinRate=[decimal]::Round([decimal]$revised.Minus100,2); MaxRate=[decimal]::Round([decimal]$revised.Plus100,2)
        NoBorrow=[decimal]::Round([decimal]$revised.NoBorrow,2); Fade=[decimal]::Round([decimal]$revised.ExactFade,2)
        FadeReclass=[decimal]::Round([decimal]$revised.FadeReclass,6)
    } | Format-List
}
