# Final review-stage independent recomputation of the corrected StandardAero DCF.
# Valuation date 2026-11-15; USD millions except ratios and per-share values.
$ErrorActionPreference = 'Stop'
function Dec([string]$x) { [decimal]$x }
$arithmeticTest = ((Dec '100') + (Dec '20')) / (Dec '2')
if ($arithmeticTest -ne (Dec '60')) { throw 'Decimal arithmetic test failed.' }

# Rebuild the corrected TTM baseline from filing line items.
$baseline = [ordered]@{}
$baseline.Revenue = (Dec '6062.513') + (Dec '4783.999') - (Dec '4462.493')
$baseline.NetIncome = (Dec '277.417') + (Dec '270.007') - (Dec '198.776')
$baseline.DA = (Dec '193.664') + (Dec '147.193') - (Dec '145.329')
$baseline.Capex = (Dec '82.408') + (Dec '67.343') - (Dec '66.733')
$baseline.WorkingCapital = (Dec '174.033') + (Dec '336.675') - (Dec '342.757')
$baseline.Intangibles = (Dec '30.403') + (Dec '180.595') - (Dec '30.000')
$baseline.Acquisitions = (Dec '-1.285') + (Dec '33.142') - (Dec '-1.285')
$baseline.AgreementRepayments = (Dec '2.058') + (Dec '1.340') - (Dec '1.503')
$baseline.OtherReinvestment = $baseline.Intangibles + $baseline.Acquisitions + $baseline.AgreementRepayments
$baseline.NetBorrowing = ((Dec '715') - (Dec '738.449')) + ((Dec '455') - (Dec '202.613')) - ((Dec '545') - (Dec '452.573'))
$baseline.OwnerBeforeFinancing = $baseline.NetIncome + $baseline.DA - $baseline.Capex - $baseline.WorkingCapital - $baseline.OtherReinvestment
$baseline.OwnerAfterFinancing = $baseline.OwnerBeforeFinancing + $baseline.NetBorrowing

# Common model constants and period-1 timing components.
$r = (Dec '.0515') + (Dec '.0441')
$taxRate = Dec '.24'
$sbcRatio = Dec '.003'
$normalizedRecurringRatio = Dec '.002'
$shares = Dec '328.498879'
$excessAssets = Dec '91.329'
$openingDebt = Dec '2499.233'
$openingIC = Dec '5109.067'
$openingNWC = Dec '1669.515'
$openingLongAssets = $openingIC - $openingNWC
$L = $openingDebt / $openingIC
$q4Fraction = (Dec '46') / (Dec '92')
$fy27Fraction = (Dec '319') / (Dec '365')
$fy26Engine = Dec '5820'
$fy26CRS = Dec '765'
$ytdEngine = Dec '4220.985'
$ytdCRS = Dec '563.014'
$q4Engine = $fy26Engine - $ytdEngine
$q4CRS = $fy26CRS - $ytdCRS
$interestRates = @('.057','.057','.057','.060','.060','.060','.060','.060','.060','.060') | ForEach-Object { Dec $_ }

function New-Case($id,$name,$probability,$g,$fyEngineGrowth,$fyCRSGrowth,$engineGrowth,$crsGrowth,$engineMargin,$crsMargin,$corporate,$da,$capex,$nwc,$other) {
    [pscustomobject]@{
        ID=$id; Name=$name; Probability=(Dec $probability); G=(Dec $g)
        FYEngineGrowth=(Dec $fyEngineGrowth); FYCRSGrowth=(Dec $fyCRSGrowth)
        EngineGrowth=@($engineGrowth | ForEach-Object { Dec $_ }); CRSGrowth=@($crsGrowth | ForEach-Object { Dec $_ })
        EngineMargin=@($engineMargin | ForEach-Object { Dec $_ }); CRSMargin=@($crsMargin | ForEach-Object { Dec $_ })
        Corporate=@($corporate | ForEach-Object { Dec $_ }); DA=@($da | ForEach-Object { Dec $_ })
        Capex=@($capex | ForEach-Object { Dec $_ }); NWC=@($nwc | ForEach-Object { Dec $_ }); Other=@($other | ForEach-Object { Dec $_ })
    }
}

