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

defmodule OrderData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_ORDERS(), do: "ORDERS"
  def jstatic_set_ORDERS(value), do: JR.static_put(__MODULE__, :ORDERS, value)
def jstatic_ORDER(), do: "ORDER"
  def jstatic_set_ORDER(value), do: JR.static_put(__MODULE__, :ORDER, value)
def jstatic_ID(), do: "ORDER_ID"
  def jstatic_set_ID(value), do: JR.static_put(__MODULE__, :ID, value)
def jstatic_CUSTOMERCOMMENT(), do: "ORDER_CUSTOMER_COMMENT"
  def jstatic_set_CUSTOMERCOMMENT(value), do: JR.static_put(__MODULE__, :CUSTOMERCOMMENT, value)
def jstatic_CUSTOMERCANCELCOMMENT(), do: "ORDER_CUSTOMER_CANCEL_COMMENT"
  def jstatic_set_CUSTOMERCANCELCOMMENT(value), do: JR.static_put(__MODULE__, :CUSTOMERCANCELCOMMENT, value)
def jstatic_STORECOMMENT(), do: "ORDER_STORE_COMMENT"
  def jstatic_set_STORECOMMENT(value), do: JR.static_put(__MODULE__, :STORECOMMENT, value)
def jstatic_STORECANCELCOMMENT(), do: "ORDER_STORE_CANCEL_COMMENT"
  def jstatic_set_STORECANCELCOMMENT(value), do: JR.static_put(__MODULE__, :STORECANCELCOMMENT, value)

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


