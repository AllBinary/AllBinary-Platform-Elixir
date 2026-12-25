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

defmodule AdConfiguration do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process), do: GameState
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :INNERACTIVE, nil)
    JR.put(this, :LEADBOLT, nil)
    JR.put(this, :ADMOB, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_advertIdArray) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_advertIdArray)
    this
  end

  def jinit(this, p_advertIdArray) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :INNERACTIVE, JR.aget(p_advertIdArray, 0))
        JR.rput(this, :ADMOB, JR.aget(p_advertIdArray, 1))
        JR.rput(this, :LEADBOLT, JR.aget(p_advertIdArray, 2))
    end)
  end


  def jm_getValidAdSpots(this) do
    _ = this
    JR.anew(0, nil)
  end


  def jm_process(this, p_gameState) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_processDemo(this, p_state) when is_integer(p_state) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setShowAds(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setToggleAds(this, p_showAds) when is_boolean(p_showAds) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isShowAds(this) do
    _ = this
    true
  end
end


