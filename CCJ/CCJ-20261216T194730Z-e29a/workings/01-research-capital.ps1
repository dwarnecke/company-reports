$ErrorActionPreference = 'Stop'
$usdPerCad = [decimal]1.0704 / [decimal]1.5461
# CAD millions except individual common shares and options.
$cash = [decimal]859.820
$debtBook = [decimal]996.952
$revolver = [decimal]1000
$collateralCash = [decimal]245.947
$wDebt = [decimal]49.236 + [decimal]4819.102
$wCash = [decimal]347.857
$camecoShares = 435532978
$options = 39063
$priorRepurchase = [decimal]429.327
$priorSharesRepurchasedMillions = [decimal]9.5753
$capital = [ordered]@{
    'Cash'=$cash
    'Debt carrying value'=$debtBook
    'Net debt'=($debtBook-$cash)
    'Revolver'=$revolver
    'Pledged cash'=$collateralCash
    '2027 principal'=400
    '2031 principal'=500
    '2042 principal'=100
    'Product loans'=262.684
    'Reclamation and waste provision'=979.229
    'Cash posted with CRA'=209
    'Letters with CRA'=350
    'Cash tax associated with pool reduction'=346
    'Westinghouse gross debt'=$wDebt
    'Westinghouse cash'=$wCash
    'Westinghouse net debt'=($wDebt-$wCash)
    'Cigar Lake acquired fair value net assets'=138.897
    '2007 buyback per share'=($priorRepurchase/$priorSharesRepurchasedMillions)
    'McArthur River life-of-mine cash operating cost per lb'=24.03
    'Cigar Lake life-of-mine cash operating cost per lb'=23.94
}
if (([decimal]8/2) -ne 4) { throw 'Known calculation failed' }
foreach ($entry in $capital.GetEnumerator()) {
    '{0}: USD {1:F2} (CAD {2})' -f $entry.Key,([decimal]$entry.Value*$usdPerCad),$entry.Value
}
'Diluted gross share proxy: {0}' -f ($camecoShares+$options)
'EBIT coverage of debt interest and total finance cost: {0:F2}x and {1:F2}x' -f ([decimal]488278/51458),([decimal]488278/118899)
'2025 WEC owner distribution over USD2.1bn acquisition cost: {0:P1}. Excluding Dukovany tranche: {1:P1}.' -f ([decimal]220.5/2100),([decimal]49/2100)

