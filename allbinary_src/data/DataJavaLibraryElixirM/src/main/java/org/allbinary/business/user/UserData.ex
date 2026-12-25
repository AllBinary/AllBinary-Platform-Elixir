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
# package org.allbinary.business.user

defmodule UserData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_MAXLEN(), do: JR.static_get(__MODULE__, :MAXLEN, fn -> 250 end)
  def jstatic_set_MAXLEN(value), do: JR.static_put(__MODULE__, :MAXLEN, value)
def jstatic_NAME(), do: "USER_NAME"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_USERNAME(), do: "CUSTOMER_USER_NAME"
  def jstatic_set_USERNAME(value), do: JR.static_put(__MODULE__, :USERNAME, value)
def jstatic_PASSWORD(), do: "CUSTOMER_PASSWORD"
  def jstatic_set_PASSWORD(value), do: JR.static_put(__MODULE__, :PASSWORD, value)
def jstatic_PREFIXNAME(), do: "CUSTOMER_PREFIX_NAME"
  def jstatic_set_PREFIXNAME(value), do: JR.static_put(__MODULE__, :PREFIXNAME, value)
def jstatic_FIRSTNAME(), do: "CUSTOMER_FIRST_NAME"
  def jstatic_set_FIRSTNAME(value), do: JR.static_put(__MODULE__, :FIRSTNAME, value)
def jstatic_LASTNAME(), do: "CUSTOMER_LAST_NAME"
  def jstatic_set_LASTNAME(value), do: JR.static_put(__MODULE__, :LASTNAME, value)
def jstatic_MIDDLENAME(), do: "CUSTOMER_MIDDLE_NAME"
  def jstatic_set_MIDDLENAME(value), do: JR.static_put(__MODULE__, :MIDDLENAME, value)
def jstatic_SUFFIXNAME(), do: "CUSTOMER_SUFFIX_NAME"
  def jstatic_set_SUFFIXNAME(value), do: JR.static_put(__MODULE__, :SUFFIXNAME, value)
def jstatic_COMPANY(), do: "CUSTOMER_COMPANY"
  def jstatic_set_COMPANY(value), do: JR.static_put(__MODULE__, :COMPANY, value)
def jstatic_POSITIONATCOMPANY(), do: "CUSTOMER_POSITION_AT_COMPANY"
  def jstatic_set_POSITIONATCOMPANY(value), do: JR.static_put(__MODULE__, :POSITIONATCOMPANY, value)
def jstatic_MAINEMAIL(), do: "CUSTOMER_MAIN_EMAIL"
  def jstatic_set_MAINEMAIL(value), do: JR.static_put(__MODULE__, :MAINEMAIL, value)
def jstatic_SECONDARYEMAIL(), do: "CUSTOMER_SECONDARY_EMAIL"
  def jstatic_set_SECONDARYEMAIL(value), do: JR.static_put(__MODULE__, :SECONDARYEMAIL, value)
def jstatic_HOMEPHONE(), do: "CUSTOMER_HOME_PHONE"
  def jstatic_set_HOMEPHONE(value), do: JR.static_put(__MODULE__, :HOMEPHONE, value)
def jstatic_CELLPHONE(), do: "CUSTOMER_CELL_PHONE"
  def jstatic_set_CELLPHONE(value), do: JR.static_put(__MODULE__, :CELLPHONE, value)
def jstatic_WORKPHONE(), do: "CUSTOMER_WORK_PHONE"
  def jstatic_set_WORKPHONE(value), do: JR.static_put(__MODULE__, :WORKPHONE, value)
def jstatic_OTHERCONTACT(), do: "CUSTOMER_OTHER_CONTACT"
  def jstatic_set_OTHERCONTACT(value), do: JR.static_put(__MODULE__, :OTHERCONTACT, value)
def jstatic_ELECTRONICDEVICE(), do: "CUSTOMER_ELECTRONIC_DEVICE"
  def jstatic_set_ELECTRONICDEVICE(value), do: JR.static_put(__MODULE__, :ELECTRONICDEVICE, value)
def jstatic_FAX(), do: "CUSTOMER_FAX"
  def jstatic_set_FAX(value), do: JR.static_put(__MODULE__, :FAX, value)
def jstatic_SECRET(), do: "CUSTOMER_SECRET"
  def jstatic_set_SECRET(value), do: JR.static_put(__MODULE__, :SECRET, value)
def jstatic_PERMISSIONS(), do: "CUSTOMER_PERMISSIONS"
  def jstatic_set_PERMISSIONS(value), do: JR.static_put(__MODULE__, :PERMISSIONS, value)
def jstatic_CONFIGURATION(), do: "CUSTOMER_CONFIGURATION"
  def jstatic_set_CONFIGURATION(value), do: JR.static_put(__MODULE__, :CONFIGURATION, value)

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


