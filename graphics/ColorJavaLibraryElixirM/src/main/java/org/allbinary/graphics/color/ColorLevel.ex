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
# package org.allbinary.graphics.color

defmodule ColorLevel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_COLOR_MASK(), do: JR.int32(0x00FFFFFF)
  def jstatic_set_COLOR_MASK(value), do: JR.static_put(__MODULE__, :COLOR_MASK, value)
def jstatic_MIN(), do: JR.int32(0x44)
  def jstatic_set_MIN(value), do: JR.static_put(__MODULE__, :MIN, value)
def jstatic_AVG(), do: JR.int32(0x77)
  def jstatic_set_AVG(value), do: JR.static_put(__MODULE__, :AVG, value)
def jstatic_LIGHT(), do: JR.int32(0xAA)
  def jstatic_set_LIGHT(value), do: JR.static_put(__MODULE__, :LIGHT, value)
def jstatic_HIGH(), do: JR.int32(0xEE)
  def jstatic_set_HIGH(value), do: JR.static_put(__MODULE__, :HIGH, value)

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end
end


