$ErrorActionPreference = 'Stop'

# MarketScreener U.S. Projected Income Statement, retrieved 2026-12-04.
# Values in USD billions. Interest is shown as a positive expense here.
$annualEstimates = @{
    2027 = @{ Revenue=329.826d; EBIT=12.978d; EBT=13.510d; Net=10.149d; Interest=0.1444d }
    2028 = @{ Revenue=355.195d; EBIT=14.318d; EBT=14.910d; Net=11.185d; Interest=0.1383d }
    2029 = @{ Revenue=380.369d; EBIT=15.733d; EBT=16.366d; Net=12.275d; Interest=0.1279d }
}
$quarterEstimates = @{
    2027 = @{ Revenue=74.808d; EBIT=2.781d; EBT=2.909d; Net=2.196d; Interest=0.03463d }
    2028 = @{ Revenue=80.300d; EBIT=3.039d; EBT=3.154d; Net=2.373d; Interest=0.03137d }
}
# Costco FY26 10-K and Q1 FY26 10-Q, used to impute the FY29 Q1
# share for each line when the consensus quarter is outside the public table.
$historyAnnual = @{ Revenue=303.154d; EBIT=11.685d; EBT=12.251d; Net=9.226d; Interest=0.145d }
$historyQuarter = @{ Revenue=67.307d; EBIT=2.463d; EBT=2.583d; Net=2.001d; Interest=0.035d }
$fiscalPriorEnd = @{ 2027=[datetime]'2026-08-30'; 2028=[datetime]'2027-08-29'; 2029=[datetime]'2028-09-03' }
$decemberCut = @{ 2027=[datetime]'2026-12-04'; 2028=[datetime]'2027-12-04'; 2029=[datetime]'2028-12-04' }
$quarterDays = 84d
$shares = 0.4444d
$tax = 0.255d
$probabilities = [ordered]@{ A=0.70d; B=0.20d; C=0.09d; D=0.01d }
$names = [ordered]@{ A='Disciplined Expansion'; B='Overseas Replication'; C='Advantage Erosion'; D='Liquidity Failure' }
$printedValues = [ordered]@{ A=355.91d; B=455.48d; C=179.97d; D=0.00d }
$targetWeighted = 356.43d
$primaryMerchQ1 = 74.36d
$primaryFeesPriorQ1 = 1.329d
$origSbc = 0.924d
$reportedOtherIncomeNet = 0.711d
$morningstarFirm = 276.682d
$morningstarCash = 14.161d
$morningstarDebt = 9.935d
$morningstarShares = 0.444d
$marketscreenerHistNetDebt = -17.387d
$cashAndInvestments = 21.301d
$noteDebt = 6.162d
$leaseDebt = 1.413d
$priorNetDebtPortion = 3.914d

if (1.05d*1.05d -ne 1.1025d) { throw 'Decimal smoke check failed' }
$years = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-annual.csv')
$values = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$properties = @('Revenue','EBIT','EBT','Net','Interest')
$stubs = @{}
foreach ($fy in @(2027,2028,2029)) {
    $elapsed = [decimal]($decemberCut[$fy]-$fiscalPriorEnd[$fy]).Days
    $stub = @{}
    foreach ($property in $properties) {
        $quarter = $annualEstimates[$fy][$property]*$historyQuarter[$property]/$historyAnnual[$property]
        if ($quarterEstimates.ContainsKey($fy)) { $quarter = $quarterEstimates[$fy][$property] }
        $stub[$property] = $quarter*$elapsed/$quarterDays
    }
    $stubs[$fy] = $stub
}

$calendarConsensus = [Collections.Generic.List[object]]::new()
$incomeGaps = [Collections.Generic.List[object]]::new()
foreach ($p in @(1,2)) {
    $f = 2026+$p
    $cons = @{}
    foreach ($property in $properties) {
        $cons[$property] = $annualEstimates[$f][$property]-$stubs[$f][$property]+$stubs[($f+1)][$property]
    }
    $a = $years.Where({ $_.ID -eq 'A' -and $_.Period -eq $p.ToString() })[0]
    $calendarConsensus.Add([pscustomobject]@{ Period=$p; Series='MarketScreener rebased'; Revenue=$cons.Revenue
        NetIncome=$cons.Net; EPS=$cons.Net/$shares })
    $calendarConsensus.Add([pscustomobject]@{ Period=$p; Series='A Disciplined Expansion'; Revenue=[decimal]$a.Revenue
        NetIncome=[decimal]$a.NI; EPS=[decimal]$a.NI/$shares })
    $knownRevenue = 0d
    $knownNet = 0d
    foreach ($id in @('A','B','C')) {
        $out = $years.Where({ $_.ID -eq $id -and $_.Period -eq $p.ToString() })[0]
        $knownRevenue += $probabilities[$id]*[decimal]$out.Revenue
        $knownNet += $probabilities[$id]*[decimal]$out.NI
    }
    $continue = 1d-$probabilities.D
    $calendarConsensus.Add([pscustomobject]@{ Period=$p; Series='Weighted going-concern contribution'; Revenue=$knownRevenue
        NetIncome=$knownNet; EPS=$knownNet/$shares })
    $calendarConsensus.Add([pscustomobject]@{ Period=$p; Series='Weighted conditional on going concern'; Revenue=$knownRevenue/$continue
        NetIncome=$knownNet/$continue; EPS=$knownNet/($continue*$shares) })
    $scale = ($cons.Revenue-[decimal]$a.Revenue)*[decimal]$a.NI/[decimal]$a.Revenue
    $vendorOtherIncome = $cons.EBT-$cons.EBIT+$cons.Interest
    $otherBasis = $vendorOtherIncome*(1d-$tax)
    $interestBasis = ([decimal]$a.Interest-$cons.Interest)*(1d-$tax)
    $basis = $otherBasis+$interestBasis
    $gap = $cons.Net-[decimal]$a.NI
    $margin = $gap-$basis-$scale
    $incomeGaps.Add([pscustomobject]@{
        Period=$p; Gap=$gap; Basis=$basis; Scale=$scale; Margin=$margin
        ReportedInterestVendor=$cons.Interest; ModeledInterest=[decimal]$a.Interest
        OtherIncomeImplied=$vendorOtherIncome; OtherBasis=$otherBasis; InterestBasis=$interestBasis
        ConsensusImpliedTax=1d-$cons.Net/$cons.EBT; ConsensusEBIT=$cons.EBIT; ConsensusEBT=$cons.EBT
    })
}

