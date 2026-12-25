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
# package org.allbinary.input.automation.actions.script.condition.processors.input

defmodule KeyCharDefaultComboBoxModelFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jm_getInstance() do
    JR.method(fn ->
      _ = nil
        l_defaultComboBoxModel = DefaultComboBoxModel.jnew()
        l_keyArray = KeySingletonFactory.jm_getArray()
        (jloop_n66949 = fn jloop_n66949, l_index ->
          if (l_index < JR.alength(l_keyArray)) do
            l_nextKey = JR.aget(l_keyArray, l_index)
            l_keyStroke = KeyStroke.jm_getKeyStroke(JR.call(l_nextKey, :jm_intValue, []), 0)
            l_keyChar = KeyStrokeMap.jm_getChar(l_keyStroke)
            JR.call(l_defaultComboBoxModel, :jm_addElement, [JR.char_str(l_keyChar)])
            jloop_n66949.(jloop_n66949, JR.int32(l_index + 1))
          end
        end
        jloop_n66949.(jloop_n66949, 0))
        throw({:jreturn, l_defaultComboBoxModel})
    end)
  end
end


