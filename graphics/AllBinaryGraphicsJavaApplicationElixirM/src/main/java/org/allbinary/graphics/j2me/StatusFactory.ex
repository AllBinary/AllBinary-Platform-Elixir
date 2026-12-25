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
# package org.allbinary.graphics.j2me

defmodule StatusFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setStatusNoLog), do: String
  def jparam_type(:jm_setStatus), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(StatusFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :SETSTATUS, nil)
    JR.put(this, :STATUS_LABEL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :SETSTATUS, "setStatus")
        JR.rput(this, :STATUS_LABEL, "Status: ")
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    StatusFactory.jstatic_instance()
  end


  def jm_setStatusNoLog(this, p_status) when (is_binary(p_status) or is_nil(p_status)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(MyFrame.jstatic_statusJLabel(), :jm_setText, [p_status])
    end)
  end


  def jm_setStatus(this, p_status) when (is_binary(p_status) or is_nil(p_status)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setStatusNoLog, [p_status])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :STATUS_LABEL)) <> JR.str(p_status), this, JR.get(this, :SETSTATUS)])
    end)
  end
end


