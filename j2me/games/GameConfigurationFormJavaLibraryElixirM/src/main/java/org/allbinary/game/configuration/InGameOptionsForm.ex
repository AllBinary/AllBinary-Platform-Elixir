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
# package org.allbinary.game.configuration

defmodule InGameOptionsForm do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CommandForm
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initCommands), do: CommandListener
  def jparam_type(_), do: nil

def jstatic_DISPLAY(), do: JR.static_get(__MODULE__, :DISPLAY, fn -> nil end)
  def jstatic_set_DISPLAY(value), do: JR.static_put(__MODULE__, :DISPLAY, value)
def jstatic_SAVE(), do: JR.static_get(__MODULE__, :SAVE, fn -> nil end)
  def jstatic_set_SAVE(value), do: JR.static_put(__MODULE__, :SAVE, value)
def jstatic_DEFAULT(), do: JR.static_get(__MODULE__, :DEFAULT, fn -> nil end)
  def jstatic_set_DEFAULT(value), do: JR.static_put(__MODULE__, :DEFAULT, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :DISPLAY, fn -> jstatic_set_DISPLAY(Command.jnew("Options In Game", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SAVE, fn -> jstatic_set_SAVE(Command.jnew("Save", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :DEFAULT, fn -> jstatic_set_DEFAULT(Command.jnew("Default", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jnew(p_commandListener, p_title, p_backgrounBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_commandListener, p_title, p_backgrounBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_commandListener, p_title, p_backgrounBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CommandForm.jinit(this, p_commandListener, p_title, p_backgrounBasicColor, p_foregroundBasicColor)
        InGameOptionsForm.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        l_gameFeatureFormUtil = GameFeatureFormUtil.jm_getInstance()
        JR.call(l_gameFeatureFormUtil, :jm_addChoiceGroup, [this, JR.call(InGameFeatureChoiceGroups.jm_getExclusiveInstance(), :jm_get, []), Choice.jstatic_EXCLUSIVE()])
        JR.call(l_gameFeatureFormUtil, :jm_addChoiceGroup, [this, JR.call(InGameFeatureChoiceGroups.jm_getMultipleInstance(), :jm_get, []), Choice.jstatic_MULTIPLE()])
        JR.call(this, :jm_initCommands, [p_commandListener])
    end)
  end


  def jm_initCommands(this, p_cmdListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_removeAllCommands, [])
        JR.call(this, :jm_addCommand, [JR.get(GameCommandsFactory.jm_getInstance(), :CLOSE_AND_SHOW_GAME_CANVAS)])
        JR.call(this, :jm_addCommand, [InGameOptionsForm.jstatic_DEFAULT()])
        JR.call(this, :jm_setCommandListener, [p_cmdListener])
    end)
  end
end


