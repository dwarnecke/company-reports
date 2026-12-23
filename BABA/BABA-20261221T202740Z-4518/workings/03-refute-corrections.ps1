$ErrorActionPreference = 'Stop'

# Source inputs. USD and RMB in billions. Filing locations are in the refutation.
$valuationDate = [datetime]'2026-12-21'
$fundMarch = 35.965
$fundChange = .346
$historicalFund = @(32.962,30.924,35.962,35.965)
$fineEur = .550
$fineRmbAccrual = 4.186
$usdPerEur = 1.0707
$annualizedCmr = 4*75.033
$oldName = '02-model-dcf.ps1'
$rawSource = Get-Content -Encoding UTF8 -Raw -LiteralPath (Join-Path $PSScriptRoot $oldName)
$reportStart = $rawSource.IndexOf('function Write-ModelOutput(')
if ($reportStart -lt 0) { throw 'The original reporting boundary is missing.' }
$original = $rawSource.Substring(0,$reportStart)

function Replace-Once([string]$source,[string]$old,[string]$new) {
    $first = $source.IndexOf($old)
    if ($first -lt 0 -or $source.IndexOf($old,$first+$old.Length) -ge 0) { throw "Non-unique original expression: $old" }
    $source.Replace($old,$new)
}

function New-ModelSource([bool]$fixFund,[bool]$fixFinancing,[bool]$fixFine) {
    $source = $original
    if ($fixFund) {
        $source = Replace-Once $source '$openWorking=$workingAssetSep-$opLiabilitySep+$ninetyDayWorkingBuild' '$openWorking=$workingAssetSep-$opLiabilitySep+$ninetyDayWorkingBuild+$sourceFundSep'
        $source = Replace-Once $source '$investedCapital=$opAssetsSep-$opFundSep' '$investedCapital=$opAssetsSep-$opFundSep+$sourceFundSep'
        $source = Replace-Once $source 'if($yr -eq $cycleStart){$workingAssets+=$rev*.006}' 'if($yr -eq $cycleStart){$workingAssets+=$rev*.006}; $workingLiabilities-=$revenueBySegment[0]*$sourceFundShare'
        $source = Replace-Once $source '$allocatedLiabs=$revenueBySegment[$i]*$workingLiabilityAllocation[$i]*$liabilityRatio/$baseLiabilityIntensity*$workingLiabilities/$beforeStressWorkLiabilities' '$allocatedLiabs=$revenueBySegment[$i]*$workingLiabilityAllocation[$i]*$liabilityRatio/$baseLiabilityIntensity; if($i -eq 0){$allocatedLiabs-=$revenueBySegment[0]*$sourceFundShare}; $allocatedLiabs*=$workingLiabilities/($beforeStressWorkLiabilities-$revenueBySegment[0]*$sourceFundShare)'
    }
    if ($fixFine) {
        $source = Replace-Once $source '$opLiabilitySep = (412.610+90.805+.231+17.738)/$fx+$bankSupplierFinance' '$opLiabilitySep = (412.610-$fineRmbAccrual+90.805+.231+17.738)/$fx+$bankSupplierFinance'
        $source = Replace-Once $source '$knownPostSepExtraPayments = 0.0' '$knownPostSepExtraPayments = $fineEur*$usdPerEur'
        $source = Replace-Once $source '$resetExcess=$excessCash*$rightsCashFraction+$realizedPortfolio*$rightsPortfolioFraction-$mezzanine' '$resetExcess=($excessCash+$knownPostSepExtraPayments)*$rightsCashFraction+$realizedPortfolio*$rightsPortfolioFraction-$mezzanine-$knownPostSepExtraPayments'
    }
    $terminalCorrection = @'
    $normalizedDebt=$terminalBorrow/$g
    $afterTaxLegacyInterest=($normalizedDebt-$last.Debt)*$case.DebtRate*(1-$normalTax)*(1-$nciRate)*$last.Rights
    $normalizedTerminalCf=$terminalCf-$afterTaxLegacyInterest
    $gordonValue=$normalizedTerminalCf/($discount-$g)
    $legacyInterestValue=$afterTaxLegacyInterest/$discount
    $terminalValue=$gordonValue+$legacyInterestValue
    $termCheck=0.0
    $checkDebt=$last.Debt
    for($tail=1;$tail -le 600;$tail++){
        $tailFactor=[Math]::Pow(1+$g,$tail-1)
        $tailPretax=$terminalEbit*$tailFactor-$checkDebt*$case.DebtRate
        $tailTax=[Math]::Max(0.0,$tailPretax*$normalTax+$terminalTaxLeakage*$tailFactor)
        $tailNI=$tailPretax-$tailTax
        $tailNI-=[Math]::Max(0.0,$tailNI*$nciRate)
        $termCheck+=($tailNI+($terminalBorrow-$terminalInvest)*$tailFactor)*$last.Rights/[Math]::Pow(1+$discount,$tail)
        $checkDebt+=$terminalBorrow*$tailFactor
    }
    if([Math]::Abs($termCheck-$terminalValue) -gt .000001){throw "Terminal financing reconciliation failed for $id"}
'@
    if ($fixFinancing) {
        $source = Replace-Once $source '$terminalValue=$terminalCf/($discount-$g)' $terminalCorrection
        $source = Replace-Once $source 'TerminalCF=$terminalCf;TerminalR=' 'TerminalCF=$terminalCf;NormalizedDebt=$normalizedDebt;NormalizedTerminalCF=$normalizedTerminalCf;GordonValue=$gordonValue;LegacyInterestValue=$legacyInterestValue;TerminalR='
    }
    $append = @'
[pscustomobject]@{
  Cases=$resAll; Sensitivities=$sensitivityRows; L=$L; Capital=$investedCapital; OpenWorking=$openWorking
  Debt=$financingDebt; Excess=$excessAssets; ResetExcess=$resetExcess; G=$g; R=$r; ADS=$ads
  RawRecovery=$recoveryRaw/[Math]::Pow(1+$r,$recoveryYear)/$ads; Recovery=$recoveryValue
  RecoveryGross=$recoveryGross; RecoveryClaims=$recoveryClaims; RecoveryYear=$recoveryYear
  Probabilities=$cases; HistoricalBase=@(for($i=0;$i -lt 4;$i++){
    ($historicalEquity[$i]+$historicalMezz[$i]+$historicalDebt[$i]-$historicalNonOperating[$i]-$historicalEscrow[$i]+$historicalInvestmentDtl[$i])/$fx+$minCash
  }); HistoricalEbit=$historicalEbit; FX=$fx
}
'@
    $source + [Environment]::NewLine + $append
}

