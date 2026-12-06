# Opendoor Technologies Inc. (OPEN) review-stage calculations
# Financial statement amounts are USD millions except per-share amounts.
# Review inputs: refute-corrected outcomes as of the 2026-11-11 valuation date.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function RDec([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}

# Load the model drivers and the independently implemented DCF from the refute stage.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

$changedIds = @('A','B','C')
$earlierCorrectedValues = [ordered]@{
    A = RDec '0.223066452930'
    B = RDec '0.705915242188'
    C = RDec '2.537362915361'
}
$fullQ4TaxEstimate = RDec '1'
$elapsedDays = RDec '41'
$quarterDays = RDec '92'
$elapsedTax = $fullQ4TaxEstimate*$elapsedDays/$quarterDays
$futureTax = $fullQ4TaxEstimate-$elapsedTax
$period1DiscountFactor = (RDec '1')+$r
$futureTaxPv = $futureTax/$period1DiscountFactor

Write-Output 'Arithmetic and timing tests'
$arithmeticTest = (RDec '2')+(RDec '3')
Write-Output ("2 + 3={0}; expected 5; pass={1}" -f $arithmeticTest,($arithmeticTest -eq (RDec '5')))
Write-Output ("Q4 tax={0:N12}; elapsed 41/92={1:N12}; future 51/92={2:N12}; sum={3:N12}; pass={4}" -f $fullQ4TaxEstimate,$elapsedTax,$futureTax,($elapsedTax+$futureTax),(($elapsedTax+$futureTax) -eq $fullQ4TaxEstimate))
Write-Output ("P1 discount factor={0:N12}; future-tax PV={1:N12}; per-share effect={2:N12}" -f $period1DiscountFactor,$futureTaxPv,(-$futureTaxPv/$dilutedShares))

$reviewResults = @{}
Write-Output ''
Write-Output 'Changed period-1 schedule rows only'
Write-Output 'ID | End date | Revenue | tax before | tax after | NI before | NI after | owner cash before | owner cash after | PV owner cash before | PV owner cash after'
foreach ($id in $changedIds) {
    $scenario = $scenarios | Where-Object {$_.ID -eq $id}
    $fresh = Invoke-IndependentDcf $scenario $r $false $false
    $p1 = $fresh.Rows[0]
    [decimal]$taxAfter = $p1.Tax+$futureTax
    [decimal]$netIncomeAfter = $p1.NetIncome-$futureTax
    [decimal]$ownerCashAfter = $p1.OwnerCash-$futureTax
    [decimal]$pvOwnerCashAfter = $p1.PvOwnerCash-$futureTaxPv
    [decimal]$pvExplicitAfter = $fresh.PvExplicit-$futureTaxPv
    [decimal]$terminalValueAt10 = $fresh.PvTerminal*(Pow-Decimal ((RDec '1')+$r) 10)
    [decimal]$unflooredAfter = $fresh.UnflooredEquityValue-$futureTaxPv
    [decimal]$equityAfter = if($unflooredAfter -gt 0){$unflooredAfter}else{0}
    [decimal]$perShareAfter = $equityAfter/$dilutedShares
    $reviewResults[$id]=[pscustomobject]@{
        Fresh=$fresh; TaxAfter=$taxAfter; NetIncomeAfter=$netIncomeAfter; OwnerCashAfter=$ownerCashAfter;
        PvOwnerCashAfter=$pvOwnerCashAfter; PvExplicitAfter=$pvExplicitAfter; TerminalValueAt10=$terminalValueAt10;
        UnflooredAfter=$unflooredAfter; PerShareAfter=$perShareAfter
    }
    Write-Output ("{0} | 2027-11-11 | {1:N12} | {2:N12} | {3:N12} | {4:N12} | {5:N12} | {6:N12} | {7:N12} | {8:N12} | {9:N12}" -f $id,$p1.Revenue,$p1.Tax,$taxAfter,$p1.NetIncome,$netIncomeAfter,$p1.OwnerCash,$ownerCashAfter,$p1.PvOwnerCash,$pvOwnerCashAfter)
}

Write-Output ''
Write-Output 'Fresh valuation reconstruction for changed outcomes'
Write-Output 'ID | corrected PV explicit | terminal value at P10 | PV terminal | excess assets | post-BS adjustment | corrected unfloored equity | corrected/share | earlier/share | difference'
foreach ($id in $changedIds) {
    $x=$reviewResults[$id]
    Write-Output ("{0} | {1:N12} | {2:N12} | {3:N12} | {4:N12} | {5:N12} | {6:N12} | {7:N12} | {8:N12} | {9:N12}" -f $id,$x.PvExplicitAfter,$x.TerminalValueAt10,$x.Fresh.PvTerminal,$excessAssets,$postBalanceSheetOwnerCashAdjustment,$x.UnflooredAfter,$x.PerShareAfter,$earlierCorrectedValues[$id],($x.PerShareAfter-$earlierCorrectedValues[$id]))
}

