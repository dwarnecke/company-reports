# Anthropic, PBC (proposed Nasdaq: ANT) research-stage baseline calculations.
# All monetary inputs are USD millions; share inputs are millions of shares.
# Source inputs: Anthropic S-1/A No. 2 filed 2026-11-10, financial statements
# and notes for 2023-2025 and the nine months ended 2025-09-30 / 2026-09-30.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required arithmetic sanity check.
[decimal]$knownA = 1.2
[decimal]$knownB = 3.4
if (($knownA + $knownB) -ne [decimal]4.6) { throw 'Decimal arithmetic test failed.' }
Write-Output ('Decimal test: 1.2 + 3.4 = {0}' -f ($knownA + $knownB))

function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function TTM([decimal]$fy, [decimal]$currentYtd, [decimal]$priorYtd) { return $fy + $currentYtd - $priorYtd }
function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return $null }
    return ($numerator / $denominator) * (D '100')
}
function Fmt([decimal]$value, [int]$places = 3) {
    return $value.ToString(('N' + $places), [Globalization.CultureInfo]::InvariantCulture)
}

$periods = @(
    [pscustomobject]@{ Period='FY2023'; Revenue=D '41'; NetIncome=D '-1531'; DA=D '3'; Capex=D '2'; LeasePrepay=D '0'; SBC=D '29'; CostRevenue=D '26'; OperatingExpense=D '592'; Compute=D '433'; AR=D '-10'; Prepaids=D '-1253'; AP=D '84'; DeferredRevenue=D '7'; ConvertibleNoteCash=D '1750'; FinanceLeasePrincipal=D '0' },
    [pscustomobject]@{ Period='FY2024'; Revenue=D '386'; NetIncome=D '-8309'; DA=D '21'; Capex=D '15'; LeasePrepay=D '0'; SBC=D '192'; CostRevenue=D '752'; OperatingExpense=D '3366'; Compute=D '2522'; AR=D '-90'; Prepaids=D '-3190'; AP=D '222'; DeferredRevenue=D '21'; ConvertibleNoteCash=D '6050'; FinanceLeasePrincipal=D '0' },
    # FY2025 and 9M2025 SBC use the functional/segment expense presentation.
    # The cash-flow statement add-back is $7m lower in both periods; the difference
    # is the 2025 repurchase-related SBC classification and cancels in the TTM bridge.
    [pscustomobject]@{ Period='FY2025'; Revenue=D '4585'; NetIncome=D '-41965'; DA=D '40'; Capex=D '131'; LeasePrepay=D '54'; SBC=D '1165'; CostRevenue=D '2773'; OperatingExpense=D '12645'; Compute=D '7326'; AR=D '-834'; Prepaids=D '1771'; AP=D '2079'; DeferredRevenue=D '241'; ConvertibleNoteCash=D '3450'; FinanceLeasePrincipal=D '0' },
    [pscustomobject]@{ Period='9M2025'; Revenue=D '2545'; NetIncome=D '-25107'; DA=D '24'; Capex=D '111'; LeasePrepay=D '51'; SBC=D '591'; CostRevenue=D '1796'; OperatingExpense=D '7769'; Compute=D '4381'; AR=D '-500'; Prepaids=D '779'; AP=D '1867'; DeferredRevenue=D '194'; ConvertibleNoteCash=D '2050'; FinanceLeasePrincipal=D '0' },
    [pscustomobject]@{ Period='9M2026'; Revenue=D '33242'; NetIncome=D '-104039'; DA=D '250'; Capex=D '925'; LeasePrepay=D '1955'; SBC=D '3255'; CostRevenue=D '4812'; OperatingExpense=D '34502'; Compute=D '18808'; AR=D '-7076'; Prepaids=D '1435'; AP=D '4377'; DeferredRevenue=D '1702'; ConvertibleNoteCash=D '0'; FinanceLeasePrincipal=D '88' }
)

foreach ($p in $periods) {
    # Cash-flow statement signs: negative is a use, positive is a source.
    $p | Add-Member NoteProperty WCCashEffect ($p.AR + $p.Prepaids + $p.AP + $p.DeferredRevenue)
    $p | Add-Member NoteProperty WCInvestment ((D '0') - $p.WCCashEffect)
    $p | Add-Member NoteProperty GrossProfit ($p.Revenue - $p.CostRevenue)
    $p | Add-Member NoteProperty OperatingIncome ($p.Revenue - $p.OperatingExpense)
    $p | Add-Member NoteProperty NetBorrowing ($p.ConvertibleNoteCash - $p.FinanceLeasePrincipal)
}

