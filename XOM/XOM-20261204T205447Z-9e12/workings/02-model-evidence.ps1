# Sourced inputs documented in 02-model-evidence.md. USD billions except where specified.
$development2025 = [decimal]22.435 + [decimal]0.814
$volume2025 = [decimal]4.736 * [decimal]0.365
"XOM development per boe: $($development2025 / $volume2025)"
"Diamondback cash capex per boe: $([decimal]3.5/[decimal]0.336178)"
"COP development per boe: $([decimal]11.568/([decimal]2.375*[decimal]0.365))"
$taxInputs = @(@(11.563,41.268),@(13.293,48.873),@(15.473,52.783),@(12.252,47.627))
foreach($entry in $taxInputs) { "XOM cash tax or latest GAAP provision / pretax: $([decimal]$entry[0]/[decimal]$entry[1]*[decimal]100)%" }
"COP 2025 consolidated GAAP provision / pretax: $([decimal]4.668/[decimal]12.656*[decimal]100)%"
$nominalScale=[decimal]1
foreach($year in 1..10) { $nominalScale *= [decimal]1.02 }
"CER 2035 equivalent nominal low / central / high: $($nominalScale*[decimal]55) / $($nominalScale*[decimal]75) / $($nominalScale*[decimal]95)"

