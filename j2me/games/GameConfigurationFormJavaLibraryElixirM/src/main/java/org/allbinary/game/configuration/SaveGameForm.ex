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

defmodule SaveGameForm do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CommandForm
  def jstatic_method?(:jm_createForm, 4), do: true
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initCommands), do: CommandListener
  def jparam_type(_), do: nil

def jstatic_FORM(), do: JR.static_get(__MODULE__, :FORM, fn -> nil end)
  def jstatic_set_FORM(value), do: JR.static_put(__MODULE__, :FORM, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :FORM, fn -> jstatic_set_FORM(CommandForm.jm_getNullCommandForm()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :meUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :meUtil, MIDPUtil.jm_getInstance())
    nil
  end


  def jm_createForm(p_commandListener, p_title, p_backgrounBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        SaveGameForm.jstatic_set_FORM(SaveGameForm.jnew(p_commandListener, p_title, p_backgrounBasicColor, p_foregroundBasicColor))
        throw({:jreturn, SaveGameForm.jstatic_FORM()})
    end)
  end

  def jm_createForm(a1, a2, a3, a4), do: JR.scall(CommandForm, :jm_createForm, [a1, a2, a3, a4])


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    SaveGameForm.jstatic_FORM()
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
        SaveGameForm.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        l_timeString = JR.str(JR.call(ABSystemWrapper.jm_getInstance(), :jm_currentTimeMillis, []))
        JR.call(JR.get(this, :meUtil), :jm_appendItem, [this, TextField.jnew("Name: ", l_timeString, 30, TextField.jstatic_ANY())])
        JR.call(this, :jm_initCommands, [p_commandListener])
    end)
  end


  def jm_initCommands(this, p_cmdListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gameCommandsFactory = GameCommandsFactory.jm_getInstance()
        JR.call(this, :jm_removeAllCommands, [])
        JR.call(this, :jm_addCommand, [JR.get(l_gameCommandsFactory, :SAVE)])
        JR.call(this, :jm_addCommand, [JR.get(l_gameCommandsFactory, :CLOSE_AND_SHOW_GAME_CANVAS)])
        JR.call(this, :jm_setCommandListener, [p_cmdListener])
    end)
  end
end


