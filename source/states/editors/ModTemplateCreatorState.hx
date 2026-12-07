package states.editors;

import states.editors.MasterEditorMenu;

#if sys
import sys.FileSystem;
import sys.io.File;
#end

class ModTemplateCreatorState extends MusicBeatState
{
	var statusText:FlxText;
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
			"CREATE A CLEAN STARTER MOD FOLDER\n\nThe template includes pack.json, a README, and folders for data and scripts.\nIt does not overwrite existing mods.", 18);
		info.setFormat(Paths.font("vcr.ttf"), 18, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		info.alignment = CENTER;
		add(info);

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

			var folderName:String = "SunkyStarterMod";
			var target:String = haxe.io.Path.join([modsRoot, folderName]);
			var suffix:Int = 2;
			while (FileSystem.exists(target))
			{
				folderName = "SunkyStarterMod" + suffix;
				target = haxe.io.Path.join([modsRoot, folderName]);
				suffix++;
			}

			FileSystem.createDirectory(target);
			FileSystem.createDirectory(haxe.io.Path.join([target, "data"]));
			FileSystem.createDirectory(haxe.io.Path.join([target, "scripts"]));

			// Common Psych-style mod folders, with a short guide in each one.
			var extraFolders:Array<String> = [
				"songs", "characters", "stages", "weeks", "images",
				"music", "sounds", "custom_events", "custom_notetypes"
			];
			for (folder in extraFolders)
			{
				var folderPath:String = haxe.io.Path.join([target, folder]);
				FileSystem.createDirectory(folderPath);
				File.saveContent(haxe.io.Path.join([folderPath, "README.txt"]),
					"Place your " + folder + " assets and files here.\\n\\nUse the expected file formats and folder names for Psych Engine mods.\\n");
			}

			var pack = '{\n' +
				'  "name": "Sunky Starter Mod",\n' +
				'  "description": "A starter mod created with Sunky Engine.",\n' +
				'  "restart": false,\n' +
				'  "runsGlobally": false,\n' +
				'  "color": [255, 213, 42]\n' +
				'}';
			File.saveContent(haxe.io.Path.join([target, "pack.json"]), pack);
			File.saveContent(haxe.io.Path.join([target, "README.txt"]),
				"SUNKY ENGINE MOD TEMPLATE\n\nPlace your mod assets and data inside this folder.\nThe pack.json file contains the mod name, description and menu color.\nKeep a backup before editing an existing mod.\n");
			File.saveContent(haxe.io.Path.join([target, "data", "README.txt"]),
				"Place song data, stages, events and other data folders here.\n");
			File.saveContent(haxe.io.Path.join([target, "scripts", "README.txt"]),
				"Place Lua scripts here when Lua support is enabled in your build.\n");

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
