# KLAR research-stage calculations. All monetary amounts are USD millions unless stated.
# Inputs are transcribed from Klarna's 2025 Form 20-F and H1 2026 Form 6-K exhibits.

$fy = [ordered]@{
    2022 = @{ Revenue=[decimal]1904; OperatingIncome=[decimal]-980; CommonNetIncome=[decimal]-1038; DA=[decimal]162; Capex=[decimal]105; SBC=[decimal]56; WorkingCapitalInvestment=[decimal]500; GMV=[decimal]80400; TransactionMarginDollars=[decimal]687; AdjustedOperatingIncome=[decimal]-726 }
    2023 = @{ Revenue=[decimal]2276; OperatingIncome=[decimal]-323; CommonNetIncome=[decimal]-249; DA=[decimal]227; Capex=[decimal]85; SBC=[decimal]43; WorkingCapitalInvestment=[decimal]-183; GMV=[decimal]92400; TransactionMarginDollars=[decimal]1085; AdjustedOperatingIncome=[decimal]-49 }
    2024 = @{ Revenue=[decimal]2811; OperatingIncome=[decimal]-121; CommonNetIncome=[decimal]3; DA=[decimal]189; Capex=[decimal]45; SBC=[decimal]92; WorkingCapitalInvestment=[decimal]-120; GMV=[decimal]105900; TransactionMarginDollars=[decimal]1217; AdjustedOperatingIncome=[decimal]181 }
    2025 = @{ Revenue=[decimal]3509; OperatingIncome=[decimal]-230; CommonNetIncome=[decimal]-294; DA=[decimal]125; Capex=[decimal]30; SBC=[decimal]157; WorkingCapitalInvestment=[decimal]172; GMV=[decimal]127862; TransactionMarginDollars=[decimal]1238; AdjustedOperatingIncome=[decimal]65 }
}

$fy2025 = @{ Revenue=[decimal]3509; CommonNetIncome=[decimal]-294; TotalNetIncome=[decimal]-273; DA=[decimal]125; Capex=[decimal]30; WorkingCapitalInvestment=[decimal]172; SBC=[decimal]157; OperatingIncome=[decimal]-230 }
$h12026 = @{ Revenue=[decimal]2054; CommonNetIncome=[decimal]-1; TotalNetIncome=[decimal]10; DA=[decimal]44; Capex=[decimal]16; WorkingCapitalInvestment=[decimal]-12; SBC=[decimal]67; OperatingIncome=[decimal]44 }
$h12025 = @{ Revenue=[decimal]1524; CommonNetIncome=[decimal]-153; TotalNetIncome=[decimal]-152; DA=[decimal]77; Capex=[decimal]14; WorkingCapitalInvestment=[decimal]-165; SBC=[decimal]85; OperatingIncome=[decimal]-136 }

$fy2025CreditBookInvestment = [decimal]3578
$h12026CreditBookInvestment = [decimal]74
$h12025CreditBookInvestment = [decimal]1485
$h12026OtherFinancialAssetsInvestment = [decimal]565

$fy2025NotesNetBorrowing = [decimal]817
$h12026NotesNetBorrowing = [decimal]141
$h12025NotesNetBorrowing = [decimal]167
$fy2025DepositNetBorrowing = [decimal]2148
$h12026DepositNetBorrowing = [decimal]-604
$h12025DepositNetBorrowing = [decimal]3155

$fy2025GMV = [decimal]127862
$h12026GMV = [decimal]70339
$h12025GMV = [decimal]56505
$fy2025TMD = [decimal]1238
$h12026TMD = [decimal]835
$h12025TMD = [decimal]586
$fy2025AdjustedOperatingIncome = [decimal]65
$h12026AdjustedOperatingIncome = [decimal]159
$h12025AdjustedOperatingIncome = [decimal]32

$ordinarySharesJune30 = [decimal]379160066
$q2IncrementalDilutiveShares = [decimal]200155
$plcRSUs = [decimal]1340808
$plcOptionsWarrants = [decimal]27535121
$classCOrdinaryEquivalent = [decimal]23242172 / [decimal]2
$legacyRSUs = [decimal]2497915
$subsidiaryWarrantOrdinaryEquivalent = [decimal]24738360

