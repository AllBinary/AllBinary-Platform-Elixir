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
# package org.allbinary.game.part

defmodule CountedLayersHudPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [PaintableInterface, UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(_), do: nil

def jstatic_XXStringWidth(), do: JR.static_get(__MODULE__, :XXStringWidth, fn -> 0 end)
  def jstatic_set_XXStringWidth(value), do: JR.static_put(__MODULE__, :XXStringWidth, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :displayInfoSingleton, nil)
    JR.put(this, :partInterfaceArray, nil)
    JR.put(this, :countedTotalStringColor, 0)
    JR.put(this, :countedPartsBorder, 0)
    JR.put(this, :startIndex, 0)
    JR.put(this, :dropSize, 0)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :height, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :displayInfoSingleton, DisplayInfoSingleton.jm_getInstance())
        
        
        
        
        
        JR.rput(this, :myFontProcessor, UpdateMyFontProcessor.jnew(this))
        
    nil
  end


  def jnew(p_partInterfaceArray, p_dropSize, p_startIndex, p_countedTotalStringColor, p_countedPartsBorder) when is_integer(p_dropSize) and is_integer(p_startIndex) and is_integer(p_countedTotalStringColor) and is_integer(p_countedPartsBorder) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_partInterfaceArray, p_dropSize, p_startIndex, p_countedTotalStringColor, p_countedPartsBorder)
    this
  end

  def jinit(this, p_partInterfaceArray, p_dropSize, p_startIndex, p_countedTotalStringColor, p_countedPartsBorder) when is_integer(p_dropSize) and is_integer(p_startIndex) and is_integer(p_countedTotalStringColor) and is_integer(p_countedPartsBorder) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :partInterfaceArray, p_partInterfaceArray)
        JR.put(this, :startIndex, p_startIndex)
        JR.put(this, :countedTotalStringColor, p_countedTotalStringColor)
        JR.put(this, :countedPartsBorder, p_countedPartsBorder)
        JR.put(this, :dropSize, p_dropSize)
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :height, JR.call(l_font, :jm_getHeight, []))
        if (JR.get(this, :dropSize) > JR.call(l_font, :jm_getHeight, [])) do
            JR.put(this, :height, JR.get(this, :dropSize))
        end
        if (CountedLayersHudPaintable.jstatic_XXStringWidth() == 0) do
            l_XXString = "XX"
            CountedLayersHudPaintable.jstatic_set_XXStringWidth(JR.call(l_font, :jm_stringWidth, [l_XXString]))
        end
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        l_lastWidth = JR.call(JR.get(this, :displayInfoSingleton), :jm_getLastWidth, [])
        l_widthEdge = JR.int32(l_lastWidth - JR.get(this, :dropSize))
        l_size = JR.alength(JR.get(this, :partInterfaceArray))
        JR.lset(f, :count, 0)
        JR.lset(f, :y, 0)
        JR.lset(f, :countedLayerInterfaceFactory, nil)
        JR.lset(f, :pickedUpLayerInterfaceFactoryInterface, nil)
        JR.lset(f, :layerInterface, nil)
        JR.lset(f, :charArray, nil)
        (jloop_n72330 = fn jloop_n72330, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :countedLayerInterfaceFactory, JR.aget(JR.get(this, :partInterfaceArray), l_index))
            if (JR.call(JR.lget(f, :countedLayerInterfaceFactory), :jm_getTotal, []) > 0) do
                JR.lset(f, :pickedUpLayerInterfaceFactoryInterface, JR.call(JR.lget(f, :countedLayerInterfaceFactory), :jm_getCountedPickedUpLayerInterfaceFactory, []))
                JR.lset(f, :layerInterface, JR.call(JR.lget(f, :pickedUpLayerInterfaceFactoryInterface), :jm_getIconLayer, []))
                JR.lset(f, :y, JR.int32(40 + (JR.int32(JR.lget(f, :count) * JR.get(this, :height)))))
                JR.call(JR.lget(f, :layerInterface), :jm_setPosition, [l_widthEdge, JR.lget(f, :y), JR.call(JR.lget(f, :layerInterface), :jm_getZP, [])])
                JR.call(JR.lget(f, :layerInterface), :jm_paint, [p_graphics])
                JR.call(p_graphics, :jm_setColor, [JR.get(this, :countedTotalStringColor)])
                JR.call(JR.lget(f, :countedLayerInterfaceFactory), :jm_paint, [p_graphics])
                JR.lset(f, :charArray, JR.call(JR.lget(f, :countedLayerInterfaceFactory), :jm_getTotalString, []))
                JR.call(p_graphics, :jm_drawChars, [JR.lget(f, :charArray), 0, JR.alength(JR.lget(f, :charArray)), JR.int32(l_widthEdge - JR.call(JR.lget(f, :countedLayerInterfaceFactory), :jm_getXOffset, [])), JR.lget(f, :y), 0])
                JR.lpostinc(f, :count, 1, :int32)
            end
            jloop_n72330.(jloop_n72330, JR.int32(l_index + 1))
          end
        end
        jloop_n72330.(jloop_n72330, JR.get(this, :startIndex)))
        if (JR.lget(f, :count) > 0) do
            JR.call(p_graphics, :jm_setColor, [JR.get(this, :countedPartsBorder)])
            JR.call(p_graphics, :jm_drawRect, [JR.int32(l_lastWidth - (JR.int32(CountedLayersHudPaintable.jstatic_XXStringWidth() + JR.get(this, :dropSize)))), 40, JR.int32(CountedLayersHudPaintable.jstatic_XXStringWidth() + JR.get(this, :dropSize)), JR.int32((JR.int32(JR.lget(f, :count) * JR.get(this, :height))) + 3)])
        end
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


