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

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toString), do: Image
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> ImageUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.put(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.put(this, :IIOIMAGE_POOL_NAME, "IIOIMAGE_POOL_NAME")
        JR.put(this, :CREATE_BUFFERED_IMAGE, "createBufferedImage")
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, ImageUtil.jstatic_instance()})
    end)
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
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
        end
    end)
  end


  def jm_create(this, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
        JR.lset(f, :display, JR.call(BareMain.jstatic_shell(), :jm_getDisplay, []))
        throw({:jreturn, Image.jnew(JR.lget(f, :display), JR.lget(f, :width), JR.lget(f, :height))})
    end)
  end


  def jm_createBufferedImage(this, p_bufferedImageArray, p_percent, p_scale) when is_integer(p_percent) and is_boolean(p_scale) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :bufferedImageArray, p_bufferedImageArray)
      JR.lset(f, :percent, p_percent)
      JR.lset(f, :scale, p_scale)
        JR.lset(f, :size, JR.alength(JR.lget(f, :bufferedImageArray)))
        JR.lset(f, :scaledBufferedImageArray, JR.anew(JR.lget(f, :size), nil))
        JR.lset(f, :bufferedImage, nil)
        JR.lset(f, :imageData, nil)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :bufferedImage, JR.aget(JR.lget(f, :bufferedImageArray), JR.lget(f, :index)))
            JR.lset(f, :imageData, JR.call(JR.lget(f, :bufferedImage), :jm_getImageData, []))
            JR.lset(f, :newWidth, JR.int32((JR.divide((JR.get(JR.lget(f, :imageData), :width) * JR.lget(f, :percent)), 100))))
            JR.lset(f, :newHeight, JR.int32((JR.divide((JR.get(JR.lget(f, :imageData), :height) * JR.lget(f, :percent)), 100))))
            JR.aset(JR.lget(f, :scaledBufferedImageArray), JR.lget(f, :index), JR.call(this, :jm_createBufferedImage5, [JR.lget(f, :bufferedImage), JR.lget(f, :newWidth), JR.lget(f, :newHeight), JR.lget(f, :scale)]))
        end)
        throw({:jreturn, JR.lget(f, :scaledBufferedImageArray)})
    end)
  end


  def jm_createBufferedImage2(this, p_bufferedImageArray, p_percent, p_scale) when is_number(p_percent) and is_boolean(p_scale) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :bufferedImageArray, p_bufferedImageArray)
      JR.lset(f, :percent, p_percent)
      JR.lset(f, :scale, p_scale)
        JR.lset(f, :size, JR.alength(JR.lget(f, :bufferedImageArray)))
        JR.lset(f, :scaledBufferedImageArray, JR.anew(JR.lget(f, :size), nil))
        JR.lset(f, :bufferedImage, nil)
        JR.lset(f, :imageData, nil)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :bufferedImage, JR.aget(JR.lget(f, :bufferedImageArray), JR.lget(f, :index)))
            JR.lset(f, :imageData, JR.call(JR.lget(f, :bufferedImage), :jm_getImageData, []))
            JR.lset(f, :newWidth, JR.int32(((JR.get(JR.lget(f, :imageData), :width) * JR.lget(f, :percent)))))
            JR.lset(f, :newHeight, JR.int32(((JR.get(JR.lget(f, :imageData), :height) * JR.lget(f, :percent)))))
            JR.aset(JR.lget(f, :scaledBufferedImageArray), JR.lget(f, :index), JR.call(this, :jm_createBufferedImage5, [JR.lget(f, :bufferedImage), JR.lget(f, :newWidth), JR.lget(f, :newHeight), JR.lget(f, :scale)]))
        end)
        throw({:jreturn, JR.lget(f, :scaledBufferedImageArray)})
    end)
  end


  def jm_createBufferedImage3(this, p_bufferedImageArray, p_width, p_height, p_scale) when is_integer(p_width) and is_integer(p_height) and is_boolean(p_scale) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :bufferedImageArray, p_bufferedImageArray)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
      JR.lset(f, :scale, p_scale)
        JR.lset(f, :size, JR.alength(JR.lget(f, :bufferedImageArray)))
        JR.lset(f, :scaledBufferedImageArray, JR.anew(JR.lget(f, :size), nil))
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.aset(JR.lget(f, :scaledBufferedImageArray), JR.lget(f, :index), JR.call(this, :jm_createBufferedImage5, [JR.aget(JR.lget(f, :bufferedImageArray), JR.lget(f, :index)), JR.lget(f, :width), JR.lget(f, :height), JR.lget(f, :scale)]))
        end)
        throw({:jreturn, JR.lget(f, :scaledBufferedImageArray)})
    end)
  end


  def jm_createBufferedImage4(this, p_bufferedImage, p_newWidth, p_newHeight) when is_integer(p_newWidth) and is_integer(p_newHeight) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :bufferedImage, p_bufferedImage)
      JR.lset(f, :newWidth, p_newWidth)
      JR.lset(f, :newHeight, p_newHeight)
        throw({:jreturn, JR.call(this, :jm_createBufferedImage5, [JR.lget(f, :bufferedImage), JR.lget(f, :newWidth), JR.lget(f, :newHeight), true])})
    end)
  end


  def jm_createBufferedImage5(this, p_bufferedImage, p_newWidth, p_newHeight, p_scale) when is_integer(p_newWidth) and is_integer(p_newHeight) and is_boolean(p_scale) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :bufferedImage, p_bufferedImage)
      JR.lset(f, :newWidth, p_newWidth)
      JR.lset(f, :newHeight, p_newHeight)
      JR.lset(f, :scale, p_scale)
        throw({:jreturn, JR.call(this, :jm_createBufferedImage6, [JR.lget(f, :bufferedImage), JR.lget(f, :newWidth), JR.lget(f, :newHeight), JR.lget(f, :scale), false])})
    end)
  end


  def jm_createBufferedImage6(this, p_bufferedImage, p_newWidth, p_newHeight, p_scale, p_allowTranslate) when is_integer(p_newWidth) and is_integer(p_newHeight) and is_boolean(p_scale) and is_boolean(p_allowTranslate) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :bufferedImage, p_bufferedImage)
      JR.lset(f, :newWidth, p_newWidth)
      JR.lset(f, :newHeight, p_newHeight)
      JR.lset(f, :scale, p_scale)
      JR.lset(f, :allowTranslate, p_allowTranslate)
        JR.lset(f, :imageData, JR.call(JR.lget(f, :bufferedImage), :jm_getImageData, []))
        JR.lset(f, :width, JR.get(JR.lget(f, :imageData), :width))
        JR.lset(f, :height, JR.get(JR.lget(f, :imageData), :height))
        JR.lset(f, :d_newWidth, (JR.lget(f, :newWidth) * 1.0))
        JR.lset(f, :d_newHeight, (JR.lget(f, :newHeight) * 1.0))
        JR.lset(f, :widthRatio, (JR.lget(f, :d_newWidth) / JR.lget(f, :width)))
        JR.lset(f, :heightRatio, (JR.lget(f, :d_newHeight) / JR.lget(f, :height)))
        JR.lset(f, :ratioX, 1.0)
        JR.lset(f, :ratioY, 1.0)
        if JR.lget(f, :scale) do
            JR.lset(f, :ratioX, JR.lget(f, :widthRatio))
            JR.lset(f, :ratioY, JR.lget(f, :heightRatio))
        end
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_appendfloat, [JR.lget(f, :width)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :FORWARD_SLASH)]), :jm_appendfloat, [JR.lget(f, :height)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :COLON)]), :jm_appendint, [JR.lget(f, :newWidth)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :FORWARD_SLASH)]), :jm_appendint, [JR.lget(f, :newHeight)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :COLON)]), :jm_appendfloat, [JR.lget(f, :widthRatio)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :FORWARD_SLASH)]), :jm_appendfloat, [JR.lget(f, :heightRatio)]), :jm_toString, []), this, JR.get(this, :CREATE_BUFFERED_IMAGE)])
        JR.lset(f, :dx, 0.0)
        JR.lset(f, :dy, 0.0)
        if (!JR.lget(f, :scale) && JR.lget(f, :allowTranslate)) do
            JR.lset(f, :dx, ((((JR.lget(f, :newWidth) * 1.0) - JR.lget(f, :width))) / 2.0))
            JR.lset(f, :dy, ((((JR.lget(f, :newHeight) * 1.0) - JR.lget(f, :height))) / 2.0))
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Translate dx: "]), :jm_appendfloat, [JR.lget(f, :dx)]), :jm_append, [" dy: "]), :jm_appendfloat, [JR.lget(f, :dy)]), :jm_toString, []), this, JR.get(this, :CREATE_BUFFERED_IMAGE)])
        end
        JR.lset(f, :newBufferedImage, Image.jnew(JR.call(BareMain.jstatic_shell(), :jm_getDisplay, []), JR.lget(f, :newWidth), JR.lget(f, :newHeight)))
        JR.lset(f, :gc, GC.jnew(JR.lget(f, :newBufferedImage)))
        JR.lset(f, :affineTransform, Transform.jnew(JR.call(JR.lget(f, :gc), :jm_getDevice, [])))
        JR.call(JR.lget(f, :affineTransform), :jm_scale, [JR.lget(f, :ratioX), JR.lget(f, :ratioY)])
        JR.call(JR.lget(f, :affineTransform), :jm_translate, [JR.lget(f, :dx), JR.lget(f, :dy)])
        JR.call(JR.lget(f, :gc), :jm_setTransform, [JR.lget(f, :affineTransform)])
        JR.call(JR.lget(f, :gc), :jm_setAntialias, [SWT.jstatic_ON()])
        JR.call(JR.lget(f, :gc), :jm_setInterpolation, [SWT.jstatic_HIGH()])
        JR.call(JR.lget(f, :gc), :jm_drawImage, [JR.lget(f, :bufferedImage), 0, 0, JR.get(JR.call(JR.lget(f, :bufferedImage), :jm_getBounds, []), :width), JR.get(JR.call(JR.lget(f, :bufferedImage), :jm_getBounds, []), :height), 0, 0, JR.lget(f, :newWidth), JR.lget(f, :newHeight)])
        JR.call(JR.lget(f, :gc), :jm_dispose, [])
        throw({:jreturn, JR.lget(f, :newBufferedImage)})
    end)
  end


  def jm_drawTransformedImage(this, p_image, p_parent, p_dx, p_dy, p_width, p_height) when is_integer(p_dx) and is_integer(p_dy) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :image, p_image)
      JR.lset(f, :parent, p_parent)
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
        JR.lset(f, :imageCanvas, Canvas.jnew(JR.lget(f, :parent), SWT.jstatic_NONE()))
        JR.call(JR.lget(f, :imageCanvas), :jm_addPaintListener, [ImageUtil_Anon_drawTransformedImage_1.jnew(JR.lget(f, :dx), JR.lget(f, :dy), JR.lget(f, :image), JR.lget(f, :width), JR.lget(f, :height))])
        throw({:jreturn, JR.lget(f, :imageCanvas)})
    end)
  end


  def jm_toString(this, p_bufferedImage) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :bufferedImage, p_bufferedImage)
        JR.lset(f, :commonLabels, CommonLabels.jm_getInstance())
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.lset(f, :imageData, JR.call(JR.lget(f, :bufferedImage), :jm_getImageData, []))
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" org.eclipse.swt.graphics.Image: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.lget(f, :commonLabels), :WIDTH_LABEL)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.int32(JR.get(JR.lget(f, :imageData), :width))])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.lget(f, :commonLabels), :HEIGHT_LABEL)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.int32(JR.get(JR.lget(f, :imageData), :height))])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Type: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.int32(JR.get(JR.lget(f, :imageData), :type))])
        throw({:jreturn, JR.call(JR.lget(f, :stringBuffer), :jm_toString, [])})
    end)
  end
end