$economic = foreach ($arc in @('A,1,5','A,5,10','B,1,10','B,10,20','C,1,6','C,6,10')) {
    $id,$first,$last = $arc.Split(',')
    $x = $years.Where({ $_.ID -eq $id -and $_.Period -eq $first })[0]
    $y = $years.Where({ $_.ID -eq $id -and $_.Period -eq $last })[0]
    $extraSales = [decimal]$y.Revenue-[decimal]$x.Revenue
    $extraEbit = [decimal]$y.EBIT-[decimal]$x.EBIT
    $netCapital = ([decimal]$y.Equity+[decimal]$y.Debt)-([decimal]$x.Equity+[decimal]$x.Debt)
    [pscustomobject]@{ ID=$id; From=$first; To=$last; IncrementalEBITShare=$extraEbit/$extraSales
        AddedOperatingCapital=$netCapital; AddedSales=$extraSales }
}

$ids = @($names.Keys)
$weighted = 0d
$probabilityTotal = 0d
$jsonObjects = for ($i=0; $i -lt $ids.Count; $i++) {
    $id = $ids[$i]
    $row = $values.Where({ $_.ID -eq $id })[0]
    if ([decimal]::Round([decimal]$row.Corrected,2) -ne $printedValues[$id] -or
        $probabilities[$id] -ne [decimal]$row.Probability) { throw 'Outcome output mismatch' }
    if ($probabilities[$id] -lt 0.01d -or ($probabilities[$id] -ge 0.10d -and $probabilities[$id]%0.05d -ne 0d)) {
        throw 'Invalid probability increment'
    }
    $weighted += $printedValues[$id]*$probabilities[$id]
    $probabilityTotal += $probabilities[$id]
    '  {"name": "'+$names[$id]+'", "probability": '+$probabilities[$id].ToString('0.00',[Globalization.CultureInfo]::InvariantCulture)+
        ', "fair_value": '+$printedValues[$id].ToString('0.00',[Globalization.CultureInfo]::InvariantCulture)+'}'
}
$jsonBlock = '['+[environment]::NewLine+($jsonObjects -join (','+[environment]::NewLine))+[environment]::NewLine+']'
$parsed = ConvertFrom-Json -InputObject $jsonBlock
if ($parsed.Count -ne 4 -or [math]::Abs($probabilityTotal-1d) -gt 0.000000001d -or
    [decimal]::Round($weighted,2) -ne $targetWeighted) { throw 'Weighted total or JSON length mismatch' }
for ($i=0; $i -lt $ids.Count; $i++) {
    $id = $ids[$i]
    $o = $parsed[$i]
    if (($o.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $o.name -cne $names[$id] -or [decimal]$o.probability -ne $probabilities[$id] -or
        [decimal]$o.fair_value -ne $printedValues[$id]) { throw 'JSON contents mismatch' }
}

$calendarConsensus | Format-Table
$incomeGaps | Format-List
$economic | Format-Table
[pscustomobject]@{
    Stub27=$stubs[2027]; Stub28=$stubs[2028]; Stub29=$stubs[2029]
    PrimarySalesPlusPriorQ1Fees=$primaryMerchQ1+$primaryFeesPriorQ1
    Q1MarketScreenerEstimate=$quarterEstimates[2027].Revenue
    HistoricalOtherIncome=$reportedOtherIncomeNet; HistoricalSBC=$origSbc
    MorningstarDisplayedEquityBridgePerShare=($morningstarFirm+$morningstarCash-$morningstarDebt)/$morningstarShares
    HistoricalNetDebtComparable=$noteDebt+$leaseDebt-$cashAndInvestments
    ScreenerNumericalIdentity=$priorNetDebtPortion-$cashAndInvestments
    ScreenerHistoricalNetDebt=$marketscreenerHistNetDebt
    SumProbabilities=$probabilityTotal; WeightedAsPrinted=$weighted; WeightedAtCent=[decimal]::Round($weighted,2)
} | Format-List
$calendarConsensus | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$incomeGaps | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-gaps.csv')
$jsonBlock
