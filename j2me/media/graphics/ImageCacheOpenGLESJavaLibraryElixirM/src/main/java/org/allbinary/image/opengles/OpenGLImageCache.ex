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

  def jrc(), do: 1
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
        JR.rput(this, :imageCache, ImageCacheFactory.jm_getInstance())
        JR.rput(this, :preResourceImageUtil, PreResourceImageUtil.jm_getInstance())
        JR.rput(this, :gl, NullGL10.jstatic_NULL_GL10())
        JR.rput(this, :lock, SynchObject.jnew())
        JR.rput(this, :list, BasicArrayListD.jnew())
        JR.rput(this, :renderer, AllBinaryRendererBase3.jnew())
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
      _ = nil
        JR.rput(this, :renderer, p_renderer)
    end)
  end


  def jm_update(this, p_gl) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :gl, p_gl)
        JR.synchronized(JR.get(this, :lock), fn ->
            (jloop_n77970 = fn jloop_n77970, l_index ->
              if (l_index >= 0) do
                l_openGLESImage = (JR.aget(JR.get(JR.get(this, :list), :objectArray), l_index))
                if (l_openGLESImage != OpenGLESImage.jstatic_NULL_OPENGL_IMAGE()) do
                    JR.call(l_openGLESImage, :jm_set, [p_gl])
                end
                jloop_n77970.(jloop_n77970, JR.int32(l_index - 1))
              end
            end
            jloop_n77970.(jloop_n77970, JR.int32(JR.call(JR.get(this, :list), :jm_size, []) - 1)))
        end)
    end)
  end


  def jm_createImage(this, p_caller, p_width, p_height) when (is_binary(p_caller) or is_nil(p_caller)) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
        JR.lset(f, :textureSize, JR.lget(f, :width))
        if (JR.lget(f, :height) > JR.lget(f, :width)) do
            JR.lset(f, :textureSize, JR.lget(f, :height))
        end
        JR.jwhile(fn -> ((rem(JR.lget(f, :textureSize), 4)) != 0) end, fn ->
            JR.lpostinc(f, :textureSize, 1, :int32)
        end)
        JR.lset(f, :width, JR.lget(f, :textureSize))
        JR.lset(f, :height, JR.lget(f, :textureSize))
        l_image2 = JR.call(JR.get(this, :imageCache), :jm_get, [p_caller, JR.lget(f, :width), JR.lget(f, :height)])
        l_image = JR.call(JR.get(this, :preResourceImageUtil), :jm_encapsulate, [l_image2])
        JR.synchronized(JR.get(this, :lock), fn ->
            if (l_image != NullImage.jstatic_NULL_IMAGE()) do
                JR.call(JR.get(this, :list), :jm_add, [l_image])
            end
        end)
        throw({:jreturn, l_image})
    end)
  end

  def jm_createImage(this, a1, a2, a3), do: JR.scall(ImageCache, :jm_createImage, [this, a1, a2, a3])


  def jm_createImageFromInputStream(this, p_key, p_inputStream) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_cachedImage = JR.call(JR.get(this, :imageCache), :jm_getWithKey, [p_key])
        l_image = JR.call(JR.get(this, :preResourceImageUtil), :jm_encapsulate, [l_cachedImage])
        JR.synchronized(JR.get(this, :lock), fn ->
            if (l_image != NullImage.jstatic_NULL_IMAGE()) do
                JR.call(JR.get(this, :list), :jm_add, [l_image])
            end
        end)
        throw({:jreturn, l_image})
    end)
  end


  def jm_getGlP(this) do
    _ = this
    JR.get(this, :gl)
  end


  def jm_init(this, p_image) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.synchronized(JR.get(this, :lock), fn ->
                if JR.call(JR.get(this, :list), :jm_contains, [p_image]) do
                    throw({:jexception, JR.exception("RuntimeException", "")})
                end
                JR.call(JR.get(this, :list), :jm_add, [p_image])
            end)
            JR.call(JR.get(this, :renderer), :jm_add, [p_image])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :INIT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


