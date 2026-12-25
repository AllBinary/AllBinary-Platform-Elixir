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
# package org.allbinary.logic.system.os.android

defmodule AndroidOperatingSystemFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AndroidOperatingSystemFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :tsUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AndroidOperatingSystemFactory.jstatic_instance()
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


  def jm_getOperatingSystemInstance(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :GenericOperatingSystem, nil)
            l_systemProperties = SystemProperties.jm_getInstance()
            l_osName = JR.call(l_systemProperties, :jm_getName, [])
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [l_osName, JR.get(OperatingSystems.jm_getInstance(), :ANDROID)]) == 0) do
                JR.lset(f, :GenericOperatingSystem, AndroidOS.jnew())
            else
                if JR.call(OperatingSystems.jm_getInstance(), :jm_isUnknownSpecificOSAllowed, []) do
                    JR.lset(f, :GenericOperatingSystem, AndroidOS.jnew())
                else
                    throw({:jexception, JR.exception("Exception", "Specific Android OS Not Supported: " <> JR.str(l_osName))})
                end
            end
            throw({:jreturn, JR.lget(f, :GenericOperatingSystem)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to get OperatingSystem returning NoOperatingSystem", this, JR.get(l_commonStrings, :GET_INSTANCE), JR.lget(f, :e)])
            throw({:jreturn, NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


