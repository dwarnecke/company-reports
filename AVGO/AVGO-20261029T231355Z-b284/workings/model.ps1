$ErrorActionPreference = 'Stop'

# All monetary amounts are USD billions. Decimal arithmetic is used throughout.
$r = [decimal]0.0918
$shares = [decimal]4.894629865
$excessCash = [decimal]15.975
$interest = [decimal]3.112
$dates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')
$amort = @([decimal]6.980,[decimal]5.833,[decimal]4.686,[decimal]3.479,[decimal]0.800,[decimal]0.700,[decimal]0.600,[decimal]0.500,[decimal]0.400,[decimal]0.339)

function F($x) { '{0:F3}' -f ([decimal]$x) }
function Pct($x) { '{0:F1}%' -f (([decimal]$x) * [decimal]100) }

function New-Config($id,$name,$prob,$ai,$nonai,$sw,$aigm,$nagm,$swgm,$opm,$tax,$sbc,$dep,$capex,$wc,$other,$g,$active,$restruct,$funding,$prod,$succ) {
    @{
        Id=$id; Name=$name; Probability=[decimal]$prob; AI=$ai; NonAI=$nonai; SW=$sw;
        AIGM=$aigm; NAGM=$nagm; SWGM=$swgm; OPM=$opm; Tax=$tax; SBC=$sbc;
        Dep=$dep; Capex=$capex; WC=$wc; Other=$other; G=[decimal]$g; Active=$active;
        Restruct=$restruct; Funding=$funding; Prod=$prod; Succ=$succ
    }
}

$zero = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)

$configs = @()
$configs += New-Config 'O1' 'Platform Leader' 0.30 `
 @([decimal]115,230,285,320,342,359,373,386,398,408) `
 @([decimal]17.4,18.0,18.7,19.4,20.2,21.0,21.8,22.5,23.2,23.8) `
 @([decimal]36.0,38.2,40.7,43.1,45.5,47.8,50.0,52.1,54.1,56.0) `
 @([decimal]0.66,.655,.65,.64,.63,.62,.615,.61,.605,.60) `
 @([decimal]0.65,.65,.65,.65,.65,.65,.65,.65,.65,.65) `
 @([decimal]0.90,.90,.90,.90,.90,.90,.90,.90,.90,.90) `
 @([decimal]0.52,.51,.50,.49,.48,.47,.46,.45,.44,.43) `
 @([decimal]0.16,.17,.18,.19,.20,.205,.21,.21,.21,.21) `
 @([decimal]0.050,.040,.032,.028,.025,.023,.022,.021,.020,.020) `
 @([decimal]0.010,.012,.015,.018,.020,.022,.023,.024,.025,.025) `
 @([decimal]0.050,.050,.055,.052,.048,.045,.042,.039,.037,.035) `
 @([decimal]0.14,.15,.16,.17,.17,.17,.17,.17,.17,.17) $zero 0.025 10 `
 @([decimal]0,0,0,0,0,0,0,0,0,0) @([decimal]0,0,0,0,0,0,0,0,0,0) `
 @([decimal]4,5,6,6,6,6,6,6,6,6) @([decimal]0,1,2,2,3,3,3,3,3,3)

$configs += New-Config 'O2' 'Silicon Leader' 0.10 `
 @([decimal]115,230,285,320,342,359,373,386,398,408) `
 @([decimal]17.4,18.0,18.7,19.4,20.2,21.0,21.8,22.5,23.2,23.8) `
 @([decimal]35.0,32.2,28.3,24.9,22.4,21.3,21.1,21.4,21.8,22.3) `
 @([decimal]0.66,.655,.65,.64,.63,.62,.615,.61,.605,.60) `
 @([decimal]0.65,.65,.65,.65,.65,.65,.65,.65,.65,.65) `
 @([decimal]0.90,.89,.88,.87,.86,.85,.84,.83,.82,.82) `
 @([decimal]0.51,.48,.45,.42,.40,.39,.38,.37,.36,.35) `
 @([decimal]0.16,.17,.18,.19,.20,.205,.21,.21,.21,.21) `
 @([decimal]0.050,.042,.035,.030,.027,.025,.023,.022,.021,.020) `
 @([decimal]0.010,.012,.015,.018,.020,.022,.023,.024,.025,.025) `
 @([decimal]0.050,.050,.055,.052,.048,.045,.042,.039,.037,.035) `
 @([decimal]0.14,.15,.16,.17,.17,.17,.17,.17,.17,.17) $zero 0.020 10 `
 @([decimal]0,0,0,0,0,0,0,0,0,0) @([decimal]0,0,0,0,0,0,0,0,0,0) `
 @([decimal]4,5,6,6,6,6,6,6,6,6) @([decimal]0,1,2,2,3,3,3,3,3,3)

