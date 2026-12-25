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
# package org.allbinary.media.image.comparison

defmodule ImageComparisonResultFrameCacheable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [CacheableInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setFrame), do: J.Long
  def jparam_type(:jm_setImageComparisonResult), do: ImageComparisonResult
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :frame, nil)
    JR.put(this, :imageComparisonResult, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_imageComparisonResult, p_frame) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_imageComparisonResult, p_frame)
    this
  end

  def jinit(this, p_imageComparisonResult, p_frame) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setImageComparisonResult, [p_imageComparisonResult])
        JR.rput(this, :frame, p_frame)
    end)
  end


  def jm_getKey(this) do
    _ = this
    JR.get(this, :frame)
  end


  def jm_getFrame(this) do
    _ = this
    JR.get(this, :frame)
  end


  def jm_setFrame(this, p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :frame, p_frame)
    end)
  end


  def jm_getImageComparisonResult(this) do
    _ = this
    JR.get(this, :imageComparisonResult)
  end


  def jm_setImageComparisonResult(this, p_imageComparisonResult) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :imageComparisonResult, p_imageComparisonResult)
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.class_name(this)])
        JR.call(l_stringBuffer, :jm_append, [" Frame: "])
        JR.call(l_stringBuffer, :jm_appendlong, [JR.call(this, :jm_getFrame, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


