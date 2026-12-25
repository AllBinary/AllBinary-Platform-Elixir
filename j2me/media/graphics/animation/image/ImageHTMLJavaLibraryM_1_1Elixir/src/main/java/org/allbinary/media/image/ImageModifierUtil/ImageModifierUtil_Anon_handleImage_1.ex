# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.image.ImageModifierUtil

defmodule ImageModifierUtil_Anon_handleImage_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Callback
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onSuccess), do: JObject
  def jparam_type(:jm_onFailure), do: J.Throwable
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :image, nil)
    JR.put(this, :imageArray, nil)
    JR.put(this, :index, 0)
    JR.put(this, :image3, nil)
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_image, p_imageArray, p_index, p_image3, p_jouter) when is_integer(p_index) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_image, p_imageArray, p_index, p_image3, p_jouter)
    this
  end

  def jinit(this, p_image, p_imageArray, p_index, p_image3, p_jouter) when is_integer(p_index) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        Callback.jinit(this)
        ImageModifierUtil_Anon_handleImage_1.jinitfields(this)
        JR.rput(this, :image, p_image)
        JR.rput(this, :imageArray, p_imageArray)
        JR.put(this, :index, p_index)
        JR.rput(this, :image3, p_image3)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_onSuccess(this, p_resource) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_logUtil = LogUtil.jm_getInstance()
        JR.call(l_logUtil, :jm_putF, [JR.str(JR.get(JR.get(JR.get(this, :jouter), :resourceCallbackStrings), :DONE)) <> JR.str(JR.call(JR.get(this, :image), :jm_getName, [])), this, JR.get(JR.get(JR.get(this, :jouter), :resourceCallbackStrings), :HANDLE_IMAGE)])
        JR.call(JR.get(this, :jouter), :jm_copy, [JR.get(this, :imageArray), JR.get(this, :index), JR.get(this, :image), JR.get(this, :image3)])
    end)
  end


  def jm_onFailure(this, p_e) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_logUtil = LogUtil.jm_getInstance()
        JR.call(l_logUtil, :jm_putF, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(JR.get(this, :jouter), :commonStrings), :EXCEPTION_LABEL)]), :jm_append, [JR.get(JR.get(JR.get(this, :jouter), :resourceCallbackStrings), :ERROR)]), :jm_append, [JR.call(JR.get(this, :image), :jm_getName, [])]), :jm_toString, []), this, JR.get(JR.get(JR.get(this, :jouter), :resourceCallbackStrings), :HANDLE_IMAGE)])
    end)
  end
end


