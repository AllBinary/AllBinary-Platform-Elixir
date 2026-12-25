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
# package org.allbinary.business.user.commerce.inventory.basket

defmodule BasketData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_BASKET(), do: "BASKET"
  def jstatic_set_BASKET(value), do: JR.static_put(__MODULE__, :BASKET, value)
def jstatic_NAME(), do: "NAME"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_BASKETREVIEW(), do: "BASKET_REVIEW"
  def jstatic_set_BASKETREVIEW(value), do: JR.static_put(__MODULE__, :BASKETREVIEW, value)
def jstatic_TOTALWEIGHT(), do: "BASKET_TOTALWEIGTH"
  def jstatic_set_TOTALWEIGHT(value), do: JR.static_put(__MODULE__, :TOTALWEIGHT, value)
def jstatic_ITEMTOTAL(), do: "BASKET_ITEMTOTAL"
  def jstatic_set_ITEMTOTAL(value), do: JR.static_put(__MODULE__, :ITEMTOTAL, value)
def jstatic_ITEMTOTALINBASKET(), do: "BASKET_ITEMTOTALINBASKET"
  def jstatic_set_ITEMTOTALINBASKET(value), do: JR.static_put(__MODULE__, :ITEMTOTALINBASKET, value)
def jstatic_SUBTOTAL(), do: "BASKET_SUBTOTAL"
  def jstatic_set_SUBTOTAL(value), do: JR.static_put(__MODULE__, :SUBTOTAL, value)
def jstatic_ISEMPTY(), do: "BASKET_ISEMPTY"
  def jstatic_set_ISEMPTY(value), do: JR.static_put(__MODULE__, :ISEMPTY, value)
def jstatic_INSERT(), do: "BASKET_INSERT"
  def jstatic_set_INSERT(value), do: JR.static_put(__MODULE__, :INSERT, value)
def jstatic_DELETE(), do: "BASKET_DELETE"
  def jstatic_set_DELETE(value), do: JR.static_put(__MODULE__, :DELETE, value)
def jstatic_ADJUST(), do: "BASKET_ADJUST"
  def jstatic_set_ADJUST(value), do: JR.static_put(__MODULE__, :ADJUST, value)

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


