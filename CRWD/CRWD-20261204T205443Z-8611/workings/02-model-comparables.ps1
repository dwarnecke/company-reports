# Published comparable inputs in USD billions.
$ErrorActionPreference='Stop'
$peerEbit = [decimal]0.8311
$peerTotalAssets = @([decimal]7.8064,[decimal]5.7545)
$peerLiquidExclusions = @(([decimal]1.8000+[decimal]0.5257+[decimal]0.6892+[decimal]1.3268),([decimal]0.5062+[decimal]0.1340+[decimal]0.7317+[decimal]1.4119))
$tax = [decimal]0.24
$peerOperatingAssets = (($peerTotalAssets[0]-$peerLiquidExclusions[0])+($peerTotalAssets[1]-$peerLiquidExclusions[1]))/2
'Check Point gross operating asset return = {0:P2} on {1:F4}bn of assets' -f ($peerEbit*(1-$tax)/$peerOperatingAssets),$peerOperatingAssets
'Inferred merger diluted shares = {0:F6}bn' -f ([decimal]1.056955521/[decimal]0.841)
'P1 modeled FY28 revenue = {0:F4}bn, up {1:P2} against the FY27 midpoint' -f ([decimal]7.6333115),([decimal]7.6333115/[decimal]6.081045-1)
'Datadog 2025 cash S&M, cash R&D, SBC, new revenue divided by prior year revenue = {0:P1}, {1:P1}, {2:P1}, {3:P1}' -f (([decimal]0.956423-[decimal]0.156472)/[decimal]3.427158),(([decimal]1.548451-[decimal]0.469526)/[decimal]3.427158),([decimal]0.750671/[decimal]3.427158),([decimal]0.742883*[decimal]0.25/[decimal]2.684275)
'ServiceNow 2025 cash S&M and cash R&D excluding only SBC, and total SBC = {0:P1}, {1:P1}, {2:P1}' -f (([decimal]4.388-[decimal]0.586)/[decimal]13.278),(([decimal]2.960-[decimal]0.791)/[decimal]13.278),([decimal]1.955/[decimal]13.278)
'Check Point 2025 cash S&M and cash R&D excluding only SBC, and total SBC = {0:P1}, {1:P1}, {2:P1}' -f (([decimal]0.947-[decimal]0.0798)/[decimal]2.7254),(([decimal]0.457-[decimal]0.0763)/[decimal]2.7254),([decimal]0.2056/[decimal]2.7254)


