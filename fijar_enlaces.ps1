$uFree   = 'https://gumroad.com' + 'ervxsz'
$uCasualG = 'https://gumroad.com' + 'tmcjnu'
$uEmuG    = 'https://gumroad.com' + 'kucvs'
$uStreamG = 'https://gumroad.com' + 'gwuthg'

$uCasualM = 'https://mpago.la' + '2bJ4Dzn'
$uEmuM    = 'https://mpago.la' + '1DPHKNy'
$uStreamM = 'https://mpago.la' + '1sT4wvb'

$h = [System.IO.File]::ReadAllText('C:\ApexCoreWeb\index.html')

$h = [System.Text.RegularExpressions.Regex]::Replace($h, 'id="linkFree" href="[^"]+"', "id=`"linkFree`" href=`"$uFree`"")
$h = [System.Text.RegularExpressions.Regex]::Replace($h, 'id="linkCasual" href="[^"]+"', "id=`"linkCasual`" href=`"$uCasualM`"")
$h = [System.Text.RegularExpressions.Regex]::Replace($h, 'id="linkEmu" href="[^"]+"', "id=`"linkEmu`" href=`"$uEmuM`"")
$h = [System.Text.RegularExpressions.Regex]::Replace($h, 'id="linkStream" href="[^"]+"', "id=`"linkStream`" href=`"$uStreamM`"")

$nuevoJs = @"
const enlaces = {
  ARG: {
    casual: { precio: '`$9.900 ARS', texto: 'Comprar con Mercado Pago', url: '$uCasualM' },
    emu:    { precio: '`$11.500 ARS', texto: 'Comprar con Mercado Pago', url: '$uEmuM' },
    stream: { precio: '`$18.900 ARS', texto: 'Comprar con Mercado Pago', url: '$uStreamM' }
  },
  INT: {
    casual: { precio: 'USD 6,99', texto: 'Comprar en Gumroad (USD)', url: '$uCasualG' },
    emu:    { precio: 'USD 7,99', texto: 'Comprar en Gumroad (USD)', url: '$uEmuG' },
    stream: { precio: 'USD 12,99', texto: 'Comprar en Gumroad (USD)', url: '$uStreamG' }
  }
};
"@

$h = [System.Text.RegularExpressions.Regex]::Replace($h, 'const enlaces = \{[\s\S]*?\};', $nuevoJs)

[System.IO.File]::WriteAllText('C:\ApexCoreWeb\index.html', $h, [System.Text.UTF8Encoding]::new($true))
Write-Output "7 URLs completas insertadas con exito!"
