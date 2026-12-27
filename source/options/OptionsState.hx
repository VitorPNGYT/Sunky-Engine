package options;

import states.MainMenuState;
import backend.StageData;
import backend.SunkyTheme;
import flixel.util.FlxSpriteUtil;

class OptionsState extends MusicBeatState
{
	var options:Array<String> = ['Themes', 'Note Colors', 'Controls', 'Adjust Delay and Combo', 'Graphics', 'Visuals and UI', 'Gameplay'];
	var optionCards:FlxTypedGroup<FlxSprite>;
	var optionAccents:FlxTypedGroup<FlxSprite>;
	var optionLabels:FlxTypedGroup<FlxText>;
	var optionDescriptions:FlxTypedGroup<FlxText>;
	private static var curSelected:Int = 0;
	public static var menuBG:FlxSprite;
	public static var onPlayState:Bool = false;

	function getDescription(label:String):String
	{
		return switch(label)
		{
			case 'Themes': 'Choose a Sunky theme and its artwork';
			case 'Note Colors': 'Customize the colors used by notes';
			case 'Controls': 'Configure keyboard and controller inputs';
			case 'Adjust Delay and Combo': 'Calibrate timing and combo display';
			case 'Graphics': 'Adjust performance and visual quality';
			case 'Visuals and UI': 'Customize the HUD and interface';
			case 'Gameplay': 'Change gameplay preferences';
			default: '';
		};
	}

	function openSelectedSubstate(label:String)
	{
		switch(label)
		{
			case 'Themes':
				openSubState(new SunkyThemesSubState());
			case 'Note Colors':
				openSubState(new options.NotesSubState());
			case 'Controls':
				openSubState(new options.ControlsSubState());
			case 'Graphics':
				openSubState(new options.GraphicsSettingsSubState());
			case 'Visuals and UI':
				openSubState(new options.VisualsUISubState());
			case 'Gameplay':
				openSubState(new options.GameplaySettingsSubState());
			case 'Adjust Delay and Combo':
				MusicBeatState.switchState(new options.NoteOffsetState());
		}
	}

