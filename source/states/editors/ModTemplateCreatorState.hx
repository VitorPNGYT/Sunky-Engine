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
			"CREATE A CLEAN STARTER MOD FOLDER\n\nThe template includes pack.json, organized asset folders, and starter Lua, custom event, and custom note type scripts.\nIt never overwrites an existing mod.", 18);
		info.setFormat(Paths.font("vcr.ttf"), 18, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		info.alignment = CENTER;
		add(info);

		var nameLabel = new FlxText(0, 260, FlxG.width, "MOD FOLDER NAME", 16);
		nameLabel.setFormat(Paths.font("vcr.ttf"), 16, 0xFFFFD52A, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(nameLabel);

		modNameInput = new FlxUIInputText(Std.int(FlxG.width * 0.2), 292, Std.int(FlxG.width * 0.6), "MyFirstMod", 16);
		add(modNameInput);

		var action = new FlxText(0, FlxG.height - 150, FlxG.width, "PRESS ACCEPT / A TO CREATE TEMPLATE", 18);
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
		if (controls.ACCEPT && createdFolder.length == 0)
			createTemplate();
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
					"Place " + folder + " metadata here.\n");
			}
			var imageCharacters:String = haxe.io.Path.join([target, "images", "characters"]);
			FileSystem.createDirectory(imageCharacters);
			File.saveContent(haxe.io.Path.join([imageCharacters, "README.txt"]),
				"Place character image assets here.\n");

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
			File.saveContent(haxe.io.Path.join([target, "scripts", "example.lua"]),
				"-- Sunky Engine starter Lua script\n" +
				"-- Rename this file or replace its contents to begin scripting.\n\n" +
				"function onCreate()\n" +
				"    debugPrint('Hello from your mod!')\n" +
				"end\n\n" +
				"function onBeatHit()\n" +
				"    -- Add beat-based events here.\n" +
				"end\n");
			File.saveContent(haxe.io.Path.join([target, "custom_events", "SunkyExample.lua"]),
				"function onEvent(name, value1, value2)\n" +
				"    if name == 'SunkyExample' then\n" +
				"        debugPrint('SunkyExample event triggered!')\n" +
				"    end\n" +
				"end\n");
			File.saveContent(haxe.io.Path.join([target, "custom_notetypes", "SunkyExample.lua"]),
				"function goodNoteHit(membersIndex, noteData, noteType, isSustainNote)\n" +
				"    if noteType == 'SunkyExample' then\n" +
				"        debugPrint('SunkyExample note hit!')\n" +
				"    end\n" +
				"end\n");
			File.saveContent(haxe.io.Path.join([target, "data", "songs", "README.txt"]),
				"Create one folder per song here and place its chart JSON files inside.\n");
			File.saveContent(haxe.io.Path.join([target, "data", "stages", "README.txt"]),
				"Place stage JSON data here.\n");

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
