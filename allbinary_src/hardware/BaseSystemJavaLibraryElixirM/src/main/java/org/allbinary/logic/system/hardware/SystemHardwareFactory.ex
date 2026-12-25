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
# package org.allbinary.logic.system.hardware

defmodule SystemHardwareFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_static_toString, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstance), do: GenericOperatingSystem
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(SystemHardwareFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :hardwareInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :hardwareInterface, NoHardware.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    SystemHardwareFactory.jstatic_instance()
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


  def jm_getInstance(this, p_operatingSystemInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (JR.get(this, :hardwareInterface) == NoHardware.jm_getInstance()) do
                JR.rput(this, :hardwareInterface, JR.call(HardwareFactory.jm_getInstance(), :jm_getInstance, [p_operatingSystemInterface]))
            end
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Found Hardware", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
        throw({:jreturn, JR.get(this, :hardwareInterface)})
    end)
  end


  def jm_static_toString() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_systemHardwareFactory = SystemHardwareFactory.jm_getInstance()
        l_osBuffer = StringMaker.jnew()
        JR.call(l_osBuffer, :jm_append, ["Hardware Info: \n"])
        if (JR.get(l_systemHardwareFactory, :hardwareInterface) != nil) do
            JR.call(l_osBuffer, :jm_append, [JR.call(JR.get(l_systemHardwareFactory, :hardwareInterface), :jm_toString, [])])
        else
            JR.call(l_osBuffer, :jm_append, [JR.get(StringUtil.jm_getInstance(), :NULL_STRING)])
        end
        throw({:jreturn, JR.call(l_osBuffer, :jm_toString, [])})
    end)
  end
end


