package states;

import flixel.FlxObject;
import flixel.addons.transition.FlxTransitionableState;
import flixel.effects.FlxFlicker;
import flixel.util.FlxSpriteUtil;
import lime.app.Application;
import states.editors.MasterEditorMenu;
import options.OptionsState;
import backend.SunkyTheme;

class MainMenuState extends MusicBeatState
{
	public static var psychEngineVersion:String = '0.7.3';
	public static var curSelected:Int = 0;

	var menuItems:FlxTypedGroup<FlxSprite>;
	var menuAccents:FlxTypedGroup<FlxSprite>;
	var menuTitles:FlxTypedGroup<FlxText>;
	var menuDescriptions:FlxTypedGroup<FlxText>;

	var optionShit:Array<String> = [
		'story_mode',
		'freeplay',
		#if MODS_ALLOWED 'mods', #end
		#if ACHIEVEMENTS_ALLOWED 'awards', #end
		'credits',
		#if !switch 'donate', #end
		'options'
	];

	var magenta:FlxSprite;
	var camFollow:FlxObject;
	var selectedSomethin:Bool = false;

	function getLabel(id:String):String
	{
		return switch (id)
		{
			case 'story_mode': 'STORY MODE';
			case 'freeplay': 'FREEPLAY';
			case 'mods': 'MOD MANAGER';
			case 'awards': 'ACHIEVEMENTS';
			case 'credits': 'CREDITS';
			case 'donate': 'SUPPORT';
			case 'options': 'SETTINGS';
			default: id.toUpperCase();
		};
	}

	function getDescription(id:String):String
	{
		return switch (id)
		{
			case 'story_mode': 'Play the weeks and follow the story';
			case 'freeplay': 'Choose a song and start playing';
			case 'mods': 'Manage your installed mods';
			case 'awards': 'See your unlocked achievements';
			case 'credits': 'Meet the people behind the engine';
			case 'donate': 'Support the original Friday Night Funkin team';
			case 'options': 'Customize your Sunky Engine experience';
			default: '';
		};
	}

