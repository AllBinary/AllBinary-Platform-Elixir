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
# package org.allbinary.game.displayable.canvas

defmodule BasicPopupMenuPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Paintable
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_init), do: GameRectangle
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil

def jstatic_NAME(), do: "MENU"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :basicSetColorUtil, nil)
    JR.put(this, :drawStringUtil, nil)
    JR.put(this, :label, nil)
    JR.put(this, :foregroundBasicColor, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :rectangle, nil)
    JR.put(this, :BORDER, 0)
    JR.put(this, :heightOffset, 0)
    JR.put(this, :offset, 0)
    JR.put(this, :animationInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :basicSetColorUtil, BasicColorSetUtil.jm_getInstance())
        JR.rput(this, :drawStringUtil, DrawVerticalStringUtil.jm_getInstance())
        
        
        JR.rput(this, :myFontProcessor, UpdateMyFontProcessor.jnew(this))
        
        
        
        
        
    nil
  end


  def jnew(p_rectangle, p_backgroundBasicColor, p_foregroundBasicColor) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_rectangle, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_rectangle, p_backgroundBasicColor, p_foregroundBasicColor) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Paintable.jinit(this)
      jinitfields(this)
        JR.rput(this, :foregroundBasicColor, p_foregroundBasicColor)
        JR.rput(this, :label, BasicPopupMenuPaintable.jstatic_NAME())
        JR.rput(this, :rectangle, p_rectangle)
        if (J2MEUtil.jm_isJ2ME() || J2MEUtil.jm_isHTML()) do
            JR.rput(this, :animationInterface, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
        else
            JR.rput(this, :animationInterface, RectangleFilledAnimation.jnew(JR.call(JR.get(this, :rectangle), :jm_getWidth, []), JR.call(JR.get(this, :rectangle), :jm_getHeight, []), JR.get(BasicColorFactory.jm_getInstance(), :TRANSPARENT_GREY)))
        end
        JR.call(this, :jm_init, [p_rectangle])
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_font = JR.call(p_graphics, :jm_getFont, [])
        l_features = Features.jm_getInstance()
        l_isOpenGL = JR.call(l_features, :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)])
        JR.call(JR.get(this, :drawStringUtil), :jm_updateMeasurement, [p_graphics, JR.get(this, :label)])
        JR.lset(f, :BORDER, 0)
        if ((J2MEUtil.jm_isHTML() || l_isOpenGL) || JR.call(MyFontProcessor.jm_getInstance(), :jm_isFontLoaded, [])) do
            JR.lset(f, :BORDER, div(MyFontProcessor.jm_defaultCharWidth(l_font), 2))
        else
            if ((AndroidUtil.jm_isAndroid() || J2MEUtil.jm_isJ2SE()) || SWTUtil.jstatic_isSWT()) do
            JR.lset(f, :BORDER, MyFontProcessor.jm_defaultCharWidth(l_font))
        else
            JR.lset(f, :BORDER, JR.int32(MyFontProcessor.jm_defaultCharWidth(l_font) * 2))
        end
        end
        JR.put(this, :BORDER, JR.lget(f, :BORDER))
        JR.put(this, :heightOffset, JR.int32(JR.call(JR.get(this, :rectangle), :jm_getHeight, []) - (JR.int32(JR.call(l_font, :jm_getHeight, []) * JR.call(BasicPopupMenuPaintable.jstatic_NAME(), :jm_length, [])))))
        if JR.call(OpenGLFeatureUtil.jm_getInstance(), :jm_isAnyThreed, []) do
            JR.put(this, :heightOffset, JR.int32(JR.get(this, :heightOffset) - JR.int32(JR.call(l_font, :jm_getHeight, []) + 2)))
            if AndroidUtil.jm_isAndroid() do
                JR.put(this, :heightOffset, JR.call(l_font, :jm_getHeight, []))
            else
                JR.put(this, :heightOffset, JR.int32(JR.get(this, :heightOffset) - JR.int32(JR.call(l_font, :jm_getHeight, []) + 2)))
            end
        end
        JR.put(this, :offset, JR.int32((Bitwise.bsr(JR.get(this, :heightOffset), 1)) + ((if JR.call(SWTJOGLProcessor.jm_getInstance(), :jm_isJOGL, []), do: 4, else: 0))))
        if !TextAnimation.jm_isFontTextureOffset() do
            JR.put(this, :BORDER, Bitwise.bsr(JR.call(JR.get(this, :rectangle), :jm_getWidth, []), 1))
            JR.put(this, :offset, Bitwise.bsr((JR.int32(JR.call(JR.get(this, :rectangle), :jm_getHeight, []) - (JR.int32(JR.call(l_font, :jm_getHeight, []) * JR.string_length(JR.get(this, :label)))))), 1))
        end
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_init(this, p_rectangle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :rectangle, p_rectangle)
        l_width = JR.call(JR.get(this, :rectangle), :jm_getWidth, [])
        l_height = JR.call(JR.get(this, :rectangle), :jm_getHeight, [])
        if (J2MEUtil.jm_isJ2ME() || J2MEUtil.jm_isHTML()) do
            nil
        else
            l_rectangleFilledAnimation = JR.get(this, :animationInterface)
            JR.call(l_rectangleFilledAnimation, :jm_setWidth, [l_width])
            JR.call(l_rectangleFilledAnimation, :jm_setHeight, [l_height])
        end
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        l_point = JR.call(JR.get(this, :rectangle), :jm_getPoint, [])
        l_x = JR.call(l_point, :jm_getX, [])
        l_y = JR.call(l_point, :jm_getY, [])
        l_width = JR.call(JR.get(this, :rectangle), :jm_getWidth, [])
        l_height = JR.call(JR.get(this, :rectangle), :jm_getHeight, [])
        JR.call(JR.get(this, :animationInterface), :jm_paintXY, [p_graphics, l_x, l_y])
        JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP, [p_graphics, JR.get(this, :foregroundBasicColor)])
        JR.call(JR.get(this, :drawStringUtil), :jm_paintVerticle, [p_graphics, JR.get(this, :label), JR.int32(l_x + JR.get(this, :BORDER)), JR.int32(l_y + JR.get(this, :offset)), 0])
        JR.call(p_graphics, :jm_drawRect, [l_x, l_y, l_width, l_height])
    end)
  end
end


