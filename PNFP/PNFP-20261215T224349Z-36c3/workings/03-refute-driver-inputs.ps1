# Published assumptions from the 02 model driver block. No forecast engine is imported.
# Dollar amounts are USD billions, shares are billions. Rates use decimal arithmetic.
$treasury = 0.0484d
$erp = 0.0462d
$discountRate = $treasury + $erp
$shares = 0.151726528d
$capitalAoci = @(0d,0d,0.2d,0.4d,0.6d,0.8d,1d,1d,1d,1d)
$intangibleAmort = @(0.165d,0.147d,0.130d,0.113d,0.100d,0.087d,0.070d,0.053d,0.038d,0.025d)
$markAccretion = @(0.118d,0.095d,0.075d,0.060d,0.047d,0.038d,0.030d,0.024d,0.018d,0.014d)
$fedAndFtp = @(0.042d,0.043d,0.038d,0.038d,0.039d,0.039d,0.039d,0.039d,0.039d,0.039d)
$securitiesYield = @(0.044d,0.044d,0.042d,0.042d,0.042d,0.042d,0.042d,0.042d,0.042d,0.042d)
$cashYield = @(0.040d,0.041d,0.033d,0.034d,0.035d,0.035d,0.035d,0.035d,0.035d,0.035d)
$loanYields = @(0.0600d,0.0600d,0.0568d,0.0572d,0.0576d,0.0578d,0.0578d,0.0576d,0.0574d,0.0573d)
$loanYieldOffsets = @(0.0030d,-0.0020d,-0.0079d)
$weightedDepositRates = @(0.0227d,0.0235d,0.0220d,0.0220d,0.0224d,0.0227d,0.0230d,0.0232d,0.0233d,0.0233d)
$wholesaleSpreads = @(0.004d,0.004d,0.008d,0.006d,0.005d,0.005d,0.005d,0.005d,0.005d,0.005d)
$reserveTargets = @(0.0110d,0.0115d,0.0145d,0.0122d,0.0115d,0.0115d,0.0115d,0.0115d,0.0115d,0.0115d)
$cashTaxTiming = @(0.005d,0.005d,0.005d,0.005d,0.005d,0d,0d,0d,0d,0d)
$mortgageVolumes = @(1.01d,1.02d,0.95d,1.12d,1.15d,1.15d,1.16d,1.16d,1.16d,1.16d)
$marketActivity = @(1.00d,1.00d,0.83d,1.03d,1.00d,1.00d,1.00d,1.00d,1.00d,1.00d)
$capitalTargets = @(0.1025d,0.1035d,0.1065d,0.1065d,0.1065d,0.1065d,0.1065d,0.1065d,0.1065d,0.1065d)
# Bounds represent specific economic alternatives, applied one at a time.
$aLoanGrowth = @(0.085d,0.074d,-0.015d,0.082d,0.076d,0.069d,0.063d,0.057d,0.049d,0.043d)
$aDepositGrowth = @(0.091d,0.075d,0.007d,0.072d,0.070d,0.065d,0.060d,0.055d,0.048d,0.043d)
$bLoanGrowth = @(0.034d,0.021d,-0.027d,0.039d,0.047d,0.049d,0.047d,0.045d,0.042d,0.040d)
$bDepositGrowth = @(0.010d,-0.002d,-0.024d,0.025d,0.044d,0.049d,0.044d,0.043d,0.042d,0.041d)
$aLoss = @(0.0024d,0.0034d,0.0084d,0.0052d,0.0046d,0.0044d,0.0044d,0.0044d,0.0045d,0.0045d)
$bLoss = @(0.0030d,0.0047d,0.0100d,0.0064d,0.0052d,0.0050d,0.0049d,0.0049d,0.0048d,0.0048d)
$staffA = @(0.045d,0.043d,0.013d,0.036d,0.029d,0.026d,0.023d,0.021d,0.019d,0.017d)
$staffB = @(0.020d,-0.010d,-0.017d,0.004d,0.011d,0.016d,0.019d,0.020d,0.020d,0.018d)
$wealthFlowA = @(0.063d,0.056d,0.006d,0.048d,0.046d,0.043d,0.040d,0.037d,0.034d,0.029d)
$wealthFlowB = @(0.013d,-0.014d,-0.006d,0.019d,0.029d,0.033d,0.034d,0.034d,0.034d,0.029d)
$wealthMarket = @(0.033d,0.050d,-0.110d,0.085d,0.055d,0.045d,0.043d,0.040d,0.035d,0.033d)
$bhgEarnings = @(0.151d,0.163d,0.120d,0.168d,0.185d,0.195d,0.207d,0.220d,0.231d,0.242d)
$treasuryNonBhg = @(0.150d,0.154d,0.147d,0.160d,0.172d,0.179d,0.186d,0.193d,0.200d,0.208d)
$cycleNii = @(0d,0d,-0.109d,0d,0d,0d,0d,0d,0d,0d)
$probabilities = [ordered]@{ A = 0.65d; B = 0.25d; C = 0.09d; D = 0.01d }