	override function create()
	{
		#if MODS_ALLOWED
		Mods.pushGlobalMods();
		#end
		Mods.loadTopMod();

		#if DISCORD_ALLOWED
		DiscordClient.changePresence("In the Menus", null);
		#end

		transIn = FlxTransitionableState.defaultTransIn;
		transOut = FlxTransitionableState.defaultTransOut;
		persistentUpdate = persistentDraw = true;

		var themeImage:String = SunkyTheme.getImagePath();
		var bg:FlxSprite = new FlxSprite().loadGraphic(Paths.image(themeImage != '' ? themeImage : 'menuBG'));
		bg.antialiasing = ClientPrefs.data.antialiasing;
		if (themeImage == '') bg.color = SunkyTheme.getBackgroundTint();
		bg.setGraphicSize(FlxG.width, FlxG.height);
		bg.updateHitbox();
		bg.scrollFactor.set();
		bg.screenCenter();
		add(bg);

		var shade = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
		shade.alpha = 0.34;
		shade.scrollFactor.set();
		add(shade);

		var engineTitle = new FlxText(0, 18, FlxG.width, 'SUNKY ENGINE', 30);
		engineTitle.setFormat(Paths.font('vcr.ttf'), 30, SunkyTheme.getAccent(), CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		engineTitle.scrollFactor.set();
		add(engineTitle);

		var engineTagline = new FlxText(0, 54, FlxG.width, 'MILK-FUELED RHYTHM', 12);
		engineTagline.setFormat(Paths.font('vcr.ttf'), 12, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		engineTagline.scrollFactor.set();
		add(engineTagline);

		camFollow = new FlxObject(0, 0, 1, 1);
		add(camFollow);

		magenta = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.WHITE);
		magenta.alpha = 0;
		add(magenta);

		menuItems = new FlxTypedGroup<FlxSprite>();
		menuAccents = new FlxTypedGroup<FlxSprite>();
		menuTitles = new FlxTypedGroup<FlxText>();
		menuDescriptions = new FlxTypedGroup<FlxText>();
		add(menuItems);
		add(menuAccents);
		add(menuTitles);
		add(menuDescriptions);

		var columns:Int = FlxG.width >= 900 ? 2 : 1;
		var gapX:Float = 22;
		var gapY:Float = 14;
		var margin:Float = 34;
		var cardWidth:Int = Std.int((FlxG.width - margin * 2 - (columns - 1) * gapX) / columns);
		var cardHeight:Int = columns == 2 ? 104 : 66;
		var rows:Int = Math.ceil(optionShit.length / columns);
		var totalHeight:Float = rows * cardHeight + (rows - 1) * gapY;
		var startY:Float = Math.max(94, (FlxG.height - totalHeight) / 2 + 12);

		for (i in 0...optionShit.length)
		{
			var col:Int = i % columns;
			var row:Int = Std.int(i / columns);
			var x:Float = margin + col * (cardWidth + gapX);
			var y:Float = startY + row * (cardHeight + gapY);

			var card = FlxSpriteUtil.drawRoundRect(new FlxSprite(x, y).makeGraphic(cardWidth, cardHeight, FlxColor.TRANSPARENT),
				0, 0, cardWidth, cardHeight, 18, 18, 0xFF0B1D35);
			card.scrollFactor.set();
			menuItems.add(card);

			var accent = FlxSpriteUtil.drawRoundRect(new FlxSprite(x + 10, y + 13).makeGraphic(7, cardHeight - 26, FlxColor.TRANSPARENT),
				0, 0, 7, cardHeight - 26, 4, 4, SunkyTheme.getAccent());
			accent.scrollFactor.set();
			menuAccents.add(accent);

			var title = new FlxText(x + 32, y + (columns == 2 ? 22 : 11), cardWidth - 48, getLabel(optionShit[i]), columns == 2 ? 23 : 19);
			title.setFormat(Paths.font('vcr.ttf'), columns == 2 ? 23 : 19, FlxColor.WHITE, LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
			title.scrollFactor.set();
			menuTitles.add(title);

			var description = new FlxText(x + 32, y + (columns == 2 ? 56 : 37), cardWidth - 48, getDescription(optionShit[i]), columns == 2 ? 13 : 10);
			description.setFormat(Paths.font('vcr.ttf'), columns == 2 ? 13 : 10, 0xFFB8D8F5, LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
			description.scrollFactor.set();
			menuDescriptions.add(description);
		}

		var version = new FlxText(12, FlxG.height - 42, 0, 'Sunky Engine v0.2 Dev', 12);
		version.setFormat(Paths.font('vcr.ttf'), 14, FlxColor.WHITE, LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		version.scrollFactor.set();
		add(version);

		var base = new FlxText(12, FlxG.height - 22, 0, 'Based on Psych Engine Mobile 0.7.3', 12);
		base.setFormat(Paths.font('vcr.ttf'), 12, 0xFFB8D8F5, LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		base.scrollFactor.set();
		add(base);

		#if ACHIEVEMENTS_ALLOWED
		var leDate = Date.now();
		if (leDate.getDay() == 5 && leDate.getHours() >= 18)
			Achievements.unlock('friday_night_play');
		#if MODS_ALLOWED
		Achievements.reloadList();
		#end
		#end

		if (curSelected < 0 || curSelected >= optionShit.length) curSelected = 0;
		changeItem(0, false);

		#if mobile
		addVirtualPad('LEFT_FULL', 'A_B_C');
		#end

		super.create();
		FlxG.camera.follow(camFollow, null, 9);
	}

	function activateSelected():Void
	{
		if (selectedSomethin) return;
		if (optionShit[curSelected] == 'donate')
		{
			CoolUtil.browserLoad('https://ninja-muffin24.itch.io/funkin');
			return;
		}

		selectedSomethin = true;
		FlxG.sound.play(Paths.sound('confirmMenu'));
		FlxFlicker.flicker(menuItems.members[curSelected], 0.45, 0.06, false, false, function(flick:FlxFlicker)
		{
			switch (optionShit[curSelected])
			{
				case 'story_mode':
					MusicBeatState.switchState(new StoryMenuState());
				case 'freeplay':
					MusicBeatState.switchState(new FreeplayState());
				#if MODS_ALLOWED
				case 'mods':
					MusicBeatState.switchState(new ModsMenuState());
				#end
				#if ACHIEVEMENTS_ALLOWED
				case 'awards':
					MusicBeatState.switchState(new AchievementsMenuState());
				#end
				case 'credits':
					MusicBeatState.switchState(new CreditsState());
				case 'options':
					MusicBeatState.switchState(new OptionsState());
					OptionsState.onPlayState = false;
					if (PlayState.SONG != null)
					{
						PlayState.SONG.arrowSkin = null;
						PlayState.SONG.splashSkin = null;
						PlayState.stageUI = 'normal';
					}
			}
		});
	}

	override function update(elapsed:Float)
	{
		if (FlxG.sound.music != null && FlxG.sound.music.volume < 0.8)
		{
			FlxG.sound.music.volume += 0.5 * elapsed;
			if (FreeplayState.vocals != null) FreeplayState.vocals.volume += 0.5 * elapsed;
		}

		if (!selectedSomethin)
		{
			if (controls.UI_UP_P) changeItem(-2);
			if (controls.UI_DOWN_P) changeItem(2);
			if (controls.UI_LEFT_P) changeItem(-1);
			if (controls.UI_RIGHT_P) changeItem(1);

			for (i in 0...menuItems.length)
			{
				if (FlxG.mouse.overlaps(menuItems.members[i]))
				{
					if (curSelected != i) changeItem(i - curSelected, false);
					if (FlxG.mouse.justPressed) activateSelected();
				}
			}

			if (controls.BACK)
			{
				selectedSomethin = true;
				FlxG.sound.play(Paths.sound('cancelMenu'));
				MusicBeatState.switchState(new TitleState());
			}
			if (controls.ACCEPT) activateSelected();
			if (controls.justPressed('debug_1') #if mobile || virtualPad.getButton('buttonC').justPressed #end)
			{
				selectedSomethin = true;
				MusicBeatState.switchState(new MasterEditorMenu());
			}
		}

		super.update(elapsed);
	}

	function changeItem(change:Int = 0, playSound:Bool = true):Void
	{
		curSelected += change;
		while (curSelected < 0) curSelected += optionShit.length;
		while (curSelected >= optionShit.length) curSelected -= optionShit.length;

		for (i in 0...menuItems.length)
		{
			var selected:Bool = i == curSelected;
			menuItems.members[i].color = selected ? 0xFF174F86 : 0xFF0B1D35;
			menuItems.members[i].alpha = selected ? 1 : 0.92;
			menuAccents.members[i].alpha = selected ? 1 : 0.55;
			menuTitles.members[i].color = selected ? 0xFFFFFFFF : 0xFFDCEBFA;
			menuDescriptions.members[i].alpha = selected ? 1 : 0.72;
		}

		var card = menuItems.members[curSelected];
		camFollow.setPosition(card.x + card.width / 2, card.y + card.height / 2);
		if (playSound) FlxG.sound.play(Paths.sound('scrollMenu'));
	}
}