$configs += New-Config 'O3' 'Contract Harvest' 0.25 `
 @([decimal]100,175,205,180,150,125,110,105,107,110) `
 @([decimal]17.4,18.0,18.6,19.2,19.8,20.4,21.0,21.6,22.2,22.8) `
 @([decimal]35.5,37.0,38.2,39.3,40.4,41.5,42.6,43.7,44.8,45.9) `
 @([decimal]0.66,.65,.63,.61,.60,.59,.58,.58,.58,.58) `
 @([decimal]0.64,.64,.64,.64,.64,.64,.64,.64,.64,.64) `
 @([decimal]0.89,.89,.89,.89,.89,.89,.89,.89,.89,.89) `
 @([decimal]0.52,.51,.48,.44,.41,.39,.38,.37,.36,.35) `
 @([decimal]0.16,.17,.18,.19,.20,.205,.21,.21,.21,.21) `
 @([decimal]0.055,.045,.037,.033,.030,.028,.026,.024,.023,.022) `
 @([decimal]0.010,.012,.014,.016,.018,.020,.022,.023,.024,.025) `
 @([decimal]0.050,.050,.048,.044,.040,.037,.035,.033,.031,.030) `
 @([decimal]0.14,.15,.16,.16,.16,.16,.16,.16,.16,.16) $zero 0.020 10 `
 @([decimal]0,0,0,0,0,0,0,0,0,0) @([decimal]0,0,0,0,0,0,0,0,0,0) `
 @([decimal]4,5,5,4,3,3,3,3,3,3) @([decimal]0,1,1,1,1,1,1,1,1,1)

$configs += New-Config 'O7' 'Silicon Displacement' 0.07 `
 @([decimal]80,80,60,45,38,35,34,34,35,36) `
 @([decimal]17.2,17.0,16.8,16.5,16.3,16.2,16.1,16.0,16.0,16.1) `
 @([decimal]35.5,37.0,38.2,39.3,40.4,41.5,42.6,43.7,44.8,45.9) `
 @([decimal]0.62,.60,.56,.54,.52,.51,.50,.50,.50,.50) `
 @([decimal]0.62,.62,.62,.62,.62,.62,.62,.62,.62,.62) `
 @([decimal]0.89,.89,.89,.89,.89,.89,.89,.89,.89,.89) `
 @([decimal]0.45,.42,.38,.34,.31,.30,.29,.28,.28,.28) `
 @([decimal]0.16,.17,.18,.19,.20,.205,.21,.21,.21,.21) `
 @([decimal]0.060,.055,.050,.045,.040,.035,.032,.030,.028,.027) `
 @([decimal]0.010,.012,.014,.016,.018,.020,.022,.023,.024,.025) `
 @([decimal]0.040,.040,.035,.030,.030,.030,.031,.032,.033,.035) `
 @([decimal]0.15,.16,.16,.15,.15,.15,.15,.15,.15,.15) $zero 0.018 10 `
 @([decimal]0,0,0,0,0,0,0,0,0,0) @([decimal]0,0,0,0,0,0,0,0,0,0) `
 @([decimal]3,3,2,2,2,2,2,2,2,2) @([decimal]0,0,0,0,0,0,0,0,0,0)

