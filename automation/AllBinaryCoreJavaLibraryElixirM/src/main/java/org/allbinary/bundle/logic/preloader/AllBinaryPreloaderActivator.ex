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
# package org.allbinary.bundle.logic.preloader

defmodule AllBinaryPreloaderActivator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [BundleActivator]
  def jstatic_method?(:jm_getBundleContext, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_start), do: BundleContext
  def jparam_type(:jm_stop), do: BundleContext
  def jparam_type(_), do: nil

def jstatic_context(), do: JR.static_get(__MODULE__, :context, fn -> nil end)
  def jstatic_set_context(value), do: JR.static_put(__MODULE__, :context, value)
def jstatic_CRYPT_REGISTRY_NAME(), do: "bundle.abcs.logic.system.loader.CryptService"
  def jstatic_set_CRYPT_REGISTRY_NAME(value), do: JR.static_put(__MODULE__, :CRYPT_REGISTRY_NAME, value)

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


  def jm_getBundleContext() do
    AllBinaryPreloaderActivator.jstatic_context()
  end


  def jm_start(this, p_context) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "start"])
            AllBinaryPreloaderActivator.jstatic_set_context(p_context)
            JR.call(this, :jm_registerAsService, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "start", JR.lget(f, :e)])
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_registerAsService(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_properties = JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, [])
        l_serviceRegistration = JR.call(AllBinaryPreloaderActivator.jstatic_context(), :jm_registerService, [AllBinaryPreloaderActivator.jstatic_CRYPT_REGISTRY_NAME(), CryptServiceFactory.jnew(), l_properties])
        JR.lset(f, :serviceReference, JR.call(l_serviceRegistration, :jm_getReference, []))
        JR.lset(f, :serviceReference, JR.call(AllBinaryPreloaderActivator.jstatic_context(), :jm_getServiceReference, [AllBinaryPreloaderActivator.jstatic_CRYPT_REGISTRY_NAME()]))
        if (JR.lget(f, :serviceReference) == nil) do
            throw({:jexception, JR.exception("Exception", "No Such Service Reference")})
        end
    end)
  end


  def jm_stop(this, p_context) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "stop"])
    end)
  end
end