$cases = @(
    (New-Case 'O1' 'Platform flywheel' '.28' '.025' '.105' '.120' `
        @('.095','.085','.075','.065','.055','.047','.040','.034','.030') @('.110','.100','.090','.080','.070','.060','.050','.040','.035') `
        @('.150','.153','.156','.159','.162','.157','.151','.144','.137','.130') @('.275','.282','.290','.295','.300','.282','.265','.247','.230','.210') `
        @('.0165','.0164','.0163','.0162','.0160','.0159','.0158','.0156','.0153','.0150') @('.031','.0305','.030','.0295','.029','.028','.027','.0265','.026','.025') `
        @('.017','.018','.019','.019','.018','.018','.018','.0175','.017','.017') @('.250','.245','.240','.235','.230','.225','.218','.212','.205','.200') `
        @('.012','.012','.013','.014','.015','.018','.022','.025','.028','.030')),
    (New-Case 'O2' 'Diversified conversion' '.40' '.025' '.070' '.080' `
        @('.070','.065','.060','.055','.050','.045','.040','.035','.030') @('.080','.075','.070','.060','.055','.050','.045','.040','.033') `
        @('.145','.147','.149','.151','.152','.147','.141','.135','.130','.125') @('.265','.270','.273','.275','.275','.260','.245','.230','.215','.200') `
        @('.0165','.0164','.0163','.0162','.0160','.0160','.0160','.0160','.0160','.0160') @('.031','.0305','.030','.0295','.029','.0285','.028','.0275','.027','.026') `
        @('.016','.0165','.017','.017','.017','.017','.017','.017','.017','.017') @('.260','.255','.250','.245','.240','.236','.232','.228','.224','.220') `
        @('.010','.011','.012','.013','.014','.017','.020','.022','.024','.025')),
    (New-Case 'O3' 'Reinvestment treadmill' '.21' '.025' '.090' '.100' `
        @('.085','.080','.070','.060','.055','.050','.045','.040','.032') @('.090','.085','.075','.065','.058','.052','.047','.040','.034') `
        @('.140','.142','.144','.145','.145','.140','.135','.130','.125','.120') @('.255','.258','.260','.260','.260','.245','.230','.215','.200','.190') `
        @('.017','.017','.017','.017','.017','.0172','.0174','.0176','.0178','.018') @('.031','.0308','.0305','.030','.0295','.029','.0285','.028','.0275','.027') `
        @('.018','.0185','.019','.019','.019','.019','.0185','.018','.018','.018') @('.280','.282','.283','.283','.282','.280','.278','.275','.272','.270') `
        @('.018','.019','.020','.021','.022','.023','.024','.025','.025','.025')),
    (New-Case 'O4' 'OEM squeeze' '.09' '.015' '-.020' '-.040' `
        @('-.020','-.010','0','.010','.015','.020','.020','.020','.017') @('-.040','-.020','0','.010','.015','.020','.022','.022','.018') `
        @('.120','.117','.114','.110','.108','.104','.100','.096','.093','.090') @('.220','.215','.210','.205','.200','.190','.180','.170','.160','.150') `
        @('.019','.019','.019','.0192','.0194','.0196','.0198','.020','.020','.020') @('.032','.032','.032','.0318','.0315','.0312','.031','.0305','.030','.030') `
        @('.013','.013','.013','.0135','.014','.014','.0145','.015','.015','.015') @('.270','.270','.268','.265','.263','.260','.258','.255','.252','.250') `
        @('.005','.005','.005','.006','.006','.006','.007','.007','.008','.008'))
)

