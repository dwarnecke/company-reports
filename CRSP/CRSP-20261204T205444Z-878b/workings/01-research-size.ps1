# Inputs are judgments used to size the operating outcomes. Per-course prices are USD millions.
# Product encodes expected recognition: Direct = issuer sales, Shared = attributed program sales. CTX611 GAAP gross/net is unresolved.
$cases = @(
    @{ Id='A'; Weight=[decimal]0.20; Market=[decimal]500000 },
    @{ Id='B'; Weight=[decimal]0.10; Market=[decimal]60000 },
    @{ Id='C'; Weight=[decimal]0.05; Market=[decimal]65000 },
    @{ Id='D'; Weight=[decimal]0.40; Market=[decimal]40000 },
    @{ Id='E'; Weight=[decimal]0.15; Market=[decimal]40000 },
    @{ Id='F'; Weight=[decimal]0.03; Market=[decimal]0 },
    @{ Id='G'; Weight=[decimal]0.05; Market=[decimal]2000000 },
    @{ Id='H'; Weight=[decimal]0.02; Market=[decimal]40000 }
)
$products = @(
    @{ Id='A'; Product='CASGEVY'; P5=800; Price5=[decimal]1.35; P10=950; Price10=[decimal]1.25; Share=[decimal]0.40; Direct=$false; Main=$false },
    @{ Id='A'; Product='Lipid therapy'; P5=1500; Price5=[decimal]0.16; P10=15000; Price10=[decimal]0.14; Share=[decimal]1; Direct=$true; Main=$true },
    @{ Id='B'; Product='CASGEVY'; P5=800; Price5=[decimal]1.35; P10=950; Price10=[decimal]1.25; Share=[decimal]0.40; Direct=$false; Main=$false },
    @{ Id='B'; Product='Autoimmune therapy'; P5=500; Price5=[decimal]0.25; P10=5000; Price10=[decimal]0.22; Share=[decimal]1; Direct=$true; Main=$true },
    @{ Id='C'; Product='CASGEVY'; P5=800; Price5=[decimal]1.35; P10=650; Price10=[decimal]1.15; Share=[decimal]0.40; Direct=$false; Main=$true },
    @{ Id='C'; Product='Hemoglobin successor'; P5=0; Price5=[decimal]0; P10=1800; Price10=[decimal]0.90; Share=[decimal]0.40; Direct=$false; Main=$true },
    @{ Id='D'; Product='CASGEVY'; P5=800; Price5=[decimal]1.35; P10=950; Price10=[decimal]1.25; Share=[decimal]0.40; Direct=$false; Main=$true },
    @{ Id='E'; Product='CASGEVY'; P5=425; Price5=[decimal]1.20; P10=150; Price10=[decimal]0.90; Share=[decimal]0.40; Direct=$false; Main=$true },
    @{ Id='G'; Product='CASGEVY'; P5=800; Price5=[decimal]1.35; P10=950; Price10=[decimal]1.25; Share=[decimal]0.40; Direct=$false; Main=$false },
    @{ Id='G'; Product='Thrombosis therapy'; P5=0; Price5=[decimal]0; P10=150000; Price10=[decimal]0.008; Share=[decimal]0.50; Direct=$false; Main=$true },
    @{ Id='H'; Product='CASGEVY'; P5=250; Price5=[decimal]1.10; P10=600; Price10=[decimal]1.20; Share=[decimal]0.40; Direct=$false; Main=$true }
)
if (([decimal]200 * [decimal]1.25 * [decimal]0.40) -ne [decimal]100) {
    throw 'Product sales arithmetic test failed.'
}
$weight = [decimal]0
'| ID | Probability | P5 economic revenue USD m | P10 economic revenue USD m | P5 assumed direct product revenue USD m | P10 assumed direct product revenue USD m | P10 market patient-years | P10 treated patients | P10 market share |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($case in $cases) {
    $weight += $case.Weight
    if ($case.Market -eq 0) {
        '| {0} | {1:F2} | — | — | — | — | — | — | — |' -f $case.Id,$case.Weight
        continue
    }
    $economic5 = [decimal]0
    $economic10 = [decimal]0
    $direct5 = [decimal]0
    $direct10 = [decimal]0
    $mainPatients = [decimal]0
    foreach ($product in $products | Where-Object Id -eq $case.Id) {
        $sales5 = $product.P5 * $product.Price5 * $product.Share
        $sales10 = $product.P10 * $product.Price10 * $product.Share
        $economic5 += $sales5
        $economic10 += $sales10
        if ($product.Direct) {
            $direct5 += $sales5
            $direct10 += $sales10
        }
        if ($product.Main) {
            $mainPatients += $product.P10
        }
    }
    $directText10 = '{0:F0}' -f $direct10
    if ($case.Id -eq 'G') {
        $directText10 = 'Unresolved'
    }
    '| {0} | {1:F2} | {2:F0} | {3:F0} | {4:F0} | {5} | {6:F0} | {7:F0} | {8:P2} |' -f $case.Id,$case.Weight,$economic5,$economic10,$direct5,$directText10,$case.Market,$mainPatients,($mainPatients/$case.Market)
}
if ($weight -ne [decimal]1) {
    throw "Outcome probabilities total $weight."
}
'Probability total: {0:F2}' -f $weight
