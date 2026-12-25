# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.logic

#ActualPlatform
defmodule NullUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(NullUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NULL_OBJECT, nil)
    JR.put(this, :NULL_CLASS, nil)
    JR.put(this, :NULL_OBJECT_ARRAY, nil)
    JR.put(this, :NULL_CHAR_ARRAY, nil)
    JR.put(this, :NULL_BYTE_ARRAY, nil)
    JR.put(this, :NULL_SHORT_ARRAY_ARRAY, nil)
    JR.put(this, :NULL_INT_ARRAY, nil)
    JR.put(this, :NULL_INT_ARRAY_ARRAY, nil)
    JR.put(this, :NULL_INT_ARRAY_ARRAY_ARRAY, nil)
    JR.put(this, :NULL_FLOAT_ARRAY, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NULL_OBJECT, JObject.jnew())
        JR.rput(this, :NULL_CLASS, JR.class_name(JR.get(this, :NULL_OBJECT)))
        JR.rput(this, :NULL_OBJECT_ARRAY, JR.anew(0, nil))
        JR.rput(this, :NULL_CHAR_ARRAY, JR.anew(0, 0, "C"))
        JR.rput(this, :NULL_BYTE_ARRAY, JR.anew(0, 0, "B"))
        JR.rput(this, :NULL_SHORT_ARRAY_ARRAY, JR.anew_of(0, fn -> JR.anew(0, 0) end))
        JR.rput(this, :NULL_INT_ARRAY, JR.anew(0, 0, "I"))
        JR.rput(this, :NULL_INT_ARRAY_ARRAY, JR.anew_of(0, fn -> JR.anew(0, 0) end))
        JR.rput(this, :NULL_INT_ARRAY_ARRAY_ARRAY, JR.anew_of(0, fn -> JR.anew_of(0, fn -> JR.anew(0, 0) end) end))
        JR.rput(this, :NULL_FLOAT_ARRAY, JR.anew(0, 0.0, "F"))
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
    JR.class_init(__MODULE__)
    NullUtil.jstatic_instance()
  end
end


