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
# package org.allbinary.logic.util.event

defmodule AllBinaryEventObject do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setSource), do: JObject
  def jparam_type(_), do: nil

def jstatic_NULL_EVENT(), do: JR.static_get(__MODULE__, :NULL_EVENT, fn -> nil end)
  def jstatic_set_NULL_EVENT(value), do: JR.static_put(__MODULE__, :NULL_EVENT, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_EVENT, fn -> jstatic_set_NULL_EVENT(AllBinaryEventObject.jnew(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :source, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_anyType) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_anyType)
    this
  end

  def jinit(this, p_anyType) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :source, p_anyType)
    end)
  end


  def jm_getSource(this) do
    _ = this
    JR.get(this, :source)
  end


  def jm_setSource(this, p_source) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :source, p_source)
    end)
  end
end


