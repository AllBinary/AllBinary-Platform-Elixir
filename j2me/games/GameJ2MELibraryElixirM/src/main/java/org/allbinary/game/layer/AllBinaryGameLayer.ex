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
# package org.allbinary.game.layer

defmodule AllBinaryGameLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryLayer
  def jinterfaces(), do: [ViewPositionEventListenerInterface, OpenGLSurfaceChangedInterface]
  def jstatic_method?(:jm_createPaintable, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_set), do: GL
  def jparam_type(:jm_processInput), do: AllBinaryLayerManager
  def jparam_type(:jm_processTick), do: AllBinaryLayerManager
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onChangeEvent), do: ViewPositionEvent
  def jparam_type(:jm_paintFirst), do: Graphics
  def jparam_type(:jm_paintDebug), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    JR.put(this, :basicSetColorUtil, nil)
    JR.put(this, :RED, nil)
    JR.put(this, :paintable, nil)
    JR.put(this, :gameKeyEventList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :basicSetColorUtil, BasicColorSetUtil.jm_getInstance())
        JR.rput(this, :RED, JR.get(BasicColorFactory.jm_getInstance(), :RED))
        JR.rput(this, :paintable, AllBinaryGameLayer.jm_createPaintable())
        JR.rput(this, :gameKeyEventList, BasicArrayListD.jnew())
    nil
  end


  def jm_createPaintable() do
    JR.method(fn ->
      _ = nil
        if SWTUtil.jstatic_isSWT() do
            throw({:jreturn, SWTBlackPaintable.jnew()})
        end
        throw({:jreturn, NullPaintable.jm_getInstance()})
    end)
  end


  def jnew(p_name, p_layerInfo, p_viewPosition) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_layerInfo, p_viewPosition)
    this
  end

  def jinit(this, p_name, p_layerInfo, p_viewPosition) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryLayer.jinit(this, p_name, p_layerInfo, p_viewPosition)
        AllBinaryGameLayer.jinitfields(this)
    end)
  end


  def jm_set(this, p_gl) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_move(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getGameKeyEventList(this) do
    _ = this
    JR.get(this, :gameKeyEventList)
  end


  def jm_processInput(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_processTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_onViewPositionChangeEvent(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onChangeEvent, [JR.get(this, :viewPositionEvent)])
    end)
  end


  def jm_onChangeEvent(this, p_layerManagerEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        if GameLayerUtil.jm_isOnScreen(this) do
            JR.call(this, :jm_setVisible, [true])
        else
            JR.call(this, :jm_setVisible, [false])
        end
    end)
  end


  def jm_paintFirst(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :paintable), :jm_paint, [p_graphics])
    end)
  end


  def jm_paintDebug(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_viewPosition = JR.call(this, :jm_getViewPosition, [])
        l_viewX = JR.call(l_viewPosition, :jm_getX, [])
        l_viewY = JR.call(l_viewPosition, :jm_getY, [])
        JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP, [p_graphics, JR.get(this, :RED)])
        JR.call(p_graphics, :jm_drawRect, [l_viewX, l_viewY, JR.call(this, :jm_getWidth, []), JR.call(this, :jm_getHeight, [])])
    end)
  end


  def jm_setWidth(this, p_width) when is_integer(p_width) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AllBinaryLayer, :jm_setLayerWidth, [this, p_width])
        JR.call(this, :jm_setHalfWidth, [Bitwise.bsr(p_width, 1)])
    end)
  end

  def jm_setWidth(this, a1), do: JR.scall(AllBinaryLayer, :jm_setWidth, [this, a1])


  def jm_setHeight(this, p_height) when is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AllBinaryLayer, :jm_setLayerHeight, [this, p_height])
        JR.call(this, :jm_setHalfHeight, [Bitwise.bsr(p_height, 1)])
    end)
  end

  def jm_setHeight(this, a1), do: JR.scall(AllBinaryLayer, :jm_setHeight, [this, a1])
end


