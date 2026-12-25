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
# package org.allbinary.business.user.commerce.shipping

defmodule ShippingMethodData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_DESCRIPTION(), do: "SHIPPINGMETHOD_DESCRIPTION"
  def jstatic_set_DESCRIPTION(value), do: JR.static_put(__MODULE__, :DESCRIPTION, value)
def jstatic_DEFAULT(), do: "SHIPPINGMETHOD_DEFAULT"
  def jstatic_set_DEFAULT(value), do: JR.static_put(__MODULE__, :DEFAULT, value)
def jstatic_NAME(), do: "SHIPPINGMETHOD_NAME"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_GROUP(), do: "SHIPPINGMETHOD_GROUP"
  def jstatic_set_GROUP(value), do: JR.static_put(__MODULE__, :GROUP, value)
def jstatic_COST(), do: "SHIPPINGMETHOD_COST"
  def jstatic_set_COST(value), do: JR.static_put(__MODULE__, :COST, value)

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


