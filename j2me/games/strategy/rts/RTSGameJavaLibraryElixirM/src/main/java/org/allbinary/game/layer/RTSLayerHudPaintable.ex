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

defmodule RTSLayerHudPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: SelectionHudPaintable
  def jinterfaces(), do: [UpdateMyFontInterface]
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(RTSLayerHudPaintable.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :weaponProperties, nil)
    JR.put(this, :rtsLayer, nil)
    JR.put(this, :costY, 0)
    JR.put(this, :costY1, 0)
    JR.put(this, :fontHeight, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :weaponProperties, JR.call(StringUtil.jm_getInstance(), :jm_getArrayInstance, []))
        JR.rput(this, :rtsLayer, CollidableDestroyableDamageableLayer.jm_getNullInstance())
        
        
        
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    RTSLayerHudPaintable.jstatic_instance()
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
        JR.put(this, :fontHeight, JR.call(l_font, :jm_getHeight, []))
        JR.put(this, :costY1, (JR.add(JR.get(this, :y), (JR.int32((JR.int32(JR.alength(JR.get(this, :weaponProperties)) + 1)) * JR.get(this, :fontHeight))))))
        if !AndroidUtil.jm_isAndroid() do
            JR.put(this, :costY, JR.get(this, :costY1))
        else
            JR.put(this, :costY, (JR.add(JR.get(this, :y), (JR.int32((JR.int32(JR.alength(JR.get(this, :weaponProperties)) + 2)) * JR.get(this, :fontHeight))))))
        end
    end)
  end


  def jm_updateSelectionInfo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setName, [JR.call(__MODULE__.jm_getRtsLayer(this), :jm_getName, [])])
        l_partInterface = JR.aget(JR.call(__MODULE__.jm_getRtsLayer(this), :jm_getPartInterfaceArray, []), 0)
        JR.rput(this, :weaponProperties, JR.call(JR.call(l_partInterface, :jm_getWeaponProperties, []), :jm_toStringArray, []))
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(SelectionHudPaintable, :jm_paint, [this, p_graphics])
        l_size = JR.alength(JR.get(this, :weaponProperties))
        (jloop_n77441 = fn jloop_n77441, l_index ->
          if (l_index < l_size) do
            JR.call(p_graphics, :jm_drawString, [JR.aget(JR.get(this, :weaponProperties), l_index), JR.get(this, :textX), JR.add(JR.get(this, :y), (JR.int32((JR.int32(l_index + 1)) * JR.get(this, :fontHeight)))), 0])
            jloop_n77441.(jloop_n77441, JR.int32(l_index + 1))
          end
        end
        jloop_n77441.(jloop_n77441, 0))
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