$sourceFundSep = ($fundMarch+$fundChange) / (7.1782/1.0707)
$sourceFundShare = ($fundMarch+$fundChange)/$annualizedCmr
$base = & ([scriptblock]::Create((New-ModelSource $false $false $false)))
$stageF1 = & ([scriptblock]::Create((New-ModelSource $true $false $false)))
$stageF2 = & ([scriptblock]::Create((New-ModelSource $true $true $false)))
$final = & ([scriptblock]::Create((New-ModelSource $true $true $true)))

function Round-Cent($number) { [Math]::Round([decimal]$number,2,[MidpointRounding]::AwayFromZero) }
function Fmt($number) { [string]::Format([cultureinfo]::InvariantCulture,'{0:0.00}',$number) }
function Format-MarkdownRow($row) { '| ' + ($row -join ' | ') + ' |' }
function Save($rows,$file) { $rows | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot $file) }
function Case-Value($model,$id) { if ($id -eq 'A7') {$model.Recovery} else {$model.Cases[$id].Value} }

$priorFile = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-outcomes.csv')
foreach ($prior in $priorFile) {
    if ([Math]::Abs((Case-Value $base $prior.ID) - [double]$prior.Value) -gt .000001) { throw "Original model reproduction failed for $($prior.ID)." }
}

$newAnnual = @($final.Cases.Values | ForEach-Object { $_.Rows })
$newSegment = @($final.Cases.Values | ForEach-Object { $_.Segments })
$newAnnual | Export-Csv -Encoding UTF8 -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-corrected-annual.csv')
$newSegment | Export-Csv -Encoding UTF8 -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-corrected-segments.csv')
$final.Sensitivities | Export-Csv -Encoding UTF8 -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-corrected-sensitivities.csv')

