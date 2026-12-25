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

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getStackTrace), do: J.Throwable
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)
def jstatic_PRETEND_EXCEPTION(), do: JR.static_get(__MODULE__, :PRETEND_EXCEPTION, fn -> nil end)
  def jstatic_set_PRETEND_EXCEPTION(value), do: JR.static_put(__MODULE__, :PRETEND_EXCEPTION, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ExceptionUtil.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :PRETEND_EXCEPTION, fn -> jstatic_set_PRETEND_EXCEPTION(JR.exception("Exception", "Not Really An Exception")) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NONE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NONE, "No Stack Trace")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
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
        if (p_e != nil) do
            l_byteArrayOutputStream = J.ByteArrayOutputStream.jnew()
            l_printStream = J.PrintStream.jnew(l_byteArrayOutputStream)
            JR.call(p_e, :jm_printStackTrace, [l_printStream])
            l_output = JR.call(l_byteArrayOutputStream, :jm_toString, [])
            throw({:jreturn, JR.new_string(l_output)})
        end
        throw({:jreturn, JR.get(this, :NONE)})
    end)
  end
end


