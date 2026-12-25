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
# package org.allbinary.graphics.color

defmodule BasicColorArrayIndexer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :basicColorArray, nil)
    JR.put(this, :circularIndexUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_basicColorArray) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_basicColorArray)
    this
  end

  def jinit(this, p_basicColorArray) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :basicColorArray, p_basicColorArray)
        JR.rput(this, :circularIndexUtil, CircularIndexUtil.jm_createInstance(JR.alength(JR.get(this, :basicColorArray))))
    end)
  end


  def jm_next(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :circularIndexUtil), :jm_next, [])
    end)
  end


  def jm_get(this) do
    _ = this
    JR.aget(JR.get(this, :basicColorArray), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, []))
  end


  def jm_getBasicColorArray(this) do
    _ = this
    JR.get(this, :basicColorArray)
  end
end


