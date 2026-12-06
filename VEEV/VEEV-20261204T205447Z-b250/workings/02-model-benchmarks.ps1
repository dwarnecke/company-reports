$ErrorActionPreference = 'Stop'

# USD millions. Veeva FY26 and FY25 filings, income, equity, liquidity and tax.
$veevaEbit26 = [decimal]916.369
$settlement = [decimal]30.627
$pretax26 = [decimal]1194.508
$pretax25 = [decimal]919.381
$pretax24 = [decimal]588.023
$cashTax = [decimal[]]@(229.965,322.048,134.473)
$bookTax = [decimal[]]@(285.602,205.243,62.318)
$equity = [decimal[]]@(7214.752,5832.373)
$marketAssets = [decimal[]]@(6560.814,5150.227)
$operatingCash = [decimal]200
$rd = [decimal[]]@(767.386,693.078,629.031,520.278)

# Autodesk FY26 10-K. Periods FY26 and FY25. Gross book capital including debt
# less cash and current/long-term liquid investments, same $200m operating proxy.
$adskEbit = [decimal]1578
$adskEquity = [decimal[]]@(3045,2621)
$adskDebt = [decimal[]]@(2483,2287)
$adskLiquid = [decimal[]]@(2973,2153)
$effectiveOperatingTax = [decimal]0.24

if (([decimal]121 / ([decimal]1.10*[decimal]1.10)) -ne 100) { throw 'Known calculation failed' }
$capital26=$equity[0]-$marketAssets[0]+$operatingCash
$capital25=$equity[1]-$marketAssets[1]+$operatingCash
$averageCapital=($capital26+$capital25)/2
$nopat=($veevaEbit26+$settlement)*(1-$effectiveOperatingTax)
$capitalized26=$rd[0]+2*$rd[1]/3+$rd[2]/3
$capitalized25=$rd[1]+2*$rd[2]/3+$rd[3]/3
$rdAmortization=($rd[1]+$rd[2]+$rd[3])/3
$adjustedNopat=($veevaEbit26+$settlement+$rd[0]-$rdAmortization)*(1-$effectiveOperatingTax)
$adjustedCapital=$averageCapital+($capitalized26+$capitalized25)/2
$peerCapital=($adskEquity[0]+$adskDebt[0]-$adskLiquid[0]+$adskEquity[1]+$adskDebt[1]-$adskLiquid[1])/2+$operatingCash

'Veeva FY26 normalized NOPAT {0:F3}; average invested capital {1:F3}; ROIC {2:P2}' -f $nopat,$averageCapital,($nopat/$averageCapital)
'Veeva 3-year economic R&D benchmark: net R&D capital FY25 {0:F3}, FY26 {1:F3}; amort {2:F3}; NOPAT {3:F3}; adjusted capital {4:F3}; adjusted ROIC {5:P2}' -f $capitalized25,$capitalized26,$rdAmortization,$adjustedNopat,$adjustedCapital,($adjustedNopat/$adjustedCapital)
'Autodesk FY26 GAAP EBIT over estimated average invested capital after 24% tax: {0:P2}; capital {1:F3}' -f ($adskEbit*(1-$effectiveOperatingTax)/$peerCapital),$peerCapital
'FY26/FY25/FY24 effective book tax {0:P2}/{1:P2}/{2:P2} and cash tax/pretax earnings {3:P2}/{4:P2}/{5:P2}' -f ($bookTax[0]/$pretax26),($bookTax[1]/$pretax25),($bookTax[2]/$pretax24),($cashTax[0]/$pretax26),($cashTax[1]/$pretax25),($cashTax[2]/$pretax24)
