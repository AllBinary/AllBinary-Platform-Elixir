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

  def jparam_type(:jm_toString), do: Image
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
    JR.put(this, :logUtil, nil)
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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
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
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_create(this, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_display = JR.call(BareMain.jstatic_shell(), :jm_getDisplay, [])
        throw({:jreturn, Image.jnew(l_display, p_width, p_height)})
    end)
  end


  def jm_createBufferedImage(this, p_bufferedImageArray, p_percent, p_scale) when is_integer(p_percent) and is_boolean(p_scale) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.alength(p_bufferedImageArray)
        l_scaledBufferedImageArray = JR.anew(l_size, nil)
        JR.lset(f, :bufferedImage, nil)
        JR.lset(f, :imageData, nil)
        (jloop_n96561 = fn jloop_n96561, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :bufferedImage, JR.aget(p_bufferedImageArray, l_index))
            JR.lset(f, :imageData, JR.call(JR.lget(f, :bufferedImage), :jm_getImageData, []))
            l_newWidth = (div(JR.int32(JR.get(JR.lget(f, :imageData), :width) * p_percent), 100))
            l_newHeight = (div(JR.int32(JR.get(JR.lget(f, :imageData), :height) * p_percent), 100))
            JR.aset(l_scaledBufferedImageArray, l_index, JR.call(this, :jm_createBufferedImage5, [JR.lget(f, :bufferedImage), l_newWidth, l_newHeight, p_scale]))
            jloop_n96561.(jloop_n96561, JR.int32(l_index + 1))
          end
        end
        jloop_n96561.(jloop_n96561, 0))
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
        JR.lset(f, :imageData, nil)
        (jloop_n97236 = fn jloop_n97236, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :bufferedImage, JR.aget(p_bufferedImageArray, l_index))
            JR.lset(f, :imageData, JR.call(JR.lget(f, :bufferedImage), :jm_getImageData, []))
            l_newWidth = JR.int32(JR.d2i(((JR.i2f(JR.get(JR.lget(f, :imageData), :width)) * p_percent))))
            l_newHeight = JR.int32(JR.d2i(((JR.i2f(JR.get(JR.lget(f, :imageData), :height)) * p_percent))))
            JR.aset(l_scaledBufferedImageArray, l_index, JR.call(this, :jm_createBufferedImage5, [JR.lget(f, :bufferedImage), l_newWidth, l_newHeight, p_scale]))
            jloop_n97236.(jloop_n97236, JR.int32(l_index + 1))
          end
        end
        jloop_n97236.(jloop_n97236, 0))
        throw({:jreturn, l_scaledBufferedImageArray})
    end)
  end


  def jm_createBufferedImage3(this, p_bufferedImageArray, p_width, p_height, p_scale) when is_integer(p_width) and is_integer(p_height) and is_boolean(p_scale) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.alength(p_bufferedImageArray)
        l_scaledBufferedImageArray = JR.anew(l_size, nil)
        (jloop_n97839 = fn jloop_n97839, l_index ->
          if (l_index < l_size) do
            JR.aset(l_scaledBufferedImageArray, l_index, JR.call(this, :jm_createBufferedImage5, [JR.aget(p_bufferedImageArray, l_index), p_width, p_height, p_scale]))
            jloop_n97839.(jloop_n97839, JR.int32(l_index + 1))
          end
        end
        jloop_n97839.(jloop_n97839, 0))
        throw({:jreturn, l_scaledBufferedImageArray})
    end)
  end


  def jm_createBufferedImage4(this, p_bufferedImage, p_newWidth, p_newHeight) when is_integer(p_newWidth) and is_integer(p_newHeight) do
    _ = this
    JR.call(this, :jm_createBufferedImage5, [p_bufferedImage, p_newWidth, p_newHeight, true])
  end


  def jm_createBufferedImage5(this, p_bufferedImage, p_newWidth, p_newHeight, p_scale) when is_integer(p_newWidth) and is_integer(p_newHeight) and is_boolean(p_scale) do
    _ = this
    JR.call(this, :jm_createBufferedImage6, [p_bufferedImage, p_newWidth, p_newHeight, p_scale, false])
  end


  def jm_createBufferedImage6(this, p_bufferedImage, p_newWidth, p_newHeight, p_scale, p_allowTranslate) when is_integer(p_newWidth) and is_integer(p_newHeight) and is_boolean(p_scale) and is_boolean(p_allowTranslate) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_imageData = JR.call(p_bufferedImage, :jm_getImageData, [])
        l_width = JR.i2f(JR.get(l_imageData, :width))
        l_height = JR.i2f(JR.get(l_imageData, :height))
        l_d_newWidth = JR.i2f(p_newWidth)
        l_d_newHeight = JR.i2f(p_newHeight)
        l_widthRatio = JR.f32(JR.fdiv(l_d_newWidth, l_width))
        l_heightRatio = JR.f32(JR.fdiv(l_d_newHeight, l_height))
        JR.lset(f, :ratioX, 1.0)
        JR.lset(f, :ratioY, 1.0)
        if p_scale do
            JR.lset(f, :ratioX, l_widthRatio)
            JR.lset(f, :ratioY, l_heightRatio)
        end
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_appendfloat, [l_width]), :jm_append, [JR.get(JR.get(this, :commonSeps), :FORWARD_SLASH)]), :jm_appendfloat, [l_height]), :jm_append, [JR.get(JR.get(this, :commonSeps), :COLON)]), :jm_appendint, [p_newWidth]), :jm_append, [JR.get(JR.get(this, :commonSeps), :FORWARD_SLASH)]), :jm_appendint, [p_newHeight]), :jm_append, [JR.get(JR.get(this, :commonSeps), :COLON)]), :jm_appendfloat, [l_widthRatio]), :jm_append, [JR.get(JR.get(this, :commonSeps), :FORWARD_SLASH)]), :jm_appendfloat, [l_heightRatio]), :jm_toString, []), this, JR.get(this, :CREATE_BUFFERED_IMAGE)])
        JR.lset(f, :dx, 0.0)
        JR.lset(f, :dy, 0.0)
        if (!p_scale && p_allowTranslate) do
            JR.lset(f, :dx, JR.f32((((JR.i2f(p_newWidth) - l_width)) / 2.0)))
            JR.lset(f, :dy, JR.f32((((JR.i2f(p_newHeight) - l_height)) / 2.0)))
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Translate dx: "]), :jm_appendfloat, [JR.lget(f, :dx)]), :jm_append, [" dy: "]), :jm_appendfloat, [JR.lget(f, :dy)]), :jm_toString, []), this, JR.get(this, :CREATE_BUFFERED_IMAGE)])
        end
        l_newBufferedImage = Image.jnew(JR.call(BareMain.jstatic_shell(), :jm_getDisplay, []), p_newWidth, p_newHeight)
        l_gc = GC.jnew(l_newBufferedImage)
        l_affineTransform = Transform.jnew(JR.call(l_gc, :jm_getDevice, []))
        JR.call(l_affineTransform, :jm_scale, [JR.lget(f, :ratioX), JR.lget(f, :ratioY)])
        JR.call(l_affineTransform, :jm_translate, [JR.lget(f, :dx), JR.lget(f, :dy)])
        JR.call(l_gc, :jm_setTransform, [l_affineTransform])
        JR.call(l_gc, :jm_setAntialias, [SWT.jstatic_ON()])
        JR.call(l_gc, :jm_setInterpolation, [SWT.jstatic_HIGH()])
        JR.call(l_gc, :jm_drawImage, [p_bufferedImage, 0, 0, JR.get(JR.call(p_bufferedImage, :jm_getBounds, []), :width), JR.get(JR.call(p_bufferedImage, :jm_getBounds, []), :height), 0, 0, p_newWidth, p_newHeight])
        JR.call(l_gc, :jm_dispose, [])
        throw({:jreturn, l_newBufferedImage})
    end)
  end


  def jm_drawTransformedImage(this, p_image, p_parent, p_dx, p_dy, p_width, p_height) when is_integer(p_dx) and is_integer(p_dy) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_imageCanvas = Canvas.jnew(p_parent, SWT.jstatic_NONE())
        JR.call(l_imageCanvas, :jm_addPaintListener, [ImageUtil_Anon_drawTransformedImage_1.jnew(p_dx, p_dy, p_image, p_width, p_height)])
        throw({:jreturn, l_imageCanvas})
    end)
  end


  def jm_toString(this, p_bufferedImage) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonLabels = CommonLabels.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        l_imageData = JR.call(p_bufferedImage, :jm_getImageData, [])
        JR.call(l_stringBuffer, :jm_append, [" org.eclipse.swt.graphics.Image: "])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonLabels, :WIDTH_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(l_imageData, :width)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonLabels, :HEIGHT_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(l_imageData, :height)])
        JR.call(l_stringBuffer, :jm_append, [" Type: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(l_imageData, :type)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