$configs += New-Config 'O4' 'Funding Break' 0.13 `
 @([decimal]80,90,60,55,65,75,82,88,93,95) `
 @([decimal]17.2,17.5,17.8,18.2,18.7,19.2,19.7,20.2,20.7,21.2) `
 @([decimal]34.5,35.0,35.5,36.0,36.7,37.4,38.1,38.8,39.5,40.2) `
 @([decimal]0.62,.60,.45,.52,.56,.58,.585,.59,.59,.59) `
 @([decimal]0.62,.62,.62,.62,.62,.62,.62,.62,.62,.62) `
 @([decimal]0.88,.88,.88,.88,.88,.88,.88,.88,.88,.88) `
 @([decimal]0.45,.40,.08,.25,.30,.32,.33,.34,.34,.34) `
 @([decimal]0.16,.17,0,.10,.15,.18,.20,.21,.21,.21) `
 @([decimal]0.060,.050,.050,.045,.040,.035,.030,.028,.026,.025) `
 @([decimal]0.010,.012,.013,.015,.017,.019,.021,.022,.023,.024) `
 @([decimal]0.040,.040,.030,.030,.032,.033,.033,.032,.031,.030) `
 @([decimal]0.15,.17,.18,.17,.16,.16,.16,.16,.16,.16) `
 @([decimal]0,0,20,0,0,0,0,0,0,0) 0.020 10 `
 @([decimal]0,0,0,0,0,0,0,0,0,0) @([decimal]0,0,1,1,1,1,1,1,1,1) `
 @([decimal]3,3,2,2,3,3,3,3,3,3) @([decimal]0,0,0,0,1,1,1,1,1,1)

$configs += New-Config 'O5' 'Dual Erosion' 0.11 `
 @([decimal]70,65,55,48,45,43,42,42,43,44) `
 @([decimal]17.0,16.8,16.5,16.2,16.0,15.9,15.8,15.7,15.7,15.8) `
 @([decimal]33.0,29.0,24.0,20.0,18.0,17.0,16.5,16.2,16.2,16.5) `
 @([decimal]0.60,.58,.56,.54,.53,.52,.51,.50,.50,.50) `
 @([decimal]0.60,.59,.58,.57,.56,.55,.55,.55,.55,.55) `
 @([decimal]0.88,.86,.84,.82,.80,.78,.77,.76,.75,.75) `
 @([decimal]0.38,.34,.28,.24,.22,.21,.22,.22,.225,.23) `
 @([decimal]0.16,.17,.18,.19,.20,.205,.21,.21,.21,.21) `
 @([decimal]0.065,.060,.055,.050,.045,.040,.035,.032,.030,.028) `
 @([decimal]0.010,.012,.013,.014,.015,.017,.019,.021,.023,.025) `
 @([decimal]0.035,.030,.025,.022,.020,.020,.022,.024,.027,.030) `
 @([decimal]0.15,.16,.16,.15,.15,.15,.15,.15,.15,.15) $zero 0.015 10 `
 @([decimal]0,0,0,0,0,0,0,0,0,0) @([decimal]0,0,0,0,0,0,0,0,0,0) `
 @([decimal]3,3,2,2,2,2,2,2,2,2) @([decimal]0,0,0,0,0,0,0,0,0,0)

$configs += New-Config 'O6' 'Restructuring Event' 0.04 `
 @([decimal]60,40,0,0,0,0,0,0,0,0) `
 @([decimal]17,15,0,0,0,0,0,0,0,0) `
 @([decimal]33,25,0,0,0,0,0,0,0,0) `
 @([decimal]0.55,.35,0,0,0,0,0,0,0,0) `
 @([decimal]0.58,.45,0,0,0,0,0,0,0,0) `
 @([decimal]0.86,.70,0,0,0,0,0,0,0,0) `
 @([decimal]0.25,-.10,0,0,0,0,0,0,0,0) `
 @([decimal]0.16,0,0,0,0,0,0,0,0,0) `
 @([decimal]0.070,.070,0,0,0,0,0,0,0,0) `
 @([decimal]0.010,.010,0,0,0,0,0,0,0,0) `
 @([decimal]0.030,.010,0,0,0,0,0,0,0,0) `
 @([decimal]0.16,.20,0,0,0,0,0,0,0,0) `
 @([decimal]0,43,0,0,0,0,0,0,0,0) 0 2 `
 @([decimal]0,1,1,1,1,1,1,1,1,1) @([decimal]0,1,1,1,1,1,1,1,1,1) `
 @([decimal]2,1,0,0,0,0,0,0,0,0) @([decimal]0,0,0,0,0,0,0,0,0,0)

