#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.commands

defmodule GameCommandsFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :TOGGLE_FULLSCREEN, nil)
    JR.put(this, :TOGGLE_KEYBOARD, nil)
    JR.put(this, :SET_MENU_DISPLAYABLE, nil)
    JR.put(this, :APPLICATION_UPDATE, nil)
    JR.put(this, :DISPLAY_ABOUT, nil)
    JR.put(this, :OPEN_WEB_URL, nil)
    JR.put(this, :CLOSE_OPTIONS, nil)
    JR.put(this, :DISPLAY_OPTIONS, nil)
    JR.put(this, :START_TRACE, nil)
    JR.put(this, :STOP_TRACE, nil)
    JR.put(this, :DEFAULT_OPTIONS, nil)
    JR.put(this, :SHOW_GAME_CANVAS, nil)
    JR.put(this, :CLOSE_AND_SHOW_GAME_CANVAS, nil)
    JR.put(this, :QUIT_COMMAND, nil)
    JR.put(this, :RESTART_COMMAND, nil)
    JR.put(this, :DISPLAY_SAVE_FORM, nil)
    JR.put(this, :SAVE, nil)
    JR.put(this, :DISPLAY_LOAD_FORM, nil)
    JR.put(this, :LOAD_FILE, nil)
    JR.put(this, :DELETE_FILE, nil)
    JR.put(this, :EXIT_COMMAND, nil)
    JR.put(this, :EXIT_WITHOUT_PROGRESS_COMMAND, nil)
    JR.put(this, :START_COMMAND, nil)
    JR.put(this, :CONTINUE_COMMAND, nil)
    JR.put(this, :SELECT_COMMAND, nil)
    JR.put(this, :FEATURE_UPDATE, nil)
    JR.put(this, :BUY_COMMAND, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :TOGGLE_FULLSCREEN, Command.jnew("Toggle FullScreen", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1))
        JR.rput(this, :TOGGLE_KEYBOARD, Command.jnew("Keyboard", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1))
        JR.rput(this, :SET_MENU_DISPLAYABLE, Command.jnew("Set Menu Displayable", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1))
        JR.rput(this, :APPLICATION_UPDATE, Command.jnew(JR.get(CommonStrings.jm_getInstance(), :UPDATE), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1))
        JR.rput(this, :DISPLAY_ABOUT, Command.jnew(JR.get(CanvasStrings.jm_getInstance(), :ABOUT), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 2))
        JR.rput(this, :OPEN_WEB_URL, Command.jnew("Open Web URL", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 2))
        JR.rput(this, :CLOSE_OPTIONS, Command.jnew("Back", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1))
        JR.rput(this, :DISPLAY_OPTIONS, Command.jnew(JR.get(CanvasStrings.jm_getInstance(), :OPTIONS), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 2))
        JR.rput(this, :START_TRACE, Command.jnew("Start Trace", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1))
        JR.rput(this, :STOP_TRACE, Command.jnew("Stop Trace", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1))
        JR.rput(this, :DEFAULT_OPTIONS, Command.jnew("Default", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1))
        JR.rput(this, :SHOW_GAME_CANVAS, Command.jnew("Back to Game", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1))
        JR.rput(this, :CLOSE_AND_SHOW_GAME_CANVAS, Command.jnew("Back", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1))
        JR.rput(this, :QUIT_COMMAND, Command.jnew("Quit", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_STOP(), 1))
        JR.rput(this, :RESTART_COMMAND, Command.jnew("Restart", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 0))
        JR.rput(this, :DISPLAY_SAVE_FORM, Command.jnew("Save To", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 3))
        JR.rput(this, :SAVE, Command.jnew("Save", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 3))
        JR.rput(this, :DISPLAY_LOAD_FORM, Command.jnew("Load", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 3))
        JR.rput(this, :LOAD_FILE, Command.jnew("Load File", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 3))
        JR.rput(this, :DELETE_FILE, Command.jnew("Delete File", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1))
        JR.rput(this, :EXIT_COMMAND, Command.jnew("Exit", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_EXIT(), 2))
        JR.rput(this, :EXIT_WITHOUT_PROGRESS_COMMAND, Command.jnew("Exit Without Progress", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_EXIT(), 2))
        JR.rput(this, :START_COMMAND, Command.jnew(JR.get(CommonStrings.jm_getInstance(), :START), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1))
        JR.rput(this, :CONTINUE_COMMAND, Command.jnew("Continue", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1))
        JR.rput(this, :SELECT_COMMAND, Command.jnew("Select", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1))
        JR.rput(this, :FEATURE_UPDATE, Command.jnew("Feature Update", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1))
        JR.rput(this, :BUY_COMMAND, Command.jnew("BUY", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1))
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (GameCommandsFactory.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GameCommandsFactory.jstatic_set_instance(GameCommandsFactory.jnew())
        end
        throw({:jreturn, GameCommandsFactory.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end
end


