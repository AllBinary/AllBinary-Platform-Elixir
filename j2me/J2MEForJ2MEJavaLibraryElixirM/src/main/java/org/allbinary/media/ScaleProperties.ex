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
# package org.allbinary.media

defmodule ScaleProperties do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ScaleProperties.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :scaleX, 0.0)
    JR.put(this, :scaleY, 0.0)
    JR.put(this, :scaleWidth, 0)
    JR.put(this, :scaleHeight, 0)
    JR.put(this, :shouldScale, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :scaleX, 1.0)
        JR.put(this, :scaleY, 1.0)
        
        
        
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


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :COLON_SEP)]), :jm_appendboolean, [JR.get(this, :shouldScale)]), :jm_append, ["scaleX: "]), :jm_appendfloat, [JR.get(this, :scaleX)]), :jm_append, ["scaleY: "]), :jm_appendfloat, [JR.get(this, :scaleY)]), :jm_append, ["scaleWidth: "]), :jm_appendint, [JR.get(this, :scaleWidth)]), :jm_append, ["scaleHeight: "]), :jm_appendint, [JR.get(this, :scaleHeight)]), :jm_toString, [])})
    end)
  end
end


