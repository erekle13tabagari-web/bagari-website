# Refresh the ?v= tag on css/style.css, js/main.js, js/look.js, the font
# finder's files and the icon sprite (bagari-pictograms.svg) in every page.
#
# GitHub Pages serves these files with no version in the URL, so a returning
# visitor's browser keeps its cached copy and a change can be live but
# invisible to them. Stamping a new ?v= on each publish forces a fresh fetch.
#
# Called by "Update Website.bat" before it commits.

$ver = Get-Date -Format 'yyyyMMddHHmm'
$changed = 0

Get-ChildItem -Path $PSScriptRoot -Recurse -Filter *.html |
  Where-Object { $_.FullName -notmatch '\\backup|_files' } |
  ForEach-Object {
    $text = Get-Content -LiteralPath $_.FullName -Raw -Encoding UTF8
    # matches css/style.css or js/main.js, with or without an existing ?v=
    $new = [regex]::Replace(
      $text,
      '((?:css/style\.css|js/main\.js|js/look\.js|font-finder\.css|font-finder\.js))(\?v=[^"]*)?"',
      { param($m) $m.Groups[1].Value + '?v=' + $ver + '"' }
    )
    # the icon sprite is linked as bagari-pictograms.svg#i-mail: the stamp goes
    # before the #. Cloudflare keeps /brand/ files for a week, and stamped
    # files for a year, so without a fresh stamp a redrawn icon stays old.
    $new = [regex]::Replace(
      $new,
      '(brand/elements/bagari-pictograms\.svg)(\?v=[^"#]*)?(?=["#])',
      { param($m) $m.Groups[1].Value + '?v=' + $ver }
    )
    if ($new -ne $text) {
      # no byte-order mark: Windows PowerShell's "UTF8" writes one, which
      # changed the first line of every page
      [IO.File]::WriteAllText($_.FullName, $new, (New-Object Text.UTF8Encoding $false))
      $changed++
    }
  }

Write-Host "   Cache tag: v=$ver  ($changed pages)"
