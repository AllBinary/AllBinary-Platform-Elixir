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

defmodule LoadGameForm do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CommandForm
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initCommands), do: CommandListener
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :meUtil, nil)
    JR.put(this, :areChoices, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :meUtil, MIDPUtil.jm_getInstance())
        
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
        LoadGameForm.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.call(this, :jm_update, [])
        JR.call(this, :jm_initCommands, [p_commandListener])
    end)
  end


  def jm_initCommands(this, p_cmdListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gameCommandsFactory = GameCommandsFactory.jm_getInstance()
        JR.call(this, :jm_removeAllCommands, [])
        JR.call(this, :jm_addCommand, [JR.get(l_gameCommandsFactory, :LOAD_FILE)])
        JR.call(this, :jm_addCommand, [JR.get(l_gameCommandsFactory, :DELETE_FILE)])
        JR.call(this, :jm_addCommand, [JR.get(l_gameCommandsFactory, :CLOSE_AND_SHOW_GAME_CANVAS)])
        JR.call(this, :jm_setCommandListener, [p_cmdListener])
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_list = JR.call(GamePersistanceSingleton.jm_getInstance(), :jm_getIds, [])
        JR.call(this, :jm_deleteAll, [])
        if (JR.call(l_list, :jm_size, []) > 0) do
            __MODULE__.jm_add(this, l_list, "Select A Saved Game", Choice.jstatic_EXCLUSIVE())
            JR.put(this, :areChoices, true)
        else
            JR.call(JR.get(this, :meUtil), :jm_appendItem, [this, StringItem.jnew("No Saved Games", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), MidpItem.jstatic_PLAIN())])
            JR.put(this, :areChoices, false)
        end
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
      _ = nil
        l_METHOD_NAME = "getChoiceGroup"
        l_ADDING_CHOICE = "Adding Choice: "
        l_choiceGroup = ChoiceGroup.jnew(p_name, p_option, JR.call(StringUtil.jm_getInstance(), :jm_getArrayInstance, []), NullImage.jstatic_NULL_IMAGE_ARRAY())
        l_size = JR.call(p_list, :jm_size, [])
        (jloop_n80981 = fn jloop_n80981, l_index ->
          if (l_index < l_size) do
            l_anyType = JR.aget(JR.get(p_list, :objectArray), l_index)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [l_ADDING_CHOICE]), :jm_append, [JR.call(l_anyType, :jm_toString, [])]), :jm_toString, []), this, l_METHOD_NAME])
            JR.call(l_choiceGroup, :jm_append, [JR.call(l_anyType, :jm_toString, []), NullImage.jstatic_NULL_IMAGE()])
            jloop_n80981.(jloop_n80981, JR.int32(l_index + 1))
          end
        end
        jloop_n80981.(jloop_n80981, 0))
        throw({:jreturn, l_choiceGroup})
    end)
  end

  def jm_getChoiceGroup(this, a1, a2, a3), do: JR.scall(CommandForm, :jm_getChoiceGroup, [this, a1, a2, a3])


  def jm_getSelectedId(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :areChoices) do
            l_choiceGroup = JR.call(this, :jm_get, [0])
            throw({:jreturn, JR.call(l_choiceGroup, :jm_getSelectedIndex, [])})
        else
            throw({:jreturn, -1})
        end
    end)
  end


  def jm_getSelectedText(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :areChoices) do
            l_choiceGroup = JR.call(this, :jm_get, [0])
            l_value = JR.call(JR.box_integer(JR.call(l_choiceGroup, :jm_getString, [JR.call(l_choiceGroup, :jm_getSelectedIndex, [])]), 32), :jm_intValue, [])
            throw({:jreturn, l_value})
        else
            throw({:jreturn, -1})
        end
    end)
  end
end


