package states.editors;

#if (MODS_ALLOWED && sys)
import sys.FileSystem;
import sys.io.File;
#end

import objects.Character;

class ModdersLabState extends MusicBeatState
{
	var tools:Array<String> = [
		"Chart Assistant",
		"Character Workshop",
		"Audio Lab",
		"Event Builder",
		"Asset Inspector"
	];

	var selected:Int = 0;
	var scanErrors:Int = 0;
	var detailText:FlxText;
	var statusText:FlxText;
	var toolListText:FlxText;

	override function create()
	{
		super.create();

		var bg:FlxSprite = new FlxSprite().loadGraphic(Paths.image("menuDesat"));
		bg.color = 0xFF102A48;
		bg.scrollFactor.set();
		add(bg);

		var title:FlxText = new FlxText(0, 24, FlxG.width, "SUNKY ENGINE - MODDER'S LAB", 26);
		title.setFormat(Paths.font("vcr.ttf"), 26, 0xFF62C7FF, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(title);

		var subtitle:FlxText = new FlxText(20, 65, FlxG.width - 40, "EXPERIMENTAL TOOLS / VERSION 0.2.1", 14);
		subtitle.setFormat(Paths.font("vcr.ttf"), 14, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(subtitle);

		toolListText = new FlxText(30, 112, FlxG.width - 60, "", 18);
		toolListText.setFormat(Paths.font("vcr.ttf"), 18, FlxColor.WHITE, LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(toolListText);

		detailText = new FlxText(30, 270, FlxG.width - 60, "", 14);
		detailText.setFormat(Paths.font("vcr.ttf"), 14, 0xFFB9E7FF, LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(detailText);

		statusText = new FlxText(24, FlxG.height - 105, FlxG.width - 48, "READY - SELECT A TOOL AND PRESS ACCEPT", 13);
		statusText.setFormat(Paths.font("vcr.ttf"), 13, 0xFFFFD52A, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(statusText);

		var footer:FlxText = new FlxText(0, FlxG.height - 54, FlxG.width, "UP / DOWN: SELECT     ACCEPT / A: OPEN     BACK / B: RETURN", 12);
		footer.setFormat(Paths.font("vcr.ttf"), 12, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(footer);

		#if mobile
		addVirtualPad("LEFT_FULL", "A_B");
		#end

		refreshSelection();
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (controls.BACK)
		{
			MusicBeatState.switchState(new MasterEditorMenu());
			return;
		}

		if (controls.UI_UP_P) changeSelection(-1);
		if (controls.UI_DOWN_P) changeSelection(1);
		if (controls.ACCEPT) runSelectedTool();
	}

	function changeSelection(change:Int):Void
	{
		selected += change;
		if (selected < 0) selected = tools.length - 1;
		if (selected >= tools.length) selected = 0;
		FlxG.sound.play(Paths.sound("scrollMenu"), 0.4);
		refreshSelection();
	}

	function refreshSelection():Void
	{
		var lines:String = "";
		for (i in 0...tools.length)
		{
			lines += (i == selected ? "> " : "  ") + tools[i] + (i == selected ? "  <" : "") + "\n";
		}
		toolListText.text = lines;

		switch (tools[selected])
		{
			case "Chart Assistant":
				detailText.text = "Checks chart JSON files in the selected mod, counts sections and notes, and reports missing or invalid BPM data. This tool does not rewrite your charts.";
			case "Character Workshop":
				detailText.text = "Opens the existing Psych character editor from the current Editor Hub workflow. Your established character-editing tools remain intact.";
			case "Audio Lab":
				detailText.text = "Audits audio formats, Inst / Voices pairing, duplicate stem names, and unreadable folders inside the selected mod. It never changes audio files.";
			case "Event Builder":
				detailText.text = "Creates a ready-to-edit Lua custom-event template in custom_events. Existing files are never overwritten.";
			case "Asset Inspector":
				detailText.text = "Checks pack.json fields, required and optional folders, file counts, and unreadable folders. This is a read-only inspection.";
		}
	}

	function runSelectedTool():Void
	{
		switch (tools[selected])
		{
			case "Chart Assistant":
				statusText.text = inspectCharts();
			case "Character Workshop":
				MusicBeatState.switchState(new CharacterEditorState(Character.DEFAULT_CHARACTER, false));
			case "Audio Lab":
				statusText.text = inspectAudio();
			case "Event Builder":
				statusText.text = createEventTemplate();
			case "Asset Inspector":
				statusText.text = inspectAssets();
		}
	}

	function selectedModRoot():String
	{
		#if (MODS_ALLOWED && sys)
		var selectedMod:String = Mods.currentModDirectory;
		if (selectedMod == null || selectedMod.length == 0) return null;
		var root:String = haxe.io.Path.join([Paths.mods(), selectedMod]);
		if (!FileSystem.exists(root) || !FileSystem.isDirectory(root)) return null;
		return root;
		#else
		return null;
		#end
	}

	function inspectCharts():String
	{
		#if (MODS_ALLOWED && sys)
		var root:String = selectedModRoot();
		if (root == null) return "NO VALID MOD SELECTED. USE LEFT / RIGHT IN THE EDITOR HUB.";
		var dataRoot:String = haxe.io.Path.join([root, "data"]);
		if (!FileSystem.exists(dataRoot)) return "NO DATA FOLDER FOUND IN THE SELECTED MOD.";
		var files:Array<String> = [];
		scanErrors = 0;
		collectFiles(dataRoot, files);
		var jsonCount:Int = 0;
		var validCount:Int = 0;
		var warningCount:Int = 0;
		var noteCount:Int = 0;
		for (path in files)
		{
			if (haxe.io.Path.extension(path).toLowerCase() != "json") continue;
			if (haxe.io.Path.withoutDirectory(path).toLowerCase() == "events.json") continue;
			jsonCount++;
			try
			{
				var parsed:Dynamic = haxe.Json.parse(File.getContent(path));
				var songData:Dynamic = Reflect.field(parsed, "song");
				if (songData == null) songData = parsed;
				var bpm:Dynamic = Reflect.field(songData, "bpm");
				var sections:Dynamic = Reflect.field(songData, "notes");
				if (sections == null || !Std.isOfType(sections, Array))
				{
					warningCount++;
					continue;
				}
				var bpmValue:Float = bpm == null ? 0 : Std.parseFloat(Std.string(bpm));
				if (bpm == null || Math.isNaN(bpmValue) || bpmValue <= 0) warningCount++;
				else validCount++;
				for (section in (cast sections:Array<Dynamic>))
				{
					if (section == null)
					{
						warningCount++;
						continue;
					}
					var sectionNotes:Dynamic = Reflect.field(section, "sectionNotes");
					if (sectionNotes == null || !Std.isOfType(sectionNotes, Array))
					{
						warningCount++;
						continue;
					}
					for (note in (cast sectionNotes:Array<Dynamic>))
					{
						if (note == null || !Std.isOfType(note, Array) || (cast note:Array<Dynamic>).length < 3)
							warningCount++;
						else
							noteCount++;
					}
				}
			}
			catch (e:Dynamic)
			{
				warningCount++;
			}
		}
		if (jsonCount == 0) return "CHART ASSISTANT: NO CHART JSON FILES FOUND IN THE SELECTED MOD'S DATA FOLDER.\nUNREADABLE FOLDERS: " + scanErrors + ".";
		return "CHART ASSISTANT: " + jsonCount + " CHART JSON FILE(S) SCANNED.\n" + validCount + " CHART(S) WITH BPM + SECTIONS.\n" + noteCount + " NOTE ENTRIES FOUND.\n" + warningCount + " WARNING(S).\nUNREADABLE FOLDERS: " + scanErrors + ". CHECK THE DATA FOLDER FOR FILES NEEDING REVIEW.";
		#else
		return "CHART ASSISTANT REQUIRES MODS AND FILESYSTEM SUPPORT.";
		#end
	}

	function inspectAudio():String
	{
		#if (MODS_ALLOWED && sys)
		var root:String = selectedModRoot();
		if (root == null) return "NO VALID MOD SELECTED. USE LEFT / RIGHT IN THE EDITOR HUB.";
		var songsRoot:String = haxe.io.Path.join([root, "songs"]);
		if (!FileSystem.exists(songsRoot)) return "NO SONGS FOLDER FOUND IN THE SELECTED MOD.";
		var files:Array<String> = [];
		scanErrors = 0;
		collectFiles(songsRoot, files);
		var audioCount:Int = 0;
		var unsupportedCount:Int = 0;
		var instCount:Int = 0;
		var voicesCount:Int = 0;
		var otherCount:Int = 0;
		var oggCount:Int = 0;
		var mp3Count:Int = 0;
		var wavCount:Int = 0;
		var duplicateStems:Int = 0;
		var audioKeys:Array<String> = [];
		var instDirs:Array<String> = [];
		var voicesDirs:Array<String> = [];
		for (path in files)
		{
			var ext:String = haxe.io.Path.extension(path).toLowerCase();
			if (ext == "ogg" || ext == "mp3" || ext == "wav")
			{
				audioCount++;
				if (ext == "ogg") oggCount++;
				else if (ext == "mp3") mp3Count++;
				else if (ext == "wav") wavCount++;
				var base:String = haxe.io.Path.withoutExtension(haxe.io.Path.withoutDirectory(path)).toLowerCase();
				var folder:String = haxe.io.Path.directory(path);
				var audioKey:String = folder + "/" + base;
				if (audioKeys.indexOf(audioKey) >= 0) duplicateStems++;
				else audioKeys.push(audioKey);
				if (base == "inst")
				{
					instCount++;
					if (instDirs.indexOf(folder) < 0) instDirs.push(folder);
				}
				else if (base == "voices")
				{
					voicesCount++;
					if (voicesDirs.indexOf(folder) < 0) voicesDirs.push(folder);
				}
				else otherCount++;
			}
			else if (["flac", "m4a", "aac", "wma", "aiff", "opus"].indexOf(ext) >= 0) unsupportedCount++;
		}
		var missingPairs:Int = 0;
		for (folder in instDirs) if (voicesDirs.indexOf(folder) < 0) missingPairs++;
		for (folder in voicesDirs) if (instDirs.indexOf(folder) < 0) missingPairs++;
		return "AUDIO LAB: " + audioCount + " SUPPORTED AUDIO FILE(S) FOUND.\\nFORMAT BREAKDOWN: OGG " + oggCount + " / MP3 " + mp3Count + " / WAV " + wavCount + ".\\nINST: " + instCount + "   VOICES: " + voicesCount + "   OTHER: " + otherCount + ".\\nUNSUPPORTED FORMATS: " + unsupportedCount + "   DUPLICATE STEM NAMES: " + duplicateStems + ".\\nFOLDERS WITH UNPAIRED INST / VOICES: " + missingPairs + ".\\nUNREADABLE FOLDERS: " + scanErrors + ".\\nSUPPORTED FORMATS CHECKED: OGG, MP3 AND WAV.";
		#else
		return "AUDIO LAB REQUIRES MODS AND FILESYSTEM SUPPORT.";
		#end
	}

	function createEventTemplate():String
	{
		#if (MODS_ALLOWED && sys)
		var root:String = selectedModRoot();
		if (root == null) return "NO VALID MOD SELECTED. USE LEFT / RIGHT IN THE EDITOR HUB.";
		var eventsRoot:String = haxe.io.Path.join([root, "custom_events"]);
		try
		{
			if (FileSystem.exists(eventsRoot) && !FileSystem.isDirectory(eventsRoot))
				return "EVENT BUILDER ERROR: custom_events EXISTS BUT IS NOT A FOLDER.";
			if (!FileSystem.exists(eventsRoot)) FileSystem.createDirectory(eventsRoot);
			var filePath:String = haxe.io.Path.join([eventsRoot, "SunkyCustomEvent.lua"]);
			var suffix:Int = 2;
			while (FileSystem.exists(filePath))
			{
				filePath = haxe.io.Path.join([eventsRoot, "SunkyCustomEvent" + suffix + ".lua"]);
				suffix++;
			}
			var eventName:String = "SunkyCustomEvent" + (suffix == 2 ? "" : Std.string(suffix - 1));
			var script:String = "-- Sunky Engine 0.2.1 - Custom Event Template\n" +
				"-- Event name: " + eventName + "\n" +
				"-- Add this exact event name to a chart event.\n" +
				"-- value1 and value2 contain the two chart event parameters as text.\n\n" +
				"function onEvent(name, value1, value2)\n" +
				"    if name == '" + eventName + "' then\n" +
				"        -- Replace this example with your event logic.\n" +
				"        debugPrint('Event: " + eventName + " | ' .. value1 .. ' | ' .. value2)\n" +
				"    end\n" +
				"end\n";
			File.saveContent(filePath, script);
			return "EVENT TEMPLATE CREATED: custom_events/" + haxe.io.Path.withoutDirectory(filePath) + " CREATED. EDIT IT BEFORE USING.";
		}
		catch (e:Dynamic)
		{
			return "EVENT BUILDER COULD NOT CREATE THE TEMPLATE: " + Std.string(e);
		}
		#else
		return "EVENT BUILDER REQUIRES MODS AND FILESYSTEM SUPPORT.";
		#end
	}

	function inspectAssets():String
	{
		#if (MODS_ALLOWED && sys)
		var root:String = selectedModRoot();
		if (root == null) return "NO VALID MOD SELECTED. USE LEFT / RIGHT IN THE EDITOR HUB.";
		var packPath:String = haxe.io.Path.join([root, "pack.json"]);
		var packStatus:String = "MISSING";
		if (FileSystem.exists(packPath))
		{
			try
			{
				var pack:Dynamic = haxe.Json.parse(File.getContent(packPath));
				var packName:Dynamic = Reflect.field(pack, "name");
				var packDescription:Dynamic = Reflect.field(pack, "description");
				var packColor:Dynamic = Reflect.field(pack, "color");
				var packIssues:Array<String> = [];
				if (packName == null || StringTools.trim(Std.string(packName)).length == 0) packIssues.push("name missing");
				if (packDescription != null && !Std.isOfType(packDescription, String)) packIssues.push("description should be text");
				if (packColor != null)
				{
					if (!Std.isOfType(packColor, Array) || (cast packColor:Array<Dynamic>).length < 3)
						packIssues.push("color should contain RGB values");
					else
					{
						var rgb:Array<Dynamic> = cast packColor;
						for (i in 0...3)
						{
							var channel:Float = Std.parseFloat(Std.string(rgb[i]));
							if (Math.isNaN(channel) || channel < 0 || channel > 255)
							{
								packIssues.push("RGB values must be between 0 and 255");
								break;
							}
						}
					}
				}
				packStatus = packIssues.length == 0 ? "OK - " + (packName == null ? "NAME MISSING" : Std.string(packName)) : "REVIEW - " + packIssues.join(", ");
			}
			catch (e:Dynamic) packStatus = "INVALID JSON";
		}
		var requiredFolders:Array<String> = ["data", "songs"];
		var optionalFolders:Array<String> = ["scripts", "characters", "stages", "weeks", "images", "music", "sounds", "custom_events", "custom_notetypes", "shaders", "videos"];
		var missingRequired:Array<String> = [];
		var presentOptional:Int = 0;
		for (folder in requiredFolders)
		{
			var path:String = haxe.io.Path.join([root, folder]);
			if (!FileSystem.exists(path) || !FileSystem.isDirectory(path)) missingRequired.push(folder);
		}
		for (folder in optionalFolders)
		{
			var path:String = haxe.io.Path.join([root, folder]);
			if (FileSystem.exists(path) && FileSystem.isDirectory(path)) presentOptional++;
		}
		var files:Array<String> = [];
		scanErrors = 0;
		collectFiles(root, files);
		return "ASSET INSPECTOR: pack.json " + packStatus + ".\n" + files.length + " FILE(S) FOUND IN THE MOD.\nREQUIRED FOLDERS: " + (requiredFolders.length - missingRequired.length) + "/" + requiredFolders.length + " PRESENT.\nMISSING REQUIRED FOLDERS: " + (missingRequired.length == 0 ? "NONE" : missingRequired.join(", ")) + ".\nOPTIONAL FOLDERS PRESENT: " + presentOptional + "/" + optionalFolders.length + ".\nUNREADABLE FOLDERS: " + scanErrors + ".\nREAD-ONLY CHECK: NO FILES WERE CHANGED.";
		#else
		return "ASSET INSPECTOR REQUIRES MODS AND FILESYSTEM SUPPORT.";
		#end
	}

	#if (MODS_ALLOWED && sys)
	function collectFiles(folder:String, output:Array<String>):Void
	{
		try
		{
			if (!FileSystem.exists(folder) || !FileSystem.isDirectory(folder)) return;
			for (entry in FileSystem.readDirectory(folder))
			{
				var path:String = haxe.io.Path.join([folder, entry]);
				if (FileSystem.isDirectory(path)) collectFiles(path, output);
				else output.push(path);
			}
		}
		catch (e:Dynamic)
		{
			scanErrors++;
		}
	}
	#end
}
