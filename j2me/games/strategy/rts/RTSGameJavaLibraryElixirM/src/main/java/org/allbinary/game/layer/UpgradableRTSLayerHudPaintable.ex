# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

defmodule UpgradableRTSLayerHudPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: SelectionHudPaintable
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_setRtsLayer), do: RTSLayer
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> UpgradableRTSLayerHudPaintable.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :PERCENT, nil)
    JR.put(this, :rtsLayer, nil)
    JR.put(this, :costY, 0)
    JR.put(this, :costY1, 0)
    JR.put(this, :percentCompleteX2, 0)
    JR.put(this, :rtsLayerCompositePaintableLateInit, nil)
    JR.put(this, :charHeight, 0)
    JR.put(this, :charWidth, 0)
    JR.put(this, :percentComplete, 0)
    JR.put(this, :percentCompleteX, 0)
    JR.put(this, :percentCompleteArray, nil)
    JR.put(this, :currentTotalDigits, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :PERCENT, "%")
        JR.put(this, :rtsLayer, CollidableDestroyableDamageableLayer.jm_getNullInstance())
        
        
        
        
        
        
        
        
        JR.put(this, :percentCompleteArray, JR.call(CharArrayFactory.jm_getInstance(), :jm_getZeroCharArray, []))
        
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, UpgradableRTSLayerHudPaintable.jstatic_instance()})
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
      SelectionHudPaintable.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.scall(SelectionHudPaintable, :jm_updateMeasurement, [this, JR.lget(f, :graphics)])
        JR.lset(f, :font, JR.call(JR.lget(f, :graphics), :jm_getFont, []))
        JR.put(this, :charHeight, JR.call(JR.lget(f, :font), :jm_getHeight, []))
        JR.put(this, :charWidth, MyFontProcessor.jm_defaultCharWidth(JR.lget(f, :font)))
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(SelectionHudPaintable, :jm_update, [this])
        JR.lset(f, :commonButtons, CommonButtons.jm_getInstance())
        JR.put(this, :costY, (JR.add(JR.get(this, :y), JR.get(JR.lget(f, :commonButtons), :STANDARD_BUTTON_SIZE))))
        JR.put(this, :costY1, ((JR.add(JR.get(this, :y), JR.get(JR.lget(f, :commonButtons), :STANDARD_BUTTON_SIZE)) - JR.get(this, :charHeight))))
        JR.put(this, :percentCompleteX2, (JR.add(JR.get(this, :imageX), JR.get(JR.lget(f, :commonButtons), :STANDARD_BUTTON_SIZE)) - JR.get(this, :charWidth)))
        JR.lset(f, :displayInfoSingleton, DisplayInfoSingleton.jm_getInstance())
        if (JR.call(JR.lget(f, :displayInfoSingleton), :jm_getLastWidth, []) > 320) do
            JR.put(this, :rtsLayerCompositePaintableLateInit, UpgradableWideRTSLayerPaintable.jnew(this))
        else
            JR.put(this, :rtsLayerCompositePaintableLateInit, RTSLayerCompositePaintable.jnew(this))
        end
    end)
  end


  def jm_updateSelectionInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :rtsLayer, JR.call(this, :jm_getRtsLayer, []))
        JR.call(JR.get(this, :rtsLayerCompositePaintableLateInit), :jm_update, [JR.lget(f, :rtsLayer)])
        JR.call(this, :jm_setAnimationInterface, [JR.call(JR.lget(f, :rtsLayer), :jm_getVerticleBuildAnimationInterface, [])])
        JR.call(this, :jm_setName, [JR.call(JR.lget(f, :rtsLayer), :jm_getName, [])])
    end)
  end


  def jm_updateInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :rtsLayer, JR.call(this, :jm_getRtsLayer, []))
        JR.put(this, :percentComplete, JR.call(JR.lget(f, :rtsLayer), :jm_getPercentComplete, []))
        if (JR.get(this, :percentComplete) < 10) do
            JR.put(this, :percentCompleteX, 32)
        else
            if (JR.get(this, :percentComplete) < 100) do
            JR.put(this, :percentCompleteX, 24)
        else
            JR.put(this, :percentCompleteX, 16)
        end
        end
        JR.put(this, :percentCompleteArray, JR.call(JR.call(this, :jm_getPrimitiveLongUtil, []), :jm_getCharArray, [JR.get(this, :percentComplete)]))
        JR.put(this, :currentTotalDigits, JR.call(JR.call(this, :jm_getPrimitiveLongUtil, []), :jm_getCurrentTotalDigits, []))
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.scall(SelectionHudPaintable, :jm_paint, [this, JR.lget(f, :graphics)])
        JR.call(JR.get(this, :rtsLayerCompositePaintableLateInit), :jm_paint, [JR.lget(f, :graphics)])
        JR.call(JR.lget(f, :graphics), :jm_drawChars, [JR.get(this, :percentCompleteArray), 0, JR.get(this, :currentTotalDigits), JR.add(JR.get(this, :imageX), JR.get(this, :percentCompleteX)), JR.get(this, :costY), 0])
        JR.call(JR.lget(f, :graphics), :jm_drawString, [JR.get(this, :PERCENT), JR.get(this, :percentCompleteX2), JR.get(this, :costY), 0])
        JR.call(JR.call(this, :jm_getAnimationInterface, []), :jm_paintXY, [JR.lget(f, :graphics), JR.get(this, :imageX), JR.get(this, :y)])
    end)
  end


  def jm_setRtsLayer(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
        JR.put(this, :rtsLayer, JR.lget(f, :rtsLayer))
    end)
  end


  def jm_getRtsLayer(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :rtsLayer)})
    end)
  end
end