	override function create()
	{
		#if DISCORD_ALLOWED
		DiscordClient.changePresence("Options Menu", null);
		#end

		var themeImage:String = SunkyTheme.getImagePath();
		var bg:FlxSprite = new FlxSprite().loadGraphic(Paths.image(themeImage != '' ? themeImage : 'menuDesat'));
		bg.antialiasing = ClientPrefs.data.antialiasing;
		if (themeImage == '') bg.color = SunkyTheme.getBackgroundTint();
		bg.setGraphicSize(FlxG.width, FlxG.height);
		bg.updateHitbox();
		bg.screenCenter();
		add(bg);

		var shade = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
		shade.alpha = 0.42;
		add(shade);

		var header = new FlxText(0, 22, FlxG.width, 'SUNKY SETTINGS', 28);
		header.setFormat(Paths.font('vcr.ttf'), 28, SunkyTheme.getAccent(), CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		header.scrollFactor.set();
		add(header);

		optionCards = new FlxTypedGroup<FlxSprite>();
		optionAccents = new FlxTypedGroup<FlxSprite>();
		optionLabels = new FlxTypedGroup<FlxText>();
		optionDescriptions = new FlxTypedGroup<FlxText>();
		add(optionCards);
		add(optionAccents);
		add(optionLabels);
		add(optionDescriptions);

		var columns:Int = FlxG.width >= 900 ? 2 : 1;
		var gapX:Float = 20;
		var gapY:Float = 14;
		var margin:Float = 40;
		var cardWidth:Int = Std.int((FlxG.width - margin * 2 - (columns - 1) * gapX) / columns);
		var cardHeight:Int = columns == 2 ? 100 : 64;
		var rows:Int = Math.ceil(options.length / columns);
		var totalHeight:Float = rows * cardHeight + (rows - 1) * gapY;
		var startY:Float = Math.max(100, (FlxG.height - totalHeight) / 2 + 12);

		for (i in 0...options.length)
		{
			var col:Int = i % columns;
			var row:Int = Std.int(i / columns);
			var x:Float = margin + col * (cardWidth + gapX);
			var y:Float = startY + row * (cardHeight + gapY);

			var card = FlxSpriteUtil.drawRoundRect(new FlxSprite(x, y).makeGraphic(cardWidth, cardHeight, FlxColor.TRANSPARENT),
				0, 0, cardWidth, cardHeight, 18, 18, 0xFF0B1D35);
			card.scrollFactor.set();
			optionCards.add(card);

			var accent = FlxSpriteUtil.drawRoundRect(new FlxSprite(x + 10, y + 12).makeGraphic(7, cardHeight - 24, FlxColor.TRANSPARENT),
				0, 0, 7, cardHeight - 24, 4, 4, SunkyTheme.getAccent());
			optionAccents.add(accent);

			var title = new FlxText(x + 32, y + (columns == 2 ? 20 : 8), cardWidth - 48, options[i].toUpperCase(), columns == 2 ? 21 : 17);
			title.setFormat(Paths.font('vcr.ttf'), columns == 2 ? 21 : 17, FlxColor.WHITE, LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
			optionLabels.add(title);

			var description = new FlxText(x + 32, y + (columns == 2 ? 54 : 34), cardWidth - 48, getDescription(options[i]), columns == 2 ? 12 : 9);
			description.setFormat(Paths.font('vcr.ttf'), columns == 2 ? 12 : 9, 0xFFB8D8F5, LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
			optionDescriptions.add(description);
		}

		if (curSelected < 0 || curSelected >= options.length) curSelected = 0;
		changeSelection(0, false);

		#if mobile
		addVirtualPad('LEFT_FULL', 'A_B');
		#end

		ClientPrefs.saveSettings();
		super.create();
	}

	override function closeSubState()
	{
		super.closeSubState();
		ClientPrefs.saveSettings();
		#if DISCORD_ALLOWED
		DiscordClient.changePresence("Options Menu", null);
		#end
		#if mobile
		removeVirtualPad();
		addVirtualPad('LEFT_FULL', 'A_B');
		#end
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (controls.UI_UP_P) changeSelection(-2);
		if (controls.UI_DOWN_P) changeSelection(2);
		if (controls.UI_LEFT_P) changeSelection(-1);
		if (controls.UI_RIGHT_P) changeSelection(1);

		for (i in 0...optionCards.length)
		{
			if (FlxG.mouse.overlaps(optionCards.members[i]))
			{
				if (curSelected != i) changeSelection(i - curSelected, false);
				if (FlxG.mouse.justPressed) openSelectedSubstate(options[curSelected]);
			}
		}

		if (controls.BACK)
		{
			FlxG.sound.play(Paths.sound('cancelMenu'));
			if(onPlayState)
			{
				StageData.loadDirectory(PlayState.SONG);
				LoadingState.loadAndSwitchState(new PlayState());
				FlxG.sound.music.volume = 0;
			}
			else MusicBeatState.switchState(new MainMenuState());
		}
		else if (controls.ACCEPT) openSelectedSubstate(options[curSelected]);
	}

	function changeSelection(change:Int = 0, playSound:Bool = true)
	{
		curSelected += change;
		while (curSelected < 0) curSelected += options.length;
		while (curSelected >= options.length) curSelected -= options.length;

		for (i in 0...optionCards.length)
		{
			var selected:Bool = i == curSelected;
			optionCards.members[i].color = selected ? 0xFF174F86 : 0xFF0B1D35;
			optionCards.members[i].alpha = selected ? 1 : 0.92;
			optionAccents.members[i].alpha = selected ? 1 : 0.55;
			optionLabels.members[i].color = selected ? FlxColor.WHITE : 0xFFDCEBFA;
			optionDescriptions.members[i].alpha = selected ? 1 : 0.72;
		}
		if (playSound) FlxG.sound.play(Paths.sound('scrollMenu'));
	}

	override function destroy()
	{
		ClientPrefs.loadPrefs();
		super.destroy();
	}
}
