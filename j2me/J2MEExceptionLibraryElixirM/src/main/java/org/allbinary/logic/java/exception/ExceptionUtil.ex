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
# package org.allbinary.logic.java.exception

#ActualPlatform
defmodule ExceptionUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getStackTrace), do: Throwable
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> ExceptionUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :PRETEND_EXCEPTION, nil)
    JR.put(this, :NONE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :PRETEND_EXCEPTION, JR.exception("Exception", "Not Really An Exception"))
        JR.put(this, :NONE, "No Stack Trace")
    nil
  end


  def jm_getInstance() do
    ExceptionUtil.jstatic_instance()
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


  def jm_getStackTrace(this, p_e) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_bs = J.ByteArrayOutputStream.jnew()
        JR.call(p_e, :jm_printStackTrace, [])
        l_output = JR.call(l_bs, :jm_toString, [])
        throw({:jreturn, JR.new_string(l_output)})
    end)
  end
end


