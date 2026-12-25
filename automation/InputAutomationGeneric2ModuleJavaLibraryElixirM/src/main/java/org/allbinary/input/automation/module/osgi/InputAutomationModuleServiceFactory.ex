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
# package org.allbinary.input.automation.module.osgi

defmodule InputAutomationModuleServiceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [ServiceFactory]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :inputAutomationModuleInterfaceArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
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


  def jm_getService(this, p_bundle, p_registration) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "getService"])
        throw({:jreturn, InputAutomationModuleService.jnew(JR.call(this, :jm_getInputAutomationModuleInterfaceArray, []))})
    end)
  end


  def jm_ungetService(this, p_bundle, p_registration, p_service) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getInputAutomationModuleInterfaceArray(this) do
    _ = this
    JR.get(this, :inputAutomationModuleInterfaceArray)
  end


  def jm_setInputAutomationModuleInterfaceArray(this, p_inputAutomationModuleInterfaceArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :inputAutomationModuleInterfaceArray, p_inputAutomationModuleInterfaceArray)
    end)
  end
end


