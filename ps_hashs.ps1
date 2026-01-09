#Simple
$list_sha1=gci -file | %{get-filehash $_.fullname -algorithm SHA1} | select-object * | format-list;$list_sha1 > .\list_sha1.txt
$list_sha256=gci -file | %{get-filehash $_.fullname -algorithm SHA256} | select-object * | format-list;$list_sha256 > .\list_sha256.txt

#or
#Intermediaire
gci -File | Select-Object Name, FullName, @{N='SHA1';E={(Get-FileHash $_.FullName -Algo SHA1).Hash}}, @{N='SHA256';E={(Get-FileHash $_.FullName -Algo SHA256).Hash}} | Export-Csv "Rapport_Hashes.csv" -NoTypeInformation -Delimiter ";"

#or
# gere les indisponibilité de fichier, et fait du recursif de repertoire
Get-ChildItem -File -Recurse -ErrorAction SilentlyContinue |
Select-Object Name, FullName,
    @{N='SHA1';E={(Get-FileHash $_.FullName -Algorithm SHA1 -ErrorAction SilentlyContinue).Hash}},
    @{N='SHA256';E={(Get-FileHash $_.FullName -Algorithm SHA256 -ErrorAction SilentlyContinue).Hash}} |
Export-Csv "Rapport_Hashes_recurs.csv" -NoTypeInformation -Delimiter ";"
