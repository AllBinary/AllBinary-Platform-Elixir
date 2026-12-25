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
# package org.allbinary.logic.java.characters

defmodule CharacterSetData do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CharacterSetData.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :US_ASCII, nil)
    JR.put(this, :ISO_8859_1, nil)
    JR.put(this, :UTF_8, nil)
    JR.put(this, :UTF_16, nil)
    JR.put(this, :UTF_16BE, nil)
    JR.put(this, :UTF_16LE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :US_ASCII, "US-ASCII")
        JR.rput(this, :ISO_8859_1, "ISO-8859-1")
        JR.rput(this, :UTF_8, "UTF-8")
        JR.rput(this, :UTF_16, "UTF-16")
        JR.rput(this, :UTF_16BE, "UTF-16BE")
        JR.rput(this, :UTF_16LE, "UTF-16LE")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    CharacterSetData.jstatic_instance()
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
end


