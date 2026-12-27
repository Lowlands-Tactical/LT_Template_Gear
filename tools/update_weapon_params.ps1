<#
	File: update_weapon_params.ps1
	Author: Brainless_Ben

	Description:
	Rebuilds the weapon and camo lists of the mission parameters from the weapon and camo files, so they do not have to be kept in sync by hand.
	Weapons:
	Reads the number and the name of every option in Loadout_<period>\Weapon\LT_wpn_<Class>.sqf and writes the
	LT_WPN_<CLASS>_V and LT_WPN_<CLASS>_T lines in params<period>.hpp. Nothing else in those files is changed.
	The first name is the side default, with the weapons from the list with the 3 side defaults in the weapon file.
	Camo:
	Reads the lines "Number: 1" and "Name: NATO" at the top of every Loadout_<period>\Camo\LT_camo_<Name>.sqf, writes the
	LT_GEAR_V and LT_GEAR_T lines in params<period>.hpp and the cases in SwitchGear<period>.sqf.
	A period with an error is not written, the error is shown.

	Use:
	Start update_weapon_params.bat after you added, removed or renamed a weapon option or a camo file, or changed a side default.
#>

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$periods = 'BASE', 'GM', 'VN'
$classes = 'Main', 'Crew', 'GL', 'Air', 'DMR', 'SR', 'AR', 'MTR', 'AT', 'AA', 'MMG', 'MAT', 'Handgun'
$sideNames = 'BLU', 'OPF', 'IND'
$utf8 = New-Object System.Text.UTF8Encoding($false)
$failed = $false

