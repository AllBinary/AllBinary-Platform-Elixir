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

defmodule StoreFrontOrdersHistoryStatistics do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [StoreFrontOrdersHistoryStatisticsInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :numberOfOrdersLong, nil)
    JR.put(this, :subTotalMoney, nil)
    JR.put(this, :shippingCostMoney, nil)
    JR.put(this, :taxesMoney, nil)
    JR.put(this, :totalMoney, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_storeFrontInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_storeFrontInterface)
    this
  end

  def jinit(this, p_storeFrontInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :subTotalMoney, Money.jnew())
        JR.rput(this, :shippingCostMoney, Money.jnew())
        JR.rput(this, :taxesMoney, Money.jnew())
        JR.rput(this, :totalMoney, Money.jnew())
        l_orderHistoryEntityInterface = OrderHistoryEntityFactory.jm_getInstance()
        l_orderHistoryInterfaceVector = JR.call(l_orderHistoryEntityInterface, :jm_getStoreOrders, [p_storeFrontInterface])
        JR.lset(f, :numberOfOrders, 0)
        JR.lset(f, :orderHistoryInterface, nil)
        l_size = JR.call(l_orderHistoryInterfaceVector, :jm_size, [])
        (jloop_n71109 = fn jloop_n71109, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :orderHistoryInterface, JR.call(l_orderHistoryInterfaceVector, :jm_get, [l_index]))
            JR.lset(f, :numberOfOrders, JR.int64(JR.lget(f, :numberOfOrders) + 1))
            JR.call(JR.get(this, :subTotalMoney), :jm_add, [JR.call(JR.lget(f, :orderHistoryInterface), :jm_getSubTotal, [])])
            JR.call(JR.get(this, :shippingCostMoney), :jm_add, [JR.call(JR.lget(f, :orderHistoryInterface), :jm_getShippingCost, [])])
            JR.call(JR.get(this, :taxesMoney), :jm_add, [JR.call(JR.lget(f, :orderHistoryInterface), :jm_getTaxes, [])])
            JR.call(JR.get(this, :totalMoney), :jm_add, [JR.call(JR.lget(f, :orderHistoryInterface), :jm_getTotal, [])])
            jloop_n71109.(jloop_n71109, JR.int32(l_index + 1))
          end
        end
        jloop_n71109.(jloop_n71109, 0))
        JR.rput(this, :numberOfOrdersLong, JR.lget(f, :numberOfOrders))
    end)
  end


  def jm_getNumberOfOrders(this) do
    _ = this
    JR.get(this, :numberOfOrdersLong)
  end


  def jm_getSubTotal(this) do
    _ = this
    JR.get(this, :subTotalMoney)
  end


  def jm_getShippingCost(this) do
    _ = this
    JR.get(this, :shippingCostMoney)
  end


  def jm_getTaxes(this) do
    _ = this
    JR.get(this, :taxesMoney)
  end


  def jm_getTotal(this) do
    _ = this
    JR.get(this, :totalMoney)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        l_storeFrontOrdersHistoryStatisticsData = StoreFrontOrdersHistoryStatisticsData.jm_getInstance()
        JR.call(l_hashMap, :jm_put, [JR.get(l_storeFrontOrdersHistoryStatisticsData, :NUMBEROFORDERS), JR.call(JR.call(this, :jm_getNumberOfOrders, []), :jm_toString, [])])
        JR.call(l_hashMap, :jm_put, [JR.get(l_storeFrontOrdersHistoryStatisticsData, :SUBTOTAL), JR.call(JR.call(this, :jm_getSubTotal, []), :jm_toString, [])])
        JR.call(l_hashMap, :jm_put, [JR.get(l_storeFrontOrdersHistoryStatisticsData, :SHIPPINGCOST), JR.call(JR.call(this, :jm_getShippingCost, []), :jm_toString, [])])
        JR.call(l_hashMap, :jm_put, [JR.get(l_storeFrontOrdersHistoryStatisticsData, :TAXES), JR.call(JR.call(this, :jm_getTaxes, []), :jm_toString, [])])
        JR.call(l_hashMap, :jm_put, [JR.get(l_storeFrontOrdersHistoryStatisticsData, :TOTAL), JR.call(JR.call(this, :jm_getTotal, []), :jm_toString, [])])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toVector(this) do
    _ = this
    nil
  end


  def jm_getKey(this) do
    _ = this
    nil
  end
end


