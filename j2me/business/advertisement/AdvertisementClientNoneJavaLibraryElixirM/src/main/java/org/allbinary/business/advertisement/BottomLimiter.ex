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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(BottomLimiter.jnew()) end)
    end)
    nil
  end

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
    JR.class_init(__MODULE__)
    BottomLimiter.jstatic_instance()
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
      _ = nil
        JR.put(this, :lower, p_lower)
        JR.put(this, :higher, p_higher)
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_displayInfo = DisplayInfoSingleton.jm_getInstance()
        l_gameAdState = JR.call(GameAdStateFactory.jm_getInstance(), :jm_getCurrentInstance, [])
        if JR.call(l_gameAdState, :jm_isShowingAt, []) do
            JR.put(this, :deltaY, JR.get(this, :higher))
        else
            JR.put(this, :deltaY, JR.get(this, :lower))
        end
        JR.put(this, :bottom, JR.int32(JR.call(l_displayInfo, :jm_getLastHeight, []) - JR.get(this, :deltaY)))
    end)
  end


  def jm_getDeltaY(this) do
    _ = this
    JR.get(this, :deltaY)
  end


  def jm_getBottom(this) do
    _ = this
    JR.get(this, :bottom)
  end
end