function Build-Case([pscustomobject]$case,[bool]$holdPeriod5Ratios=$false,[bool]$useExplicitTopups=$true,[bool]$respectTerminalBase=$true) {
    $engine = @((($q4Engine * $q4Fraction) + ($fy26Engine * (1 + $case.FYEngineGrowth) * $fy27Fraction)))
    $crs = @((($q4CRS * $q4Fraction) + ($fy26CRS * (1 + $case.FYCRSGrowth) * $fy27Fraction)))
    for ($i=1; $i -lt 10; $i++) {
        $engine += $engine[$i-1] * (1 + $case.EngineGrowth[$i-1])
        $crs += $crs[$i-1] * (1 + $case.CRSGrowth[$i-1])
    }

    $operating = @()
    for ($i=0; $i -lt 10; $i++) {
        $j = if ($holdPeriod5Ratios -and $i -ge 5) { 4 } else { $i }
        $revenue = $engine[$i] + $crs[$i]
        $ebitda = ($engine[$i] * $case.EngineMargin[$j]) + ($crs[$i] * $case.CRSMargin[$j]) - ($revenue * ($case.Corporate[$j] + $sbcRatio + $normalizedRecurringRatio))
        $da = $revenue * $case.DA[$j]
        $ebit = $ebitda - $da
        $operating += [pscustomobject]@{Period=$i+1;Revenue=$revenue;EBITDA=$ebitda;DA=$da;EBIT=$ebit;NOPAT=$ebit*(1-$taxRate);RatioIndex=$j}
    }

    $targetIC = $operating[9].NOPAT / $r
    $debt = $openingDebt; $nwc = $openingNWC; $longAssets = $openingLongAssets; $ic = $openingIC
    $discountFactor = Dec '1'; $pvExplicit = Dec '0'; $rows = @()
    for ($i=0; $i -lt 10; $i++) {
        $op = $operating[$i]
        $interest = $debt * $interestRates[$i]
        $pretax = $op.EBIT - $interest
        $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { Dec '0' }
        $netIncome = $pretax - $tax
        $j = $op.RatioIndex
        $capex = $op.Revenue * $case.Capex[$j]
        $endingNWC = $op.Revenue * $case.NWC[$j]
        $wcInvestment = $endingNWC - $nwc
        $baseOther = $op.Revenue * $case.Other[$j]
        $other = $baseOther
        if ($useExplicitTopups -and $i -ge 5) {
            $capitalPath = $rows[4].EndingIC + (($targetIC - $rows[4].EndingIC) * ([decimal]($i-4) / (Dec '5')))
            $neededOther = $capitalPath - $ic - ($capex - $op.DA + $wcInvestment)
            if ($neededOther -gt $other) { $other = $neededOther }
        }
        $netInvestment = $capex - $op.DA + $wcInvestment + $other
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $op.DA - $capex - $wcInvestment - $other + $netBorrowing
        $longAssets += $capex - $op.DA + $other
        $nwc = $endingNWC
        $ic = $nwc + $longAssets
        $debt += $netBorrowing
        $discountFactor *= (1 + $r)
        $pvExplicit += $ownerCash / $discountFactor
        $rows += [pscustomobject]@{Period=$i+1;Revenue=$op.Revenue;EBITDA=$op.EBITDA;EBIT=$op.EBIT;Interest=$interest;Pretax=$pretax;Tax=$tax;NetIncome=$netIncome;DA=$op.DA;Capex=$capex;WCInvestment=$wcInvestment;BaseOther=$baseOther;Other=$other;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;EndingNWC=$nwc;EndingLongAssets=$longAssets;EndingIC=$ic;EndingDebt=$debt;DiscountFactor=$discountFactor}
    }

    $op10 = $operating[9]; $p10 = $rows[9]
    $terminalRevenue = $op10.Revenue * (1 + $case.G)
    $terminalEBITDA = $op10.EBITDA * (1 + $case.G)
    $terminalDA = $op10.DA * (1 + $case.G)
    $terminalEBIT = $terminalEBITDA - $terminalDA
    $terminalNOPAT = $terminalEBIT * (1 - $taxRate)
    $terminalInterest = $p10.EndingDebt * $interestRates[9]
    $terminalPretax = $terminalEBIT - $terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $taxRate } else { Dec '0' }
    $terminalNI = $terminalPretax - $terminalTax
    $terminalIndex = $op10.RatioIndex
    $terminalCapex = $terminalRevenue * $case.Capex[$terminalIndex]
    $terminalNWC = $terminalRevenue * $case.NWC[$terminalIndex]
    $terminalWCInvestment = $terminalNWC - $p10.EndingNWC
    $terminalBaseOther = $terminalRevenue * $case.Other[$terminalIndex]
    $requiredNetInvestment = $terminalNOPAT * $case.G / $r
    $requiredOther = $requiredNetInvestment - ($terminalCapex - $terminalDA + $terminalWCInvestment)
    $terminalOther = Dec '0'
    $terminalCandidates = if ($respectTerminalBase) { @($terminalBaseOther,$requiredOther,(Dec '0')) } else { @($requiredOther,(Dec '0')) }
    foreach ($candidate in $terminalCandidates) { if ($candidate -gt $terminalOther) { $terminalOther = $candidate } }
    $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWCInvestment + $terminalOther
    $terminalBorrowing = $L * $terminalNetInvestment
    $terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWCInvestment - $terminalOther + $terminalBorrowing
    $terminalValue = $terminalOwnerCash / ($r - $case.G)
    $pvTerminal = $terminalValue / $p10.DiscountFactor
    $unflooredEquity = $pvExplicit + $pvTerminal + $excessAssets
    $equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { Dec '0' }
    $terminalEndingIC = $p10.EndingIC + $terminalNetInvestment
    $terminalReinvestmentRate = $terminalNetInvestment / $terminalNOPAT
    [pscustomobject]@{ID=$case.ID;Name=$case.Name;Probability=$case.Probability;Rows=$rows;PVExplicit=$pvExplicit;PVTerminal=$pvTerminal;UnflooredEquity=$unflooredEquity;PerShare=$equity/$shares;TerminalBaseOther=$terminalBaseOther;TerminalRequiredOther=$requiredOther;TerminalOther=$terminalOther;TerminalNetInvestment=$terminalNetInvestment;TerminalNOPAT=$terminalNOPAT;TerminalEndingIC=$terminalEndingIC;TerminalReinvestmentRate=$terminalReinvestmentRate;TerminalRONIC=$case.G/$terminalReinvestmentRate;TerminalBalanceROIC=$terminalNOPAT/$terminalEndingIC;TerminalOwnerCash=$terminalOwnerCash;TerminalValue=$terminalValue}
}