foreach ($period in $periods)
{
	$folder = Join-Path $root "Loadout_$period"
	$paramsFile = Join-Path $folder "params$period.hpp"
	$problems = @()
	$changes = @()

	if (-not (Test-Path -LiteralPath $paramsFile))
	{
		Write-Host "[$period] ERROR: params$period.hpp not found" -ForegroundColor Red
		$failed = $true
		continue
	}
	$text = [System.IO.File]::ReadAllText($paramsFile, $utf8)
	$original = $text

	foreach ($class in $classes)
	{
		$weaponFile = Join-Path (Join-Path $folder 'Weapon') "LT_wpn_$class.sqf"
		if (-not (Test-Path -LiteralPath $weaponFile))
		{
			$problems += "LT_wpn_$class.sqf not found"
			continue
		}

		# Without the comments, the header has an example option
		$code = [System.IO.File]::ReadAllText($weaponFile, $utf8)
		$code = [regex]::Replace($code, '(?s)/\*.*?\*/', '')
		$code = [regex]::Replace($code, '(?m)^\s*//.*$', '')

		# An option starts with [number, "name",
		$numbers = @()
		$names = @()
		foreach ($match in [regex]::Matches($code, '\[\s*(\d+)\s*,\s*"([^"]*)"\s*,'))
		{
			$numbers += [int]$match.Groups[1].Value
			$names += $match.Groups[2].Value
		}

		foreach ($number in ($numbers | Group-Object | Where-Object { $_.Count -gt 1 }))
		{
			$problems += "LT_wpn_$class.sqf: number $($number.Name) is used $($number.Count) times"
		}
		if ($numbers -contains 0) { $problems += "LT_wpn_$class.sqf: number 0 is reserved for the side default" }

		# The first list in the file holds the default option of WEST, EAST and GUER, their names are shown behind "Side default"
		$defaults = [ordered]@{}
		$default = [regex]::Match($code, '\[\s*\[\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*\]')
		if ($default.Success)
		{
			foreach ($i in 1..3)
			{
				$value = [int]$default.Groups[$i].Value
				if ($value -eq 0) { continue }
				$index = [array]::IndexOf($numbers, $value)
				if ($index -lt 0)
				{
					$problems += "LT_wpn_$class.sqf: side default $value does not exist"
					continue
				}
				$name = $names[$index]
				if ($defaults.Contains($name)) { $defaults[$name] += '/' + $sideNames[$i - 1] } else { $defaults[$name] = $sideNames[$i - 1] }
			}
		}
		else { $problems += "LT_wpn_$class.sqf: no list with the 3 side defaults found" }

		# One weapon for all sides: "Side default: M40", otherwise "Side default: BLU M16A1 | OPF AK-47 | IND M14"
		$defaultText = 'Side default'
		if ($defaults.Count -eq 1) { $defaultText += ': ' + @($defaults.Keys)[0] }
		elseif ($defaults.Count -gt 1) { $defaultText += ': ' + (@($defaults.Keys | ForEach-Object { $defaults[$_] + ' ' + $_ }) -join ' | ') }

		$macro = $class.ToUpper()
		if ($class -eq 'Handgun') { $macro = 'HG' }
		$valueLine = (@('0') + $numbers) -join ','
		$nameLine = (@('"' + $defaultText + '"') + ($names | ForEach-Object { '"' + $_ + '"' })) -join ','

		foreach ($line in @(@('V', $valueLine), @('T', $nameLine)))
		{
			$pattern = "(?m)^(#define LT_WPN_$($macro)_$($line[0]) )([^\r\n]*)"
			$found = [regex]::Matches($text, $pattern)
			if ($found.Count -ne 1)
			{
				$problems += "params$period.hpp: expected 1 line LT_WPN_$($macro)_$($line[0]), found $($found.Count)"
				continue
			}
			$group = $found[0].Groups[2]
			if ($group.Value -cne $line[1])
			{
				$text = $text.Substring(0, $group.Index) + $line[1] + $text.Substring($group.Index + $group.Length)
				if ($changes -notcontains $class) { $changes += $class }
			}
		}
	}

	# Camo sets: the number and the name are in the header of the file
	$camos = @()
	foreach ($file in (Get-ChildItem -LiteralPath (Join-Path $folder 'Camo') -Filter 'LT_camo_*.sqf' | Sort-Object Name))
	{
		$code = [System.IO.File]::ReadAllText($file.FullName, $utf8)
		$number = [regex]::Match($code, '(?m)^\s*Number:[ \t]*(\d+)[ \t]*\r?$')
		$name = [regex]::Match($code, '(?m)^\s*Name:[ \t]*([^\r\n"]*[^\s"])[ \t]*\r?$')
		if (-not ($number.Success -and $name.Success))
		{
			$problems += "$($file.Name): no valid 'Number: 1' and 'Name: NATO' line at the top"
			continue
		}
		$camos += New-Object PSObject -Property @{ Number = [int]$number.Groups[1].Value; Name = $name.Groups[1].Value; File = $file.Name }
	}
	$camos = @($camos | Sort-Object Number)
	foreach ($double in ($camos | Group-Object Number | Where-Object { $_.Count -gt 1 }))
	{
		$problems += "Camo: number $($double.Name) is used by $(($double.Group | ForEach-Object { $_.File }) -join ' and ')"
	}
	if (@($camos | Where-Object { $_.Number -eq 0 }).Count -gt 0) { $problems += 'Camo: number 0 is reserved for customGear' }
	foreach ($match in [regex]::Matches($text, '(?m)^\s*#define (BLUE|RED|GREEN)_GEAR (\d+)'))
	{
		$value = [int]$match.Groups[2].Value
		if (($value -ne 0) -and (@($camos | Where-Object { $_.Number -eq $value }).Count -eq 0)) { $problems += "params$period.hpp: camo $value of $($match.Groups[1].Value)_GEAR does not exist" }
	}

	$valueLine = (@('0') + @($camos | ForEach-Object { $_.Number })) -join ','
	$nameLine = (@('"Use customGear"') + @($camos | ForEach-Object { '"' + $_.Name + '"' })) -join ','
	foreach ($line in @(@('V', $valueLine), @('T', $nameLine)))
	{
		$found = [regex]::Matches($text, "(?m)^(#define LT_GEAR(?:_GM|_VN)?_$($line[0]) )([^\r\n]*)")
		if ($found.Count -ne 1)
		{
			$problems += "params$period.hpp: expected 1 line LT_GEAR_$($line[0]), found $($found.Count)"
			continue
		}
		$group = $found[0].Groups[2]
		if ($group.Value -cne $line[1])
		{
			$text = $text.Substring(0, $group.Index) + $line[1] + $text.Substring($group.Index + $group.Length)
			if ($changes -notcontains 'Camo') { $changes += 'Camo' }
		}
	}

	# The cases of the camo sets, everything from case 1 to the end of the file
	$switchFile = Join-Path $folder "SwitchGear$period.sqf"
	$switchText = ''
	$switchNew = ''
	if (Test-Path -LiteralPath $switchFile)
	{
		$switchText = [System.IO.File]::ReadAllText($switchFile, $utf8)
		$first = [regex]::Match($switchText, '(?m)^[ \t]*case [1-9]\d*:')
		if ($first.Success)
		{
			$lines = @()
			foreach ($camo in $camos)
			{
				$lines += "`tcase $($camo.Number):"
				$lines += "`t{"
				$lines += "`t`t#include `"\lt_template_gear\Loadout_$period\Camo\$($camo.File)`""
				$lines += "`t};"
			}
			$lines += '};'
			$switchNew = $switchText.Substring(0, $first.Index) + ($lines -join "`r`n") + "`r`n"
		}
		else { $problems += "SwitchGear$period.sqf: case 1 not found" }
	}
	else { $problems += "SwitchGear$period.sqf not found" }

	if ($problems.Count -gt 0)
	{
		$failed = $true
		Write-Host "[$period] ERROR, nothing is changed for this period:" -ForegroundColor Red
		$problems | ForEach-Object { Write-Host "    $_" -ForegroundColor Red }
	}
	else
	{
		if ($text -cne $original)
		{
			[System.IO.File]::WriteAllText($paramsFile, $text, $utf8)
			Write-Host "[$period] params$period.hpp updated: $($changes -join ', ')" -ForegroundColor Green
		}
		if ($switchNew -cne $switchText)
		{
			[System.IO.File]::WriteAllText($switchFile, $switchNew, $utf8)
			Write-Host "[$period] SwitchGear$period.sqf updated" -ForegroundColor Green
		}
		if (($text -ceq $original) -and ($switchNew -ceq $switchText)) { Write-Host "[$period] already up to date" }
	}
}

if ($failed) { exit 1 }
exit 0