$ids = $base.Probabilities.Keys
$outcomes = @('| ID | Name | Probability | Per-ADS value |','|---|---|---:|---:|')
$change = @('| Finding | ID | Probability before -> after | Value before -> after |','|---|---|---|---|')
$terminal = @('| ID | Final debt | Terminal borrowing | Terminal NI | Terminal FCFE | Normalized debt | Gordon value | Legacy interest PV at horizon | Total terminal PV at Dec 21 | Explicit PV | Excess assets |','|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
$periods = @('| ID | Annual owner cash flows, in period order |','|---|---|')
$sensitivity = @('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak margin |','|---|---:|---:|---:|---:|')
$diagnostics = [ordered]@{}
$weightedPrinted = [decimal]0
$weightedFull = [decimal]0
$probabilityTotal = [decimal]0
$json = @()
foreach ($id in $ids) {
    $meta = $base.Probabilities[$id]
    $probability = [decimal]$meta.P
    $fullValue = Case-Value $final $id
    $value = Round-Cent $fullValue
    $weightedPrinted += $probability*$value
    $weightedFull += $probability*[decimal]$fullValue
    $probabilityTotal += $probability
    $outcomes += Format-MarkdownRow @($id,$meta.Name,(Fmt $probability),(Fmt $value))
    $json += '  {"name": "'+$meta.Name+'", "probability": '+(Fmt $probability)+', "fair_value": '+(Fmt $value)+'}'
    if ($id -eq 'A7') { continue }
    $result = $final.Cases[$id]
    $terminal += Format-MarkdownRow @($id,(Fmt $result.Rows[-1].Debt),(Fmt $result.TerminalBorrow),(Fmt $result.TerminalNI),(Fmt $result.TerminalCF),(Fmt $result.NormalizedDebt),(Fmt $result.GordonValue),(Fmt $result.LegacyInterestValue),(Fmt $result.TerminalPV),(Fmt $result.ExplicitPV),(Fmt $result.Assets))
    $periods += Format-MarkdownRow @($id,(($result.Rows.FCFE | ForEach-Object { Fmt $_ }) -join ', '))
    $sens = $final.Sensitivities | Where-Object ID -eq $id
    $sensitivity += Format-MarkdownRow @($id,(Fmt $sens.Minus),(Fmt $sens.Plus),(Fmt $sens.NoBorrow),(Fmt $sens.Peak))
}
$sensitivity += Format-MarkdownRow @('A7','0.00','0.00','0.00','0.00')

$findingModels = @($base,$stageF1,$stageF2,$final)
for ($j=1; $j -lt $findingModels.Count; $j++) {
    $effect = [decimal]0
    foreach ($id in $ids) {
        $previous = Round-Cent (Case-Value $findingModels[$j-1] $id)
        $next = Round-Cent (Case-Value $findingModels[$j] $id)
        $probability = [decimal]$base.Probabilities[$id].P
        $effect += $probability*($next-$previous)
        if ($previous -ne $next) { $change += Format-MarkdownRow @("F$j",$id,"$(Fmt $probability) -> $(Fmt $probability)","$(Fmt $previous) -> $(Fmt $next)") }
    }
    $diagnostics["EffectF$j"] = $effect
}
$jsonText = "[`n" + ($json -join ",`n") + "`n]"
$jsonRows = $jsonText | ConvertFrom-Json
$jsonValue = [decimal]0
foreach ($entry in $jsonRows) { $jsonValue += [decimal]$entry.probability*[decimal]$entry.fair_value }
if ($probabilityTotal -ne 1 -or $jsonValue -ne $weightedPrinted -or (Round-Cent $weightedPrinted) -ne (Round-Cent $weightedFull)) { throw 'Printed weighted value reconciliation failed.' }

$newHistorical = @(for ($i=0;$i -lt $historicalFund.Count;$i++) {$final.HistoricalBase[$i]+$historicalFund[$i]/$final.FX})
$roic = @(for ($i=0;$i -lt $final.HistoricalEbit.Count;$i++) {
    ($final.HistoricalEbit[$i]/$final.FX*.75)/(($newHistorical[$i]+$newHistorical[$i+1])/2)
})
$diagnostics.FX = $final.FX
$diagnostics.ADS = $final.ADS
$diagnostics.Rate = $final.R
$diagnostics.LBefore = $base.L
$diagnostics.LAfter = $final.L
$diagnostics.NewIC = $final.Capital
$diagnostics.OpenWorking = $final.OpenWorking
$diagnostics.RecoveryRaw = $final.RawRecovery
$diagnostics.RecoveryGross = $final.RecoveryGross
$diagnostics.RecoveryClaims = $final.RecoveryClaims
$diagnostics.FundUSD = $sourceFundSep
$diagnostics.FundAsShareOfCMR = $sourceFundShare
$diagnostics.FineUSD = $fineEur*$usdPerEur
$diagnostics.ROIC = $roic
$diagnostics.WeightedPrinted = $weightedPrinted
$diagnostics.WeightedFull = $weightedFull
$diagnostics.A6 = $final.Cases.A6.Rows | Select-Object -First 2 -Property ID,Year,Revenue,NI,Rights
Save $outcomes '03-refute-outcomes.md'
Save $change '03-refute-change-log.md'
Save $terminal '03-refute-terminal.md'
Save $periods '03-refute-cash-flows.md'
Save $sensitivity '03-refute-sensitivities.md'
Save $jsonText '03-refute-outcomes.json'
Save ($diagnostics | ConvertTo-Json -Depth 5) '03-refute-diagnostics.json'
$outcomes
$terminal
$change
$sensitivity
$diagnostics | ConvertTo-Json -Depth 5
