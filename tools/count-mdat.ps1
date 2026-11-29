# Print the number of top-level "mdat" boxes in an MP4 file as "MDAT=<number>" (used by remux-slow-mp4.bat).
# Normal MP4 files have one. Some have thousands, which browsers are slow to open.
# Prints "MDAT=-1" when the file cannot be read.
# The "MDAT=" prefix lets the bat tell the result apart from anything else PowerShell may print.
param([Parameter(Mandatory = $true)][string]$Path)

try {
  $fs = [System.IO.File]::OpenRead($Path)
} catch {
  Write-Output 'MDAT=-1'
  exit
}
try {
  $buf = New-Object byte[] 16
  $len = $fs.Length
  $off = [long]0
  $count = 0
  while ($off + 8 -le $len) {
    $fs.Position = $off
    if ($fs.Read($buf, 0, 16) -lt 8) { break }
    $size = ([long]$buf[0] -shl 24) + ([long]$buf[1] -shl 16) + ([long]$buf[2] -shl 8) + [long]$buf[3]
    $type = [System.Text.Encoding]::ASCII.GetString($buf, 4, 4)
    if ($size -eq 1) {
      # 64-bit size follows the type
      $size = [long]0
      for ($i = 8; $i -lt 16; $i++) { $size = ($size -shl 8) + [long]$buf[$i] }
    } elseif ($size -eq 0) {
      # the box runs to the end of the file
      $size = $len - $off
    }
    if ($size -lt 8) { break }
    if ($type -eq 'mdat') { $count++ }
    $off += $size
  }
  Write-Output "MDAT=$count"
} finally {
  $fs.Dispose()
}
