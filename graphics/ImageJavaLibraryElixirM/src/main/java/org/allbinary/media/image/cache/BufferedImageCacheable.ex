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
# package org.allbinary.media.image.cache

defmodule BufferedImageCacheable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [CacheableInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setBufferedImage), do: BufferedImage
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :key, nil)
    JR.put(this, :bufferedImage, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_key) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_key)
    this
  end

  def jinit(this, p_key) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :key, p_key)
        __MODULE__.jm_setBufferedImage(this, BufferedImage.jnew(JR.call(p_key, :jm_getWidth, []), JR.call(p_key, :jm_getHeight, []), JR.call(p_key, :jm_getType, [])))
    end)
  end


  def jm_getKey(this) do
    _ = this
    JR.get(this, :key)
  end


  def jm_getBufferedImage(this) do
    _ = this
    JR.get(this, :bufferedImage)
  end


  def jm_setBufferedImage(this, p_bufferedImage) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :bufferedImage, p_bufferedImage)
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.class_name(this)])
        JR.call(l_stringBuffer, :jm_append, [" "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(this, :jm_getKey, []), :jm_toString, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


