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

defmodule ImageUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_convertToBufferedImage), do: Image
  def jparam_type(:jm_getBufferedImage), do: MidpImage
  def jparam_type(:jm_toString), do: BufferedImage
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ImageUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    JR.put(this, :commonSeps, nil)
    JR.put(this, :IIOIMAGE_POOL_NAME, nil)
    JR.put(this, :CREATE_BUFFERED_IMAGE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :IIOIMAGE_POOL_NAME, "IIOIMAGE_POOL_NAME")
        JR.rput(this, :CREATE_BUFFERED_IMAGE, "createBufferedImage")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ImageUtil.jstatic_instance()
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


  def jm_getDefaultConfiguration(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_ge = GraphicsEnvironment.jm_getLocalGraphicsEnvironment()
        l_gd = JR.call(l_ge, :jm_getDefaultScreenDevice, [])
        throw({:jreturn, JR.call(l_gd, :jm_getDefaultConfiguration, [])})
    end)
  end


  def jm_create(this, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_graphicsConfiguration = __MODULE__.jm_getDefaultConfiguration(this)
        throw({:jreturn, JR.call(l_graphicsConfiguration, :jm_createCompatibleImage, [p_width, p_height, Transparency.jstatic_TRANSLUCENT()])})
    end)
  end


  def jm_createBufferedImageForResize(this, p_bufferedImageArray, p_percent, p_scale) when is_integer(p_percent) and is_boolean(p_scale) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.alength(p_bufferedImageArray)
        l_scaledBufferedImageArray = JR.anew(l_size, nil)
        JR.lset(f, :bufferedImage, nil)
        (jloop_n72624 = fn jloop_n72624, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :bufferedImage, JR.aget(p_bufferedImageArray, l_index))
            l_newWidth = (div(JR.int32(JR.call(JR.lget(f, :bufferedImage), :jm_getWidth, []) * p_percent), 100))
            l_newHeight = (div(JR.int32(JR.call(JR.lget(f, :bufferedImage), :jm_getHeight, []) * p_percent), 100))
            JR.aset(l_scaledBufferedImageArray, l_index, JR.call(this, :jm_createBufferedImage, [JR.lget(f, :bufferedImage), l_newWidth, l_newHeight, p_scale]))
            jloop_n72624.(jloop_n72624, JR.int32(l_index + 1))
          end
        end
        jloop_n72624.(jloop_n72624, 0))
        throw({:jreturn, l_scaledBufferedImageArray})
    end)
  end


  def jm_createBufferedImage2(this, p_bufferedImageArray, p_percent, p_scale) when is_number(p_percent) and is_boolean(p_scale) do
    p_percent = JR.f32(p_percent)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.alength(p_bufferedImageArray)
        l_scaledBufferedImageArray = JR.anew(l_size, nil)
        JR.lset(f, :bufferedImage, nil)
        (jloop_n73239 = fn jloop_n73239, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :bufferedImage, JR.aget(p_bufferedImageArray, l_index))
            l_newWidth = JR.int32(JR.d2i(((JR.i2f(JR.call(JR.lget(f, :bufferedImage), :jm_getWidth, [])) * p_percent))))
            l_newHeight = JR.int32(JR.d2i(((JR.i2f(JR.call(JR.lget(f, :bufferedImage), :jm_getHeight, [])) * p_percent))))
            JR.aset(l_scaledBufferedImageArray, l_index, JR.call(this, :jm_createBufferedImage, [JR.lget(f, :bufferedImage), l_newWidth, l_newHeight, p_scale]))
            jloop_n73239.(jloop_n73239, JR.int32(l_index + 1))
          end
        end
        jloop_n73239.(jloop_n73239, 0))
        throw({:jreturn, l_scaledBufferedImageArray})
    end)
  end


  def jm_createBufferedImage3(this, p_bufferedImageArray, p_width, p_height, p_scale) when is_integer(p_width) and is_integer(p_height) and is_boolean(p_scale) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.alength(p_bufferedImageArray)
        l_scaledBufferedImageArray = JR.anew(l_size, nil)
        (jloop_n73809 = fn jloop_n73809, l_index ->
          if (l_index < l_size) do
            JR.aset(l_scaledBufferedImageArray, l_index, JR.call(this, :jm_createBufferedImage, [JR.aget(p_bufferedImageArray, l_index), p_width, p_height, p_scale]))
            jloop_n73809.(jloop_n73809, JR.int32(l_index + 1))
          end
        end
        jloop_n73809.(jloop_n73809, 0))
        throw({:jreturn, l_scaledBufferedImageArray})
    end)
  end


  def jm_createBufferedImageForSave(this, p_bufferedImage, p_newWidth, p_newHeight) when is_integer(p_newWidth) and is_integer(p_newHeight) do
    _ = this
    JR.call(this, :jm_createBufferedImage, [p_bufferedImage, p_newWidth, p_newHeight, true])
  end


  def jm_createBufferedImage(this, p_bufferedImage, p_newWidth, p_newHeight, p_scale) when is_integer(p_newWidth) and is_integer(p_newHeight) and is_boolean(p_scale) do
    _ = this
    JR.call(this, :jm_createBufferedImageAllowTranslate, [p_bufferedImage, p_newWidth, p_newHeight, p_scale, false])
  end


  def jm_createBufferedImageAllowTranslate(this, p_bufferedImage, p_newWidth, p_newHeight, p_scale, p_allowTranslate) when is_integer(p_newWidth) and is_integer(p_newHeight) and is_boolean(p_scale) and is_boolean(p_allowTranslate) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_width = (JR.call(p_bufferedImage, :jm_getWidth, []) * 1.0)
        l_height = (JR.call(p_bufferedImage, :jm_getHeight, []) * 1.0)
        l_d_newWidth = (p_newWidth * 1.0)
        l_d_newHeight = (p_newHeight * 1.0)
        l_widthRatio = JR.fdiv(l_d_newWidth, l_width)
        l_heightRatio = JR.fdiv(l_d_newHeight, l_height)
        JR.lset(f, :ratioX, 1.0)
        JR.lset(f, :ratioY, 1.0)
        if p_scale do
            JR.lset(f, :ratioX, l_widthRatio)
            JR.lset(f, :ratioY, l_heightRatio)
        end
        l_affineTransform = AffineTransform.jm_getScaleInstance(JR.lget(f, :ratioX), JR.lget(f, :ratioY))
        if (!p_scale && p_allowTranslate) do
            l_dx = ((((p_newWidth * 1.0) - l_width)) / 2.0)
            l_dy = ((((p_newHeight * 1.0) - l_height)) / 2.0)
            JR.call(l_affineTransform, :jm_translate, [l_dx, l_dy])
        end
        l_newBufferedImage = BufferedImage.jnew(p_newWidth, p_newHeight, BufferedImage.jstatic_TYPE_INT_ARGB_PRE())
        l_graphics = JR.call(l_newBufferedImage, :jm_createGraphics, [])
        JR.call(l_graphics, :jm_drawRenderedImage, [p_bufferedImage, l_affineTransform])
        throw({:jreturn, l_newBufferedImage})
    end)
  end


  def jm_createBufferedImageWithLargerCanvas(this, p_bufferedImage, p_newWidth, p_newHeight) when is_integer(p_newWidth) and is_integer(p_newHeight) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_width = (JR.call(p_bufferedImage, :jm_getWidth, []) * 1.0)
        l_height = (JR.call(p_bufferedImage, :jm_getHeight, []) * 1.0)
        l_d_newWidth = (p_newWidth * 1.0)
        l_d_newHeight = (p_newHeight * 1.0)
        l_widthRatio = JR.fdiv(l_d_newWidth, l_width)
        l_heightRatio = JR.fdiv(l_d_newHeight, l_height)
        l_dx2 = JR.int32(JR.d2i((((p_newWidth * 1.0) - l_width))))
        l_dy2 = JR.int32(JR.d2i((((p_newHeight * 1.0) - l_height))))
        l_dx = div(l_dx2, 2)
        l_dy = div(l_dy2, 2)
        l_dx4 = div(l_dx2, 4)
        l_dy4 = div(l_dy2, 4)
        l_newBufferedImage = BufferedImage.jnew(p_newWidth, p_newHeight, BufferedImage.jstatic_TYPE_INT_ARGB_PRE())
        l_graphics = JR.call(l_newBufferedImage, :jm_createGraphics, [])
        JR.call(l_graphics, :jm_drawImage, [p_bufferedImage, l_dx4, l_dy4, nil])
        throw({:jreturn, l_newBufferedImage})
    end)
  end


  def jm_convertToBufferedImage(this, p_toolkitImage) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_toolkitImage == nil) do
            throw({:jreturn, nil})
        end
        l_bufferedImage = BufferedImage.jnew(JR.call(p_toolkitImage, :jm_getWidth, [nil]), JR.call(p_toolkitImage, :jm_getHeight, [nil]), BufferedImage.jstatic_TYPE_INT_ARGB())
        l_g2d = JR.call(l_bufferedImage, :jm_createGraphics, [])
        JR.call(l_g2d, :jm_drawImage, [p_toolkitImage, 0, 0, nil])
        JR.call(l_g2d, :jm_dispose, [])
        throw({:jreturn, l_bufferedImage})
    end)
  end


  def jm_getBufferedImage(this, p_image) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :bufferedImage, nil)
        if JR.call(p_image, :jm_isMutable, []) do
            JR.lset(f, :j2seImage, p_image)
            JR.lset(f, :bufferedImage, JR.call(JR.lget(f, :j2seImage), :jm_getImage, []))
        else
            JR.lset(f, :j2seImage, p_image)
            JR.lset(f, :bufferedImage, JR.call(JR.lget(f, :j2seImage), :jm_getImage, []))
        end
        throw({:jreturn, JR.lget(f, :bufferedImage)})
    end)
  end


  def jm_toString(this, p_bufferedImage) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonLabels = CommonLabels.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [" BufferedImage -"])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonLabels, :WIDTH_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(p_bufferedImage, :jm_getWidth, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonLabels, :HEIGHT_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(p_bufferedImage, :jm_getHeight, [])])
        JR.call(l_stringBuffer, :jm_append, [" Type: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(p_bufferedImage, :jm_getType, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


