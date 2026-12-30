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
# package org.allbinary.logic.system.os

defmodule OperatingSystemFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(OperatingSystemFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :lockObject, nil)
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :genericOperatingSystem, nil)
    JR.put(this, :hasDetected, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, JObject.jnew())
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :genericOperatingSystem, NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM())
        JR.put(this, :hasDetected, false)
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    OperatingSystemFactory.jstatic_instance()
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
        JR.synchronized(JR.get(this, :lockObject), fn ->
            try do
                l_operatingSystems = OperatingSystems.jm_getInstance()
                l_systemProperties = SystemProperties.jm_getInstance()
                l_osName = JR.call(l_systemProperties, :jm_getName, [])
                l_osArch = JR.call(l_systemProperties, :jm_getArch, [])
                l_osVersion = JR.call(l_systemProperties, :jm_getVersion, [])
                if !JR.get(this, :hasDetected) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["osName: " <> JR.str(l_osName), this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE)])
                    JR.put(this, :hasDetected, true)
                    if (JR.index_of(l_osName, JR.get(l_operatingSystems, :LINUX)) >= 0) do
                        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :FACTORYERROR)]) do
                            JR.call(JR.get(this, :logUtil), :jm_putF, ["Found a Linux OS", this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE)])
                        end
                        JR.rput(this, :genericOperatingSystem, JR.call(LinuxOperatingSystemFactory.jm_getInstance(), :jm_getOperatingSystemInstance, []))
                    else
                        if (JR.index_of(l_osName, JR.get(l_operatingSystems, :WINDOWS)) >= 0) do
                        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :FACTORYERROR)]) do
                            JR.call(JR.get(this, :logUtil), :jm_putF, ["Found a Windows OS", this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE)])
                        end
                        JR.rput(this, :genericOperatingSystem, JR.call(WindowsOperatingSystemFactory.jm_getInstance(), :jm_getOperatingSystemInstance, []))
                    else
                        if (JR.index_of(l_osName, JR.get(l_operatingSystems, :SOLARIS)) >= 0) do
                        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :FACTORYERROR)]) do
                            JR.call(JR.get(this, :logUtil), :jm_putF, ["Found a Solaris OS", this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE)])
                        end
                        JR.rput(this, :genericOperatingSystem, JR.call(SolarisOperatingSystemFactory.jm_getInstance(), :jm_getOperatingSystemInstance, []))
                    else
                        throw({:jexception, JR.exception("Exception", JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["OS Not Supported: "]), :jm_append, [l_osName]), :jm_toString, []))})
                    end
                    end
                    end
                    l_log = LogFactory.jm_getInstanceF(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["OperatingSystem Info: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.get(this, :genericOperatingSystem)])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE))
                    IO.puts(JR.str(JR.call(l_log, :jm_toString, [])))
                    JR.call(JR.get(this, :logUtil), :jm_putL, [l_log])
                end
                throw({:jreturn, JR.get(this, :genericOperatingSystem)})
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :FACTORYERROR)]) do
                    JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :GET_INSTANCE), JR.lget(f, :e)])
                end
                throw({:jreturn, NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM()})
                        true -> throw({:jexception, jexception})
                    end
            end
        end)
    end)
  end
end


