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
# package org.allbinary.game.score.displayable

defmodule HighScoreTextBox do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CustomTextBox
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initCommands), do: CommandListener
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :virtualKeyboardEventHandler, nil)
    JR.put(this, :highScoreUtil, nil)
    JR.put(this, :pleaseWait, nil)
    JR.put(this, :paintable, nil)
    JR.put(this, :submitted, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :virtualKeyboardEventHandler, VirtualKeyboardEventHandler.jm_getInstance())
        
        JR.rput(this, :pleaseWait, SimpleTextPaintable.jnew(JR.get(JR.get(this, :commonStrings), :PLEASE_WAIT), JR.get(BasicColorFactory.jm_getInstance(), :WHITE)))
        JR.rput(this, :paintable, NullPaintable.jm_getInstance())
        JR.put(this, :submitted, false)
    nil
  end


  def jnew(p_highScoresFactoryInterface, p_highScoresHelper, p_abeClientInformation, p_gameInfo, p_cmdListener, p_name, p_highScore, p_backgrounBasicColor, p_foregroundBasicColor) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_highScoresFactoryInterface, p_highScoresHelper, p_abeClientInformation, p_gameInfo, p_cmdListener, p_name, p_highScore, p_backgrounBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_highScoresFactoryInterface, p_highScoresHelper, p_abeClientInformation, p_gameInfo, p_cmdListener, p_name, p_highScore, p_backgrounBasicColor, p_foregroundBasicColor) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CustomTextBox.jinit(this, p_cmdListener, "New High Score Enter Name:", p_name, 12, TextField.jstatic_ANY(), MidpFont.jm_getDefaultFont(), p_backgrounBasicColor, p_foregroundBasicColor)
        HighScoreTextBox.jinitfields(this)
        JR.rput(this, :highScoreUtil, HighScoreUtil.jnew(p_highScoresFactoryInterface, p_highScoresHelper, p_abeClientInformation, p_gameInfo, p_cmdListener, p_name, p_highScore))
        l_operatingSystemInterface = JR.call(OperatingSystemFactory.jm_getInstance(), :jm_getOperatingSystemInstance, [])
        if JR.call(l_operatingSystemInterface, :jm_isOverScan, []) do
            l_username = JR.call(InApplicationPurchaseFactory.jm_getInstance(), :jm_getUserName, [])
            JR.call(JR.call(this, :jm_getTextFieldItem, []), :jm_setString, [l_username])
        end
    end)
  end


  def jm_initCommands(this, p_cmdListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_removeAllCommands, [])
        JR.call(PostGameCommandFactory.jm_getInstance(), :jm_addCommands, [this])
        JR.call(this, :jm_addCommand, [HighScoreUtil.jstatic_SUBMIT_TEXTBOX_COMMAND()])
        JR.call(this, :jm_setCommandListener, [p_cmdListener])
    end)
  end


  def jm_open(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :virtualKeyboardEventHandler), :jm_open, [])
        JR.rput(this, :paintable, NullPaintable.jm_getInstance())
        JR.scall(CustomTextBox, :jm_open, [this])
    end)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :virtualKeyboardEventHandler), :jm_close, [])
        JR.rput(this, :paintable, JR.get(this, :pleaseWait))
        JR.call(JR.get(this, :repaintBehavior), :jm_onChangeRepaint, [this])
        JR.scall(CustomTextBox, :jm_close, [this])
        JR.call(this, :jm_removeCommand, [HighScoreUtil.jstatic_SUBMIT_TEXTBOX_COMMAND()])
        JR.call(this, :jm_update, [])
        if JR.get(this, :submitted) do
            JR.call(JR.get(this, :highScoreUtil), :jm_saveHighScore, [])
        else
            nil
        end
        JR.rput(this, :paintable, NullPaintable.jm_getInstance())
        JR.call(JR.get(this, :repaintBehavior), :jm_onChangeRepaint, [this])
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_name = JR.call(JR.call(this, :jm_getTextFieldItem, []), :jm_getString, [])
        JR.call(JR.get(this, :highScoreUtil), :jm_update, [l_name])
        JR.scall(CustomTextBox, :jm_update, [this])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(CustomTextBox, :jm_paint, [this, p_graphics])
        JR.call(JR.get(this, :paintable), :jm_paint, [p_graphics])
    end)
  end


  def jm_saveHighScore(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :highScoreUtil), :jm_saveHighScore, [])
    end)
  end


  def jm_submit(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :highScoreUtil), :jm_submit, [this])
    end)
  end
end


