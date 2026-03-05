param(
    # Specifies a path to one or more locations. Unlike the Path parameter, the value of the LiteralPath parameter is
# used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters,
# enclose it in single quotation marks. Single quotation marks tell Windows PowerShell not to interpret any
# characters as escape sequences.
[Parameter(Mandatory=$true,
           Position=0,
           HelpMessage="The files to copy to the destination.")]
[ValidateNotNullOrEmpty()]
[string]
$TargetFiles
)

$PSStyle.OutputRendering = [System.Management.Automation.OutputRendering]::PlainText;

$destDir = "D:\Games\Steam\steamapps\common\Card Quest\BepInEx\plugins\HotKeys\"

mkdir  -ErrorAction Ignore "$destDir" | Out-Null
copy -Verbose -force  "$TargetFiles" "$destDir"