$fy = $periods | Where-Object Period -eq 'FY2025'
$cy = $periods | Where-Object Period -eq '9M2026'
$py = $periods | Where-Object Period -eq '9M2025'
$ttm = [pscustomobject]@{
    Period='TTM 2026-09-30'
    Revenue=TTM $fy.Revenue $cy.Revenue $py.Revenue
    NetIncome=TTM $fy.NetIncome $cy.NetIncome $py.NetIncome
    DA=TTM $fy.DA $cy.DA $py.DA
    Capex=TTM $fy.Capex $cy.Capex $py.Capex
    LeasePrepay=TTM $fy.LeasePrepay $cy.LeasePrepay $py.LeasePrepay
    SBC=TTM $fy.SBC $cy.SBC $py.SBC
    CostRevenue=TTM $fy.CostRevenue $cy.CostRevenue $py.CostRevenue
    OperatingExpense=TTM $fy.OperatingExpense $cy.OperatingExpense $py.OperatingExpense
    Compute=TTM $fy.Compute $cy.Compute $py.Compute
    WCCashEffect=TTM $fy.WCCashEffect $cy.WCCashEffect $py.WCCashEffect
    WCInvestment=TTM $fy.WCInvestment $cy.WCInvestment $py.WCInvestment
    NetBorrowing=TTM $fy.NetBorrowing $cy.NetBorrowing $py.NetBorrowing
}
$ttm | Add-Member NoteProperty GrossProfit ($ttm.Revenue - $ttm.CostRevenue)
$ttm | Add-Member NoteProperty OperatingIncome ($ttm.Revenue - $ttm.OperatingExpense)

Write-Output ''
Write-Output 'Baseline TTM bridge (USD millions): FY2025 + 9M2026 - 9M2025'
foreach ($line in @('Revenue','NetIncome','DA','Capex','WCInvestment','LeasePrepay','SBC','NetBorrowing')) {
    Write-Output ('{0,-16} {1,12} + {2,12} - {3,12} = {4,12}' -f $line,(Fmt $fy.$line),(Fmt $cy.$line),(Fmt $py.$line),(Fmt $ttm.$line))
}

Write-Output ''
Write-Output 'History and TTM ratios:'
$allPeriods = @($periods) + @($ttm)
foreach ($p in $allPeriods) {
    Write-Output ('{0,-17} Gross margin={1,10}%  Op margin={2,10}%  Capex/rev={3,10}%  D&A/rev={4,10}%  WC invest/rev={5,10}%  SBC/rev={6,10}%  Rev/compute={7,10}x' -f
        $p.Period,
        (Fmt (Pct $p.GrossProfit $p.Revenue)),
        (Fmt (Pct $p.OperatingIncome $p.Revenue)),
        (Fmt (Pct $p.Capex $p.Revenue)),
        (Fmt (Pct $p.DA $p.Revenue)),
        (Fmt (Pct $p.WCInvestment $p.Revenue)),
        (Fmt (Pct $p.SBC $p.Revenue)),
        (Fmt ($p.Revenue / $p.Compute)))
}

# Additional TTM disaggregation.
[decimal]$ttmConsumption = TTM (D '3796') (D '26306') (D '2125')
[decimal]$ttmSubscription = TTM (D '789') (D '6936') (D '420')
[decimal]$ttmUS = TTM (D '3362') (D '23470') (D '1810')
[decimal]$ttmInternational = TTM (D '1223') (D '9772') (D '735')
[decimal]$ttmFVConvertible = TTM (D '34308') (D '94324') (D '20107')
[decimal]$ttmFVOther = TTM (D '0') (D '10277') (D '0')
[decimal]$ttmDonationMatch = TTM (D '541') (D '2086') (D '0')
[decimal]$ttmInterestIncome = TTM (D '431') (D '2359') (D '239')
Write-Output ''
Write-Output 'TTM disaggregation / normalization inventory (USD millions):'
Write-Output ('Consumption revenue={0}; Subscription revenue={1}; US={2}; International={3}' -f (Fmt $ttmConsumption),(Fmt $ttmSubscription),(Fmt $ttmUS),(Fmt $ttmInternational))
Write-Output ('FV convertible/derivative/SAFE expense={0}; other financial-instrument FV expense={1}; donation-match liability charge={2}; interest income={3}' -f (Fmt $ttmFVConvertible),(Fmt $ttmFVOther),(Fmt $ttmDonationMatch),(Fmt $ttmInterestIncome))

# Owner-cash bridge using reported net loss only. This is deliberately not a
# normalized owner-cash estimate; normalization choices belong to the model stage.
[decimal]$reportedOwnerCash = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WCInvestment - $ttm.LeasePrepay + $ttm.NetBorrowing
Write-Output ''
Write-Output 'Mechanical reported owner-cash bridge (not normalized; USD millions):'
Write-Output ('{0} net loss + {1} D&A - {2} capex - ({3}) WC investment - {4} lease/equipment prepayments + {5} net borrowing = {6}' -f
    (Fmt $ttm.NetIncome),(Fmt $ttm.DA),(Fmt $ttm.Capex),(Fmt $ttm.WCInvestment),(Fmt $ttm.LeasePrepay),(Fmt $ttm.NetBorrowing),(Fmt $reportedOwnerCash))

