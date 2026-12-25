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

defmodule Basket do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [BasketInterface, J.Serializable]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_removeItem), do: String
  def jparam_type(:jm_getNumberOf), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :items, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :items, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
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


  def jm_addItem(this, p_id, p_num) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_num) or is_nil(p_num)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :items), :jm_containsKey, [p_id]) do
            l_oldNumStr = JR.new_string(JR.call(JR.get(this, :items), :jm_get, [p_id]))
            l_oldNumInt = l_oldNumStr
            l_numInt = p_num
            l_newNumInt = JR.int32(JR.call(l_oldNumInt, :jm_intValue, []) + JR.call(l_numInt, :jm_intValue, []))
            JR.call(JR.get(this, :items), :jm_put, [p_id, JR.call(l_newNumInt, :jm_toString, [])])
        else
            JR.call(JR.get(this, :items), :jm_put, [p_id, p_num])
        end
    end)
  end


  def jm_removeItem(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :items), :jm_remove, [p_id])
    end)
  end


  def jm_adjustItem(this, p_id, p_num) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_num) or is_nil(p_num)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(p_num, :jm_intValue, []) > 0) do
            JR.call(JR.get(this, :items), :jm_put, [p_id, p_num])
        else
            JR.call(JR.get(this, :items), :jm_remove, [p_id])
        end
    end)
  end


  def jm_getTotalWeight(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_itemsAndNumberInBasket = JR.call(this, :jm_getItems, [])
        l_totalWeight = Money.jnew()
        if (JR.call(l_itemsAndNumberInBasket, :jm_size, []) > 0) do
            l_items = JR.call(l_itemsAndNumberInBasket, :jm_keySet, [])
            JR.lset(f, :product, nil)
            JR.lset(f, :weightFloat, nil)
            l_itemArray = JR.call(l_items, :jm_toArray, [])
            l_size = JR.alength(l_itemArray)
            (jloop_n73290 = fn jloop_n73290, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :product, JR.new_string(JR.aget(l_itemArray, l_index)))
                JR.lset(f, :weightFloat, JR.call(InventoryEntity.jnew(), :jm_getWeight, [JR.lget(f, :product)]))
                JR.lset(f, :weightFloat, (JR.call(JR.implicit(this, __MODULE__, :jm_getNumberOf, [JR.lget(f, :product)]), :jm_floatValue, []) * JR.call(JR.lget(f, :weightFloat), :jm_floatValue, [])))
                JR.call(l_totalWeight, :jm_add, [JR.call(JR.lget(f, :weightFloat), :jm_toString, [])])
                jloop_n73290.(jloop_n73290, JR.int32(l_index + 1))
              end
            end
            jloop_n73290.(jloop_n73290, 0))
        end
        throw({:jreturn, JR.call(l_totalWeight, :jm_toString, [])})
    end)
  end


  def jm_getNumberOfItems(this) do
    _ = this
    JR.call(JR.get(this, :items), :jm_size, [])
  end


  def jm_getIds(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_set = JR.call(JR.get(this, :items), :jm_keySet, [])
        throw({:jreturn, l_set})
    end)
  end


  def jm_getItems(this) do
    _ = this
    JR.get(this, :items)
  end


  def jm_getNumberOf(this, p_product) when (is_binary(p_product) or is_nil(p_product)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_numStr = JR.call(JR.get(this, :items), :jm_get, [p_product])
        throw({:jreturn, l_numStr})
    end)
  end


  def jm_getSubTotal(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_itemsAndNumberInBasket = JR.call(this, :jm_getItems, [])
        l_subTotal = Money.jnew()
        if (JR.call(l_itemsAndNumberInBasket, :jm_size, []) > 0) do
            l_items = JR.call(l_itemsAndNumberInBasket, :jm_keySet, [])
            l_inventoryEntityFactory = InventoryEntityFactory.jm_getInstance()
            l_inventoryEntity = JR.call(l_inventoryEntityFactory, :jm_getInventoryEntityInstance, [])
            l_itemArray = JR.call(l_items, :jm_toArray, [])
            l_size = JR.alength(l_itemArray)
            (jloop_n74366 = fn jloop_n74366, l_index ->
              if (l_index < l_size) do
                l_product = JR.new_string(JR.aget(l_itemArray, l_index))
                l_itemInterface = JR.call(l_inventoryEntity, :jm_getItem, [l_product])
                l_productTotal = JR.call(l_itemInterface, :jm_getPrice, [])
                JR.call(l_productTotal, :jm_multiply, [JR.call(JR.implicit(this, __MODULE__, :jm_getNumberOf, [l_product]), :jm_intValue, [])])
                JR.call(l_subTotal, :jm_add, [JR.call(l_productTotal, :jm_toString, [])])
                jloop_n74366.(jloop_n74366, JR.int32(l_index + 1))
              end
            end
            jloop_n74366.(jloop_n74366, 0))
        end
        throw({:jreturn, l_subTotal})
    end)
  end
end


