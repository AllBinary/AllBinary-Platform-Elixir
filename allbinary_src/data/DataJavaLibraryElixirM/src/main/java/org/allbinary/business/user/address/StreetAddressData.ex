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

defmodule StreetAddressData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_MAX(), do: 255
  def jstatic_set_MAX(value), do: JR.static_put(__MODULE__, :MAX, value)
def jstatic_MIN(), do: 0
  def jstatic_set_MIN(value), do: JR.static_put(__MODULE__, :MIN, value)
def jstatic_FORM(), do: "FORM"
  def jstatic_set_FORM(value), do: JR.static_put(__MODULE__, :FORM, value)
def jstatic_STATES(), do: "STATES"
  def jstatic_set_STATES(value), do: JR.static_put(__MODULE__, :STATES, value)
def jstatic_NUMBEROFADDRESSES(), do: "STREETADDRESS_NUMBEROFADDRESSES"
  def jstatic_set_NUMBEROFADDRESSES(value), do: JR.static_put(__MODULE__, :NUMBEROFADDRESSES, value)
def jstatic_ID(), do: "STREETADDRESS_ID"
  def jstatic_set_ID(value), do: JR.static_put(__MODULE__, :ID, value)
def jstatic_DEFAULT(), do: "STREETADDRESS_DEFAULT_ADDRESS"
  def jstatic_set_DEFAULT(value), do: JR.static_put(__MODULE__, :DEFAULT, value)
def jstatic_ADDRESS(), do: "STREETADDRESS_ADDRESS"
  def jstatic_set_ADDRESS(value), do: JR.static_put(__MODULE__, :ADDRESS, value)
def jstatic_NAME(), do: "STREETADDRESS_NAME"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_STREET(), do: "STREETADDRESS_STREET"
  def jstatic_set_STREET(value), do: JR.static_put(__MODULE__, :STREET, value)
def jstatic_CITY(), do: "STREETADDRESS_CITY"
  def jstatic_set_CITY(value), do: JR.static_put(__MODULE__, :CITY, value)
def jstatic_STATE(), do: "STREETADDRESS_STATE"
  def jstatic_set_STATE(value), do: JR.static_put(__MODULE__, :STATE, value)
def jstatic_CODE(), do: "STREETADDRESS_CODE"
  def jstatic_set_CODE(value), do: JR.static_put(__MODULE__, :CODE, value)
def jstatic_COUNTRY(), do: "STREETADDRESS_COUNTRY"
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