# Reproduce all other applied refute findings.
Write-Output ''
Write-Output 'R1 pre-fade diagnostic correction reproduction'
Write-Output 'ID | published flawed diagnostic | capex-formula corrected plus R8 | signed effect'
foreach($scenario in $scenarios){
    $published=($results | Where-Object {$_.Base.Scenario.ID -eq $scenario.ID}).PreFade.PerShare
    $preFadeScenario=New-PreFadeScenario $scenario
    $correctedDiagnostic=Invoke-IndependentDcf $preFadeScenario $r $false $true
    [decimal]$afterR8=if($correctedDiagnostic.PerShare -gt 0){$correctedDiagnostic.PerShare-$futureTaxPv/$dilutedShares}else{0}
    if($afterR8 -lt 0){$afterR8=0}
    Write-Output ("{0} | {1:N12} | {2:N12} | {3:N12}" -f $scenario.ID,$published,$afterR8,($afterR8-$published))
}

Write-Output ''
Write-Output 'R3 moat-classification valuation check'
Write-Output 'ID | terminal implied RONIC | hurdle | above hurdle'
foreach($bundle in $results){
    $base=$bundle.Base
    Write-Output ("{0} | {1:P9} | {2:P9} | {3}" -f $base.Scenario.ID,$base.TerminalImpliedRonic,$r,($base.TerminalImpliedRonic -gt $r))
}

Write-Output ''
Write-Output 'R4 Controlled Runoff description check'
Write-Output 'Period | revenue | owner cash | owner-cash margin'
foreach($row in $auditBase['E'].Rows | Select-Object -First 5){
    Write-Output ("{0} | {1:N12} | {2:N12} | {3:P9}" -f $row.Period,$row.Revenue,$row.OwnerCash,($row.OwnerCash/$row.Revenue))
}
Write-Output ("E corrected value={0:N12}; floor binds={1}" -f $taxCorrected['E'].PerShare,($auditBase['E'].UnflooredPerShare -lt 0))

# Final cent-rounded outcome table and the exact bare-array JSON payload.
$finalOutcomes = @(
    [pscustomobject][ordered]@{id='A';name='Fee Platform';description='Listing, mortgage, title, escrow and other fee services become primary, principal inventory shrinks, and stabilized owner cash margin reaches 5% to 8% with little working-capital investment.';probability=(RDec '0.18');fair_value=(RDec '0.22')},
    [pscustomobject][ordered]@{id='B';name='Integrated Hybrid';description='Cash and Cash Now, More Later remain material alongside growing fee services, facilities remain available, and stabilized owner cash margin reaches 1.5% to 3%.';probability=(RDec '0.20');fair_value=(RDec '0.71')},
    [pscustomobject][ordered]@{id='C';name='Underwriting Scale';description='Principal underwriting remains dominant while data and execution lift contribution margin to roughly 6% to 7% and owner cash margin to 2% to 3% with workable financing.';probability=(RDec '0.10');fair_value=(RDec '2.54')},
    [pscustomobject][ordered]@{id='D';name='Marginal Survivor';description='The mixed business survives with intermittent contribution coverage and recurring funding needs but no durable economics, leaving normalized owner cash around negative 1% to positive 0.5%.';probability=(RDec '0.26');fair_value=(RDec '0.00')},
    [pscustomobject][ordered]@{id='E';name='Controlled Runoff';description='Principal acquisition is wound down without default, inventory sales repay asset debt, and deeply negative runoff cash flow plus an undersized fee business leave common equity at zero.';probability=(RDec '0.18');fair_value=(RDec '0.00')},
    [pscustomobject][ordered]@{id='F';name='Restructuring';description='A housing or inventory loss combines with adverse regulation or unavailable funding, causing default or restructuring and no recovery for current common equity.';probability=(RDec '0.08');fair_value=(RDec '0.00')}
)

[decimal]$internalProbability=0
[decimal]$internalWeighted=0
foreach($scenario in $scenarios){
    $internalProbability += $scenario.Probability
    $internalWeighted += $scenario.Probability*$taxCorrected[$scenario.ID].PerShare
}
[decimal]$jsonProbability=0
[decimal]$jsonWeighted=0
foreach($outcome in $finalOutcomes){
    $jsonProbability += $outcome.probability
    $jsonWeighted += $outcome.probability*$outcome.fair_value
}
$jsonText=$finalOutcomes | ConvertTo-Json -Depth 4 -Compress
$parsed=$jsonText | ConvertFrom-Json
$expectedProperties=@('description','fair_value','id','name','probability')
$propertyShapePass=$true
foreach($item in $parsed){
    $actualProperties=@($item.PSObject.Properties.Name | Sort-Object)
    if(@(Compare-Object $expectedProperties $actualProperties).Count -ne 0){$propertyShapePass=$false}
}
$uniqueIds=@($parsed.id | Sort-Object -Unique).Count

Write-Output ''
Write-Output 'Final table and JSON checks'
Write-Output ("Internal probability={0:N12}; pass={1}" -f $internalProbability,([math]::Abs($internalProbability-(RDec '1')) -le (RDec '0.000000001')))
Write-Output ("Internal weighted={0:N12}; rounded={1:N2}" -f $internalWeighted,[math]::Round($internalWeighted,2,[MidpointRounding]::AwayFromZero))
Write-Output ("Cent-table probability={0:N12}; weighted={1:N12}; rounded={2:N2}" -f $jsonProbability,$jsonWeighted,[math]::Round($jsonWeighted,2,[MidpointRounding]::AwayFromZero))
Write-Output ("JSON parses=True; count={0}; unique IDs={1}; exact-property-shape={2}" -f $parsed.Count,$uniqueIds,$propertyShapePass)
Write-Output $jsonText
