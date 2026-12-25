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
# package org.allbinary.business.user.commerce.shipping.modules

defmodule BasicWeightShippingModule do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [ShippingInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getCost), do: OrderInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    JR.put(this, :name, nil)
    JR.put(this, :description, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :name, "Basic Shipping (5 to 7 working days)")
        JR.rput(this, :description, "We will soon provide a variety of shipping methods.")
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


  def jm_getCost(this, p_order) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_basket = JR.call(p_order, :jm_getBasket, [])
        l_money = Money.jnew()
        JR.call(l_money, :jm_add, [JR.call(l_basket, :jm_getTotalWeight, [])])
        JR.call(l_money, :jm_multiply, [1])
        JR.call(l_money, :jm_add, ["3.50"])
        throw({:jreturn, l_money})
    end)
  end


  def jm_getDescription(this) do
    _ = this
    JR.get(this, :description)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end
end


