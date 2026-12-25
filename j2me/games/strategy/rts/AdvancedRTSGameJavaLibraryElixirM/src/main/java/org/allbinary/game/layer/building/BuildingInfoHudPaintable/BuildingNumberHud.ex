# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.building.BuildingInfoHudPaintable

defmodule BuildingNumberHud do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: NumberStringHud
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :baseTextX, 0)
    JR.put(this, :baseY, 0)
    JR.put(this, :row, 0)
    JR.put(this, :prefixLength, 0)
    JR.put(this, :positionBeforeMeasurement, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_label, p_maximum, p_basicHudFactory, p_basicColor, p_baseTextX, p_baseY, p_row, p_prefixLength, p_positionBeforeMeasurement) when (is_binary(p_label) or is_nil(p_label)) and is_integer(p_maximum) and is_integer(p_baseTextX) and is_integer(p_baseY) and is_integer(p_row) and is_integer(p_prefixLength) and is_boolean(p_positionBeforeMeasurement) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_label, p_maximum, p_basicHudFactory, p_basicColor, p_baseTextX, p_baseY, p_row, p_prefixLength, p_positionBeforeMeasurement)
    this
  end

  def jinit(this, p_label, p_maximum, p_basicHudFactory, p_basicColor, p_baseTextX, p_baseY, p_row, p_prefixLength, p_positionBeforeMeasurement) when (is_binary(p_label) or is_nil(p_label)) and is_integer(p_maximum) and is_integer(p_baseTextX) and is_integer(p_baseY) and is_integer(p_row) and is_integer(p_prefixLength) and is_boolean(p_positionBeforeMeasurement) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        NumberStringHud.jinit(this, p_label, p_maximum, JR.get(p_basicHudFactory, :ABSOLUTE), JR.get(p_basicHudFactory, :HORIZONTAL), 0, p_basicColor)
        BuildingNumberHud.jinitfields(this)
        JR.put(this, :baseTextX, p_baseTextX)
        JR.put(this, :baseY, p_baseY)
        JR.put(this, :row, p_row)
        JR.put(this, :prefixLength, p_prefixLength)
        JR.put(this, :positionBeforeMeasurement, p_positionBeforeMeasurement)
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.get(this, :positionBeforeMeasurement) do
            JR.scall(NumberStringHud, :jm_updateMeasurement, [this, p_graphics])
        end
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.rput(this, :updateMaxWidth, JR.int32(JR.get(this, :baseTextX) + JR.int32(JR.get(this, :prefixLength) * JR.call(l_font, :jm_getHeight, []))))
        JR.rput(this, :updateMaxHeight, JR.int32(JR.get(this, :baseY) + JR.int32(JR.get(this, :row) * JR.call(l_font, :jm_getHeight, []))))
        if JR.get(this, :positionBeforeMeasurement) do
            JR.scall(NumberStringHud, :jm_updateMeasurement, [this, p_graphics])
        end
    end)
  end
end


