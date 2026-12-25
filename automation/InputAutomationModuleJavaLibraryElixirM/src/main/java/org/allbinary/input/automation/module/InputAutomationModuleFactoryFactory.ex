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
# package org.allbinary.input.automation.module

defmodule InputAutomationModuleFactoryFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: InputAutomationModuleConfiguration
  def jparam_type(:jm_getInstance), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :hashMap, nil)
    JR.put(this, :defaultListModelHelper, nil)
    JR.put(this, :helpSetListenerInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_inputAutomationModuleConfigurations, p_helpSetListenerInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_inputAutomationModuleConfigurations, p_helpSetListenerInterface)
    this
  end

  def jinit(this, p_inputAutomationModuleConfigurations, p_helpSetListenerInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :helpSetListenerInterface, p_helpSetListenerInterface)
        JR.rput(this, :defaultListModelHelper, DefaultListModelHelper.jnew())
        JR.rput(this, :hashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
        l_collection = JR.call(JR.call(p_inputAutomationModuleConfigurations, :jm_getHashMap, []), :jm_values, [])
        l_iterator = JR.call(l_collection, :jm_iterator, [])
        JR.lset(f, :inputAutomationModuleConfiguration, nil)
        JR.jwhile(fn -> JR.call(l_iterator, :jm_hasNext, []) end, fn ->
            JR.lset(f, :inputAutomationModuleConfiguration, JR.call(l_iterator, :jm_next, []))
            __MODULE__.jm_add(this, JR.lget(f, :inputAutomationModuleConfiguration))
        end)
        JR.call(JR.get(this, :defaultListModelHelper), :jm_initDefaultModelList, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Loaded " <> JR.str(JR.call(JR.get(this, :hashMap), :jm_size, [])) <> "/" <> JR.str(JR.call(JR.call(JR.get(this, :defaultListModelHelper), :jm_getListModel, []), :jm_getSize, [])) <> " Input Automation Modules", this, "Contructor"])
    end)
  end


  def jm_add(this, p_inputAutomationModuleConfiguration) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_inputAutomationModuleInterface = JR.call(p_inputAutomationModuleConfiguration, :jm_getInputAutomationModuleInterface, [])
        JR.call(JR.get(this, :hashMap), :jm_put, [JR.call(p_inputAutomationModuleConfiguration, :jm_getName, []), l_inputAutomationModuleInterface])
        JR.call(JR.get(this, :defaultListModelHelper), :jm_add, [JR.call(p_inputAutomationModuleConfiguration, :jm_getName, [])])
        l_helpSet = JR.call(l_inputAutomationModuleInterface, :jm_getHelpSet, [])
        if !JavaHelpSetNotifier.jm_isNotified(l_helpSet) do
            l_helpSetEvent = HelpSetEvent.jnew(this, l_helpSet, HelpSetEvent.jstatic_HELPSET_ADDED())
            JR.call(JR.get(this, :helpSetListenerInterface), :jm_helpSetAdded, [l_helpSetEvent])
        end
    end)
  end


  def jm_getListModel(this) do
    _ = this
    JR.call(JR.get(this, :defaultListModelHelper), :jm_getListModel, [])
  end


  def jm_getInstance(this, p_moduleName) when (is_binary(p_moduleName) or is_nil(p_moduleName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Getting Module: " <> JR.str(p_moduleName), this, JR.get(l_commonStrings, :GET_INSTANCE)])
        l_inputAutomationModuleFactoryInterface = JR.call(JR.get(this, :hashMap), :jm_get, [p_moduleName])
        if (l_inputAutomationModuleFactoryInterface == nil) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Module: " <> JR.str(p_moduleName) <> " was null", this, JR.get(l_commonStrings, :GET_INSTANCE)])
        end
        throw({:jreturn, l_inputAutomationModuleFactoryInterface})
    end)
  end
end


