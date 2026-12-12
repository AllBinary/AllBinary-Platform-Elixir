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

defmodule MyFormUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> MyFormUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :popupMenuRectangle, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.put(this, :popupMenuRectangle, RectangleFactory.jstatic_SINGLETON())
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    MyFormUtil.jstatic_instance()
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        l_displayInfo = DisplayInfoSingleton.jm_getInstance()
        l_features = Features.jm_getInstance()
        l_isOpenGL = JR.call(l_features, :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)])
        l_TOTAL_CHAR_WIDTH = (if (JR.call(SWTJOGLProcessor.jm_getInstance(), :jm_isJOGL, []) && l_isOpenGL), do: 2, else: 3)
        l_width = MyFontProcessor.jm_defaultStringWidth(l_font, l_TOTAL_CHAR_WIDTH)
        l_pointFactory = PointFactory.jm_getInstance()
        if (JR.call(l_displayInfo, :jm_getLastHeight, []) < 320) do
            JR.put(this, :popupMenuRectangle, GameRectangle.jnew(JR.call(l_pointFactory, :jm_createXY, [0, 25]), l_width, JR.add(((JR.call(l_font, :jm_getHeight, []) * 4)), 2)))
        else
            JR.put(this, :popupMenuRectangle, GameRectangle.jnew(JR.call(l_pointFactory, :jm_createXY, [0, (JR.call(l_displayInfo, :jm_getLastHalfHeight, []) - 70)]), l_width, ((JR.call(l_font, :jm_getHeight, []) * 5))))
        end
    end)
  end


  def jm_getPopupMenuRectangle(this) do
    _ = this
    JR.get(this, :popupMenuRectangle)
  end
end


