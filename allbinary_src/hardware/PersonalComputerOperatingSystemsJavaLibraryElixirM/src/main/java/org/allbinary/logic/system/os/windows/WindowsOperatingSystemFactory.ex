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
# package org.allbinary.logic.system.os.windows

defmodule WindowsOperatingSystemFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(WindowsOperatingSystemFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    WindowsOperatingSystemFactory.jstatic_instance()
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
            l_operatingSystems = OperatingSystems.jm_getInstance()
            l_osName = JR.call(SystemProperties.jm_getInstance(), :jm_getName, [])
            JR.lset(f, :operatingSystemInterface, nil)
            if (JR.call(l_osName, :jm_compareTo, [JR.get(l_operatingSystems, :WINDOWS_NT)]) == 0) do
                JR.lset(f, :operatingSystemInterface, WindowsOS.jnew())
            else
                if (JR.call(l_osName, :jm_compareTo, [JR.get(l_operatingSystems, :WINDOWS_10)]) == 0) do
                JR.lset(f, :operatingSystemInterface, WindowsOS.jnew())
            else
                if (JR.call(l_osName, :jm_compareTo, [JR.get(l_operatingSystems, :WINDOWS_11)]) == 0) do
                JR.lset(f, :operatingSystemInterface, WindowsOS.jnew())
            else
                if (JR.call(l_osName, :jm_compareTo, [JR.get(l_operatingSystems, :WINDOWS2000)]) == 0) do
                JR.lset(f, :operatingSystemInterface, WindowsOS.jnew())
            else
                if (JR.call(l_osName, :jm_compareTo, [JR.get(l_operatingSystems, :WINDOWS_XP)]) == 0) do
                JR.lset(f, :operatingSystemInterface, WindowsOS.jnew())
            else
                if (JR.call(l_osName, :jm_compareTo, [JR.get(l_operatingSystems, :WINDOWS_VISTA)]) == 0) do
                JR.lset(f, :operatingSystemInterface, WindowsOS.jnew())
            else
                if JR.call(l_operatingSystems, :jm_isUnknownSpecificOSAllowed, []) do
                    JR.lset(f, :operatingSystemInterface, WindowsOS.jnew())
                else
                    throw({:jexception, JR.exception("Exception", "Specific Windows OS Not Supported: " <> JR.str(l_osName))})
                end
            end
            end
            end
            end
            end
            end
            throw({:jreturn, JR.lget(f, :operatingSystemInterface)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :FACTORYERROR)]) do
                l_commonStrings = CommonStrings.jm_getInstance()
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :GET_INSTANCE), JR.lget(f, :e)])
            end
            throw({:jreturn, NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


