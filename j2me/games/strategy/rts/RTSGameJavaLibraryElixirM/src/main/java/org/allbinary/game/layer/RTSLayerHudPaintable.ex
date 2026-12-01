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

  def jsuper(), do: SelectionHudPaintable
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_setRtsLayer), do: RTSLayer
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> RTSLayerHudPaintable.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
        JR.put(this, :weaponProperties, JR.call(StringUtil.jm_getInstance(), :jm_getArrayInstance, []))
        JR.put(this, :rtsLayer, CollidableDestroyableDamageableLayer.jm_getNullInstance())
        
        
        
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, RTSLayerHudPaintable.jstatic_instance()})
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
        JR.put(this, :fontHeight, JR.call(JR.lget(f, :font), :jm_getHeight, []))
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
      f = JR.frame()
      _ = f
        JR.call(this, :jm_setName, [JR.call(JR.call(this, :jm_getRtsLayer, []), :jm_getName, [])])
        JR.lset(f, :partInterface, JR.aget(JR.call(JR.call(this, :jm_getRtsLayer, []), :jm_getPartInterfaceArray, []), 0))
        JR.put(this, :weaponProperties, JR.call(JR.call(JR.lget(f, :partInterface), :jm_getWeaponProperties, []), :jm_toStringArray, []))
        JR.put(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.scall(SelectionHudPaintable, :jm_paint, [this, JR.lget(f, :graphics)])
        JR.lset(f, :size, JR.alength(JR.get(this, :weaponProperties)))
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.call(JR.lget(f, :graphics), :jm_drawString, [JR.aget(JR.get(this, :weaponProperties), JR.lget(f, :index)), JR.get(this, :textX), JR.add(JR.get(this, :y), (JR.int32((JR.int32(JR.lget(f, :index) + 1)) * JR.get(this, :fontHeight)))), 0])
        end)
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


