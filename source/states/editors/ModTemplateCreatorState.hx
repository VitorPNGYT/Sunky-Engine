package states.editors;

import states.editors.MasterEditorMenu;
import flixel.addons.ui.FlxUIInputText;

#if sys
import sys.FileSystem;
import sys.io.File;
#end

class ModTemplateCreatorState extends MusicBeatState
{
	var statusText:FlxText;
	var modNameInput:FlxUIInputText;
	var createdFolder:String = "";
	var scriptListText:FlxText;
	var selectedScriptIndex:Int = 0;
	var selectedScripts:Array<Bool> = [true, false, false, false, false, false, false, false, false, false, false];
	var scriptNames:Array<String> = [
		"Camera Beat Zoom", "Hide HUD", "Semi-Transparent Notes", "Starting Song Speed",
		"Health Bar Colors", "Beat Debug Logger", "Health Drain", "Health Gain on Hit",
		"Camera Follow Strength", "Screen Shake on Beat", "Opponent Note Damage"
	];
	var scriptFiles:Array<String> = [
		"camera_beat_zoom.lua", "hide_hud.lua", "note_opacity.lua", "starting_song_speed.lua",
		"health_bar_colors.lua", "beat_debug_logger.lua", "health_drain.lua", "health_gain_on_hit.lua",
		"camera_follow_strength.lua", "screen_shake_on_beat.lua", "opponent_note_damage.lua"
	];

