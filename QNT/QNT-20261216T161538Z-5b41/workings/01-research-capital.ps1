$ErrorActionPreference = 'Stop'

# The November 9 legal count from the cover and December prospectus, and
# September 30 awards in 10-Q Note 16. One common unit for one Class A share.
$classA = [decimal]45555575
$outsideUnits = [decimal]220260482
$septemberA = [decimal]43313266
$septemberOutsideUnits = [decimal]222338654
$commerceShares = [decimal]2369528
$rsus2023 = [decimal]189452
$rsus2026 = [decimal]5584728
$options = [decimal]122791
$honeywellUnits = [decimal]124628729
$withheldShares = [decimal]72863
$withheldCost = [decimal]3803000
$licenseCurrent = [decimal]4607
$licenseLongTerm = [decimal]55345
$unbilledContractRevenueM = [decimal]149.4
$withinOneYear = [decimal]0.469
$cashSeptemberM = [decimal]1936.114
$monarchNoteM = [decimal]40

$basic = $classA + $outsideUnits
$diluted = $basic + $rsus2023 + $rsus2026 + $options
Write-Output "September Class A equivalent legal base: $($septemberA + $septemberOutsideUnits)"
Write-Output "November Class A equivalent legal base: $basic"
Write-Output "Diluted Class A equivalent, gross as exercised: $diluted"
Write-Output "Diluted with option strike proceeds left out and option shares excluded: $($diluted - $options)"
Write-Output "Diluted if all Commerce shares are cancelled: $($diluted - $commerceShares)"
Write-Output ('Honeywell legal voting-equivalent share, before voting restrictions: {0:P2}' -f ($honeywellUnits / $basic))
Write-Output ('Treasury stock cost per share from exchange withholding: ${0:F2}' -f ($withheldCost / $withheldShares))
Write-Output ('License payable book principal: ${0:F3}m' -f (($licenseCurrent + $licenseLongTerm) / 1000))
Write-Output ('September RPO expected within one year: ${0:F2}m' -f ($unbilledContractRevenueM * $withinOneYear))
Write-Output ('Cash after Monarch funding, holding all other post-quarter flows out: ${0:F3}m' -f ($cashSeptemberM - $monarchNoteM))
