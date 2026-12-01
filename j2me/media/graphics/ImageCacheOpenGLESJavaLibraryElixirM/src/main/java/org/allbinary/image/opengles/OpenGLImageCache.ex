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
# package org.allbinary.image.opengles

#ImageCacheOpenGLESJavaLibrary
defmodule OpenGLImageCache do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: ImageCache
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addListener), do: JObject
  def jparam_type(:jm_update), do: GL10
  def jparam_type(:jm_init), do: MidpImage
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :imageCache, nil)
    JR.put(this, :preResourceImageUtil, nil)
    JR.put(this, :gl, nil)
    JR.put(this, :lock, nil)
    JR.put(this, :list, nil)
    JR.put(this, :renderer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :imageCache, ImageCacheFactory.jm_getInstance())
        JR.put(this, :preResourceImageUtil, PreResourceImageUtil.jm_getInstance())
        JR.put(this, :gl, NullGL10.jstatic_NULL_GL10())
        JR.put(this, :lock, SynchObject.jnew())
        JR.put(this, :list, BasicArrayListD.jnew())
        JR.put(this, :renderer, AllBinaryRendererBase3.jnew())
    nil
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
      ImageCache.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_addListener(this, p_renderer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :renderer, p_renderer)
        JR.put(this, :renderer, JR.lget(f, :renderer))
    end)
  end


  def jm_update(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
        JR.put(this, :gl, JR.lget(f, :gl))
        (
            JR.lset(f, :index, JR.int32(JR.call(JR.get(this, :list), :jm_size, []) - 1))
            JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
                JR.lset(f, :openGLESImage, (JR.aget(JR.get(JR.get(this, :list), :objectArray), JR.lget(f, :index))))
                if (JR.lget(f, :openGLESImage) != OpenGLESImage.jstatic_NULL_OPENGL_IMAGE()) do
                    JR.call(JR.lget(f, :openGLESImage), :jm_set, [JR.lget(f, :gl)])
                end
            end)
        )
    end)
  end


  def jm_createImage(this, p_caller, p_width, p_height) when (is_binary(p_caller) or is_nil(p_caller)) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :caller, p_caller)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
        JR.lset(f, :textureSize, JR.lget(f, :width))
        if (JR.lget(f, :height) > JR.lget(f, :width)) do
            JR.lset(f, :textureSize, JR.lget(f, :height))
        end
        JR.jwhile(fn -> ((rem(JR.lget(f, :textureSize), 4)) != 0) end, fn ->
            JR.lpostinc(f, :textureSize, 1)
        end)
        JR.lset(f, :width, JR.lget(f, :textureSize))
        JR.lset(f, :height, JR.lget(f, :textureSize))
        JR.lset(f, :image2, JR.call(JR.get(this, :imageCache), :jm_get, [JR.lget(f, :caller), JR.lget(f, :width), JR.lget(f, :height)]))
        JR.lset(f, :image, JR.call(JR.get(this, :preResourceImageUtil), :jm_encapsulate, [JR.lget(f, :image2)]))
        (
            if (JR.lget(f, :image) != NullImage.jstatic_NULL_IMAGE()) do
                JR.call(JR.get(this, :list), :jm_add, [JR.lget(f, :image)])
            end
        )
        throw({:jreturn, JR.lget(f, :image)})
    end)
  end

  def jm_createImage(this, a1, a2, a3), do: JR.scall(ImageCache, :jm_createImage, [this, a1, a2, a3])


  def jm_createImageFromInputStream(this, p_key, p_inputStream) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :key, p_key)
      JR.lset(f, :inputStream, p_inputStream)
        JR.lset(f, :cachedImage, JR.call(JR.get(this, :imageCache), :jm_getWithKey, [JR.lget(f, :key)]))
        JR.lset(f, :image, JR.call(JR.get(this, :preResourceImageUtil), :jm_encapsulate, [JR.lget(f, :cachedImage)]))
        (
            if (JR.lget(f, :image) != NullImage.jstatic_NULL_IMAGE()) do
                JR.call(JR.get(this, :list), :jm_add, [JR.lget(f, :image)])
            end
        )
        throw({:jreturn, JR.lget(f, :image)})
    end)
  end


  def jm_getGlP(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :gl)})
    end)
  end


  def jm_init(this, p_image) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :image, p_image)
        try do
            (
                if JR.call(JR.get(this, :list), :jm_contains, [JR.lget(f, :image)]) do
                    throw({:jexception, JR.exception("RuntimeException", "")})
                end
                JR.call(JR.get(this, :list), :jm_add, [JR.lget(f, :image)])
            )
            JR.call(JR.get(this, :renderer), :jm_add, [JR.lget(f, :image)])
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :INIT), JR.lget(f, :e)])
        end
    end)
  end
end


