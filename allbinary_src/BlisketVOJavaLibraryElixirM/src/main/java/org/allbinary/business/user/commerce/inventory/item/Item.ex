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
# package org.allbinary.business.user.commerce.inventory.item

defmodule Item do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicItem
  def jinterfaces(), do: [OrderItemInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setData), do: J.HashMap
  def jparam_type(:jm_setGroup), do: String
  def jparam_type(:jm_setTax), do: String
  def jparam_type(:jm_setShippingType), do: String
  def jparam_type(:jm_setShippingCost), do: String
  def jparam_type(:jm_setShippingAddress), do: StreetAddress
  def jparam_type(:jm_setSpecial), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :group, nil)
    JR.put(this, :tax, nil)
    JR.put(this, :shippingType, nil)
    JR.put(this, :shippingCost, nil)
    JR.put(this, :shippedDate, nil)
    JR.put(this, :shippingAddress, nil)
    JR.put(this, :special, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_itemHashMap) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_itemHashMap)
    this
  end

  def jinit(this, p_itemHashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicItem.jinit(this, p_itemHashMap)
        Item.jinitfields(this)
        __MODULE__.jm_setData(this, p_itemHashMap)
    end)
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
      BasicItem.jinit(this)
      jinitfields(this)
        l_EMPTY = JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
        JR.rput(this, :group, l_EMPTY)
        JR.rput(this, :tax, l_EMPTY)
        JR.rput(this, :shippingType, l_EMPTY)
        JR.rput(this, :shippingCost, l_EMPTY)
        JR.rput(this, :shippingAddress, StreetAddress.jnew())
    end)
  end


  def jm_setData(this, p_itemHashMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :group, JR.call(p_itemHashMap, :jm_get, [ShippingMethodData.jstatic_GROUP()]))
        JR.rput(this, :tax, JR.call(p_itemHashMap, :jm_get, [OrderHistoryData.jstatic_TAX()]))
        JR.rput(this, :shippingType, JR.call(p_itemHashMap, :jm_get, [ShippingMethodData.jstatic_NAME()]))
        JR.rput(this, :shippingCost, JR.call(p_itemHashMap, :jm_get, [ShippingMethodData.jstatic_COST()]))
        JR.rput(this, :shippedDate, JR.call(p_itemHashMap, :jm_get, [OrderHistoryData.jstatic_SHIPPEDDATE()]))
        JR.call(p_itemHashMap, :jm_put, [StreetAddressData.jstatic_NAME(), JR.call(p_itemHashMap, :jm_get, [ShippingAddressData.jstatic_NAME()])])
        JR.call(p_itemHashMap, :jm_put, [StreetAddressData.jstatic_STREET(), JR.call(p_itemHashMap, :jm_get, [ShippingAddressData.jstatic_STREET()])])
        JR.call(p_itemHashMap, :jm_put, [StreetAddressData.jstatic_CITY(), JR.call(p_itemHashMap, :jm_get, [ShippingAddressData.jstatic_CITY()])])
        JR.call(p_itemHashMap, :jm_put, [StreetAddressData.jstatic_STATE(), JR.call(p_itemHashMap, :jm_get, [ShippingAddressData.jstatic_STATE()])])
        JR.call(p_itemHashMap, :jm_put, [StreetAddressData.jstatic_CODE(), JR.call(p_itemHashMap, :jm_get, [ShippingAddressData.jstatic_CODE()])])
        JR.call(p_itemHashMap, :jm_put, [StreetAddressData.jstatic_COUNTRY(), JR.call(p_itemHashMap, :jm_get, [ShippingAddressData.jstatic_COUNTRY()])])
        JR.rput(this, :shippingAddress, StreetAddress.jnew(p_itemHashMap))
    end)
  end


  def jm_setGroup(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :group, p_value)
    end)
  end

  def jm_setGroup(this, a1), do: JR.scall(BasicItem, :jm_setGroup, [this, a1])


  def jm_setTax(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :tax, p_value)
    end)
  end

  def jm_setTax(this, a1), do: JR.scall(BasicItem, :jm_setTax, [this, a1])


  def jm_setShippingType(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :shippingType, p_value)
    end)
  end

  def jm_setShippingType(this, a1), do: JR.scall(BasicItem, :jm_setShippingType, [this, a1])


  def jm_setShippingCost(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :shippingCost, p_value)
    end)
  end

  def jm_setShippingCost(this, a1), do: JR.scall(BasicItem, :jm_setShippingCost, [this, a1])


  def jm_setShippingAddress(this, p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :shippingAddress, p_value)
    end)
  end


  def jm_setSpecial(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :special, p_value)
    end)
  end

  def jm_setSpecial(this, a1), do: JR.scall(BasicItem, :jm_setSpecial, [this, a1])


  def jm_getGroup(this) do
    _ = this
    JR.get(this, :group)
  end


  def jm_getTax(this) do
    _ = this
    JR.get(this, :tax)
  end


  def jm_getShippingType(this) do
    _ = this
    JR.get(this, :shippingType)
  end


  def jm_getShippingCost(this) do
    _ = this
    JR.get(this, :shippingCost)
  end


  def jm_getShippingAddress(this) do
    _ = this
    JR.get(this, :shippingAddress)
  end


  def jm_getSpecial(this) do
    _ = this
    JR.get(this, :special)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.scall(BasicItem, :jm_toHashMap, [this])
        JR.call(l_hashMap, :jm_put, [ShippingMethodData.jstatic_GROUP(), JR.get(this, :group)])
        JR.call(l_hashMap, :jm_put, [OrderHistoryData.jstatic_TAX(), JR.get(this, :tax)])
        JR.call(l_hashMap, :jm_put, [ShippingMethodData.jstatic_NAME(), JR.get(this, :shippingType)])
        JR.call(l_hashMap, :jm_put, [ShippingMethodData.jstatic_COST(), JR.get(this, :shippingCost)])
        JR.call(l_hashMap, :jm_put, [OrderHistoryData.jstatic_SHIPPEDDATE(), JR.get(this, :shippedDate)])
        JR.call(l_hashMap, :jm_put, [JR.get(EntryData.jm_getInstance(), :SPECIAL), JR.get(this, :special)])
        throw({:jreturn, l_hashMap})
    end)
  end
end


