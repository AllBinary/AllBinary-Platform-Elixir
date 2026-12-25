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
# package org.allbinary.media.image

defmodule MirrorImageUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(MirrorImageUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :imageUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :imageUtil, ImageUtil.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    MirrorImageUtil.jstatic_instance()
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getImage(this, p_bufferedImage, p_verticle, p_horizontal) when is_boolean(p_verticle) and is_boolean(p_horizontal) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :bufferedImage, p_bufferedImage)
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Starting", this, "getImage"])
        l_newBufferedImage = JR.call(JR.get(this, :imageUtil), :jm_create, [JR.call(JR.lget(f, :bufferedImage), :jm_getWidth, [nil]), JR.call(JR.lget(f, :bufferedImage), :jm_getHeight, [nil])])
        l_g = JR.call(l_newBufferedImage, :jm_createGraphics, [])
        if p_verticle do
            JR.lset(f, :tx, AffineTransform.jm_getScaleInstance(1, -1))
            JR.call(JR.lget(f, :tx), :jm_translate, [0, -JR.call(JR.lget(f, :bufferedImage), :jm_getHeight, [nil])])
            JR.lset(f, :op, AffineTransformOp.jnew(JR.lget(f, :tx), AffineTransformOp.jstatic_TYPE_NEAREST_NEIGHBOR()))
            JR.lset(f, :bufferedImage, JR.call(JR.lget(f, :op), :jm_filter, [JR.lget(f, :bufferedImage), nil]))
        end
        if p_horizontal do
            JR.lset(f, :tx, AffineTransform.jm_getScaleInstance(-1, 1))
            JR.call(JR.lget(f, :tx), :jm_translate, [-JR.call(JR.lget(f, :bufferedImage), :jm_getWidth, [nil]), 0])
            JR.lset(f, :op, AffineTransformOp.jnew(JR.lget(f, :tx), AffineTransformOp.jstatic_TYPE_NEAREST_NEIGHBOR()))
            JR.lset(f, :bufferedImage, JR.call(JR.lget(f, :op), :jm_filter, [JR.lget(f, :bufferedImage), nil]))
        end
        JR.call(l_g, :jm_drawImage, [JR.lget(f, :bufferedImage), 0, 0, JR.call(JR.lget(f, :bufferedImage), :jm_getWidth, [nil]), JR.call(JR.lget(f, :bufferedImage), :jm_getHeight, [nil]), nil])
        JR.call(l_g, :jm_dispose, [])
        throw({:jreturn, l_newBufferedImage})
    end)
  end


  def jm_getImages(this, p_bufferedImage, p_verticle, p_horizontal) when is_boolean(p_verticle) and is_boolean(p_horizontal) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_width = JR.call(p_bufferedImage, :jm_getWidth, [])
        l_height = JR.call(p_bufferedImage, :jm_getHeight, [])
        l_cellHeight = l_height
        l_cellWidth = l_height
        l_numberOfFramesPerOrientation = JR.idiv(l_width, l_cellWidth)
        JR.lset(f, :numberOfFrames, l_numberOfFramesPerOrientation)
        if p_verticle do
            JR.lset(f, :numberOfFrames, JR.int32(JR.lget(f, :numberOfFrames) * 2))
        end
        if p_horizontal do
            JR.lset(f, :numberOfFrames, JR.int32(JR.lget(f, :numberOfFrames) * 2))
        end
        JR.call(JR.get(this, :logUtil), :jm_putF, ["numberOfFramesPerOrientation: " <> JR.str(l_numberOfFramesPerOrientation) <> " numberOfFrames: " <> JR.str(JR.lget(f, :numberOfFrames)), this, "getImages"])
        l_bufferedImageArray = JR.anew(JR.lget(f, :numberOfFrames), nil)
        l_y = 0
        (jloop_n70467 = fn jloop_n70467, l_index ->
          if (l_index < l_numberOfFramesPerOrientation) do
            l_x = JR.int32(l_index * l_cellWidth)
            JR.aset(l_bufferedImageArray, l_index, JR.call(p_bufferedImage, :jm_getSubimage, [l_x, l_y, l_cellWidth, l_cellHeight]))
            jloop_n70467.(jloop_n70467, JR.int32(l_index + 1))
          end
        end
        jloop_n70467.(jloop_n70467, 0))
        (jloop_n70665 = fn jloop_n70665, l_index ->
          if (l_index < l_numberOfFramesPerOrientation) do
            JR.aset(l_bufferedImageArray, JR.int32(l_index + l_numberOfFramesPerOrientation), JR.call(this, :jm_getImage, [JR.aget(l_bufferedImageArray, l_index), p_verticle, p_horizontal]))
            jloop_n70665.(jloop_n70665, JR.int32(l_index + 1))
          end
        end
        jloop_n70665.(jloop_n70665, 0))
        throw({:jreturn, l_bufferedImageArray})
    end)
  end
end


