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

defmodule DemoCanvasProgressUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_showProgress, 1), do: true
  def jstatic_method?(:jm_showProgressOptionallyInTheBackground, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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


  def jm_showProgress(p_demoCanvas) do
    JR.method(fn ->
      _ = nil
        DemoCanvasProgressUtil.jm_showProgressOptionallyInTheBackground(p_demoCanvas, false)
    end)
  end


  def jm_showProgressOptionallyInTheBackground(p_demoCanvas, p_background) when is_boolean(p_background) do
    JR.method(fn ->
      _ = nil
        l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
        JR.call(l_progressCanvas, :jm_startBackground, [p_background])
        l_paintableArray = JR.anew(2, nil)
        JR.aset(l_paintableArray, 0, l_progressCanvas)
        JR.aset(l_paintableArray, 1, JR.call(p_demoCanvas, :jm_getDefaultPaintableInterface, []))
        JR.call(p_demoCanvas, :jm_setDefaultPaintableInterface, [PaintableComposite.jnew(l_paintableArray)])
        JR.call(p_demoCanvas, :jm_setPaintableInterface, [JR.call(p_demoCanvas, :jm_getDefaultPaintableInterface, [])])
    end)
  end
end


