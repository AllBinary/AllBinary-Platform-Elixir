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
# package org.allbinary

defmodule DisposalUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_disposeImage), do: MidpImage
  def jparam_type(:jm_disposeResource), do: Resource
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> DisposalUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :commonStrings, CommonStrings.jm_getInstance())
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, DisposalUtil.jstatic_instance()})
    end)
  end


  def jm_disposeImage(this, p_image) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :image, p_image)
        if (JR.lget(f, :image) == nil) do
            throw({:jreturn, nil})
        end
        if JR.call(JR.lget(f, :image), :jm_isMutable, []) do
            JR.lset(f, :mutableImage, JR.lget(f, :image))
            JR.call(this, :jm_disposeResource, [JR.call(JR.lget(f, :mutableImage), :jm_getImage, [])])
        else
            nil
        end
    end)
  end


  def jm_disposeResource(this, p_resource) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :resource, p_resource)
        if !JR.call(JR.lget(f, :resource), :jm_isDisposed, []) do
            IO.puts(JR.str(JR.get(JR.get(this, :commonStrings), :CLOSE)))
            JR.call(JR.lget(f, :resource), :jm_dispose, [])
        end
    end)
  end
end


