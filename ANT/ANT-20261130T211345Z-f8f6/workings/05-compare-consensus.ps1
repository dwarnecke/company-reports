$ErrorActionPreference = 'Stop'

# Inputs in USD billions. Analyst figures are used only in the comparison.
# September 2026 year-to-date, final Form 424B4, page F-7.
$filedNineMonths = @{ Revenue=[decimal]33.242; Income=[decimal]-104.039 }
# S&P Global series displayed by Stock Analysis and Simply Wall St, Nov 25/27.
$outside = @{
    2026=@{ Revenue=[decimal]54.661; Income=[decimal]-112.276 }
    2027=@{ Revenue=[decimal]129.789; Income=[decimal]-9.092 }
    2028=@{ Revenue=[decimal]229.874; Income=[decimal]-1.739 }
}
# FactSet averages published in Anue on November 30. No comparable income or share basis.
$factSetRevenue = @{ 2026=[decimal]54.822; 2027=[decimal]131.820; 2028=[decimal]244.435 }
$terminalMonth = [decimal]1/[decimal]12

if (([decimal]48 - [decimal]36) / [decimal]3 - [decimal]24 / [decimal]12 -ne [decimal]2) { throw 'Month bridge check failed.' }
. (Join-Path $PSScriptRoot '04-refute-valuation.ps1') | Out-Null

function Move-ToNovember([decimal]$ytd, [decimal]$fy26, [decimal]$fy27, [decimal]$fy28, [int]$period) {
    if ($period -eq 1) { return $fy27 + ($fy26-$ytd)/[decimal]3 - $fy27*$terminalMonth }
    return $fy28 + ($fy27-$fy28)*$terminalMonth
}

$afterRefute = @{}
foreach ($id in $ids) { $afterRefute[$id] = Build-Case $id $r $true $false $true $true $true }
$series = foreach ($period in 1..2) {
    $outsideRev = Move-ToNovember $filedNineMonths.Revenue $outside[2026].Revenue $outside[2027].Revenue $outside[2028].Revenue $period
    $outsideIncome = Move-ToNovember $filedNineMonths.Income $outside[2026].Income $outside[2027].Income $outside[2028].Income $period
    $factSet = Move-ToNovember $filedNineMonths.Revenue $factSetRevenue[2026] $factSetRevenue[2027] $factSetRevenue[2028] $period
    [pscustomobject]@{ Period=$period; Series='S&P Global display'; Revenue=$outsideRev; NetIncome=$outsideIncome; EPS=$outsideIncome/$shares }
    [pscustomobject]@{ Period=$period; Series='FactSet revenue only'; Revenue=$factSet; NetIncome=$null; EPS=$null }
    [decimal]$weightedRevenue = 0
    [decimal]$weightedIncome = 0
    foreach ($id in $ids) {
        $row = $afterRefute[$id].Rows[$period-1]
        $weightedRevenue += $probability[$id]*$row.Sales
        $weightedIncome += $probability[$id]*$row.NetIncome
        if ($probability[$id] -eq $probability.A) {
            $gap = $outsideIncome-$row.NetIncome
            $scale = ($outsideRev-$row.Sales)*$row.NetIncome/$row.Sales
            [pscustomobject]@{ Period=$period; Series=$id; Revenue=$row.Sales; NetIncome=$row.NetIncome; EPS=$row.NetIncome/$shares;
                TotalGap=$gap; Scale=$scale; BasisAndMargin=$gap-$scale; OperatingMargin=$row.Margin; OperatingIncome=$row.EBIT; Tax=$row.Tax;
                Interest=$row.EBIT-$row.NetIncome-$row.Tax; OwnerCF=$row.OwnerCF }
        }
    }
    $solvent = [decimal]1-$probability.E
    [pscustomobject]@{ Period=$period; Series='Probability-weighted A-D contribution'; Revenue=$weightedRevenue; NetIncome=$weightedIncome; EPS=$weightedIncome/$shares }
    [pscustomobject]@{ Period=$period; Series='Conditional weighted A-D'; Revenue=$weightedRevenue/$solvent; NetIncome=$weightedIncome/$solvent; EPS=$weightedIncome/($solvent*$shares) }
}
$series | Select-Object Period,Series,Revenue,NetIncome,EPS,TotalGap,Scale,BasisAndMargin,OperatingMargin,OperatingIncome,Tax,Interest,OwnerCF | ConvertTo-Csv -NoTypeInformation
