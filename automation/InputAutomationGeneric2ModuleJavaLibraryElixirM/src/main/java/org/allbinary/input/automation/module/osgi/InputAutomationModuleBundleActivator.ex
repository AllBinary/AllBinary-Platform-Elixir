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

defmodule InputAutomationModuleBundleActivator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [BundleActivator]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInputAutomationConfigurationModuleChangeListener), do: BundleContext
  def jparam_type(:jm_addModules), do: BundleContext
  def jparam_type(:jm_registerAsService), do: BundleContext
  def jparam_type(:jm_removeModules), do: BundleContext
  def jparam_type(:jm_start), do: BundleContext
  def jparam_type(:jm_stop), do: BundleContext
  def jparam_type(:jm_setServiceFactory), do: ServiceFactory
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :inputAutomationModuleInterface, nil)
    JR.put(this, :serviceFactory, nil)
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
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getInputAutomationConfigurationModuleChangeListener(this, p_context) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_serviceReference = JR.call(p_context, :jm_getServiceReference, [JR.call("InputAutomationConfigurationModuleChangeListener", :jm_getName, [])])
        if (l_serviceReference != nil) do
            l_inputAutomationConfigurationModuleChangeListener = JR.call(p_context, :jm_getService, [l_serviceReference])
            if (l_inputAutomationConfigurationModuleChangeListener == nil) do
                throw({:jexception, JR.exception("Exception", "No Service For ServiceReference")})
            end
            throw({:jreturn, l_inputAutomationConfigurationModuleChangeListener})
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["No ServiceReference: " <> JR.str(JR.call("InputAutomationConfigurationModuleChangeListener", :jm_getName, [])), this, "addModules"])
            throw({:jreturn, nil})
        end
    end)
  end


  def jm_addModules(this, p_context) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "addModules"])
            l_inputAutomationConfigurationModuleChangeListener = __MODULE__.jm_getInputAutomationConfigurationModuleChangeListener(this, p_context)
            if (l_inputAutomationConfigurationModuleChangeListener != nil) do
                (jloop_n68953 = fn jloop_n68953, l_index ->
                  if (l_index < JR.alength(JR.call(this, :jm_getInputAutomationModuleInterface, []))) do
                    l_inputAutomationConfigurationModuleChangeEvent = InputAutomationConfigurationUtil.jm_getChangeEvent(JR.aget(JR.call(this, :jm_getInputAutomationModuleInterface, []), l_index))
                    JR.call(l_inputAutomationConfigurationModuleChangeListener, :jm_onAdd, [l_inputAutomationConfigurationModuleChangeEvent])
                    jloop_n68953.(jloop_n68953, JR.int32(l_index + 1))
                  end
                end
                jloop_n68953.(jloop_n68953, 0))
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "addModules"])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_registerAsService(this, p_bundleContext) do
    JR.method(fn ->
      _ = this
      _ = nil
        OSGIActivatorUtil.jm_registerAsService(p_bundleContext, JR.implicit(this, __MODULE__, :jm_getServiceFactory, []), JR.call("InputAutomationModuleServiceInterface", :jm_getName, []))
    end)
  end


  def jm_removeModules(this, p_context) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "removeModules"])
            l_inputAutomationConfigurationModuleChangeListener = __MODULE__.jm_getInputAutomationConfigurationModuleChangeListener(this, p_context)
            if (l_inputAutomationConfigurationModuleChangeListener != nil) do
                (jloop_n69520 = fn jloop_n69520, l_index ->
                  if (l_index < JR.alength(JR.call(this, :jm_getInputAutomationModuleInterface, []))) do
                    l_inputAutomationConfigurationModuleChangeEvent = InputAutomationConfigurationUtil.jm_getChangeEvent(JR.aget(JR.call(this, :jm_getInputAutomationModuleInterface, []), l_index))
                    JR.call(l_inputAutomationConfigurationModuleChangeListener, :jm_onRemove, [l_inputAutomationConfigurationModuleChangeEvent])
                    jloop_n69520.(jloop_n69520, JR.int32(l_index + 1))
                  end
                end
                jloop_n69520.(jloop_n69520, 0))
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "removeModules"])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_start(this, p_context) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :START)])
        __MODULE__.jm_addModules(this, p_context)
        JR.call(this, :jm_registerAsService, [p_context])
    end)
  end


  def jm_stop(this, p_context) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "stop"])
        __MODULE__.jm_removeModules(this, p_context)
    end)
  end


  def jm_getInputAutomationModuleInterface(this) do
    _ = this
    JR.get(this, :inputAutomationModuleInterface)
  end


  def jm_setInputAutomationModuleInterface(this, p_inputAutomationModuleInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :inputAutomationModuleInterface, p_inputAutomationModuleInterface)
    end)
  end


  def jm_getServiceFactory(this) do
    _ = this
    JR.get(this, :serviceFactory)
  end


  def jm_setServiceFactory(this, p_serviceObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :serviceFactory, p_serviceObject)
    end)
  end
end


