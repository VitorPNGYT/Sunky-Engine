package states.editors;

import backend.SunkyTheme;

#if sys
import sys.FileSystem;
import sys.io.File;
#end

class ModdingToolsState extends MusicBeatState
{
	var statusText:FlxText;

	override function create()
	{
		super.create();
		var bg = new FlxSprite();
		SunkyTheme.applyBackground(bg);
		add(bg);

		var title = new FlxText(0, 28, FlxG.width, "SUNKY MODDING TOOLS", 28);
		title.setFormat(Paths.font("vcr.ttf"), 28, SunkyTheme.getAccent(), CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(title);

		var info = new FlxText(FlxG.width * 0.08, 105, FlxG.width * 0.84,
			"TOOLS FOR YOUR SELECTED MOD\n\n1. CHECK MOD FILES\nChecks whether the selected mod has a readable pack.json.\n\n2. CREATE LUA EXAMPLE\nCreates scripts/sunky_example.lua without overwriting an existing file.\n\nSelect a mod directory in the Editor Hub with LEFT / RIGHT.", 16);
		info.setFormat(Paths.font("vcr.ttf"), 16, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		info.alignment = CENTER;
		add(info);

		var action = new FlxText(0, FlxG.height - 150, FlxG.width, "ACCEPT / A: RUN NEXT TOOL     BACK / B: RETURN", 16);
		action.setFormat(Paths.font("vcr.ttf"), 16, SunkyTheme.getAccent(), CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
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
		if (controls.ACCEPT) runTool();
	}

	function runTool()
	{
		#if (MODS_ALLOWED && sys)
		var selected:String = Mods.currentModDirectory;
		if (selected == null || selected.length == 0)
		{
			statusText.text = "NO MOD SELECTED. SELECT A MOD DIRECTORY IN THE EDITOR HUB.";
			statusText.color = 0xFFFF6666;
			return;
		}
		var root:String = haxe.io.Path.join([Paths.mods(), selected]);
		if (!FileSystem.exists(root))
		{
			statusText.text = "MOD FOLDER NOT FOUND: " + selected;
			statusText.color = 0xFFFF6666;
			return;
		}
		var packPath:String = haxe.io.Path.join([root, "pack.json"]);
		if (!FileSystem.exists(packPath))
		{
			statusText.text = "CHECK: pack.json IS MISSING IN " + selected;
			statusText.color = 0xFFFF6666;
			return;
		}
		try
		{
			var parsed:Dynamic = haxe.Json.parse(File.getContent(packPath));
			var modName:Dynamic = Reflect.field(parsed, "name");
			if (modName == null || Std.string(modName).length == 0)
			{
				statusText.text = "CHECK: pack.json HAS NO MOD NAME.";
				statusText.color = 0xFFFF6666;
				return;
			}
			var scripts:String = haxe.io.Path.join([root, "scripts"]);
			if (!FileSystem.exists(scripts)) FileSystem.createDirectory(scripts);
			var example:String = haxe.io.Path.join([scripts, "sunky_example.lua"]);
			if (FileSystem.exists(example))
			{
				statusText.text = "CHECK OK: " + Std.string(modName) + ". LUA EXAMPLE ALREADY EXISTS.";
				statusText.color = SunkyTheme.getAccent();
				return;
			}
			File.saveContent(example, "-- Sunky Engine example script\nfunction onCreate()\n    debugPrint('Hello from Sunky Engine!')\nend\n\nfunction onBeatHit()\n    -- Add beat-based behavior here.\nend\n");
			statusText.text = "CHECK OK: " + Std.string(modName) + ". CREATED scripts/sunky_example.lua";
			statusText.color = SunkyTheme.getAccent();
		}
		catch (e:Dynamic)
		{
			statusText.text = "INVALID pack.json: " + Std.string(e);
			statusText.color = 0xFFFF6666;
		}
		#else
		statusText.text = "MODDING TOOLS REQUIRE MODS AND FILESYSTEM SUPPORT.";
		statusText.color = 0xFFFF6666;
		#end
	}
}
