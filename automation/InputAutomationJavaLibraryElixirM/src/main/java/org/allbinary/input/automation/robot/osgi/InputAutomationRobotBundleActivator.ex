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

defmodule InputAutomationRobotBundleActivator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [BundleActivator]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_registerAsService), do: BundleContext
  def jparam_type(:jm_getInputAutomationRobotChangeListener), do: BundleContext
  def jparam_type(:jm_addRobots), do: BundleContext
  def jparam_type(:jm_removeRobots), do: BundleContext
  def jparam_type(:jm_start), do: BundleContext
  def jparam_type(:jm_stop), do: BundleContext
  def jparam_type(:jm_setServiceFactory), do: ServiceFactory
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :inputRobotInterface, nil)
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


  def jm_registerAsService(this, p_bundleContext) do
    JR.method(fn ->
      _ = this
      _ = nil
        OSGIActivatorUtil.jm_registerAsService(p_bundleContext, JR.implicit(this, __MODULE__, :jm_getServiceFactory, []), JR.call("InputAutomationRobotServiceInterface", :jm_getName, []))
    end)
  end


  def jm_getInputAutomationRobotChangeListener(this, p_context) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_serviceReference = JR.call(p_context, :jm_getServiceReference, [JR.call("InputAutomationRobotChangeListener", :jm_getName, [])])
        if (l_serviceReference != nil) do
            l_inputAutomationRobotChangeListener = JR.call(p_context, :jm_getService, [l_serviceReference])
            if (l_inputAutomationRobotChangeListener == nil) do
                throw({:jexception, JR.exception("Exception", "No Service For ServiceReference")})
            end
            throw({:jreturn, l_inputAutomationRobotChangeListener})
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["No ServiceReference: " <> JR.str(JR.call("InputAutomationRobotChangeListener", :jm_getName, [])), this, "getInputAutomationRobotChangeListener"])
            throw({:jreturn, nil})
        end
    end)
  end


  def jm_addRobots(this, p_context) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "addRobots"])
            l_inputAutomationRobotChangeListener = __MODULE__.jm_getInputAutomationRobotChangeListener(this, p_context)
            if (l_inputAutomationRobotChangeListener != nil) do
                (jloop_n69524 = fn jloop_n69524, l_index ->
                  if (l_index < JR.alength(JR.call(this, :jm_getInputRobotInterface, []))) do
                    l_inputAutomationRobotChangeEvent = InputAutomationRobotUtil.jm_getChangeEvent(JR.aget(JR.call(this, :jm_getInputRobotInterface, []), l_index))
                    JR.call(l_inputAutomationRobotChangeListener, :jm_onAdd, [l_inputAutomationRobotChangeEvent])
                    jloop_n69524.(jloop_n69524, JR.int32(l_index + 1))
                  end
                end
                jloop_n69524.(jloop_n69524, 0))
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


  def jm_removeRobots(this, p_context) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "removeRobots"])
            l_inputAutomationRobotChangeListener = __MODULE__.jm_getInputAutomationRobotChangeListener(this, p_context)
            if (l_inputAutomationRobotChangeListener != nil) do
                (jloop_n69976 = fn jloop_n69976, l_index ->
                  if (l_index < JR.alength(JR.call(this, :jm_getInputRobotInterface, []))) do
                    l_inputAutomationRobotChangeEvent = InputAutomationRobotUtil.jm_getChangeEvent(JR.aget(JR.call(this, :jm_getInputRobotInterface, []), l_index))
                    JR.call(l_inputAutomationRobotChangeListener, :jm_onRemove, [l_inputAutomationRobotChangeEvent])
                    jloop_n69976.(jloop_n69976, JR.int32(l_index + 1))
                  end
                end
                jloop_n69976.(jloop_n69976, 0))
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "removeRobots"])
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
        __MODULE__.jm_addRobots(this, p_context)
        JR.call(this, :jm_registerAsService, [p_context])
    end)
  end


  def jm_stop(this, p_context) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Stop", this, JR.get(JR.get(this, :commonStrings), :START)])
        __MODULE__.jm_removeRobots(this, p_context)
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


  def jm_getInputRobotInterface(this) do
    _ = this
    JR.get(this, :inputRobotInterface)
  end


  def jm_setInputRobotInterface(this, p_inputRobotInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :inputRobotInterface, p_inputRobotInterface)
    end)
  end
end


