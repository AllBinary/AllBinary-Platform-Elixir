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

defmodule BillingAddressData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_MAX(), do: 255
  def jstatic_set_MAX(value), do: JR.static_put(__MODULE__, :MAX, value)
def jstatic_MIN(), do: 0
  def jstatic_set_MIN(value), do: JR.static_put(__MODULE__, :MIN, value)
def jstatic_MULTIPLE(), do: "BILLINGADDRESSES"
  def jstatic_set_MULTIPLE(value), do: JR.static_put(__MODULE__, :MULTIPLE, value)
def jstatic_STATES(), do: "BILLINGADDRESS_STATES"
  def jstatic_set_STATES(value), do: JR.static_put(__MODULE__, :STATES, value)
def jstatic_SETTOSHIPPINGADDRESS(), do: "Set To Shipping Address"
  def jstatic_set_SETTOSHIPPINGADDRESS(value), do: JR.static_put(__MODULE__, :SETTOSHIPPINGADDRESS, value)
def jstatic_SELECT(), do: "Select Billing Address"
  def jstatic_set_SELECT(value), do: JR.static_put(__MODULE__, :SELECT, value)
def jstatic_SETTOSHIPPINGADDRESSNAME(), do: "SETTOSHIPPINGADDRESS"
  def jstatic_set_SETTOSHIPPINGADDRESSNAME(value), do: JR.static_put(__MODULE__, :SETTOSHIPPINGADDRESSNAME, value)
def jstatic_BILLINGADDRESSES(), do: "BILLINGADDRESSES"
  def jstatic_set_BILLINGADDRESSES(value), do: JR.static_put(__MODULE__, :BILLINGADDRESSES, value)
def jstatic_BILLINGADDRESS(), do: "BILLINGADDRESS"
  def jstatic_set_BILLINGADDRESS(value), do: JR.static_put(__MODULE__, :BILLINGADDRESS, value)
def jstatic_ID(), do: "BILLINGADDRESS_ID"
  def jstatic_set_ID(value), do: JR.static_put(__MODULE__, :ID, value)
def jstatic_ADDRESS(), do: "BILLINGADDRESS_ADDRESS"
  def jstatic_set_ADDRESS(value), do: JR.static_put(__MODULE__, :ADDRESS, value)
def jstatic_NAME(), do: "BILLINGADDRESS_NAME"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_STREET(), do: "BILLINGADDRESS_STREET"
  def jstatic_set_STREET(value), do: JR.static_put(__MODULE__, :STREET, value)
def jstatic_CITY(), do: "BILLINGADDRESS_CITY"
  def jstatic_set_CITY(value), do: JR.static_put(__MODULE__, :CITY, value)
def jstatic_STATE(), do: "BILLINGADDRESS_STATE"
  def jstatic_set_STATE(value), do: JR.static_put(__MODULE__, :STATE, value)
def jstatic_CODE(), do: "BILLINGADDRESS_CODE"
  def jstatic_set_CODE(value), do: JR.static_put(__MODULE__, :CODE, value)
def jstatic_COUNTRY(), do: "BILLINGADDRESS_COUNTRY"
  def jstatic_set_COUNTRY(value), do: JR.static_put(__MODULE__, :COUNTRY, value)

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


