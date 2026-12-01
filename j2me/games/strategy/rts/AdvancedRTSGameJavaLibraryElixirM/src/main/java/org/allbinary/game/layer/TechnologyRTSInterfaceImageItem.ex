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
# package org.allbinary.game.layer

defmodule TechnologyRTSInterfaceImageItem do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: ABCustomImageItem
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :rtsInterface, nil)
    JR.put(this, :primitiveLongUtil, nil)
    JR.put(this, :LEVEL, nil)
    JR.put(this, :COST, nil)
    JR.put(this, :DOLLAR, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :costString, nil)
    JR.put(this, :costLength, 0)
    JR.put(this, :levelString, nil)
    JR.put(this, :levelLength, 0)
    JR.put(this, :adjustedCostLabelY, 0)
    JR.put(this, :adjustedCostX, 0)
    JR.put(this, :adjustedCostY, 0)
    JR.put(this, :adjustedLevelX, 0)
    JR.put(this, :adjustedLevelY, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.put(this, :primitiveLongUtil, PrimitiveLongUtil.jm_createPowerOfTen(10000))
        JR.put(this, :LEVEL, "Level")
        JR.put(this, :COST, "Cost")
        JR.put(this, :DOLLAR, "$")
        JR.put(this, :myFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.put(this, :costString, JR.call(CharArrayFactory.jm_getInstance(), :jm_getZeroCharArray, []))
        
        JR.put(this, :levelString, JR.call(CharArrayFactory.jm_getInstance(), :jm_getZeroCharArray, []))
        
        
        
        
        
        
    nil
  end


  def jnew(p_label, p_img, p_layout, p_altText, p_basicColor, p_rtsInterface) when (is_binary(p_label) or is_nil(p_label)) and is_integer(p_layout) and (is_binary(p_altText) or is_nil(p_altText)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_label, p_img, p_layout, p_altText, p_basicColor, p_rtsInterface)
    this
  end

  def jinit(this, p_label, p_img, p_layout, p_altText, p_basicColor, p_rtsInterface) when (is_binary(p_label) or is_nil(p_label)) and is_integer(p_layout) and (is_binary(p_altText) or is_nil(p_altText)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :label, p_label)
      JR.lset(f, :img, p_img)
      JR.lset(f, :layout, p_layout)
      JR.lset(f, :altText, p_altText)
      JR.lset(f, :basicColor, p_basicColor)
      JR.lset(f, :rtsInterface, p_rtsInterface)
        ABCustomImageItem.jinit(this, JR.lget(f, :label), JR.lget(f, :img), JR.lget(f, :layout), JR.lget(f, :altText), JR.lget(f, :basicColor), 0)
        TechnologyRTSInterfaceImageItem.jinitfields(this)
        JR.put(this, :rtsInterface, JR.lget(f, :rtsInterface))
        JR.call(this, :jm_update, [])
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.lset(f, :font, JR.call(JR.lget(f, :graphics), :jm_getFont, []))
        JR.lset(f, :fontHeight, JR.call(JR.lget(f, :font), :jm_getHeight, []))
        JR.lset(f, :imageHeight, 0)
        JR.lset(f, :image, JR.call(this, :jm_getImage, []))
        if (JR.lget(f, :image) != NullImage.jstatic_NULL_IMAGE()) do
            JR.lset(f, :imageHeight, JR.call(JR.lget(f, :image), :jm_getHeight, []))
        end
        JR.put(this, :adjustedCostLabelY, (JR.add(-JR.get(this, :yOffset), JR.lget(f, :imageHeight)) - (JR.int32(3 * JR.lget(f, :fontHeight)))))
        JR.put(this, :adjustedCostY, (JR.add(-JR.get(this, :yOffset), JR.lget(f, :imageHeight)) - (JR.int32(2 * JR.lget(f, :fontHeight)))))
        JR.put(this, :adjustedCostX, JR.int32(2 + (JR.int32(byte_size(JR.get(this, :DOLLAR)) * (JR.int32(JR.lget(f, :fontHeight) - 1))))))
        JR.put(this, :adjustedLevelY, (JR.add(-JR.get(this, :yOffset), JR.lget(f, :imageHeight)) - JR.lget(f, :fontHeight)))
        JR.put(this, :adjustedLevelX, JR.int32(2 + (JR.int32(byte_size(JR.get(this, :LEVEL)) * (JR.int32(JR.lget(f, :fontHeight) - 1))))))
        JR.put(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_getRtsInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :rtsInterface)})
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.put(this, :costString, JR.call(JR.get(this, :primitiveLongUtil), :jm_getCharArray, [JR.call(JR.call(this, :jm_getRtsInterface, []), :jm_getUpgradeCost, [])]))
        JR.put(this, :levelString, JR.call(JR.get(this, :primitiveLongUtil), :jm_getCharArray, [JR.call(JR.call(this, :jm_getRtsInterface, []), :jm_getLevel, [])]))
    end)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [JR.lget(f, :graphics)])
        JR.scall(ABCustomImageItem, :jm_paintXY, [this, JR.lget(f, :graphics), JR.lget(f, :x), JR.lget(f, :y)])
        JR.lset(f, :xa, JR.int32(JR.lget(f, :x) + 2))
        JR.call(JR.lget(f, :graphics), :jm_drawString, [JR.get(this, :COST), JR.lget(f, :xa), JR.int32(JR.lget(f, :y) + JR.get(this, :adjustedCostLabelY)), 0])
        JR.call(JR.lget(f, :graphics), :jm_drawString, [JR.get(this, :DOLLAR), JR.lget(f, :xa), JR.int32(JR.lget(f, :y) + JR.get(this, :adjustedCostY)), 0])
        JR.call(JR.lget(f, :graphics), :jm_drawChars, [JR.get(this, :costString), 0, JR.get(this, :costLength), JR.int32(JR.lget(f, :x) + JR.get(this, :adjustedCostX)), JR.int32(JR.lget(f, :y) + JR.get(this, :adjustedCostY)), 0])
        JR.call(JR.lget(f, :graphics), :jm_drawString, [JR.get(this, :LEVEL), JR.lget(f, :xa), JR.int32(JR.lget(f, :y) + JR.get(this, :adjustedLevelY)), 0])
        JR.call(JR.lget(f, :graphics), :jm_drawChars, [JR.get(this, :levelString), 0, JR.get(this, :levelLength), JR.int32(JR.lget(f, :x) + JR.get(this, :adjustedLevelX)), JR.int32(JR.lget(f, :y) + JR.get(this, :adjustedLevelY)), 0])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(ABCustomImageItem, :jm_paintXY, [this, a1, a2, a3])
end


