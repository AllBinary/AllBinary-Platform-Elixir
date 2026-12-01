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
        JR.put(this, :y, JR.add(JR.get(CommonButtons.jm_getInstance(), :STANDARD_BUTTON_SIZE), 17))
        
        JR.put(this, :updateMyFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.put(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
        
        
        
        JR.put(this, :basicColor, JR.get(BasicColorFactory.jm_getInstance(), :BLACK))
        
        
        
        JR.put(this, :name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.put(this, :animationInterface, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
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
        JR.put(this, :primitiveLongUtil, PrimitiveLongUtil.jm_createPowerOfTen(10000))
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.lset(f, :commonButtons, CommonButtons.jm_getInstance())
        JR.lset(f, :font, JR.call(JR.lget(f, :graphics), :jm_getFont, []))
        JR.call(this, :jm_setHeight, [JR.add(JR.get(JR.lget(f, :commonButtons), :STANDARD_BUTTON_SIZE), JR.call(JR.lget(f, :font), :jm_getHeight, []))])
        JR.put(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :commonButtons, CommonButtons.jm_getInstance())
        JR.lset(f, :touchButtonLocationHelper, TouchButtonLocationHelper.jnew())
        JR.lset(f, :displayInfoSingleton, DisplayInfoSingleton.jm_getInstance())
        JR.put(this, :x, JR.add(JR.get(JR.lget(f, :commonButtons), :STANDARD_BUTTON_SIZE), JR.call(JR.lget(f, :touchButtonLocationHelper), :jm_getColumnsRemainderHalf, [])))
        JR.put(this, :textX, JR.int32(JR.call(this, :jm_getX, []) + 4))
        JR.put(this, :width, (JR.call(JR.lget(f, :displayInfoSingleton), :jm_getLastWidth, []) - JR.int32(JR.call(this, :jm_getX, []) * 2)))
        JR.put(this, :imageX, (JR.add(JR.call(this, :jm_getWidth, []), JR.call(JR.lget(f, :touchButtonLocationHelper), :jm_getColumnsRemainderHalf, [])) - 10))
        JR.put(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
    end)
  end


  def jm_updateSelectionInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_updateInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_getPrimitiveLongUtil(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :primitiveLongUtil)})
    end)
  end


  def jm_setAnimationInterface(this, p_animationInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :animationInterface, p_animationInterface)
        JR.put(this, :animationInterface, JR.lget(f, :animationInterface))
    end)
  end


  def jm_getAnimationInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :animationInterface)})
    end)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :name, p_name)
        JR.put(this, :name, JR.lget(f, :name))
    end)
  end

  def jm_setName(this, a1), do: JR.scall(InitUpdatePaintable, :jm_setName, [this, a1])


  def jm_getName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :name)})
    end)
  end


  def jm_setBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :basicColor, p_basicColor)
        JR.put(this, :basicColor, JR.lget(f, :basicColor))
        JR.call(this, :jm_setColor, [JR.call(JR.lget(f, :basicColor), :jm_intValue, [])])
    end)
  end


  def jm_getBasicColorP(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :basicColor)})
    end)
  end


  def jm_setColor(this, p_color) when is_integer(p_color) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :color, p_color)
        JR.put(this, :color, JR.lget(f, :color))
    end)
  end

  def jm_setColor(this, a1), do: JR.scall(InitUpdatePaintable, :jm_setColor, [this, a1])


  def jm_getColor(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :color)})
    end)
  end


  def jm_getWidth(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :width)})
    end)
  end


  def jm_setHeight(this, p_height) when is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :height, p_height)
        JR.put(this, :height, JR.lget(f, :height))
    end)
  end

  def jm_setHeight(this, a1), do: JR.scall(InitUpdatePaintable, :jm_setHeight, [this, a1])


  def jm_getHeight(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :height)})
    end)
  end


  def jm_getX(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :x)})
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [JR.lget(f, :graphics)])
        JR.call(JR.lget(f, :graphics), :jm_setColor, [JR.get(this, :backgroundColor)])
        JR.call(JR.lget(f, :graphics), :jm_drawRect, [JR.call(this, :jm_getX, []), JR.get(this, :y), JR.call(this, :jm_getWidth, []), JR.call(this, :jm_getHeight, [])])
        JR.call(JR.lget(f, :graphics), :jm_setColor, [JR.call(this, :jm_getColor, [])])
        JR.call(JR.lget(f, :graphics), :jm_drawString, [JR.call(this, :jm_getName, []), JR.get(this, :textX), JR.get(this, :y), 0])
    end)
  end
end


