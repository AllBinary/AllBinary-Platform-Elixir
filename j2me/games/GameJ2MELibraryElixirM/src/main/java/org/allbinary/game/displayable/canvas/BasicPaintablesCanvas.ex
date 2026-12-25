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

defmodule BasicPaintablesCanvas do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GameCommandCanvas
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :paintableArray, nil)
    JR.put(this, :colorFillPaintable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_cmdListener, p_name, p_allBinaryGameLayerManager, p_paintableArray) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_cmdListener, p_name, p_allBinaryGameLayerManager, p_paintableArray)
    this
  end

  def jinit(this, p_cmdListener, p_name, p_allBinaryGameLayerManager, p_paintableArray) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GameCommandCanvas.jinit(this, p_cmdListener, p_name, JR.call(p_allBinaryGameLayerManager, :jm_getBackgroundBasicColor, []), JR.call(p_allBinaryGameLayerManager, :jm_getForegroundBasicColor, []))
        BasicPaintablesCanvas.jinitfields(this)
        JR.rput(this, :paintableArray, p_paintableArray)
        JR.rput(this, :colorFillPaintable, JR.call(ColorFillPaintableFactory.jm_getInstance(), :jm_getInstance, [JR.call(p_allBinaryGameLayerManager, :jm_getBackgroundBasicColor, []), false]))
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :colorFillPaintable), :jm_paint, [p_graphics])
        JR.call(p_graphics, :jm_setColor, [JR.get(this, :foregroundColor)])
        (jloop_n79231 = fn jloop_n79231, l_index ->
          if (l_index >= 0) do
            JR.call(JR.aget(JR.get(this, :paintableArray), l_index), :jm_paint, [p_graphics])
            jloop_n79231.(jloop_n79231, JR.int32(l_index - 1))
          end
        end
        jloop_n79231.(jloop_n79231, JR.int32(JR.alength(JR.get(this, :paintableArray)) - 1)))
        JR.scall(GameCommandCanvas, :jm_paint, [this, p_graphics])
    end)
  end
end


