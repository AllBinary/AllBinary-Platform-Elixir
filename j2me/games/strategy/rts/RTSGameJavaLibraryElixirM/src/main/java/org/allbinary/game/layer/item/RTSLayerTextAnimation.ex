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
# package org.allbinary.game.layer.item

defmodule RTSLayerTextAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: Animation
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :image, nil)
    JR.put(this, :text, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :fontHeight, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.put(this, :myFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.put(this, :fontHeight, 0)
    nil
  end


  def jnew(p_text, p_image) when (is_binary(p_text) or is_nil(p_text)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_text, p_image)
    this
  end

  def jinit(this, p_text, p_image) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :text, p_text)
      JR.lset(f, :image, p_image)
      Animation.jinit(this)
      jinitfields(this)
        JR.put(this, :text, JR.lget(f, :text))
        JR.put(this, :image, JR.lget(f, :image))
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.lset(f, :font, JR.call(JR.lget(f, :graphics), :jm_getFont, []))
        JR.put(this, :fontHeight, JR.call(JR.lget(f, :font), :jm_getHeight, []))
        JR.put(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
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
        JR.scall(Animation, :jm_paintXY, [this, JR.lget(f, :graphics), JR.lget(f, :x), JR.lget(f, :y)])
        JR.lset(f, :adjustedCostY, (JR.call(JR.get(this, :image), :jm_getHeight, []) - JR.get(this, :fontHeight)))
        JR.call(JR.lget(f, :graphics), :jm_drawString, [JR.get(this, :text), JR.lget(f, :x), JR.int32(JR.lget(f, :y) + JR.lget(f, :adjustedCostY)), 0])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(Animation, :jm_paintXY, [this, a1, a2, a3])
end