	override function create()
	{
		super.create();
		var bg = new FlxSprite().loadGraphic(Paths.image('menuDesat'));
		bg.color = 0xFF66551F;
		bg.scrollFactor.set();
		add(bg);

		var title = new FlxText(0, 34, FlxG.width, "SUNKY MOD TEMPLATE CREATOR", 28);
		title.setFormat(Paths.font("vcr.ttf"), 28, 0xFFFFD52A, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(title);

		var info = new FlxText(FlxG.width * 0.1, 120, FlxG.width * 0.8,
			"CREATE A CLEAN STARTER MOD FOLDER\n\nThe template includes pack.json, a README, and folders for data and scripts.\nIt does not overwrite existing mods.", 18);
		info.setFormat(Paths.font("vcr.ttf"), 18, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		info.alignment = CENTER;
		add(info);

		var nameLabel = new FlxText(0, 178, FlxG.width, "MOD FOLDER NAME", 16);
		nameLabel.setFormat(Paths.font("vcr.ttf"), 16, 0xFFFFD52A, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(nameLabel);

		modNameInput = new FlxUIInputText(Std.int(FlxG.width * 0.2), 207, Std.int(FlxG.width * 0.6), "MyFirstMod", 16);
		add(modNameInput);

		var scriptsTitle = new FlxText(0, 260, FlxG.width, "OPTIONAL LUA STARTER SCRIPTS", 18);
		scriptsTitle.setFormat(Paths.font("vcr.ttf"), 18, 0xFFFFD52A, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(scriptsTitle);

		var scriptInfo = new FlxText(FlxG.width * 0.08, 286, FlxG.width * 0.84,
			"UP / DOWN: SELECT    ACCEPT: INCLUDE / REMOVE\nChoose which original example scripts should be created in scripts/.", 12);
		scriptInfo.setFormat(Paths.font("vcr.ttf"), 12, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		scriptInfo.alignment = CENTER;
		add(scriptInfo);

		scriptListText = new FlxText(FlxG.width * 0.08, 330, FlxG.width * 0.84, "", 11);
		scriptListText.setFormat(Paths.font("vcr.ttf"), 11, FlxColor.WHITE, LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(scriptListText);
		refreshScriptList();

		var action = new FlxText(0, FlxG.height - 150, FlxG.width, "SELECT CREATE TEMPLATE BELOW THE SCRIPT LIST", 16);
		action.setFormat(Paths.font("vcr.ttf"), 18, 0xFFFFD52A, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(action);

		statusText = new FlxText(20, FlxG.height - 95, FlxG.width - 40, "READY", 14);
		statusText.setFormat(Paths.font("vcr.ttf"), 14, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(statusText);

		#if mobile
		addVirtualPad('NONE', 'A_B');
		#end
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);
		if (controls.BACK)
		{
			MusicBeatState.switchState(new MasterEditorMenu());
			return;
		}
		if (createdFolder.length > 0) return;
		if (controls.UP_P)
		{
			selectedScriptIndex = (selectedScriptIndex - 1 + scriptNames.length + 1) % (scriptNames.length + 1);
			refreshScriptList();
		}
		if (controls.DOWN_P)
		{
			selectedScriptIndex = (selectedScriptIndex + 1) % (scriptNames.length + 1);
			refreshScriptList();
		}
		if (controls.ACCEPT)
		{
			if (selectedScriptIndex == scriptNames.length)
				createTemplate();
			else
			{
				selectedScripts[selectedScriptIndex] = !selectedScripts[selectedScriptIndex];
				refreshScriptList();
			}
		}
	}

	function refreshScriptList()
	{
		var lines:Array<String> = [];
		for (i in 0...scriptNames.length)
		{
			var marker:String = selectedScripts[i] ? "[X]" : "[ ]";
			var pointer:String = selectedScriptIndex == i ? "> " : "  ";
			lines.push(pointer + marker + " " + scriptNames[i] + " (" + scriptFiles[i] + ")");
		}
		lines.push((selectedScriptIndex == scriptNames.length ? "> " : "  ") + "[ CREATE TEMPLATE ]");
		scriptListText.text = lines.join("\n");
	}

	function createTemplate()
	{
		#if sys
		try
		{
			var modsRoot:String = Paths.mods();
			if (!FileSystem.exists(modsRoot)) FileSystem.createDirectory(modsRoot);

			var requestedName:String = StringTools.trim(modNameInput.text);
			var safeName:String = "";
			for (i in 0...requestedName.length)
			{
				var code:Int = requestedName.charCodeAt(i);
				if ((code >= 48 && code <= 57) || (code >= 65 && code <= 90) ||
					(code >= 97 && code <= 122) || code == 95 || code == 45)
					safeName += requestedName.charAt(i);
			}
			if (safeName.length == 0)
				safeName = "SunkyStarterMod";

			var folderName:String = safeName;
			var target:String = haxe.io.Path.join([modsRoot, folderName]);
			var suffix:Int = 2;
			while (FileSystem.exists(target))
			{
				folderName = safeName + suffix;
				target = haxe.io.Path.join([modsRoot, folderName]);
				suffix++;
			}

			FileSystem.createDirectory(target);
			FileSystem.createDirectory(haxe.io.Path.join([target, "data"]));
			FileSystem.createDirectory(haxe.io.Path.join([target, "scripts"]));

			var extraFolders:Array<String> = [
				"songs", "characters", "stages", "weeks", "images",
				"music", "sounds", "custom_events", "custom_notetypes", "shaders", "videos"
			];
			for (folder in extraFolders)
			{
				var folderPath:String = haxe.io.Path.join([target, folder]);
				FileSystem.createDirectory(folderPath);
				File.saveContent(haxe.io.Path.join([folderPath, "README.txt"]),
					"Place your " + folder + " assets and files here.\n\nUse the expected file formats and folder names for Psych Engine mods.\n");
			}

			var dataFolders:Array<String> = ["songs", "stages", "weeks"];
			for (folder in dataFolders)
			{
				var folderPath:String = haxe.io.Path.join([target, "data", folder]);
				FileSystem.createDirectory(folderPath);
				File.saveContent(haxe.io.Path.join([folderPath, "README.txt"]),
					"Place " + folder + " metadata here.\\n");
			}
			var imageCharacters:String = haxe.io.Path.join([target, "images", "characters"]);
			FileSystem.createDirectory(imageCharacters);
			File.saveContent(haxe.io.Path.join([imageCharacters, "README.txt"]),
				"Place character image assets here.\\n");

			var packData:Dynamic = {
				name: requestedName.length > 0 ? requestedName : "Sunky Starter Mod",
				description: "A starter mod created with Sunky Engine.",
				restart: false,
				runsGlobally: false,
				color: [255, 213, 42]
			};
			var pack:String = haxe.Json.stringify(packData, null, "  ");
			File.saveContent(haxe.io.Path.join([target, "pack.json"]), pack);
			File.saveContent(haxe.io.Path.join([target, "README.txt"]),
				"SUNKY ENGINE MOD TEMPLATE\n\nPlace your mod assets and data inside this folder.\nThe pack.json file contains the mod name, description and menu color.\nKeep a backup before editing an existing mod.\n");
			File.saveContent(haxe.io.Path.join([target, "data", "README.txt"]),
				"Place song data, stages, events and other data folders here.\n");
			File.saveContent(haxe.io.Path.join([target, "scripts", "README.txt"]),
				"Place Lua scripts here when Lua support is enabled in your build.\n");
			var scriptContents:Array<String> = [
				"-- Original Sunky Engine starter: gentle camera zoom on each beat.\nfunction onBeatHit()\n    if curBeat % 4 == 0 then\n        setProperty('camGame.zoom', getProperty('camGame.zoom') + 0.015)\n        setProperty('camHUD.zoom', getProperty('camHUD.zoom') + 0.03)\n    end\nend\n",
				"-- Original Sunky Engine starter: hide the HUD after it is created.\nfunction onCreatePost()\n    setProperty('camHUD.visible', false)\nend\n",
				"-- Original Sunky Engine starter: make receptors and notes semi-transparent.\nfunction onCreatePost()\n    for i = 0, getProperty('strumLineNotes.length') - 1 do\n        setPropertyFromGroup('strumLineNotes', i, 'alpha', 0.5)\n    end\nend\n",
				"-- Original Sunky Engine starter: set the initial scroll speed.\nfunction onCreatePost()\n    setProperty('songSpeed', 1.2)\nend\n",
				"-- Original Sunky Engine starter: set custom health bar colors.\nfunction onCreatePost()\n    setHealthBarColors('FF3333', '3399FF')\nend\n",
				"-- Original Sunky Engine starter: print a beat counter in the debug log.\nfunction onBeatHit()\n    debugPrint('Beat: ' .. curBeat)\nend\n",
				"-- Original Sunky Engine starter: gradually drain health. Change drainPerSecond to tune difficulty.\nlocal drainPerSecond = 0.08\nfunction onUpdate(elapsed)\n    local hp = getProperty('health')\n    setProperty('health', math.max(0.1, hp - drainPerSecond * elapsed))\nend\n",
				"-- Original Sunky Engine starter: restore a small amount of health on successful notes.\nfunction goodNoteHit(id, direction, noteType, isSustainNote)\n    if not isSustainNote then\n        setProperty('health', math.min(2, getProperty('health') + 0.015))\n    end\nend\n",
				"-- Original Sunky Engine starter: adjust camera follow strength.\nfunction onCreatePost()\n    setProperty('cameraSpeed', 1.2)\nend\n",
				"-- Original Sunky Engine starter: add a small camera bump every four beats.\nfunction onBeatHit()\n    if curBeat % 4 == 0 then\n        cameraShake('game', 0.002, 0.12)\n    end\nend\n",
				"-- Original Sunky Engine starter: opponent notes reduce player health.\nfunction opponentNoteHit(id, direction, noteType, isSustainNote)\n    if not isSustainNote then\n        setProperty('health', math.max(0.1, getProperty('health') - 0.02))\n    end\nend\n"
			];
			for (i in 0...scriptNames.length)
			{
				if (selectedScripts[i])
					File.saveContent(haxe.io.Path.join([target, "scripts", scriptFiles[i]]), scriptContents[i]);
			}

			createdFolder = folderName;
			statusText.text = "CREATED: mods/" + folderName + "\nOpen the Mods menu and reload the list.";
			statusText.color = 0xFFFFD52A;
		}
		catch (e:Dynamic)
		{
			statusText.text = "COULD NOT CREATE TEMPLATE: " + Std.string(e);
			statusText.color = 0xFFFF6666;
		}
		#else
		statusText.text = "TEMPLATE CREATION IS NOT AVAILABLE ON THIS TARGET.";
		#end
	}
}
