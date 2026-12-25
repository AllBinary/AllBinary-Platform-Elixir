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

defmodule ImagesRatioUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ImagesRatioUtil.jnew()) end)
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
    ImagesRatioUtil.jstatic_instance()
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


  def jm_isEqual(this, p_bufferedImageArray, p_totalImages) when is_integer(p_totalImages) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :end, p_totalImages)
        if (JR.alength(p_bufferedImageArray) < p_totalImages) do
            JR.lset(f, :end, JR.alength(p_bufferedImageArray))
        end
        l_ratio = (JR.fdiv((JR.call(JR.aget(p_bufferedImageArray, 0), :jm_getWidth, []) * 1.0), (JR.call(JR.aget(p_bufferedImageArray, 0), :jm_getHeight, []) * 1.0)))
        (jloop_n69580 = fn jloop_n69580, l_index ->
          if (l_index < JR.lget(f, :end)) do
            if (l_ratio != (JR.fdiv((JR.call(JR.aget(p_bufferedImageArray, l_index), :jm_getWidth, []) * 1.0), (JR.call(JR.aget(p_bufferedImageArray, l_index), :jm_getHeight, []) * 1.0)))) do
                throw({:jreturn, false})
            end
            jloop_n69580.(jloop_n69580, JR.int32(l_index + 1))
          end
        end
        jloop_n69580.(jloop_n69580, 1))
        throw({:jreturn, true})
    end)
  end


  def jm_getAverage(this, p_bufferedImageArray, p_totalImages) when is_integer(p_totalImages) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :ratio, 0.0)
        JR.lset(f, :end, p_totalImages)
        if (JR.alength(p_bufferedImageArray) < p_totalImages) do
            JR.lset(f, :end, JR.alength(p_bufferedImageArray))
        end
        (jloop_n69969 = fn jloop_n69969, l_index ->
          if (l_index < JR.lget(f, :end)) do
            JR.lset(f, :ratio, (JR.lget(f, :ratio) + (JR.fdiv((JR.call(JR.aget(p_bufferedImageArray, l_index), :jm_getWidth, []) * 1.0), (JR.call(JR.aget(p_bufferedImageArray, l_index), :jm_getHeight, []) * 1.0)))))
            jloop_n69969.(jloop_n69969, JR.int32(l_index + 1))
          end
        end
        jloop_n69969.(jloop_n69969, 0))
        throw({:jreturn, (JR.fdiv(JR.lget(f, :ratio), (JR.lget(f, :end) * 1.0)))})
    end)
  end


  def jm_fudge(this, p_bufferedImage, p_ratio) when is_number(p_ratio) do
    p_ratio = p_ratio * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_imageRatio = (JR.fdiv((JR.call(p_bufferedImage, :jm_getWidth, []) * 1.0), (JR.call(p_bufferedImage, :jm_getHeight, []) * 1.0)))
        l_point = J.Point.jnew()
        JR.lset(f, :newHeight, JR.call(p_bufferedImage, :jm_getHeight, []))
        JR.lset(f, :newWidth, JR.call(p_bufferedImage, :jm_getWidth, []))
        if (p_ratio > l_imageRatio) do
            JR.lset(f, :newWidth, JR.int32(JR.d2i((((JR.call(p_bufferedImage, :jm_getHeight, []) * 1.0) * p_ratio)))))
            JR.put(l_point, :x, div((JR.int32(JR.lget(f, :newWidth) - JR.call(p_bufferedImage, :jm_getWidth, []))), 2))
        else
            JR.lset(f, :newHeight, JR.int32(JR.d2i((JR.fdiv((JR.call(p_bufferedImage, :jm_getWidth, []) * 1.0), p_ratio)))))
            JR.put(l_point, :y, div((JR.int32(JR.lget(f, :newHeight) - JR.call(p_bufferedImage, :jm_getHeight, []))), 2))
        end
        l_commonLabels = CommonLabels.jm_getInstance()
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(l_commonLabels, :WIDTH_LABEL)) <> JR.str(JR.call(p_bufferedImage, :jm_getWidth, [])) <> " newWidth: " <> JR.str(JR.lget(f, :newWidth)) <> JR.str(JR.get(l_commonLabels, :HEIGHT_LABEL)) <> JR.str(JR.call(p_bufferedImage, :jm_getHeight, [])) <> " newHeight: " <> JR.str(JR.lget(f, :newHeight)) <> " needed ratio: " <> JR.str((JR.fdiv((JR.lget(f, :newWidth) * 1.0), (JR.lget(f, :newHeight) * 1.0)))), this, "fudge"])
        l_newBufferedImage = JR.call(JR.get(this, :imageUtil), :jm_create, [JR.lget(f, :newWidth), JR.lget(f, :newHeight)])
        l_g = JR.call(l_newBufferedImage, :jm_createGraphics, [])
        if (JR.get(l_point, :x) > 0) do
            l_firstColumnBufferedImage = JR.call(p_bufferedImage, :jm_getSubimage, [0, 0, 1, JR.call(p_bufferedImage, :jm_getHeight, [])])
            l_lastColumnBufferedImage = JR.call(p_bufferedImage, :jm_getSubimage, [JR.int32(JR.call(p_bufferedImage, :jm_getWidth, []) - 1), 0, 1, JR.call(p_bufferedImage, :jm_getHeight, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Draw some columns to fill in gap", this, "fudge"])
            (jloop_n71358 = fn jloop_n71358, l_index ->
              if (l_index < JR.get(l_point, :x)) do
                JR.call(l_g, :jm_drawImage, [l_firstColumnBufferedImage, l_index, 0, nil])
                JR.call(l_g, :jm_drawImage, [l_lastColumnBufferedImage, JR.int32(JR.lget(f, :newWidth) - l_index), 0, nil])
                jloop_n71358.(jloop_n71358, JR.int32(l_index + 1))
              end
            end
            jloop_n71358.(jloop_n71358, 0))
        end
        if (JR.get(l_point, :y) > 0) do
            l_firstRowBufferedImage = JR.call(p_bufferedImage, :jm_getSubimage, [0, 0, JR.call(p_bufferedImage, :jm_getWidth, []), 1])
            l_lastRowBufferedImage = JR.call(p_bufferedImage, :jm_getSubimage, [0, JR.int32(JR.call(p_bufferedImage, :jm_getHeight, []) - 1), JR.call(p_bufferedImage, :jm_getWidth, []), 1])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Draw some rows to fill in gap", this, "fudge"])
            (jloop_n71799 = fn jloop_n71799, l_index ->
              if (l_index < JR.get(l_point, :y)) do
                JR.call(l_g, :jm_drawImage, [l_firstRowBufferedImage, 0, l_index, nil])
                JR.call(l_g, :jm_drawImage, [l_lastRowBufferedImage, 0, JR.int32(JR.lget(f, :newHeight) - l_index), nil])
                jloop_n71799.(jloop_n71799, JR.int32(l_index + 1))
              end
            end
            jloop_n71799.(jloop_n71799, 0))
        end
        JR.call(l_g, :jm_drawImage, [p_bufferedImage, JR.get(l_point, :x), JR.get(l_point, :y), JR.call(p_bufferedImage, :jm_getWidth, []), JR.call(p_bufferedImage, :jm_getHeight, []), nil])
        throw({:jreturn, l_newBufferedImage})
    end)
  end


  def jm_fudge(this, p_bufferedImageArray, p_totalImages, p_ratio) when is_integer(p_totalImages) and is_number(p_ratio) do
    p_ratio = p_ratio * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :end, p_totalImages)
        if (JR.alength(p_bufferedImageArray) < p_totalImages) do
            JR.lset(f, :end, JR.alength(p_bufferedImageArray))
        end
        l_fudgedBufferedImageArray = JR.anew(JR.lget(f, :end), nil)
        (jloop_n72344 = fn jloop_n72344, l_index ->
          if (l_index < JR.lget(f, :end)) do
            JR.aset(l_fudgedBufferedImageArray, l_index, JR.implicit(this, __MODULE__, :jm_fudge, [JR.aget(p_bufferedImageArray, l_index), p_ratio]))
            jloop_n72344.(jloop_n72344, JR.int32(l_index + 1))
          end
        end
        jloop_n72344.(jloop_n72344, 0))
        throw({:jreturn, l_fudgedBufferedImageArray})
    end)
  end
end


