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

defmodule SelectionHudPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: InitUpdatePaintable
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_setAnimationInterface), do: Animation
  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :y, 0)
    JR.put(this, :primitiveLongUtil, nil)
    JR.put(this, :updateMyFontProcessor, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :x, 0)
    JR.put(this, :textX, 0)
    JR.put(this, :imageX, 0)
    JR.put(this, :basicColor, nil)
    JR.put(this, :color, 0)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :name, nil)
    JR.put(this, :animationInterface, nil)
    JR.put(this, :backgroundColor, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :y, JR.int32(JR.get(CommonButtons.jm_getInstance(), :STANDARD_BUTTON_SIZE) + 17))
        
        JR.rput(this, :updateMyFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
        
        
        
        JR.rput(this, :basicColor, JR.get(BasicColorFactory.jm_getInstance(), :BLACK))
        
        
        
        JR.rput(this, :name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :animationInterface, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
        JR.put(this, :backgroundColor, JR.call(JR.get(BasicColorFactory.jm_getInstance(), :GREY), :jm_intValue, []))
    nil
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
      InitUpdatePaintable.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_update, [])
        JR.rput(this, :primitiveLongUtil, PrimitiveLongUtil.jm_createPowerOfTen(10000))
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonButtons = CommonButtons.jm_getInstance()
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.call(this, :jm_setHeight, [JR.add(JR.get(l_commonButtons, :STANDARD_BUTTON_SIZE), JR.call(l_font, :jm_getHeight, []))])
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonButtons = CommonButtons.jm_getInstance()
        l_touchButtonLocationHelper = TouchButtonLocationHelper.jnew()
        l_displayInfoSingleton = DisplayInfoSingleton.jm_getInstance()
        JR.put(this, :x, JR.int32(JR.get(l_commonButtons, :STANDARD_BUTTON_SIZE) + JR.call(l_touchButtonLocationHelper, :jm_getColumnsRemainderHalf, [])))
        JR.put(this, :textX, JR.int32(JR.call(this, :jm_getX, []) + 4))
        JR.put(this, :width, JR.int32(JR.call(l_displayInfoSingleton, :jm_getLastWidth, []) - JR.int32(JR.call(this, :jm_getX, []) * 2)))
        JR.put(this, :imageX, JR.int32(JR.int32(JR.call(this, :jm_getWidth, []) + JR.call(l_touchButtonLocationHelper, :jm_getColumnsRemainderHalf, [])) - 10))
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
    end)
  end


  def jm_updateSelectionInfo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_updateInfo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getPrimitiveLongUtil(this) do
    _ = this
    JR.get(this, :primitiveLongUtil)
  end


  def jm_setAnimationInterface(this, p_animationInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :animationInterface, p_animationInterface)
    end)
  end


  def jm_getAnimationInterface(this) do
    _ = this
    JR.get(this, :animationInterface)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_name)
    end)
  end

  def jm_setName(this, a1), do: JR.scall(InitUpdatePaintable, :jm_setName, [this, a1])


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_setBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :basicColor, p_basicColor)
        JR.call(this, :jm_setColor, [JR.call(p_basicColor, :jm_intValue, [])])
    end)
  end


  def jm_getBasicColorP(this) do
    _ = this
    JR.get(this, :basicColor)
  end


  def jm_setColor(this, p_color) when is_integer(p_color) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :color, p_color)
    end)
  end

  def jm_setColor(this, a1), do: JR.scall(InitUpdatePaintable, :jm_setColor, [this, a1])


  def jm_getColor(this) do
    _ = this
    JR.get(this, :color)
  end


  def jm_getWidth(this) do
    _ = this
    JR.get(this, :width)
  end


  def jm_setHeight(this, p_height) when is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :height, p_height)
    end)
  end

  def jm_setHeight(this, a1), do: JR.scall(InitUpdatePaintable, :jm_setHeight, [this, a1])


  def jm_getHeight(this) do
    _ = this
    JR.get(this, :height)
  end


  def jm_getX(this) do
    _ = this
    JR.get(this, :x)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        JR.call(p_graphics, :jm_setColor, [JR.get(this, :backgroundColor)])
        JR.call(p_graphics, :jm_drawRect, [JR.call(this, :jm_getX, []), JR.get(this, :y), JR.call(this, :jm_getWidth, []), JR.call(this, :jm_getHeight, [])])
        JR.call(p_graphics, :jm_setColor, [JR.call(this, :jm_getColor, [])])
        JR.call(p_graphics, :jm_drawString, [JR.call(this, :jm_getName, []), JR.get(this, :textX), JR.get(this, :y), 0])
    end)
  end
end


