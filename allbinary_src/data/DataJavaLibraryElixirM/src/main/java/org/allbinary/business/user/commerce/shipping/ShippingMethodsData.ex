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

defmodule ShippingMethodsData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_SHIPPINGMETHODSORDERSUMMARIES(), do: "SHIPPINGMETHODS_ORDERSUMMARIES"
  def jstatic_set_SHIPPINGMETHODSORDERSUMMARIES(value), do: JR.static_put(__MODULE__, :SHIPPINGMETHODSORDERSUMMARIES, value)
def jstatic_SHIPPINGMETHODORDERSUMMARY(), do: "SHIPPINGMETHOD_ORDERSUMMARY"
  def jstatic_set_SHIPPINGMETHODORDERSUMMARY(value), do: JR.static_put(__MODULE__, :SHIPPINGMETHODORDERSUMMARY, value)
def jstatic_SHIPPINGMETHODS(), do: "SHIPPINGMETHODS"
  def jstatic_set_SHIPPINGMETHODS(value), do: JR.static_put(__MODULE__, :SHIPPINGMETHODS, value)
def jstatic_NAME(), do: "SHIPPINGMETHODS_NAME"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_SHIPPINGCOST(), do: "SHIPPINGMETHOD_SHIPPINGCOST"
  def jstatic_set_SHIPPINGCOST(value), do: JR.static_put(__MODULE__, :SHIPPINGCOST, value)
def jstatic_TAXRATE(), do: "SHIPPINGMETHOD_TAXRATE"
  def jstatic_set_TAXRATE(value), do: JR.static_put(__MODULE__, :TAXRATE, value)
def jstatic_SUBTOTAL(), do: "SHIPPINGMETHOD_SUBTOTAL"
  def jstatic_set_SUBTOTAL(value), do: JR.static_put(__MODULE__, :SUBTOTAL, value)
def jstatic_TAX(), do: "SHIPPINGMETHOD_TAX"
  def jstatic_set_TAX(value), do: JR.static_put(__MODULE__, :TAX, value)
def jstatic_TOTAL(), do: "SHIPPINGMETHOD_TOTAL"
  def jstatic_set_TOTAL(value), do: JR.static_put(__MODULE__, :TOTAL, value)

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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end
end


