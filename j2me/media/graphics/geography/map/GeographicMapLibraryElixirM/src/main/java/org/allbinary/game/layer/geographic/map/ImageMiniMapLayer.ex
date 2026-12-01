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
# package org.allbinary.game.layer.geographic.map

defmodule ImageMiniMapLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: MiniMapLayer
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :image, nil)
    JR.put(this, :anchor, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :image, NullImage.jstatic_NULL_IMAGE())
        JR.put(this, :anchor, Anchor.jstatic_TOP_LEFT())
    nil
  end


  def jnew(p_geographicMapInterface, p_viewPosition) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_geographicMapInterface, p_viewPosition)
    this
  end

  def jinit(this, p_geographicMapInterface, p_viewPosition) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :viewPosition, p_viewPosition)
        MiniMapLayer.jinit(this, JR.lget(f, :geographicMapInterface), JR.lget(f, :viewPosition))
        ImageMiniMapLayer.jinitfields(this)
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :aWidth, JR.call(JR.get(this, :allBinaryTiledLayer), :jm_getWidth, []))
        JR.lset(f, :aHeight, JR.call(JR.get(this, :allBinaryTiledLayer), :jm_getHeight, []))
        JR.put(this, :image, PaintableToImageUtil.jm_getImage(JR.get(this, :allBinaryTiledLayer), JR.lget(f, :aWidth), JR.lget(f, :aHeight)))
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.call(JR.lget(f, :graphics), :jm_drawImage, [JR.get(this, :image), JR.get(this, :x), JR.get(this, :y), JR.get(this, :anchor)])
        JR.call(this, :jm_paintDots, [JR.lget(f, :graphics)])
    end)
  end
end