$operatingResults = @($cases | ForEach-Object { Build-Case $_ $false $true $true })
$uncorrectedTerminalResults = @($cases | ForEach-Object { Build-Case $_ $false $true $false })
$period5SensitivityResults = @($cases | ForEach-Object { Build-Case $_ $true $false $true })

# O5 is valued on its pre-event receipts and zero common recovery.
function Build-O5([bool]$taxPositiveIncome=$true) {
    $revenue = @('6168','5242.8','4456.38') | ForEach-Object { Dec $_ }
    $ebitdaMargin = @('.07','.025','-.02') | ForEach-Object { Dec $_ }
    $daRatio = @('.033','.034','.035') | ForEach-Object { Dec $_ }
    $capexRatio = @('.008','.006','.004') | ForEach-Object { Dec $_ }
    $wc = @('220','0','-100') | ForEach-Object { Dec $_ }
    $other = @('30','10','0') | ForEach-Object { Dec $_ }
    $discountFactor = Dec '1'; $pv = Dec '0'; $rows = @()
    for ($i=0; $i -lt 3; $i++) {
        $ebitda = $revenue[$i] * $ebitdaMargin[$i]
        $da = $revenue[$i] * $daRatio[$i]
        $ebit = $ebitda - $da
        $interest = $openingDebt * $interestRates[$i]
        $pretax = $ebit - $interest
        $tax = if ($taxPositiveIncome -and $pretax -gt 0) { $pretax * $taxRate } else { Dec '0' }
        $netIncome = $pretax - $tax
        $capex = $revenue[$i] * $capexRatio[$i]
        $ownerCash = $netIncome + $da - $capex - $wc[$i] - $other[$i]
        $discountFactor *= (1 + $r)
        $pv += $ownerCash / $discountFactor
        $rows += [pscustomobject]@{Period=$i+1;Revenue=$revenue[$i];EBITDA=$ebitda;DA=$da;EBIT=$ebit;Interest=$interest;Pretax=$pretax;Tax=$tax;NetIncome=$netIncome;Capex=$capex;WCInvestment=$wc[$i];Other=$other[$i];OwnerCash=$ownerCash;DiscountFactor=$discountFactor}
    }
    $unflooredEquity = $pv + $excessAssets
    [pscustomobject]@{ID='O5';Name='Debt restructuring';Probability=(Dec '.02');Rows=$rows;PVExplicit=$pv;PVTerminal=(Dec '0');UnflooredEquity=$unflooredEquity;PerShare=if($unflooredEquity -gt 0){$unflooredEquity/$shares}else{Dec '0'}}
}
$o5 = Build-O5 $true
$o5Uncorrected = Build-O5 $false
$results = @($operatingResults) + @($o5)

