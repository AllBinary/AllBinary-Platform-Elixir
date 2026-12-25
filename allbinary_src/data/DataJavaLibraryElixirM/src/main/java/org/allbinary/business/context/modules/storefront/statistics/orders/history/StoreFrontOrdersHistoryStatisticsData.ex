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
# package org.allbinary.business.context.modules.storefront.statistics.orders.history

defmodule StoreFrontOrdersHistoryStatisticsData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(StoreFrontOrdersHistoryStatisticsData.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NAME, nil)
    JR.put(this, :NUMBEROFORDERS, nil)
    JR.put(this, :SUBTOTAL, nil)
    JR.put(this, :SHIPPINGCOST, nil)
    JR.put(this, :TAXES, nil)
    JR.put(this, :TOTAL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NAME, "STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME")
        JR.rput(this, :NUMBEROFORDERS, "STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS")
        JR.rput(this, :SUBTOTAL, "STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL")
        JR.rput(this, :SHIPPINGCOST, "STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST")
        JR.rput(this, :TAXES, "STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES")
        JR.rput(this, :TOTAL, "STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    StoreFrontOrdersHistoryStatisticsData.jstatic_instance()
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


