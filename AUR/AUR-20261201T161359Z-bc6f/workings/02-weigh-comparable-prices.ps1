$ErrorActionPreference = 'Stop'

# Embark S-1/A (December 7, 2021 close), August 2022 Form 8-K (split),
# and Nasdaq corporate action alert 2023-437 (merger cash consideration).
$embarkEarlyClose = [decimal]8.50
$embarkOldSharesPerNewShare = [decimal]20
$embarkMergerCash = [decimal]2.88

# TuSimple IPO prospectus cover and ChartExchange TSP February 6, 2024 close.
$tuSimpleIpo = [decimal]40
$tuSimpleNearDelistingClose = [decimal]0.25

# ChartExchange KDK: September 25, 2025 and November 30, 2026 closing rows.
$kodiakFirstClose = [decimal]7.95
$kodiakLatestClose = [decimal]1.46

$embarkComparableClose = $embarkEarlyClose * $embarkOldSharesPerNewShare
[pscustomobject][ordered]@{
    EmbarkEarlyCloseSplitAdjusted = $embarkComparableClose
    EmbarkChangePercent = [decimal]100 * ($embarkMergerCash / $embarkComparableClose - [decimal]1)
    TuSimpleChangePercent = [decimal]100 * ($tuSimpleNearDelistingClose / $tuSimpleIpo - [decimal]1)
    KodiakChangePercent = [decimal]100 * ($kodiakLatestClose / $kodiakFirstClose - [decimal]1)
} | Format-List
