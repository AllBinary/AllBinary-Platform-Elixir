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

defmodule HardwareFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_getInstance, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> HardwareFactory.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jm_getInstance() do
    HardwareFactory.jstatic_instance()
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


  def jm_getInstance(p_os) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        try do
            l_operatingSystems = OperatingSystems.jm_getInstance()
            if (JR.call(JR.call(p_os, :jm_getName, []), :jm_compareTo, [JR.get(l_operatingSystems, :LINUX)]) == 0) do
                throw({:jreturn, LinuxHardware.jnew()})
            else
                if (JR.call(JR.call(p_os, :jm_getName, []), :jm_indexOf, [JR.get(l_operatingSystems, :WINDOWS)]) >= 0) do
                throw({:jreturn, WindowsHardware.jnew()})
            end
            end
            throw({:jexception, JR.exception("Exception", "No Hardware Imp for: " <> JR.call(p_os, :jm_getName, []))})
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
        end
    end)
  end
end


