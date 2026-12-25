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
# package org.allbinary.business.user.address

defmodule ShippingAddressData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_SETTOBILLINGADDRESS(), do: "Set To Billing Address"
  def jstatic_set_SETTOBILLINGADDRESS(value), do: JR.static_put(__MODULE__, :SETTOBILLINGADDRESS, value)
def jstatic_SELECT(), do: "Select Shipping Address"
  def jstatic_set_SELECT(value), do: JR.static_put(__MODULE__, :SELECT, value)
def jstatic_SELECTNAME(), do: "SELECTSHIPPINGADDRESS"
  def jstatic_set_SELECTNAME(value), do: JR.static_put(__MODULE__, :SELECTNAME, value)
def jstatic_MULTIPLE(), do: "SHIPPINGADDRESSES"
  def jstatic_set_MULTIPLE(value), do: JR.static_put(__MODULE__, :MULTIPLE, value)
def jstatic_SHIPPINGADDRESSES(), do: "SHIPPINGADDRESSES"
  def jstatic_set_SHIPPINGADDRESSES(value), do: JR.static_put(__MODULE__, :SHIPPINGADDRESSES, value)
def jstatic_SHIPPINGADDRESS(), do: "SHIPPINGADDRESS"
  def jstatic_set_SHIPPINGADDRESS(value), do: JR.static_put(__MODULE__, :SHIPPINGADDRESS, value)
def jstatic_ID(), do: "SHIPPINGADDRESS_ID"
  def jstatic_set_ID(value), do: JR.static_put(__MODULE__, :ID, value)
def jstatic_ADDRESS(), do: "SHIPPINGADDRESS_ADDRESS"
  def jstatic_set_ADDRESS(value), do: JR.static_put(__MODULE__, :ADDRESS, value)
def jstatic_NAME(), do: "SHIPPINGADDRESS_NAME"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_STREET(), do: "SHIPPINGADDRESS_STREET"
  def jstatic_set_STREET(value), do: JR.static_put(__MODULE__, :STREET, value)
def jstatic_CITY(), do: "SHIPPINGADDRESS_CITY"
  def jstatic_set_CITY(value), do: JR.static_put(__MODULE__, :CITY, value)
def jstatic_STATE(), do: "SHIPPINGADDRESS_STATE"
  def jstatic_set_STATE(value), do: JR.static_put(__MODULE__, :STATE, value)
def jstatic_CODE(), do: "SHIPPINGADDRESS_CODE"
  def jstatic_set_CODE(value), do: JR.static_put(__MODULE__, :CODE, value)
def jstatic_COUNTRY(), do: "SHIPPINGADDRESS_COUNTRY"
  def jstatic_set_COUNTRY(value), do: JR.static_put(__MODULE__, :COUNTRY, value)
def jstatic_TAX(), do: "SHIPPINGADDRESS_TAX"
  def jstatic_set_TAX(value), do: JR.static_put(__MODULE__, :TAX, value)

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


