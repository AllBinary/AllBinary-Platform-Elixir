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
# package org.allbinary.game.layer

defmodule NullRTSLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: NullPathFindingLayer
  def jinterfaces(), do: [RTSPlayerLayerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processInput), do: AllBinaryLayerManager
  def jparam_type(:jm_setCurrentScrollSelectionForm), do: ScrollSelectionForm
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onDestroyed), do: DestroyedEvent
  def jparam_type(:jm_processTick), do: AllBinaryLayerManager
  def jparam_type(:jm_add), do: Sound
  def jparam_type(_), do: nil

def jstatic_NULL_RTS_LAYER(), do: JR.static_get(__MODULE__, :NULL_RTS_LAYER, fn -> NullRTSLayer.jnew() end)
  def jstatic_set_NULL_RTS_LAYER(value), do: JR.static_put(__MODULE__, :NULL_RTS_LAYER, value)

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end

  def jinit(this) do
    NullPathFindingLayer.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_processInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerManager, p_layerManager)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_initInputProcessors(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getGameNotificationHud(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getCurrentScrollSelectionForm(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_setCurrentScrollSelectionForm(this, p_currentScrollSelectionForm) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :currentScrollSelectionForm, p_currentScrollSelectionForm)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getBuildingScrollSelectionForm(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getPlayerGameInput(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :eventObject, p_eventObject)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_onDestroyed(this, p_destroyedEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :destroyedEvent, p_destroyedEvent)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_processTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryLayerManager, p_allBinaryLayerManager)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getCapital(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getRTSFormInput(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, NullRTSFormInputFactory.jm_getInstance()})
    end)
  end


  def jm_add(this, p_sound) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :sound, p_sound)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getPlayerOwnedRTSLayers(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_implmentsArtificialIntelligenceCompositeInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end
end


