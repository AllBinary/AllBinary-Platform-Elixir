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
# package org.allbinary.business.advertisement

defmodule BottomLimiter do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> BottomLimiter.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :bottom, 0)
    JR.put(this, :deltaY, 0)
    JR.put(this, :lower, 0)
    JR.put(this, :higher, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, BottomLimiter.jstatic_instance()})
    end)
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


  def jm_init(this, p_lower, p_higher) when is_integer(p_lower) and is_integer(p_higher) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :lower, p_lower)
      JR.lset(f, :higher, p_higher)
        JR.put(this, :lower, JR.lget(f, :lower))
        JR.put(this, :higher, JR.lget(f, :higher))
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :displayInfo, DisplayInfoSingleton.jm_getInstance())
        JR.lset(f, :gameAdState, JR.call(GameAdStateFactory.jm_getInstance(), :jm_getCurrentInstance, []))
        if JR.call(JR.lget(f, :gameAdState), :jm_isShowingAt, []) do
            JR.put(this, :deltaY, JR.get(this, :higher))
        else
            JR.put(this, :deltaY, JR.get(this, :lower))
        end
        JR.put(this, :bottom, (JR.call(JR.lget(f, :displayInfo), :jm_getLastHeight, []) - JR.get(this, :deltaY)))
    end)
  end


  def jm_getDeltaY(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :deltaY)})
    end)
  end


  def jm_getBottom(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :bottom)})
    end)
  end
end


