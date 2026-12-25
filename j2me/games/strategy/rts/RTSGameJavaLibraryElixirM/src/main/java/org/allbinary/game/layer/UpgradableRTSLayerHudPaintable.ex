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

  def jrc(), do: 1
  def jsuper(), do: SelectionHudPaintable
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_setRtsLayer), do: RTSLayer
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(UpgradableRTSLayerHudPaintable.jnew()) end)
    end)
    nil
  end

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
        JR.rput(this, :PERCENT, "%")
        JR.rput(this, :rtsLayer, CollidableDestroyableDamageableLayer.jm_getNullInstance())
        
        
        
        
        
        
        
        
        JR.rput(this, :percentCompleteArray, JR.call(CharArrayFactory.jm_getInstance(), :jm_getZeroCharArray, []))
        
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    UpgradableRTSLayerHudPaintable.jstatic_instance()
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
      _ = nil
        JR.scall(SelectionHudPaintable, :jm_updateMeasurement, [this, p_graphics])
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :charHeight, JR.call(l_font, :jm_getHeight, []))
        JR.put(this, :charWidth, MyFontProcessor.jm_defaultCharWidth(l_font))
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(SelectionHudPaintable, :jm_update, [this])
        l_commonButtons = CommonButtons.jm_getInstance()
        JR.put(this, :costY, (JR.add(JR.get(this, :y), JR.get(l_commonButtons, :STANDARD_BUTTON_SIZE))))
        JR.put(this, :costY1, ((JR.add(JR.get(this, :y), JR.get(l_commonButtons, :STANDARD_BUTTON_SIZE)) - JR.get(this, :charHeight))))
        JR.put(this, :percentCompleteX2, (JR.add(JR.get(this, :imageX), JR.get(l_commonButtons, :STANDARD_BUTTON_SIZE)) - JR.get(this, :charWidth)))
        l_displayInfoSingleton = DisplayInfoSingleton.jm_getInstance()
        if (JR.call(l_displayInfoSingleton, :jm_getLastWidth, []) > 320) do
            JR.rput(this, :rtsLayerCompositePaintableLateInit, UpgradableWideRTSLayerPaintable.jnew(this))
        else
            JR.rput(this, :rtsLayerCompositePaintableLateInit, RTSLayerCompositePaintable.jnew(this))
        end
    end)
  end


  def jm_updateSelectionInfo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rtsLayer = JR.call(this, :jm_getRtsLayer, [])
        JR.call(JR.get(this, :rtsLayerCompositePaintableLateInit), :jm_update, [l_rtsLayer])
        JR.call(this, :jm_setAnimationInterface, [JR.call(l_rtsLayer, :jm_getVerticleBuildAnimationInterface, [])])
        JR.call(this, :jm_setName, [JR.call(l_rtsLayer, :jm_getName, [])])
    end)
  end


  def jm_updateInfo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rtsLayer = JR.call(this, :jm_getRtsLayer, [])
        JR.put(this, :percentComplete, JR.call(l_rtsLayer, :jm_getPercentComplete, []))
        if (JR.get(this, :percentComplete) < 10) do
            JR.put(this, :percentCompleteX, 32)
        else
            if (JR.get(this, :percentComplete) < 100) do
            JR.put(this, :percentCompleteX, 24)
        else
            JR.put(this, :percentCompleteX, 16)
        end
        end
        JR.rput(this, :percentCompleteArray, JR.call(JR.call(this, :jm_getPrimitiveLongUtil, []), :jm_getCharArray, [JR.get(this, :percentComplete)]))
        JR.put(this, :currentTotalDigits, JR.call(JR.call(this, :jm_getPrimitiveLongUtil, []), :jm_getCurrentTotalDigits, []))
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(SelectionHudPaintable, :jm_paint, [this, p_graphics])
        JR.call(JR.get(this, :rtsLayerCompositePaintableLateInit), :jm_paint, [p_graphics])
        JR.call(p_graphics, :jm_drawChars, [JR.get(this, :percentCompleteArray), 0, JR.get(this, :currentTotalDigits), JR.add(JR.get(this, :imageX), JR.get(this, :percentCompleteX)), JR.get(this, :costY), 0])
        JR.call(p_graphics, :jm_drawString, [JR.get(this, :PERCENT), JR.get(this, :percentCompleteX2), JR.get(this, :costY), 0])
        JR.call(JR.call(this, :jm_getAnimationInterface, []), :jm_paintXY, [p_graphics, JR.get(this, :imageX), JR.get(this, :y)])
    end)
  end


  def jm_setRtsLayer(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :rtsLayer, p_rtsLayer)
    end)
  end


  def jm_getRtsLayer(this) do
    _ = this
    JR.get(this, :rtsLayer)
  end
end