function Run-Outcome($c) {
    $rows = @()
    $prevNwc = [decimal]12.205
    $ppe = [decimal]3.144
    $intang = [decimal]24.317
    $cumOwner = [decimal]0
    $factor = [decimal]1
    $pvFlows = [decimal]0
    $swStreak = 0
    $p1sw = [decimal]$c.SW[0]

    for($i=0; $i -lt 10; $i++) {
        $active = ($i -lt $c.Active)
        $ai = [decimal]$c.AI[$i]
        $na = [decimal]$c.NonAI[$i]
        $sw = [decimal]$c.SW[$i]
        $rev = $ai + $na + $sw
        if($active -and $rev -ne 0) {
            $gross = $ai*[decimal]$c.AIGM[$i] + $na*[decimal]$c.NAGM[$i] + $sw*[decimal]$c.SWGM[$i]
            $op = $rev * [decimal]$c.OPM[$i]
            $opex = $gross - $op
            $intExp = $interest
            $pretax = $op - $intExp
            if($pretax -gt 0) { $tax = $pretax * [decimal]$c.Tax[$i] } else { $tax = [decimal]0 }
            $ni = $pretax - $tax
            $sbc = $rev * [decimal]$c.SBC[$i]
            $dep = $rev * [decimal]$c.Dep[$i]
            $am = $amort[$i]
            $da = $dep + $am
            $cap = $rev * [decimal]$c.Capex[$i]
            $nwc = $rev * [decimal]$c.WC[$i]
            $wcInv = $nwc - $prevNwc
            $other = [decimal]$c.Other[$i]
            $ocf = $ni + $da - $cap - $wcInv - $other
            $ppe = $ppe + $cap - $dep
            $intang = $intang - $am
            if($intang -lt 0) { $intang = [decimal]0 }
        } else {
            $gross=[decimal]0; $op=[decimal]0; $opex=[decimal]0; $intExp=[decimal]0; $pretax=[decimal]0;
            $tax=[decimal]0; $ni=[decimal]0; $sbc=[decimal]0; $dep=[decimal]0; $am=[decimal]0; $da=[decimal]0;
            # Post-restructuring balances and receipts are outside the common-equity
            # recovery mechanism. Do not print the derecognized NWC as owner cash.
            $cap=[decimal]0; $nwc=[decimal]0; $wcInv=[decimal]0; $other=[decimal]0; $ocf=[decimal]0;
            $ppe=[decimal]0; $intang=[decimal]0
        }
        $prevNwc = $nwc
        $cumOwner += $ocf
        $factor = $factor * ([decimal]1 + $r)
        $pv = $ocf / $factor
        $pvFlows += $pv
        if($sw -lt $p1sw -and $active) { $swStreak++ } else { $swStreak=0 }
        $aiPass = 0
        if($i -ge 4 -and [decimal]$c.Prod[$i] -ge 4 -and [decimal]$c.Succ[$i] -ge 3) { $aiPass=1 }
        $swPass = 0
        if($i -ge 3 -and $swStreak -ge 2) { $swPass=1 }
        if($active) { $opCash=[decimal]8; $goodwill=[decimal]97.801; $debt=[decimal]61.079 }
        else { $opCash=[decimal]0; $goodwill=[decimal]0; $debt=[decimal]0 }
        $ic = $opCash + $nwc + $ppe + $intang
        $rows += ,@{T=$i+1; Date=$dates[$i]; AI=$ai; NonAI=$na; SW=$sw; Revenue=$rev; Gross=$gross; Opex=$opex;
            Op=$op; Interest=$intExp; Pretax=$pretax; Tax=$tax; NI=$ni; SBC=$sbc; Dep=$dep; Amort=$am; DA=$da;
            Capex=$cap; NWC=$nwc; WCInv=$wcInv; Other=$other; OCF=$ocf; DF=$factor; PV=$pv; PPE=$ppe;
            Intang=$intang; Goodwill=$goodwill; Debt=$debt; OpCash=$opCash; IC=$ic;
            CumOwner=$cumOwner; Restruct=[int]$c.Restruct[$i]; Funding=[int]$c.Funding[$i]; Prod=[int]$c.Prod[$i];
            Succ=[int]$c.Succ[$i]; SWStreak=$swStreak; AIPass=$aiPass; SWPass=$swPass}
    }

    $tv = [decimal]0; $pvTv=[decimal]0; $terminalOCF=[decimal]0; $reinvRate=[decimal]0; $ronic=[decimal]0; $ronicBS=[decimal]0
    $preFadeTv=[decimal]0; $preFadePerShare=[decimal]0; $termIC=[decimal]0; $termDeltaIC=[decimal]0; $termNOPAT=[decimal]0
    if($c.Id -ne 'O6') {
        $last = $rows[9]
        $revT = $last.Revenue * ([decimal]1 + [decimal]$c.G)
        $opT = $revT * [decimal]$c.OPM[9]
        $pretaxT = $opT - $interest
        if($pretaxT -gt 0) { $taxT = $pretaxT * [decimal]$c.Tax[9] } else { $taxT=[decimal]0 }
        $niT = $pretaxT - $taxT
        $depT = $revT * [decimal]$c.Dep[9]
        $capT = $revT * [decimal]$c.Capex[9]
        $nwcT = $revT * [decimal]$c.WC[9]
        $wcInvT = $nwcT - $last.NWC
        $terminalOCF = $niT + $depT - $capT - $wcInvT
        $tv = $terminalOCF / ($r - [decimal]$c.G)
        $pvTv = $tv / $last.DF
        $nopatT = $opT * ([decimal]1 - [decimal]$c.Tax[9])
        $nopat10 = $last.Op * ([decimal]1 - [decimal]$c.Tax[9])
        $reinvestment = $capT - $depT + $wcInvT
        $reinvRate = $reinvestment / $nopatT
        $ronic = [decimal]$c.G / $reinvRate
        # Forward one-year balance-sheet check: delta IC equals reinvestment and
        # delta NOPAT in the following steady-state year equals g * terminal NOPAT.
        $termIC = [decimal]8 + $nwcT + $last.PPE + $capT - $depT
        $termDeltaIC = $reinvestment
        $termNOPAT = $nopatT
        $ronicBS = ([decimal]$c.G * $nopatT) / $reinvestment

        # Pre-fade sensitivity: hold P5 operating, tax, D&A/capex and NWC ratios into terminal.
        $opPF = $revT * [decimal]$c.OPM[4]
        $pretaxPF = $opPF - $interest
        if($pretaxPF -gt 0) { $taxPF=$pretaxPF*[decimal]$c.Tax[4] } else { $taxPF=[decimal]0 }
        $niPF=$pretaxPF-$taxPF
        $depPF=$revT*[decimal]$c.Dep[4]
        $capPF=$revT*[decimal]$c.Capex[4]
        $nwcPF=$revT*[decimal]$c.WC[4]
        $wcInvPF=$nwcPF-$last.NWC
        $ocfPF=$niPF+$depPF-$capPF-$wcInvPF
        $preFadeTv=$ocfPF/($r-[decimal]$c.G)
        $preFadePerShare=($pvFlows+$preFadeTv/$last.DF+$excessCash)/$shares
    }
    $unfloored = $pvFlows + $pvTv + $excessCash
    if($unfloored -gt 0) { $equity=$unfloored } else { $equity=[decimal]0 }
    $perShare = $equity / $shares

    $rateValues = @{}
    foreach($rate in @([decimal]0.0818,[decimal]0.0918,[decimal]0.1018)) {
        $f=[decimal]1; $pvf=[decimal]0
        foreach($row in $rows) { $f=$f*([decimal]1+$rate); $pvf += $row.OCF/$f }
        if($c.Id -eq 'O6') { $tvr=[decimal]0 } else { $tvr=$terminalOCF/($rate-[decimal]$c.G) }
        $eqr=$pvf+$tvr/$f+$excessCash
        if($eqr -lt 0) { $eqr=[decimal]0 }
        $rateValues[(''+$rate)]=$eqr/$shares
    }
    @{Config=$c; Rows=$rows; PVFlows=$pvFlows; TV=$tv; PVTV=$pvTv; TerminalOCF=$terminalOCF;
      ReinvRate=$reinvRate; RONIC=$ronic; RONICBS=$ronicBS; TermIC=$termIC; TermDeltaIC=$termDeltaIC; TermNOPAT=$termNOPAT;
      PreFadeTV=$preFadeTv; PreFadePerShare=$preFadePerShare;
      Unfloored=$unfloored; Equity=$equity; PerShare=$perShare; RateValues=$rateValues}
}