$cash = [decimal]2672
$debtSecurities = [decimal]2593
$pledgedSecurities = [decimal]171
$mandatoryDeposits = [decimal]93
$minimumOperatingLiquidity = [decimal]3000
$notesAndBorrowings = [decimal]1687

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return "n/a" }
    return ('{0:N2}%' -f (($numerator / $denominator) * [decimal]100))
}

"BASELINE TTM BRIDGE"
foreach ($line in @('Revenue','CommonNetIncome','TotalNetIncome','DA','Capex','WorkingCapitalInvestment','SBC','OperatingIncome')) {
    $ttm = $fy2025[$line] + $h12026[$line] - $h12025[$line]
    "{0,-28} FY25={1,8:N0} H1-26={2,8:N0} H1-25={3,8:N0} TTM={4,8:N0}" -f $line,$fy2025[$line],$h12026[$line],$h12025[$line],$ttm
}

$ttmRevenue = $fy2025.Revenue + $h12026.Revenue - $h12025.Revenue
$ttmCreditBookInvestment = $fy2025CreditBookInvestment + $h12026CreditBookInvestment - $h12025CreditBookInvestment
$ttmNotesNetBorrowing = $fy2025NotesNetBorrowing + $h12026NotesNetBorrowing - $h12025NotesNetBorrowing
$ttmDepositNetBorrowing = $fy2025DepositNetBorrowing + $h12026DepositNetBorrowing - $h12025DepositNetBorrowing
$ttmGMV = $fy2025GMV + $h12026GMV - $h12025GMV
$ttmTMD = $fy2025TMD + $h12026TMD - $h12025TMD
$ttmAOI = $fy2025AdjustedOperatingIncome + $h12026AdjustedOperatingIncome - $h12025AdjustedOperatingIncome

""
"TTM SUPPLEMENTAL"
"GMV=$('{0:N0}' -f $ttmGMV)"
"Transaction margin dollars=$('{0:N0}' -f $ttmTMD); TMD/revenue=$(Pct $ttmTMD $ttmRevenue); TMD/GMV=$(Pct $ttmTMD $ttmGMV)"
"Adjusted operating income=$('{0:N0}' -f $ttmAOI); margin=$(Pct $ttmAOI $ttmRevenue)"
"Credit-book reinvestment=$('{0:N0}' -f $ttmCreditBookInvestment)"
"Other-financial-assets reinvestment=$('{0:N0}' -f $h12026OtherFinancialAssetsInvestment)"
"Net notes borrowing=$('{0:N0}' -f $ttmNotesNetBorrowing)"
"Net deposit borrowing=$('{0:N0}' -f $ttmDepositNetBorrowing)"
"Combined notes-plus-deposit net borrowing=$('{0:N0}' -f ($ttmNotesNetBorrowing + $ttmDepositNetBorrowing))"

$ttmCommonNetIncome = $fy2025.CommonNetIncome + $h12026.CommonNetIncome - $h12025.CommonNetIncome
$ttmDA = $fy2025.DA + $h12026.DA - $h12025.DA
$ttmCapex = $fy2025.Capex + $h12026.Capex - $h12025.Capex
$ttmWorkingCapitalInvestment = $fy2025.WorkingCapitalInvestment + $h12026.WorkingCapitalInvestment - $h12025.WorkingCapitalInvestment
$ttmNetBorrowing = $ttmNotesNetBorrowing + $ttmDepositNetBorrowing
$reportedOwnerCashBeforeNormalization = $ttmCommonNetIncome + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment - $ttmCreditBookInvestment - $h12026OtherFinancialAssetsInvestment + $ttmNetBorrowing
"Reported owner cash before normalization=$('{0:N0}' -f $reportedOwnerCashBeforeNormalization) = common NI $ttmCommonNetIncome + D&A $ttmDA - capex $ttmCapex - operating WC $ttmWorkingCapitalInvestment - credit-book investment $ttmCreditBookInvestment - other-financial-assets investment $h12026OtherFinancialAssetsInvestment + net borrowing $ttmNetBorrowing"
"SBC is not added back; it remains in common net income."