# Reconcile against the refute-stage unrounded values, then test rounded deliverables.
$refuteValues = [ordered]@{O1=(Dec '19.633052934829742671015157558');O2=(Dec '17.271776280905358557843687753');O3=(Dec '15.346591691663300577275021921');O4=(Dec '6.3346820898492524733523270568');O5=(Dec '0')}
$reconciliation = @()
foreach ($result in $results) {
    $reconciliation += [pscustomobject]@{ID=$result.ID;RefuteValue=$refuteValues[$result.ID];ReviewValue=$result.PerShare;Difference=$result.PerShare-$refuteValues[$result.ID];Rounded=[math]::Round($result.PerShare,2,[MidpointRounding]::AwayFromZero)}
}
$probabilityTotal = ($results | Measure-Object Probability -Sum).Sum
$weightedUnrounded = Dec '0'
$weightedRoundedInputs = Dec '0'
foreach ($result in $results) {
    $weightedUnrounded += $result.Probability * $result.PerShare
    $weightedRoundedInputs += $result.Probability * ([decimal][math]::Round($result.PerShare,2,[MidpointRounding]::AwayFromZero))
}
$weightedFairValue = [math]::Round($weightedUnrounded,2,[MidpointRounding]::AwayFromZero)
if ([math]::Abs([double]($probabilityTotal - (Dec '1'))) -gt 0.000000001) { throw 'Probabilities do not sum to one.' }

$json = @"
[
  {"name": "Platform flywheel", "probability": 0.28, "fair_value": 19.63},
  {"name": "Diversified conversion", "probability": 0.40, "fair_value": 17.27},
  {"name": "Reinvestment treadmill", "probability": 0.21, "fair_value": 15.35},
  {"name": "OEM squeeze", "probability": 0.09, "fair_value": 6.33},
  {"name": "Debt restructuring", "probability": 0.02, "fair_value": 0.00}
]
"@
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne 5) { throw 'JSON outcome count mismatch.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $fields = @($parsed[$i].PSObject.Properties.Name)
    if (($fields -join ',') -ne 'name,probability,fair_value') { throw "JSON fields mismatch at index $i." }
    $expected = $results[$i]
    if ($parsed[$i].name -ne $expected.Name -or [decimal]$parsed[$i].probability -ne $expected.Probability -or [decimal]$parsed[$i].fair_value -ne [decimal][math]::Round($expected.PerShare,2,[MidpointRounding]::AwayFromZero)) { throw "JSON value mismatch at index $i." }
}

