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
# package org.allbinary.input.automation.robot.osgi

defmodule InputAutomationRobotChangeEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setInputAutomationRobotInterfaceWrapper), do: InputAutomationRobotInterfaceWrapper
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :inputAutomationRobotInterfaceWrapper, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_inputAutomationRobotInterfaceWrapper) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_inputAutomationRobotInterfaceWrapper)
    this
  end

  def jinit(this, p_inputAutomationRobotInterfaceWrapper) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setInputAutomationRobotInterfaceWrapper, [p_inputAutomationRobotInterfaceWrapper])
    end)
  end


  def jm_getInputAutomationRobotInterfaceWrapper(this) do
    _ = this
    JR.get(this, :inputAutomationRobotInterfaceWrapper)
  end


  def jm_setInputAutomationRobotInterfaceWrapper(this, p_inputAutomationRobotInterfaceWrapper) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :inputAutomationRobotInterfaceWrapper, p_inputAutomationRobotInterfaceWrapper)
    end)
  end
end