""
"HISTORICAL RATIOS"
foreach ($entry in $fy.GetEnumerator()) {
    $year = $entry.Key
    $d = $entry.Value
    $revenue = [decimal]$d['Revenue']
    "{0}: op_margin={1}; D&A/revenue={2}; capex/revenue={3}; WC_investment/revenue={4}; SBC/revenue={5}; TMD/revenue={6}; adjusted_op_margin={7}" -f $year,(Pct ([decimal]$d['OperatingIncome']) $revenue),(Pct ([decimal]$d['DA']) $revenue),(Pct ([decimal]$d['Capex']) $revenue),(Pct ([decimal]$d['WorkingCapitalInvestment']) $revenue),(Pct ([decimal]$d['SBC']) $revenue),(Pct ([decimal]$d['TransactionMarginDollars']) $revenue),(Pct ([decimal]$d['AdjustedOperatingIncome']) $revenue)
}
"TTM: op_margin=$(Pct ($fy2025.OperatingIncome + $h12026.OperatingIncome - $h12025.OperatingIncome) $ttmRevenue); D&A/revenue=$(Pct ($fy2025.DA + $h12026.DA - $h12025.DA) $ttmRevenue); capex/revenue=$(Pct ($fy2025.Capex + $h12026.Capex - $h12025.Capex) $ttmRevenue); WC_investment/revenue=$(Pct ($fy2025.WorkingCapitalInvestment + $h12026.WorkingCapitalInvestment - $h12025.WorkingCapitalInvestment) $ttmRevenue); SBC/revenue=$(Pct ($fy2025.SBC + $h12026.SBC - $h12025.SBC) $ttmRevenue)"

$transactionsMillions = $fy2025GMV / [decimal]103
$averageReceivables = [decimal]9300
""
"2025 UNIT ECONOMICS"
"Estimated transactions (millions)= $('{0:N2}' -f $transactionsMillions)"
"Revenue/transaction=$ $('{0:N3}' -f ($fy2025.Revenue / $transactionsMillions))"
"TMD/transaction=$ $('{0:N3}' -f ($fy2025TMD / $transactionsMillions))"
"Revenue/GMV=$(Pct $fy2025.Revenue $fy2025GMV)"
"TMD/GMV=$(Pct $fy2025TMD $fy2025GMV)"
"GMV/average consumer receivables=$('{0:N2}' -f ($fy2025GMV / $averageReceivables))x"
"TMD/average consumer receivables=$(Pct $fy2025TMD $averageReceivables) (not ROIC)"

$dilutedProxy = $ordinarySharesJune30 + $q2IncrementalDilutiveShares
$grossPotentialOverhang = $plcRSUs + $plcOptionsWarrants + $classCOrdinaryEquivalent + $legacyRSUs + $subsidiaryWarrantOrdinaryEquivalent
""
"SHARES"
"June 30 ordinary shares=$('{0:N0}' -f $ordinarySharesJune30)"
"Q2 incremental diluted shares=$('{0:N0}' -f $q2IncrementalDilutiveShares)"
"Best-supported diluted proxy=$('{0:N0}' -f $dilutedProxy)"
"Gross conditional ordinary-equivalent overhang=$('{0:N0}' -f $grossPotentialOverhang) (not added to proxy; exercise/vesting conditions not established)"

$unencumberedLiquidPool = $cash + $debtSecurities - $pledgedSecurities - $mandatoryDeposits
$apparentSurplus = $unencumberedLiquidPool - $minimumOperatingLiquidity
""
"LIQUIDITY"
"Unencumbered liquid pool=$('{0:N0}' -f $unencumberedLiquidPool) = cash $cash + securities $debtSecurities - pledged $pledgedSecurities - mandatory $mandatoryDeposits"
"Minimum operating liquidity judgment=$('{0:N0}' -f $minimumOperatingLiquidity)"
"Apparent surplus before bank-regulatory/distribution constraints=$('{0:N0}' -f $apparentSurplus)"
"Notes and borrowings=$('{0:N0}' -f $notesAndBorrowings)"