$baselineRows = $baseline.GetEnumerator() | ForEach-Object { [pscustomobject]@{Line=$_.Key;Value=$_.Value} }
$baselineRows | Export-Csv '.\06-review-baseline.csv' -NoTypeInformation
$reconciliation | Export-Csv '.\06-review-valuations.csv' -NoTypeInformation
$results | ForEach-Object { if ($_.ID -eq 'O5') { $_.Rows } else { $_.Rows } } | Export-Csv '.\06-review-schedules.csv' -NoTypeInformation

$appliedEffectChecks = @()
$publishedPreFade = [ordered]@{O1=(Dec '22.62');O2=(Dec '19.39');O3=(Dec '18.38');O4=(Dec '8.35')}
$weightedTerminalEffect = Dec '0'; $weightedPeriod5Sensitivity = Dec '0'; $weightedPublishedPeriod5Sensitivity = Dec '0'
foreach ($case in $cases) {
    $corrected = $operatingResults | Where-Object ID -eq $case.ID
    $uncorrected = $uncorrectedTerminalResults | Where-Object ID -eq $case.ID
    $sensitivity = $period5SensitivityResults | Where-Object ID -eq $case.ID
    $appliedEffectChecks += [pscustomobject]@{ID=$case.ID;TerminalFormulaEffect=$corrected.PerShare-$uncorrected.PerShare;Period5Sensitivity=$sensitivity.PerShare;PublishedPeriod5Sensitivity=$publishedPreFade[$case.ID];SensitivityCorrection=$sensitivity.PerShare-$publishedPreFade[$case.ID];EndingDebt=$corrected.Rows[9].EndingDebt;TerminalRONIC=$corrected.TerminalRONIC;TerminalBalanceROIC=$corrected.TerminalBalanceROIC}
    $weightedTerminalEffect += $case.Probability * ($corrected.PerShare-$uncorrected.PerShare)
    $weightedPeriod5Sensitivity += $case.Probability * $sensitivity.PerShare
    $weightedPublishedPeriod5Sensitivity += $case.Probability * $publishedPreFade[$case.ID]
}
$appliedEffectChecks | Export-Csv '.\06-review-applied-effects.csv' -NoTypeInformation

"Arithmetic test=$arithmeticTest; r=$r; L=$L"
'Corrected baseline:'; $baselineRows | Format-Table -AutoSize
'Value reconciliation:'; $reconciliation | Format-Table -AutoSize
"Probability total=$probabilityTotal"
"Weighted unrounded=$weightedUnrounded; rounded=$weightedFairValue; weighted from displayed values=$weightedRoundedInputs"
'Terminal checks:'; $operatingResults | Select-Object ID,TerminalBaseOther,TerminalRequiredOther,TerminalOther,TerminalOwnerCash,TerminalValue | Format-Table -AutoSize
'Applied-effect checks:'; $appliedEffectChecks | Format-Table -AutoSize
"Weighted terminal-formula effect=$weightedTerminalEffect; period-5 sensitivity corrected=$weightedPeriod5Sensitivity; published=$weightedPublishedPeriod5Sensitivity; sensitivity correction=$($weightedPeriod5Sensitivity-$weightedPublishedPeriod5Sensitivity)"
"O5 P1 pretax=$($o5.Rows[0].Pretax); tax=$($o5.Rows[0].Tax); net income=$($o5.Rows[0].NetIncome); owner cash=$($o5.Rows[0].OwnerCash); PV=$($o5.PVExplicit); unfloored equity=$($o5.UnflooredEquity); unfloored tax effect/share=$(($o5.UnflooredEquity-$o5Uncorrected.UnflooredEquity)/$shares)"
'JSON parse and exact-match check=PASS'
$json
