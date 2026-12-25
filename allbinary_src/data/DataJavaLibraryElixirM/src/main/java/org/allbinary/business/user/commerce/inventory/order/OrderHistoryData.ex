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
# package org.allbinary.business.user.commerce.inventory.order

defmodule OrderHistoryData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_MAXIDLEN(), do: JR.static_get(__MODULE__, :MAXIDLEN, fn -> 19 end)
  def jstatic_set_MAXIDLEN(value), do: JR.static_put(__MODULE__, :MAXIDLEN, value)
def jstatic_DATEDELTA(), do: "DATE_DELTA"
  def jstatic_set_DATEDELTA(value), do: JR.static_put(__MODULE__, :DATEDELTA, value)
def jstatic_DATETYPE(), do: "DATE_TYPE"
  def jstatic_set_DATETYPE(value), do: JR.static_put(__MODULE__, :DATETYPE, value)
def jstatic_TYPELONG(), do: "TYPE_LONG"
  def jstatic_set_TYPELONG(value), do: JR.static_put(__MODULE__, :TYPELONG, value)
def jstatic_TYPECAESAR(), do: "TYPE_CAESAR"
  def jstatic_set_TYPECAESAR(value), do: JR.static_put(__MODULE__, :TYPECAESAR, value)
def jstatic_TODATE(), do: "TO_DATE"
  def jstatic_set_TODATE(value), do: JR.static_put(__MODULE__, :TODATE, value)
def jstatic_FROMHOUR(), do: "FROM_HOUR"
  def jstatic_set_FROMHOUR(value), do: JR.static_put(__MODULE__, :FROMHOUR, value)
def jstatic_FROMDAY(), do: "FROM_DAY"
  def jstatic_set_FROMDAY(value), do: JR.static_put(__MODULE__, :FROMDAY, value)
def jstatic_FROMMONTH(), do: "FROM_MONTH"
  def jstatic_set_FROMMONTH(value), do: JR.static_put(__MODULE__, :FROMMONTH, value)
def jstatic_FROMYEAR(), do: "FROM_YEAR"
  def jstatic_set_FROMYEAR(value), do: JR.static_put(__MODULE__, :FROMYEAR, value)
def jstatic_TOHOUR(), do: "TO_HOUR"
  def jstatic_set_TOHOUR(value), do: JR.static_put(__MODULE__, :TOHOUR, value)
def jstatic_TODAY(), do: "TO_DAY"
  def jstatic_set_TODAY(value), do: JR.static_put(__MODULE__, :TODAY, value)
def jstatic_TOMONTH(), do: "TO_MONTH"
  def jstatic_set_TOMONTH(value), do: JR.static_put(__MODULE__, :TOMONTH, value)
def jstatic_TOYEAR(), do: "TO_YEAR"
  def jstatic_set_TOYEAR(value), do: JR.static_put(__MODULE__, :TOYEAR, value)
def jstatic_ORDERHISTORY(), do: "ORDERHISTORY"
  def jstatic_set_ORDERHISTORY(value), do: JR.static_put(__MODULE__, :ORDERHISTORY, value)
def jstatic_SHIPPEDDATE(), do: "ORDERHISTORY_SHIPPED_DATE"
  def jstatic_set_SHIPPEDDATE(value), do: JR.static_put(__MODULE__, :SHIPPEDDATE, value)
def jstatic_ORDERDATE(), do: "ORDERHISTORY_ORDER_DATE"
  def jstatic_set_ORDERDATE(value), do: JR.static_put(__MODULE__, :ORDERDATE, value)
def jstatic_TRANSDATE(), do: "ORDERHISTORY_TRANS_DATE"
  def jstatic_set_TRANSDATE(value), do: JR.static_put(__MODULE__, :TRANSDATE, value)
def jstatic_CANCELDATE(), do: "ORDERHISTORY_CANCEL_DATE"
  def jstatic_set_CANCELDATE(value), do: JR.static_put(__MODULE__, :CANCELDATE, value)
def jstatic_SHIPPEDDATEFORMATTED(), do: "ORDERHISTORY_SHIPPED_DATE_FORMATTED"
  def jstatic_set_SHIPPEDDATEFORMATTED(value), do: JR.static_put(__MODULE__, :SHIPPEDDATEFORMATTED, value)
