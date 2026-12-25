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

defmodule ImageCopyUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_createImageForRotation), do: MidpImage
  def jparam_type(:jm_createImage), do: MidpImage
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ImageCopyUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :imageCreationUtil, nil)
    JR.put(this, :anchor, 0)
    JR.put(this, :gameFeatureFactory, nil)
    JR.put(this, :features, nil)
    JR.put(this, :NO_COPY, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :imageCreationUtil, ImageCreationUtil.jm_getInstance())
        JR.put(this, :anchor, Anchor.jstatic_TOP_LEFT())
        JR.rput(this, :gameFeatureFactory, GameFeatureFactory.jm_getInstance())
        JR.rput(this, :features, Features.jm_getInstance())
        JR.rput(this, :NO_COPY, "J2ME does not need to copy images after initial loading")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ImageCopyUtil.jstatic_instance()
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


  def jm_createImageForRotation(this, p_originalImage) do
    _ = this
    JR.call(this, :jm_createImage, [p_originalImage])
  end


  def jm_createImage(this, p_originalImage) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :gameFeatureFactory), :POST_IMAGE_LOADING_MODIFICATION)]) do
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(this, :NO_COPY), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.exception("Exception", "")])
            throw({:jreturn, p_originalImage})
        end
        l_image = JR.call(JR.get(this, :imageCreationUtil), :jm_createImageWH, [JR.call(p_originalImage, :jm_getWidth, []), JR.call(p_originalImage, :jm_getHeight, [])])
        if JR.call(l_image, :jm_isMutable, []) do
            JR.call(JR.call(l_image, :jm_getGraphics, []), :jm_drawImage, [p_originalImage, 0, 0, JR.get(this, :anchor)])
            throw({:jreturn, l_image})
        else
            throw({:jexception, JR.exception("Exception", "Not Mutable")})
        end
    end)
  end


  def jm_createImageScale(this, p_originalImage, p_canvasScale, p_resize) when is_number(p_canvasScale) and is_boolean(p_resize) do
    p_canvasScale = JR.f32(p_canvasScale)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(JR.get(this, :gameFeatureFactory), :POST_IMAGE_LOADING_MODIFICATION)]) do
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(this, :NO_COPY), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.exception("Exception", "")])
            throw({:jreturn, p_originalImage})
        end
        JR.lset(f, :newWidth, JR.int32(JR.d2i(((JR.i2f(JR.call(p_originalImage, :jm_getWidth, [])) * p_canvasScale)))))
        JR.lset(f, :newHeight, JR.int32(JR.d2i(((JR.i2f(JR.call(p_originalImage, :jm_getHeight, [])) * p_canvasScale)))))
        if p_resize do
            if (JR.lget(f, :newWidth) < JR.lget(f, :newHeight)) do
                JR.lset(f, :newWidth, JR.lget(f, :newHeight))
            end
            if (JR.lget(f, :newHeight) < JR.lget(f, :newWidth)) do
                JR.lset(f, :newHeight, JR.lget(f, :newWidth))
            end
        end
        l_image = JR.call(JR.get(this, :imageCreationUtil), :jm_createImageWH, [JR.lget(f, :newWidth), JR.lget(f, :newHeight)])
        if JR.call(l_image, :jm_isMutable, []) do
            l_halfWidthDelta = div((JR.int32(JR.lget(f, :newWidth) - JR.call(p_originalImage, :jm_getWidth, []))), 2)
            l_halfHeightDelta = div((JR.int32(JR.lget(f, :newHeight) - JR.call(p_originalImage, :jm_getHeight, []))), 2)
            l_graphics = JR.call(l_image, :jm_getGraphics, [])
            JR.call(l_graphics, :jm_drawImage, [p_originalImage, l_halfWidthDelta, l_halfHeightDelta, JR.get(this, :anchor)])
            throw({:jreturn, l_image})
        else
            throw({:jexception, JR.exception("Exception", "Not Mutable")})
        end
    end)
  end
end


