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
# package org.allbinary.business.context.modules.storefront.statistics.inventory

defmodule StoreFrontInventoryStatistics do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [StoreFrontInventoryStatisticsInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :totalNumberOfItems, 0)
    JR.put(this, :totalInventorySaleValueMoney, nil)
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
        JR.rput(this, :totalInventorySaleValueMoney, Money.jnew())
        l_inventoryEntityInterface = JR.call(InventoryEntityFactory.jm_getInstance(), :jm_getInventoryEntityInstance, [])
        l_itemVector = JR.call(l_inventoryEntityInterface, :jm_getItems, [p_storeFrontInterface])
        l_size = JR.call(l_itemVector, :jm_size, [])
        (jloop_n69968 = fn jloop_n69968, l_index ->
          if (l_index < l_size) do
            l_itemInterface = JR.call(l_itemVector, :jm_get, [l_index])
            l_numberInStock = JR.call(JR.box_integer(JR.call(l_itemInterface, :jm_getNumber, []), 32), :jm_intValue, [])
            JR.put(this, :totalNumberOfItems, JR.int64(JR.get(this, :totalNumberOfItems) + l_numberInStock))
            l_itemPriceMoney = JR.call(l_itemInterface, :jm_getPrice, [])
            JR.call(l_itemPriceMoney, :jm_multiply, [l_numberInStock])
            JR.call(JR.get(this, :totalInventorySaleValueMoney), :jm_add, [JR.call(l_itemPriceMoney, :jm_toString, [])])
            jloop_n69968.(jloop_n69968, JR.int32(l_index + 1))
          end
        end
        jloop_n69968.(jloop_n69968, 0))
    end)
  end


  def jm_getNumber(this) do
    _ = this
    JR.get(this, :totalNumberOfItems)
  end


  def jm_getTotal(this) do
    _ = this
    JR.get(this, :totalInventorySaleValueMoney)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [JR.get(StoreFrontInventoryStatisticsData.jm_getInstance(), :NUMBEROFITEMS), JR.call(JR.call(this, :jm_getNumber, []), :jm_toString, [])])
        JR.call(l_hashMap, :jm_put, [JR.get(StoreFrontInventoryStatisticsData.jm_getInstance(), :TOTALVALUE), JR.call(JR.call(this, :jm_getTotal, []), :jm_toString, [])])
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


