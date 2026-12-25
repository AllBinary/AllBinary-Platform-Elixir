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
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim

defmodule AuthorizeNetAimData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_X_DELIM_DATA(), do: "x_delim_data"
  def jstatic_set_X_DELIM_DATA(value), do: JR.static_put(__MODULE__, :X_DELIM_DATA, value)
def jstatic_X_DELIM_CHAR(), do: "x_delim_char"
  def jstatic_set_X_DELIM_CHAR(value), do: JR.static_put(__MODULE__, :X_DELIM_CHAR, value)
def jstatic_X_ENCAP_CHAR(), do: "x_encap_char"
  def jstatic_set_X_ENCAP_CHAR(value), do: JR.static_put(__MODULE__, :X_ENCAP_CHAR, value)
def jstatic_X_AUTHENTICATION_INDICATOR(), do: "x_authentication_indicator"
  def jstatic_set_X_AUTHENTICATION_INDICATOR(value), do: JR.static_put(__MODULE__, :X_AUTHENTICATION_INDICATOR, value)
def jstatic_X_CARDHOLDER_AUTHENTICATION_VALUE(), do: "x_cardholder_authentication_value"
  def jstatic_set_X_CARDHOLDER_AUTHENTICATION_VALUE(value), do: JR.static_put(__MODULE__, :X_CARDHOLDER_AUTHENTICATION_VALUE, value)
def jstatic_X_DRIVERS_LICENSE_NUM(), do: "x_drivers_license_num"
  def jstatic_set_X_DRIVERS_LICENSE_NUM(value), do: JR.static_put(__MODULE__, :X_DRIVERS_LICENSE_NUM, value)
def jstatic_X_DRIVERS_LICENSE_STATE(), do: "x_drivers_license_state"
  def jstatic_set_X_DRIVERS_LICENSE_STATE(value), do: JR.static_put(__MODULE__, :X_DRIVERS_LICENSE_STATE, value)
def jstatic_X_DRIVERS_LICENSE_DOB(), do: "x_drivers_license_dob"
  def jstatic_set_X_DRIVERS_LICENSE_DOB(value), do: JR.static_put(__MODULE__, :X_DRIVERS_LICENSE_DOB, value)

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