# Cash / investments and operating-cash judgment.
[decimal]$actualCashAndInvestments = D '131845'
[decimal]$proFormaCashAndInvestments = D '212684'
[decimal]$restrictedCash = D '2540'
[decimal]$nextTwelveMonthCommitments = D '70700'
[decimal]$minimumLiquidityCovenant = D '5000'
[decimal]$minimumOperatingBalanceJudgment = $nextTwelveMonthCommitments + $minimumLiquidityCovenant
[decimal]$actualExcess = $actualCashAndInvestments - $minimumOperatingBalanceJudgment
[decimal]$proFormaExcess = $proFormaCashAndInvestments - $minimumOperatingBalanceJudgment
Write-Output ''
Write-Output 'Excess-asset boundary (USD millions):'
Write-Output ('Minimum operating balance judgment = {0} next-12-month commitments + {1} covenant buffer = {2}' -f (Fmt $nextTwelveMonthCommitments),(Fmt $minimumLiquidityCovenant),(Fmt $minimumOperatingBalanceJudgment))
Write-Output ('Actual cash + short-term investments {0} - minimum = excess {1}; restricted cash {2} is excluded' -f (Fmt $actualCashAndInvestments),(Fmt $actualExcess),(Fmt $restrictedCash))
Write-Output ('Pro forma as adjusted cash + investments {0} - minimum = excess {1}' -f (Fmt $proFormaCashAndInvestments),(Fmt $proFormaExcess))

# Gross fully diluted economic share count at the proposed offering structure.
# Class N shares held by the wholly owned public-benefit subsidiary are excluded.
[decimal]$proFormaA = D '7427.991791'
[decimal]$proFormaNOutside = D '4811.839840'
[decimal]$options = D '1774.342693'
[decimal]$optionStrike = D '2.91'
[decimal]$unvestedRSUs = D '1026.660010'
[decimal]$postSeptemberRSUs = D '47.041287'
[decimal]$postSeptemberAcquisitionA = D '0.561963'
[decimal]$postSeptemberAcquisitionN = D '0.848882'
[decimal]$vestedMatchingObligation = D '553.441297'
[decimal]$postSeptemberMatchingIssuance = D '27.991850'
[decimal]$baseEconomicShares = $proFormaA + $proFormaNOutside
[decimal]$grossFullyDilutedShares = $baseEconomicShares + $options + $unvestedRSUs + $postSeptemberRSUs + $postSeptemberAcquisitionA + $postSeptemberAcquisitionN + $vestedMatchingObligation + $postSeptemberMatchingIssuance
[decimal]$optionExerciseProceeds = $options * $optionStrike
[decimal]$underwriterOptionShares = D '123.750000'
Write-Output ''
Write-Output 'Gross fully diluted economic shares (millions):'
Write-Output ('Base pro forma A {0} + outside-held N {1} = {2}' -f (Fmt $proFormaA 6),(Fmt $proFormaNOutside 6),(Fmt $baseEconomicShares 6))
Write-Output ('+ options {0} + unvested/post-period RSUs {1} + post-period acquisition shares {2} + vested/issued matching shares {3} = {4}' -f
    (Fmt $options 6),(Fmt ($unvestedRSUs+$postSeptemberRSUs) 6),(Fmt ($postSeptemberAcquisitionA+$postSeptemberAcquisitionN) 6),(Fmt ($vestedMatchingObligation+$postSeptemberMatchingIssuance) 6),(Fmt $grossFullyDilutedShares 6))
Write-Output ('If gross option shares are used, add exercise proceeds of ${0} million once. Underwriter option {1} million shares is excluded because exercise is not established.' -f (Fmt $optionExerciseProceeds),(Fmt $underwriterOptionShares 6))

# Reconciliation checks.
if ($ttm.Revenue -ne (D '35282')) { throw 'TTM revenue check failed.' }
if ($ttm.NetIncome -ne (D '-120897')) { throw 'TTM net income check failed.' }
if ($ttm.DA -ne (D '266')) { throw 'TTM D&A check failed.' }
if ($ttm.Capex -ne (D '945')) { throw 'TTM capex check failed.' }
if ($ttm.WCInvestment -ne (D '-1355')) { throw 'TTM working-capital check failed.' }
if ($ttm.SBC -ne (D '3829')) { throw 'TTM SBC check failed.' }
if ($ttm.Revenue -ne ($ttmConsumption + $ttmSubscription)) { throw 'TTM revenue-type disaggregation check failed.' }
if ($ttm.Revenue -ne ($ttmUS + $ttmInternational)) { throw 'TTM geography disaggregation check failed.' }
Write-Output ''
Write-Output 'All reconciliation checks passed.'
