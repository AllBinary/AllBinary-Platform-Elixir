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
# package org.allbinary.string

defmodule CommonPhoneStrings do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CommonPhoneStrings.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :UP, nil)
    JR.put(this, :DOWN, nil)
    JR.put(this, :LEFT, nil)
    JR.put(this, :RIGHT, nil)
    JR.put(this, :ZERO, nil)
    JR.put(this, :ONE, nil)
    JR.put(this, :TWO, nil)
    JR.put(this, :THREE, nil)
    JR.put(this, :FOUR, nil)
    JR.put(this, :FIVE, nil)
    JR.put(this, :SIX, nil)
    JR.put(this, :SEVEN, nil)
    JR.put(this, :EIGHT, nil)
    JR.put(this, :NINE, nil)
    JR.put(this, :POUND, nil)
    JR.put(this, :STAR, nil)
    JR.put(this, :FIRE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :UP, "UP")
        JR.rput(this, :DOWN, "DOWN")
        JR.rput(this, :LEFT, "LEFT")
        JR.rput(this, :RIGHT, "RIGHT")
        JR.rput(this, :ZERO, "0")
        JR.rput(this, :ONE, "1")
        JR.rput(this, :TWO, "2")
        JR.rput(this, :THREE, "3")
        JR.rput(this, :FOUR, "4")
        JR.rput(this, :FIVE, "5")
        JR.rput(this, :SIX, "6")
        JR.rput(this, :SEVEN, "7")
        JR.rput(this, :EIGHT, "8")
        JR.rput(this, :NINE, "9")
        JR.rput(this, :POUND, "\#")
        JR.rput(this, :STAR, "*")
        JR.rput(this, :FIRE, "FIRE")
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
    CommonPhoneStrings.jstatic_instance()
  end
end


