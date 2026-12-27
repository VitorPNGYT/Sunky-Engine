package states.editors;

#if sys
import sys.FileSystem;
import sys.io.File;
#end

class ModdingToolsState extends MusicBeatState
{
	var actions:Array<String> = [
		"VALIDATE MOD PACKAGE",
		"SCAN MOD ASSETS",
		"CREATE LUA SCRIPT EXAMPLE",
		"CREATE CUSTOM EVENT TEMPLATE",
		"CREATE CUSTOM NOTE TYPE TEMPLATE"
	];
	var actionTexts:Array<FlxText> = [];
	var selectedAction:Int = 0;
	var statusText:FlxText;
	var detailsText:FlxText;
	var scanErrors:Int = 0;

	override function create()
	{
		super.create();
		var bg = new FlxSprite().loadGraphic(Paths.image('menuDesat'));
		bg.color = 0xFF4A3A16;
		bg.scrollFactor.set();
		add(bg);

		var title = new FlxText(0, 24, FlxG.width, "SUNKY MODDING TOOLS", 28);
		title.setFormat(Paths.font("vcr.ttf"), 28, 0xFFFFD52A, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(title);

		var subtitle = new FlxText(20, 66, FlxG.width - 40, "TOOLS FOR THE CURRENTLY SELECTED MOD", 14);
		subtitle.setFormat(Paths.font("vcr.ttf"), 14, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(subtitle);

		for (i in 0...actions.length)
		{
			var item = new FlxText(FlxG.width * 0.08, 112 + i * 42, FlxG.width * 0.84, "", 17);
			item.setFormat(Paths.font("vcr.ttf"), 17, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
			item.text = actions[i];
			actionTexts.push(item);
			add(item);
		}

		detailsText = new FlxText(24, FlxG.height - 190, FlxG.width - 48, "Choose an action. The selected mod is shown in the Editor Hub.", 13);
		detailsText.setFormat(Paths.font("vcr.ttf"), 13, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		detailsText.alignment = CENTER;
		add(detailsText);

		statusText = new FlxText(20, FlxG.height - 90, FlxG.width - 40, "READY", 14);
		statusText.setFormat(Paths.font("vcr.ttf"), 14, 0xFFFFD52A, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(statusText);

		var help = new FlxText(0, FlxG.height - 34, FlxG.width, "UP / DOWN: SELECT     ACCEPT / A: RUN     BACK / B: RETURN", 11);
		help.setFormat(Paths.font("vcr.ttf"), 11, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(help);

		#if mobile
		addVirtualPad('UP_DOWN', 'A_B');
		#end
		refreshSelection();
	}

	override function update(elapsed:Float)
	{
		if (controls.BACK)
		{
			MusicBeatState.switchState(new MasterEditorMenu());
			return;
		}
		if (controls.UI_UP_P) changeSelection(-1);
		if (controls.UI_DOWN_P) changeSelection(1);
		if (controls.ACCEPT) runSelectedAction();
		super.update(elapsed);
	}

	function changeSelection(change:Int)
	{
		selectedAction += change;
		if (selectedAction < 0) selectedAction = actions.length - 1;
		if (selectedAction >= actions.length) selectedAction = 0;
		FlxG.sound.play(Paths.sound('scrollMenu'), 0.4);
		refreshSelection();
	}

	function refreshSelection()
	{
		for (i in 0...actionTexts.length)
		{
			actionTexts[i].color = i == selectedAction ? 0xFFFFD52A : FlxColor.WHITE;
			actionTexts[i].alpha = i == selectedAction ? 1 : 0.65;
		}
		detailsText.text = switch (selectedAction)
		{
			case 0: "Checks pack.json and validates the required mod name.";
			case 1: "Counts images, audio, Lua, and JSON files without changing them.";
			case 2: "Creates scripts/sunky_example.lua if it does not already exist.";
			case 3: "Creates a Lua custom-event example without overwriting files.";
			case 4: "Creates a Lua custom-note-type example without overwriting files.";
			default: "";
		};
	}

	function runSelectedAction()
	{
		switch (selectedAction)
		{
			case 0: validateMod();
			case 1: scanAssets();
			case 2: createLuaFile("scripts", "sunky_example.lua",
				"-- Sunky Engine Lua example\nfunction onCreate()\n    debugPrint('Hello from Sunky Engine!')\nend\n\nfunction onBeatHit()\n    -- Add beat-based behavior here.\nend\n",
				"LUA EXAMPLE");
			case 3: createLuaFile("custom_events", "SunkyExample.lua",
				"function onEvent(name, value1, value2)\n    if name == 'SunkyExample' then\n        debugPrint('SunkyExample event triggered!')\n    end\nend\n",
				"CUSTOM EVENT");
			case 4: createLuaFile("custom_notetypes", "SunkyExample.lua",
				"function goodNoteHit(membersIndex, noteData, noteType, isSustainNote)\n    if noteType == 'SunkyExample' then\n        debugPrint('SunkyExample note hit!')\n    end\nend\n",
				"CUSTOM NOTE TYPE");
		}
	}

	#if (MODS_ALLOWED && sys)
	function selectedModRoot():String
	{
		var selected:String = Mods.currentModDirectory;
		if (selected == null || StringTools.trim(selected).length == 0) return null;
		if (StringTools.startsWith(selected, "/") || StringTools.startsWith(selected, "\\") || selected.indexOf(":") >= 0) return null;
		var normalizedSelection:String = haxe.io.Path.normalize(selected);
		if (normalizedSelection == ".." || StringTools.startsWith(normalizedSelection, "../") || StringTools.startsWith(normalizedSelection, "..\\"))
			return null;
		var root:String = haxe.io.Path.normalize(haxe.io.Path.join([Paths.mods(), normalizedSelection]));
		if (!FileSystem.exists(root) || !FileSystem.isDirectory(root)) return null;
		return root;
	}

	function validateMod()
	{
		var root = selectedModRoot();
		if (root == null)
		{
			setStatus("NO VALID MOD DIRECTORY SELECTED.", false);
			return;
		}
		var packPath = haxe.io.Path.join([root, "pack.json"]);
		if (!FileSystem.exists(packPath))
		{
			setStatus("INVALID MOD: pack.json IS MISSING.", false);
			return;
		}
		try
		{
			var data:Dynamic = haxe.Json.parse(File.getContent(packPath));
			var modName:Dynamic = Reflect.field(data, "name");
			if (modName == null || StringTools.trim(Std.string(modName)).length == 0)
			{
				setStatus("INVALID MOD: pack.json NEEDS A NON-EMPTY name FIELD.", false);
				return;
			}
			var warnings:Array<String> = [];
			if (Reflect.field(data, "description") == null) warnings.push("description");
			if (Reflect.field(data, "color") == null) warnings.push("color");
			var message = "PACKAGE OK: " + Std.string(modName);
			if (warnings.length > 0) message += "\nOPTIONAL FIELDS NOT FOUND: " + warnings.join(", ");
			detailsText.text = message;
			setStatus("VALIDATION FINISHED. NO REQUIRED PACKAGE ERRORS FOUND.", true);
		}
		catch (e:Dynamic)
		{
			setStatus("INVALID pack.json: " + Std.string(e), false);
		}
	}

	function scanAssets()
	{
		var root = selectedModRoot();
		if (root == null)
		{
			setStatus("NO VALID MOD DIRECTORY SELECTED.", false);
			return;
		}
		var counts:Dynamic = {files: 0, images: 0, audio: 0, lua: 0, json: 0};
		scanErrors = 0;
		countFiles(root, counts, 0);
		detailsText.text = "ASSET REPORT\nFILES: " + counts.files
			+ "     IMAGES: " + counts.images
			+ "     AUDIO: " + counts.audio
			+ "\nLUA SCRIPTS: " + counts.lua
			+ "     JSON FILES: " + counts.json
			+ "\nUNREADABLE FOLDERS: " + scanErrors;
		setStatus("ASSET SCAN COMPLETE.", true);
	}

	function countFiles(folder:String, counts:Dynamic, depth:Int)
	{
		if (depth > 12) return;
		try
		{
			for (entry in FileSystem.readDirectory(folder))
			{
				var full = haxe.io.Path.join([folder, entry]);
				if (FileSystem.isDirectory(full))
					countFiles(full, counts, depth + 1);
				else
				{
					counts.files++;
					var ext = haxe.io.Path.extension(entry).toLowerCase();
					switch (ext)
					{
						case "png", "jpg", "jpeg", "bmp", "webp": counts.images++;
						case "ogg", "mp3", "wav": counts.audio++;
						case "lua": counts.lua++;
						case "json": counts.json++;
					}
				}
			}
		}
		catch (e:Dynamic)
		{
			scanErrors++;
		}
	}

	function createLuaFile(folderName:String, fileName:String, contents:String, label:String)
	{
		var root = selectedModRoot();
		if (root == null)
		{
			setStatus("NO VALID MOD DIRECTORY SELECTED.", false);
			return;
		}
		var folder = haxe.io.Path.join([root, folderName]);
		var target = haxe.io.Path.join([folder, fileName]);
		if (FileSystem.exists(target))
		{
			setStatus(label + " NOT CREATED: FILE ALREADY EXISTS. NOTHING WAS OVERWRITTEN.", false);
			return;
		}
		try
		{
			if (FileSystem.exists(folder) && !FileSystem.isDirectory(folder))
			{
				setStatus(label + " NOT CREATED: TARGET PATH IS NOT A FOLDER.", false);
				return;
			}
			if (!FileSystem.exists(folder)) FileSystem.createDirectory(folder);
			File.saveContent(target, contents);
			setStatus(label + " CREATED: " + folderName + "/" + fileName, true);
		}
		catch (e:Dynamic)
		{
			setStatus("COULD NOT CREATE FILE: " + Std.string(e), false);
		}
	}
	#else
	function validateMod() { setStatus("THIS TARGET DOES NOT EXPOSE MOD FILESYSTEM ACCESS.", false); }
	function scanAssets() { setStatus("THIS TARGET DOES NOT EXPOSE MOD FILESYSTEM ACCESS.", false); }
	function createLuaFile(folderName:String, fileName:String, contents:String, label:String) { setStatus("THIS TARGET DOES NOT EXPOSE MOD FILESYSTEM ACCESS.", false); }
	#end

	function setStatus(message:String, success:Bool)
	{
		statusText.text = message;
		statusText.color = success ? 0xFFFFD52A : 0xFFFF6666;
	}
}