$results=@()
foreach($c in $configs) { $results += ,(Run-Outcome $c) }

foreach($result in $results) {
    $c=$result.Config
    "## $($c.Id) $($c.Name)"
    'INCOME|P|End|AI|NonAI|Software|Revenue|GrossProfit|OperatingExpense|OperatingIncome|Interest|Pretax|Tax|NetIncome|SBC'
    foreach($x in $result.Rows) { "INCOME|$($x.T)|$($x.Date)|$(F $x.AI)|$(F $x.NonAI)|$(F $x.SW)|$(F $x.Revenue)|$(F $x.Gross)|$(F $x.Opex)|$(F $x.Op)|$(F $x.Interest)|$(F $x.Pretax)|$(F $x.Tax)|$(F $x.NI)|$(F $x.SBC)" }
    'CASH|P|End|NetIncome|D&A|Capex|DeltaWC|OtherReinvestment|OwnerCash|OwnerCashMargin|DiscountFactor|PV'
    foreach($x in $result.Rows) { if($x.Revenue -ne 0){$m=$x.OCF/$x.Revenue}else{$m=0}; "CASH|$($x.T)|$($x.Date)|$(F $x.NI)|$(F $x.DA)|$(F $x.Capex)|$(F $x.WCInv)|$(F $x.Other)|$(F $x.OCF)|$(Pct $m)|$(F $x.DF)|$(F $x.PV)" }
    'BS|P|End|OperatingCash|NWC|NetPPE|NetIntangibles|Goodwill|DebtPrincipal|InvestedCapitalExGoodwill|CumulativeOwnerFlow'
    foreach($x in $result.Rows) { "BS|$($x.T)|$($x.Date)|$(F $x.OpCash)|$(F $x.NWC)|$(F $x.PPE)|$(F $x.Intang)|$(F $x.Goodwill)|$(F $x.Debt)|$(F $x.IC)|$(F $x.CumOwner)" }
    'TEST|P|End|Restructuring|FundingBreak|XPUProductionCustomers|SuccessorCommitments|AIDurabilityPass|SoftwareRevenue|SoftwareBelowP1Streak|SoftwareFracturePass'
    foreach($x in $result.Rows) { "TEST|$($x.T)|$($x.Date)|$($x.Restruct)|$($x.Funding)|$($x.Prod)|$($x.Succ)|$($x.AIPass)|$(F $x.SW)|$($x.SWStreak)|$($x.SWPass)" }
    "VALUE|PV_Flows|$(F $result.PVFlows)|TV_P10|$(F $result.TV)|PV_TV|$(F $result.PVTV)|ExcessCash|$(F $excessCash)|UnflooredEquity|$(F $result.Unfloored)|Equity|$(F $result.Equity)|PerShare|$(F $result.PerShare)"
    "TERMINAL|g|$(Pct $c.G)|TerminalOCF|$(F $result.TerminalOCF)|NOPAT|$(F $result.TermNOPAT)|TerminalIC|$(F $result.TermIC)|DeltaIC|$(F $result.TermDeltaIC)|ReinvestmentRate|$(Pct $result.ReinvRate)|RONIC_g_over_RR|$(Pct $result.RONIC)|RONIC_BS|$(Pct $result.RONICBS)|P5RatioSensitivityPerShare|$(F $result.PreFadePerShare)"
    "RATES|8.18%|$(F $result.RateValues['0.0818'])|9.18%|$(F $result.RateValues['0.0918'])|10.18%|$(F $result.RateValues['0.1018'])"
}

$weighted=[decimal]0
foreach($result in $results) { $weighted += $result.Config.Probability*$result.PerShare }
"WEIGHTED|$(F $weighted)"
