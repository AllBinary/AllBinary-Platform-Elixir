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

defmodule InputAutomationTypeDefaultComboBoxModelFactory do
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
        l_set = JR.call(JR.call(InputRobotFactory.jm_getInstance(), :jm_get, []), :jm_keySet, [])
        l_nameArray = JR.call(l_set, :jm_toArray, [])
        l_size = JR.alength(l_nameArray)
        (jloop_n67214 = fn jloop_n67214, l_index ->
          if (l_index < l_size) do
            JR.call(l_defaultComboBoxModel, :jm_addElement, [JR.aget(l_nameArray, l_index)])
            jloop_n67214.(jloop_n67214, JR.int32(l_index + 1))
          end
        end
        jloop_n67214.(jloop_n67214, 0))
        throw({:jreturn, l_defaultComboBoxModel})
    end)
  end
end


