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
# package bundle.input.automation

defmodule InputAutomationBundleActivator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [BundleActivator, InputAutomationBundleActivatorListenerInterface]
  def jstatic_method?(:jm_getBundleContext, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_start), do: BundleContext
  def jparam_type(:jm_stop), do: BundleContext
  def jparam_type(_), do: nil

def jstatic_moduleManagementThread(), do: JR.static_get(__MODULE__, :moduleManagementThread, fn -> nil end)
  def jstatic_set_moduleManagementThread(value), do: JR.static_put(__MODULE__, :moduleManagementThread, value)
def jstatic_bundleContext(), do: JR.static_get(__MODULE__, :bundleContext, fn -> nil end)
  def jstatic_set_bundleContext(value), do: JR.static_put(__MODULE__, :bundleContext, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getBundleContext() do
    InputAutomationBundleActivator.jstatic_bundleContext()
  end


  def jm_start(this, p_bundleContext) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :START)])
            (this; InputAutomationBundleActivator.jstatic_set_bundleContext(p_bundleContext))
            InputAutomationBundleActivator.jstatic_set_moduleManagementThread(J.Thread.jnew(InputAutomationNewBundleRunnable.jnew(this)))
            JR.call(InputAutomationBundleActivator.jstatic_moduleManagementThread(), :jm_start, [])
            InputAutomationJFrame.jm_create(this)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :START), JR.lget(f, :e)])
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_registerAsService(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        OSGIActivatorUtil.jm_registerAsService(JR.call(this, :jm_getBundleContext, []), InputAutomationServiceFactory.jm_getInstance(), JR.call("InputAutomationConfigurationModuleChangeListener", :jm_getName, []))
        OSGIActivatorUtil.jm_registerAsService(JR.call(this, :jm_getBundleContext, []), InputAutomationServiceFactory.jm_getInstance(), JR.call("InputAutomationRobotChangeListener", :jm_getName, []))
    end)
  end


  def jm_useServices(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(InputAutomationRobotServiceConsumer.jnew(JR.call(this, :jm_getBundleContext, [])), :jm_process, [])
        JR.call(InputAutomationModuleServiceConsumer.jnew(JR.call(this, :jm_getBundleContext, [])), :jm_process, [])
    end)
  end


  def jm_stop(this, p_context) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "stop"])
        if (InputAutomationJFrame.jm_getInstance() != nil) do
            InputAutomationJFrame.jm_destroy()
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Nothing to stop", this, "stop"])
        end
    end)
  end
end


