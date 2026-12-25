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

defmodule GameDifficultyOptions do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CommandForm
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initCommands), do: CommandListener
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :meUtil, nil)
    JR.put(this, :list, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :meUtil, MIDPUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_commandListener, p_title, p_list, p_backgrounBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_commandListener, p_title, p_list, p_backgrounBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_commandListener, p_title, p_list, p_backgrounBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CommandForm.jinit(this, p_commandListener, p_title, p_backgrounBasicColor, p_foregroundBasicColor)
        GameDifficultyOptions.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.rput(this, :list, p_list)
        JR.call(this, :jm_update, [])
        JR.call(this, :jm_initCommands, [p_commandListener])
        l_gameDifficultyFactory = GameDifficultyFactory.jm_getInstance()
        JR.call(this, :jm_setSelectedId, [JR.call(l_gameDifficultyFactory, :jm_getLevel, [])])
    end)
  end


  def jm_open(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(CommandForm, :jm_open, [this])
    end)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(CommandForm, :jm_close, [this])
        JR.call(this, :jm_save, [])
    end)
  end


  def jm_save(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gameDifficultyFactory = GameDifficultyFactory.jm_getInstance()
        JR.call(l_gameDifficultyFactory, :jm_setLevel, [JR.call(this, :jm_getSelectedId, [])])
    end)
  end


  def jm_initCommands(this, p_cmdListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gameCommandsFactory = GameCommandsFactory.jm_getInstance()
        JR.call(this, :jm_removeAllCommands, [])
        JR.call(this, :jm_addCommand, [JR.get(l_gameCommandsFactory, :CLOSE_AND_SHOW_GAME_CANVAS)])
        JR.call(this, :jm_setCommandListener, [p_cmdListener])
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_deleteAll, [])
        __MODULE__.jm_add(this, JR.get(this, :list), "Difficulty", Choice.jstatic_EXCLUSIVE())
        JR.scall(CommandForm, :jm_update, [this])
    end)
  end


  def jm_add(this, p_list, p_name, p_option) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_option) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_choiceGroup = __MODULE__.jm_getChoiceGroup(this, p_list, p_name, p_option)
        if (JR.call(p_list, :jm_size, []) > 0) do
            JR.call(l_choiceGroup, :jm_setSelectedIndex, [0, true])
        end
        JR.call(JR.get(this, :meUtil), :jm_appendItem, [this, l_choiceGroup])
    end)
  end

  def jm_add(this, a1, a2, a3), do: JR.scall(CommandForm, :jm_add, [this, a1, a2, a3])


  def jm_getChoiceGroup(this, p_list, p_name, p_option) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_option) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_METHOD_NAME = "addChoiceGroup"
        l_NAME = "Adding Choice: "
        l_choiceGroup = ChoiceGroup.jnew(p_name, p_option, JR.call(StringUtil.jm_getInstance(), :jm_getArrayInstance, []), NullImage.jstatic_NULL_IMAGE_ARRAY())
        l_size = JR.call(p_list, :jm_size, [])
        JR.lset(f, :anyType, nil)
        (jloop_n80293 = fn jloop_n80293, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :anyType, JR.aget(JR.get(p_list, :objectArray), l_index))
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [l_NAME]), :jm_append, [JR.call(JR.lget(f, :anyType), :jm_toString, [])]), :jm_toString, []), this, l_METHOD_NAME])
            JR.call(l_choiceGroup, :jm_append, [JR.call(JR.lget(f, :anyType), :jm_toString, []), NullImage.jstatic_NULL_IMAGE()])
            jloop_n80293.(jloop_n80293, JR.int32(l_index + 1))
          end
        end
        jloop_n80293.(jloop_n80293, 0))
        throw({:jreturn, l_choiceGroup})
    end)
  end

  def jm_getChoiceGroup(this, a1, a2, a3), do: JR.scall(CommandForm, :jm_getChoiceGroup, [this, a1, a2, a3])


  def jm_setSelectedId(this, p_id) when is_integer(p_id) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_choiceGroup = JR.call(this, :jm_get, [0])
        JR.call(l_choiceGroup, :jm_setSelectedIndex, [p_id, true])
    end)
  end

  def jm_setSelectedId(this, a1), do: JR.scall(CommandForm, :jm_setSelectedId, [this, a1])


  def jm_getSelectedId(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_choiceGroup = JR.call(this, :jm_get, [0])
        throw({:jreturn, JR.call(l_choiceGroup, :jm_getSelectedIndex, [])})
    end)
  end


  def jm_getSelectedText(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_choiceGroup = JR.call(this, :jm_get, [0])
        l_value = JR.call(JR.box_integer(JR.call(l_choiceGroup, :jm_getString, [JR.call(l_choiceGroup, :jm_getSelectedIndex, [])]), 32), :jm_intValue, [])
        throw({:jreturn, l_value})
    end)
  end
end


