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
# package org.allbinary.business.user.commerce.money.payment

defmodule PaymentData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_MIN(), do: 4
  def jstatic_set_MIN(value), do: JR.static_put(__MODULE__, :MIN, value)
def jstatic_MAX(), do: 19
  def jstatic_set_MAX(value), do: JR.static_put(__MODULE__, :MAX, value)
def jstatic_ADDNEW(), do: "Add New Payment"
  def jstatic_set_ADDNEW(value), do: JR.static_put(__MODULE__, :ADDNEW, value)
def jstatic_VIEW(), do: "View Payment"
  def jstatic_set_VIEW(value), do: JR.static_put(__MODULE__, :VIEW, value)
def jstatic_SELECT(), do: "Select Payment"
  def jstatic_set_SELECT(value), do: JR.static_put(__MODULE__, :SELECT, value)
def jstatic_CHANGE(), do: "Change Payment"
  def jstatic_set_CHANGE(value), do: JR.static_put(__MODULE__, :CHANGE, value)
def jstatic_PAYMENT(), do: "PAYMENT"
  def jstatic_set_PAYMENT(value), do: JR.static_put(__MODULE__, :PAYMENT, value)
def jstatic_METHOD(), do: "PAYMENT_METHOD"
  def jstatic_set_METHOD(value), do: JR.static_put(__MODULE__, :METHOD, value)
def jstatic_ID(), do: "PAYMENT_ID"
  def jstatic_set_ID(value), do: JR.static_put(__MODULE__, :ID, value)
def jstatic_NUMBER(), do: "PAYMENT_NUMBER"
  def jstatic_set_NUMBER(value), do: JR.static_put(__MODULE__, :NUMBER, value)
def jstatic_NAME(), do: "PAYMENT_NAME"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_TYPE(), do: "PAYMENT_TYPE"
  def jstatic_set_TYPE(value), do: JR.static_put(__MODULE__, :TYPE, value)
def jstatic_EXPIRATION(), do: "PAYMENT_EXPIRATION"
  def jstatic_set_EXPIRATION(value), do: JR.static_put(__MODULE__, :EXPIRATION, value)
def jstatic_TENDERTYPE(), do: "PAYMENT_TENDERTYPE"
  def jstatic_set_TENDERTYPE(value), do: JR.static_put(__MODULE__, :TENDERTYPE, value)
def jstatic_TRANSACTIONTYPE(), do: "PAYMENT_TRANSACTIONTYPE"
  def jstatic_set_TRANSACTIONTYPE(value), do: JR.static_put(__MODULE__, :TRANSACTIONTYPE, value)
def jstatic_ABA(), do: "PAYMENT_ABA"
  def jstatic_set_ABA(value), do: JR.static_put(__MODULE__, :ABA, value)
def jstatic_ACCOUNT(), do: "PAYMENT_ACCOUNT"
  def jstatic_set_ACCOUNT(value), do: JR.static_put(__MODULE__, :ACCOUNT, value)
def jstatic_ACCOUNTTYPE(), do: "PAYMENT_ACCOUNTTYPE"
  def jstatic_set_ACCOUNTTYPE(value), do: JR.static_put(__MODULE__, :ACCOUNTTYPE, value)
def jstatic_AUTHORIZATIONCODE(), do: "PAYMENT_AUTHORIZATIONCODE"
  def jstatic_set_AUTHORIZATIONCODE(value), do: JR.static_put(__MODULE__, :AUTHORIZATIONCODE, value)
def jstatic_CHECKNUMBER(), do: "PAYMENT_CHECKNUMBER"
  def jstatic_set_CHECKNUMBER(value), do: JR.static_put(__MODULE__, :CHECKNUMBER, value)
def jstatic_CHECKTYPE(), do: "PAYMENT_CHECKTYPE"
  def jstatic_set_CHECKTYPE(value), do: JR.static_put(__MODULE__, :CHECKTYPE, value)
def jstatic_DRIVERSLICENSE(), do: "PAYMENT_DRIVERSLICENSE"
  def jstatic_set_DRIVERSLICENSE(value), do: JR.static_put(__MODULE__, :DRIVERSLICENSE, value)
def jstatic_MAGNETICINKCHECKREADER(), do: "PAYMENT_MAGNETICINKCHECKREADER"
  def jstatic_set_MAGNETICINKCHECKREADER(value), do: JR.static_put(__MODULE__, :MAGNETICINKCHECKREADER, value)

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


