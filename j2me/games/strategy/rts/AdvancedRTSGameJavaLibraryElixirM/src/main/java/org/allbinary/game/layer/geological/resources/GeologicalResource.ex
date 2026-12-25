# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.geological.resources

defmodule GeologicalResource do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :total, 0)
    JR.put(this, :initTotal, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_initTotal) when is_integer(p_initTotal) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_initTotal)
    this
  end

  def jinit(this, p_initTotal) when is_integer(p_initTotal) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :initTotal, p_initTotal)
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setTotal, [JR.get(this, :initTotal)])
    end)
  end


  def jm_add(this, p_value) when is_integer(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_max = J.Integer.jstatic_MAX_VALUE()
        if (JR.int32(JR.call(this, :jm_getTotal, []) + p_value) > l_max) do
            JR.call(this, :jm_setTotal, [l_max])
        else
            JR.call(this, :jm_setTotal, [JR.int32(JR.call(this, :jm_getTotal, []) + p_value)])
        end
    end)
  end


  def jm_remove(this, p_value) when is_integer(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.int32(JR.call(this, :jm_getTotal, []) - p_value) < 0) do
            JR.call(this, :jm_setTotal, [0])
        else
            JR.call(this, :jm_setTotal, [JR.int32(JR.call(this, :jm_getTotal, []) - p_value)])
        end
    end)
  end


  def jm_getTotal(this) do
    _ = this
    JR.get(this, :total)
  end


  def jm_setTotal(this, p_total) when is_integer(p_total) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :total, p_total)
    end)
  end
end


