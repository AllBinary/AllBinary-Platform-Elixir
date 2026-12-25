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

defmodule ImageJ2SERotationUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ImageJ2SERotationUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :imageUtil, nil)
    JR.put(this, :imageJ2SEUtil, nil)
    JR.put(this, :TWO_PIE, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :imageUtil, ImageUtil.jm_getInstance())
        JR.rput(this, :imageJ2SEUtil, ImageJ2SEUtil.jm_getInstance())
        JR.put(this, :TWO_PIE, (2.0 * J.Math.jstatic_PI()))
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ImageJ2SERotationUtil.jstatic_instance()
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


  def jm_getRotatedImage(this, p_bufferedImage, p_totalAngle) when is_integer(p_totalAngle) do
    _ = this
    JR.call(this, :jm_getRotatedImageRadians, [p_bufferedImage, ((JR.get(this, :TWO_PIE) * (p_totalAngle * 1.0)) / 360.0)])
  end


  def jm_getRotatedImageRadians(this, p_bufferedImage, p_radians) when is_number(p_radians) do
    p_radians = p_radians * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_newBufferedImage = JR.call(JR.get(this, :imageUtil), :jm_create, [JR.call(p_bufferedImage, :jm_getWidth, [nil]), JR.call(p_bufferedImage, :jm_getHeight, [nil])])
        throw({:jreturn, __MODULE__.jm_drawRotatedImageRadians(this, p_bufferedImage, l_newBufferedImage, JR.call(l_newBufferedImage, :jm_createGraphics, []), p_radians)})
    end)
  end


  def jm_drawRotatedImageRadians(this, p_bufferedImage, p_newBufferedImage, p_g, p_radians) when is_number(p_radians) do
    p_radians = p_radians * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_g, :jm_rotate, [p_radians, JR.divide(JR.call(p_newBufferedImage, :jm_getWidth, [nil]), 2), JR.divide(JR.call(p_newBufferedImage, :jm_getHeight, [nil]), 2)])
        JR.call(p_g, :jm_drawImage, [p_bufferedImage, 0, 0, JR.call(p_bufferedImage, :jm_getWidth, [nil]), JR.call(p_bufferedImage, :jm_getHeight, [nil]), nil])
        JR.call(p_g, :jm_dispose, [])
        throw({:jreturn, p_newBufferedImage})
    end)
  end


  def jm_rotateImage(this, p_bufferedImage, p_newBufferedImage, p_totalAngle) when is_integer(p_totalAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_g = JR.call(p_newBufferedImage, :jm_createGraphics, [])
        JR.call(l_g, :jm_setBackground, [JR.get(JR.get(this, :imageJ2SEUtil), :TRANSPARENT_COLOR)])
        JR.call(l_g, :jm_clearRect, [0, 0, JR.call(p_newBufferedImage, :jm_getWidth, []), JR.call(p_newBufferedImage, :jm_getHeight, [])])
        throw({:jreturn, __MODULE__.jm_drawRotatedImageRadians(this, p_bufferedImage, p_newBufferedImage, l_g, ((JR.get(this, :TWO_PIE) * (p_totalAngle * 1.0)) / 360.0))})
    end)
  end


  def jm_createRotatedImage(this, p_bufferedImage, p_newBufferedImage, p_totalAngle) when is_integer(p_totalAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_g = JR.call(p_newBufferedImage, :jm_createGraphics, [])
        throw({:jreturn, __MODULE__.jm_drawRotatedImageRadians(this, p_bufferedImage, p_newBufferedImage, l_g, ((JR.get(this, :TWO_PIE) * (p_totalAngle * 1.0)) / 360.0))})
    end)
  end


  def jm_getRotatedImages(this, p_bufferedImage, p_numberOfFrames, p_totalAngle) when is_integer(p_numberOfFrames) and is_integer(p_totalAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_bufferedImageArray = JR.anew(p_numberOfFrames, nil)
        l_arc = (((JR.get(this, :TWO_PIE)) * (p_totalAngle * 1.0)) / 360.0)
        l_size = JR.alength(l_bufferedImageArray)
        (jloop_n73050 = fn jloop_n73050, l_index ->
          if (l_index < l_size) do
            l_radians = ((JR.fdiv(l_arc, (l_size * 1.0))) * (l_index * 1.0))
            JR.aset(l_bufferedImageArray, l_index, JR.call(this, :jm_getRotatedImageRadians, [p_bufferedImage, l_radians]))
            jloop_n73050.(jloop_n73050, JR.int32(l_index + 1))
          end
        end
        jloop_n73050.(jloop_n73050, 0))
        throw({:jreturn, l_bufferedImageArray})
    end)
  end


  def jm_createSpriteImage(this, p_bufferedImageArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :columns, 9)
        JR.lset(f, :rows, 0)
        l_size = JR.alength(p_bufferedImageArray)
        if (l_size < JR.lget(f, :columns)) do
            JR.lset(f, :columns, l_size)
        end
        JR.lset(f, :rows, (JR.idiv(l_size, JR.lget(f, :columns))))
        if (rem(l_size, JR.lget(f, :columns)) != 0) do
            JR.lpostinc(f, :rows, 1, :int32)
        end
        l_firstBufferedImage = JR.aget(p_bufferedImageArray, 0)
        l_bufferedImage = JR.call(JR.get(this, :imageUtil), :jm_create, [(JR.call(l_firstBufferedImage, :jm_getWidth, [nil]) * JR.lget(f, :columns)), (JR.call(l_firstBufferedImage, :jm_getHeight, [nil]) * JR.lget(f, :rows))])
        l_g = JR.call(l_bufferedImage, :jm_createGraphics, [])
        JR.lset(f, :columnIndex, 0)
        JR.lset(f, :rowIndex, 0)
        JR.lset(f, :nextBufferedImage, nil)
        (jloop_n73937 = fn jloop_n73937, l_index ->
          if (l_index < l_size) do
            if ((div(l_index, 9) != 0) && (rem(l_index, 9) == 0)) do
                JR.lpostinc(f, :rowIndex, 1, :int32)
                JR.lset(f, :columnIndex, 0)
            end
            JR.lset(f, :nextBufferedImage, JR.aget(p_bufferedImageArray, l_index))
            JR.call(l_g, :jm_drawImage, [JR.lget(f, :nextBufferedImage), (JR.call(JR.lget(f, :nextBufferedImage), :jm_getWidth, [nil]) * JR.lget(f, :columnIndex)), (JR.call(JR.lget(f, :nextBufferedImage), :jm_getHeight, [nil]) * JR.lget(f, :rowIndex)), JR.call(JR.lget(f, :nextBufferedImage), :jm_getWidth, [nil]), JR.call(JR.lget(f, :nextBufferedImage), :jm_getHeight, [nil]), nil])
            JR.lpostinc(f, :columnIndex, 1, :int32)
            jloop_n73937.(jloop_n73937, JR.int32(l_index + 1))
          end
        end
        jloop_n73937.(jloop_n73937, 0))
        JR.call(l_g, :jm_dispose, [])
        throw({:jreturn, l_bufferedImage})
    end)
  end
end


