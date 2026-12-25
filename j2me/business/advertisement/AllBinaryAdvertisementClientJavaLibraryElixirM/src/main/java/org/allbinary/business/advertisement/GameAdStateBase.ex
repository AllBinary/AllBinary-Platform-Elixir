# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

defmodule GameAdStateBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onStart), do: JObject
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :adConfigurationP, nil)
    JR.put(this, :advertisementsP, nil)
    JR.put(this, :okayToShowAdsP, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :advertisementsP, Advertisements.jnew())
        
    nil
  end


  def jnew(p_adConfiguration) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_adConfiguration)
    this
  end

  def jinit(this, p_adConfiguration) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :adConfigurationP, p_adConfiguration)
    end)
  end


  def jm_initViewArray(this, p_viewArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onStart(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isShowingAtLocation(this, p_location) when is_integer(p_location) do
    _ = this
    false
  end


  def jm_isShowingAt(this) do
    _ = this
    false
  end


  def jm_show(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_hide(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_processAdState(this, p_gameState, p_gameType) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_processPageAdState(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_playingAdState(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_playingAdStateWH(this, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_notPlayingAdState(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setGameIsReady(this, p_gameIsReady) when is_boolean(p_gameIsReady) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isGameIsReady(this) do
    _ = this
    false
  end


  def jm_getAdvertisements(this) do
    _ = this
    JR.get(this, :advertisementsP)
  end


  def jm_getAdConfiguration(this) do
    _ = this
    JR.get(this, :adConfigurationP)
  end


  def jm_isOkayToShowPageAd(this) do
    _ = this
    false
  end


  def jm_setOkayToShowAds(this, p_okayToShowAds) when is_boolean(p_okayToShowAds) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :okayToShowAdsP, p_okayToShowAds)
    end)
  end


  def jm_isOkayToShowAds(this) do
    _ = this
    JR.get(this, :okayToShowAdsP)
  end


  def jm_isEnabled(this) do
    _ = this
    false
  end
end


