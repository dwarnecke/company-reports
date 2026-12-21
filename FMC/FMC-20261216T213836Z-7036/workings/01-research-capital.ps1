$usdPerEur = 1.0704d
$inrPerEur = 98.5785d
$indiaPriceCrore = 1408.00d
$indiaPayablesCrore = 438.37d
$currentaClaimsEuroMillions = @(146d, 200d)
$spend2023 = 75d
$sharesBought2023 = 0.651052d
$issuedShares = 185983792
$treasuryShares = @(60872988,61223032,61142890,61049736)
$inrPerUsd = $inrPerEur / $usdPerEur
'INR/USD {0:N6}; Crystal equity price USDm {1:N2}; trade payables USDm {2:N2}' -f $inrPerUsd,($indiaPriceCrore*10d/$inrPerUsd),($indiaPayablesCrore*10d/$inrPerUsd)
'Currenta claims USDm {0:N2} and {1:N2}; not totaled' -f ($currentaClaimsEuroMillions[0]*$usdPerEur),($currentaClaimsEuroMillions[1]*$usdPerEur)
'2023 buyback USD/share {0:N2}' -f ($spend2023/$sharesBought2023)
foreach ($treasury in $treasuryShares) {
    'Common shares outstanding {0}' -f ($issuedShares-$treasury)
}