def jstatic_ORDERDATEFORMATTED(), do: "ORDERHISTORY_ORDER_DATE_FORMATTED"
  def jstatic_set_ORDERDATEFORMATTED(value), do: JR.static_put(__MODULE__, :ORDERDATEFORMATTED, value)
def jstatic_TRANSDATEFORMATTED(), do: "ORDERHISTORY_TRANS_DATE_FORMATTED"
  def jstatic_set_TRANSDATEFORMATTED(value), do: JR.static_put(__MODULE__, :TRANSDATEFORMATTED, value)
def jstatic_CANCELDATEFORMATTED(), do: "ORDERHISTORY_CANCEL_DATE_FORMATTED"
  def jstatic_set_CANCELDATEFORMATTED(value), do: JR.static_put(__MODULE__, :CANCELDATEFORMATTED, value)
def jstatic_SUBTOTAL(), do: "ORDERHISTORY_SUB_TOTAL"
  def jstatic_set_SUBTOTAL(value), do: JR.static_put(__MODULE__, :SUBTOTAL, value)
def jstatic_SHIPPINGCOST(), do: "ORDERHISTORY_SHIPPING_COST"
  def jstatic_set_SHIPPINGCOST(value), do: JR.static_put(__MODULE__, :SHIPPINGCOST, value)
def jstatic_TAX(), do: "ORDERHISTORY_TAX"
  def jstatic_set_TAX(value), do: JR.static_put(__MODULE__, :TAX, value)
def jstatic_TOTAL(), do: "ORDERHISTORY_TOTAL"
  def jstatic_set_TOTAL(value), do: JR.static_put(__MODULE__, :TOTAL, value)
def jstatic_CANCELINFO(), do: "ORDERHISTORY_CANCEL_INFO"
  def jstatic_set_CANCELINFO(value), do: JR.static_put(__MODULE__, :CANCELINFO, value)
def jstatic_CANCELTYPE(), do: "ORDERHISTORY_CANCEL_TYPE"
  def jstatic_set_CANCELTYPE(value), do: JR.static_put(__MODULE__, :CANCELTYPE, value)
def jstatic_STATUS(), do: "ORDERHISTORY_STATUS"
  def jstatic_set_STATUS(value), do: JR.static_put(__MODULE__, :STATUS, value)
def jstatic_PREPROCESSINGNAME(), do: "PREPROCESSING"
  def jstatic_set_PREPROCESSINGNAME(value), do: JR.static_put(__MODULE__, :PREPROCESSINGNAME, value)
def jstatic_PROCESSINGNAME(), do: "PROCESSING"
  def jstatic_set_PROCESSINGNAME(value), do: JR.static_put(__MODULE__, :PROCESSINGNAME, value)
def jstatic_CANCELLEDNAME(), do: "CANCELLED"
  def jstatic_set_CANCELLEDNAME(value), do: JR.static_put(__MODULE__, :CANCELLEDNAME, value)
def jstatic_PARTIALLYSHIPPEDNAME(), do: "PARTIALLYSHIPPED"
  def jstatic_set_PARTIALLYSHIPPEDNAME(value), do: JR.static_put(__MODULE__, :PARTIALLYSHIPPEDNAME, value)
def jstatic_SHIPPEDNAME(), do: "SHIPPED"
  def jstatic_set_SHIPPEDNAME(value), do: JR.static_put(__MODULE__, :SHIPPEDNAME, value)
def jstatic_PREPROCESSING(), do: "Order Preprocessing"
  def jstatic_set_PREPROCESSING(value), do: JR.static_put(__MODULE__, :PREPROCESSING, value)
def jstatic_PROCESSING(), do: "Order Processing"
  def jstatic_set_PROCESSING(value), do: JR.static_put(__MODULE__, :PROCESSING, value)
def jstatic_CANCELLED(), do: "Order Cancelled"
  def jstatic_set_CANCELLED(value), do: JR.static_put(__MODULE__, :CANCELLED, value)
def jstatic_PARTIALLYSHIPPED(), do: "Order Partially Shipped"
  def jstatic_set_PARTIALLYSHIPPED(value), do: JR.static_put(__MODULE__, :PARTIALLYSHIPPED, value)
def jstatic_SHIPPED(), do: "Order Shipped"
  def jstatic_set_SHIPPED(value), do: JR.static_put(__MODULE__, :SHIPPED, value)
def jstatic_SETSTATUS(), do: "Set Status"
  def jstatic_set_SETSTATUS(value), do: JR.static_put(__MODULE__, :SETSTATUS, value)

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


