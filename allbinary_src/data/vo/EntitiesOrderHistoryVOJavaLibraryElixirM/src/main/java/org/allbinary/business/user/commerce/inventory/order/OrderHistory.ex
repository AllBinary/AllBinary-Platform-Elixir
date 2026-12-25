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

defmodule OrderHistory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Order
  def jinterfaces(), do: [OrderHistoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setUserName), do: String
  def jparam_type(:jm_setDefaultShippingAddress), do: StreetAddress
  def jparam_type(:jm_setBillingAddress), do: StreetAddress
  def jparam_type(:jm_setPaymentInfo), do: Payment
  def jparam_type(:jm_setShipDate), do: String
  def jparam_type(:jm_setOrderDate), do: String
  def jparam_type(:jm_setTransDate), do: String
  def jparam_type(:jm_setCancelDate), do: String
  def jparam_type(:jm_setStatus), do: String
  def jparam_type(:jm_setSubTotal), do: Money
  def jparam_type(:jm_setShippingCost), do: Money
  def jparam_type(:jm_setTaxes), do: Money
  def jparam_type(:jm_setTotal), do: Money
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :userName, nil)
    JR.put(this, :shippingAddress, nil)
    JR.put(this, :billingAddress, nil)
    JR.put(this, :payment, nil)
    JR.put(this, :shipDate, nil)
    JR.put(this, :orderDate, nil)
    JR.put(this, :transDate, nil)
    JR.put(this, :cancelDate, nil)
    JR.put(this, :status, nil)
    JR.put(this, :subTotal, nil)
    JR.put(this, :shippingCost, nil)
    JR.put(this, :taxes, nil)
    JR.put(this, :total, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_basketInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_basketInterface)
    this
  end

  def jinit(this, p_basketInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        Order.jinit(this, p_basketInterface)
        OrderHistory.jinitfields(this)
    end)
  end


  def jnew(p_basketInterface, p_orderHistory) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_basketInterface, p_orderHistory)
    this
  end

  def jinit(this, p_basketInterface, p_orderHistory) do
    cond do
      JR.instance_of(p_orderHistory, OrderHistory) -> jctor_N73225(this, p_basketInterface, p_orderHistory)
      true -> jctor_N74032(this, p_basketInterface, p_orderHistory)
    end
  end
  def jctors_2(), do: [{:jctor_N73225, [BasketInterface, OrderHistory]}, {:jctor_N74032, [BasketInterface, J.HashMap]}]


  def jctor_N73225(this, p_basketInterface, p_orderHistory) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        Order.jinit(this, JR.call(p_orderHistory, :jm_getStoreName, []), p_basketInterface, JR.call(p_orderHistory, :jm_getId, []), JR.call(p_orderHistory, :jm_getShippingMethod, []), JR.call(p_orderHistory, :jm_getSpecial, []), JR.call(p_orderHistory, :jm_getPaymentMethod, []))
        OrderHistory.jinitfields(this)
        JR.rput(this, :userName, JR.call(p_orderHistory, :jm_getUserName, []))
        JR.rput(this, :shippingAddress, JR.call(p_orderHistory, :jm_getShippingAddress, []))
        JR.rput(this, :billingAddress, JR.call(p_orderHistory, :jm_getBillingAddress, []))
        JR.rput(this, :payment, JR.call(p_orderHistory, :jm_getPaymentInfo, []))
        JR.rput(this, :shipDate, JR.call(p_orderHistory, :jm_getShipDate, []))
        JR.rput(this, :orderDate, JR.call(p_orderHistory, :jm_getOrderDate, []))
        JR.rput(this, :transDate, JR.call(p_orderHistory, :jm_getTransDate, []))
        JR.rput(this, :cancelDate, JR.call(p_orderHistory, :jm_getCancelDate, []))
        JR.rput(this, :status, JR.call(p_orderHistory, :jm_getStatus, []))
        JR.rput(this, :subTotal, JR.call(p_orderHistory, :jm_getSubTotal, []))
        JR.rput(this, :shippingCost, JR.call(p_orderHistory, :jm_getShippingCost, []))
        JR.rput(this, :taxes, JR.call(p_orderHistory, :jm_getTaxes, []))
        JR.rput(this, :total, JR.call(p_orderHistory, :jm_getTotal, []))
        JR.scall(Order, :jm_setUserComments, [this, JR.call(p_orderHistory, :jm_getUserComments, [])])
        JR.scall(Order, :jm_setUserCancelComments, [this, JR.call(p_orderHistory, :jm_getUserCancelComments, [])])
        JR.scall(Order, :jm_setStoreComments, [this, JR.call(p_orderHistory, :jm_getStoreComments, [])])
        JR.scall(Order, :jm_setStoreCancelComments, [this, JR.call(p_orderHistory, :jm_getStoreCancelComments, [])])
    end)
  end

  def jctor_N74032(this, p_basketInterface, p_orderHistoryHashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        Order.jinit(this, JR.call(p_orderHistoryHashMap, :jm_get, [JR.get(StoreFrontData.jm_getInstance(), :NAME)]), p_basketInterface, JR.call(p_orderHistoryHashMap, :jm_get, [OrderData.jstatic_ID()]), JR.call(p_orderHistoryHashMap, :jm_get, [ShippingMethodData.jstatic_NAME()]), JR.call(p_orderHistoryHashMap, :jm_get, [JR.get(EntryData.jm_getInstance(), :SPECIAL)]), JR.call(p_orderHistoryHashMap, :jm_get, [PaymentData.jstatic_METHOD()]))
        OrderHistory.jinitfields(this)
        JR.rput(this, :shippingAddress, StreetAddress.jnew(JR.call(p_orderHistoryHashMap, :jm_get, [ShippingAddressData.jstatic_NAME()]), JR.call(p_orderHistoryHashMap, :jm_get, [ShippingAddressData.jstatic_STREET()]), JR.call(p_orderHistoryHashMap, :jm_get, [ShippingAddressData.jstatic_CITY()]), JR.call(p_orderHistoryHashMap, :jm_get, [ShippingAddressData.jstatic_STATE()]), JR.call(p_orderHistoryHashMap, :jm_get, [ShippingAddressData.jstatic_CODE()]), JR.call(p_orderHistoryHashMap, :jm_get, [ShippingAddressData.jstatic_COUNTRY()])))
        JR.rput(this, :billingAddress, StreetAddress.jnew(JR.call(p_orderHistoryHashMap, :jm_get, [BillingAddressData.jstatic_NAME()]), JR.call(p_orderHistoryHashMap, :jm_get, [BillingAddressData.jstatic_STREET()]), JR.call(p_orderHistoryHashMap, :jm_get, [BillingAddressData.jstatic_CITY()]), JR.call(p_orderHistoryHashMap, :jm_get, [BillingAddressData.jstatic_STATE()]), JR.call(p_orderHistoryHashMap, :jm_get, [BillingAddressData.jstatic_CODE()]), JR.call(p_orderHistoryHashMap, :jm_get, [BillingAddressData.jstatic_COUNTRY()])))
        JR.rput(this, :payment, Payment.jnew(p_orderHistoryHashMap))
        JR.rput(this, :userName, JR.call(p_orderHistoryHashMap, :jm_get, [UserData.jstatic_USERNAME()]))
        JR.rput(this, :orderDate, JR.call(p_orderHistoryHashMap, :jm_get, [OrderHistoryData.jstatic_ORDERDATE()]))
        JR.rput(this, :shipDate, JR.call(p_orderHistoryHashMap, :jm_get, [OrderHistoryData.jstatic_SHIPPEDDATE()]))
        JR.rput(this, :transDate, JR.call(p_orderHistoryHashMap, :jm_get, [OrderHistoryData.jstatic_TRANSDATE()]))
        JR.rput(this, :cancelDate, JR.call(p_orderHistoryHashMap, :jm_get, [OrderHistoryData.jstatic_CANCELDATE()]))
        JR.rput(this, :status, JR.call(p_orderHistoryHashMap, :jm_get, [OrderHistoryData.jstatic_STATUS()]))
        JR.rput(this, :subTotal, Money.jnew(JR.call(p_orderHistoryHashMap, :jm_get, [OrderHistoryData.jstatic_SUBTOTAL()])))
        JR.rput(this, :total, Money.jnew(JR.call(p_orderHistoryHashMap, :jm_get, [OrderHistoryData.jstatic_TOTAL()])))
        JR.rput(this, :shippingCost, Money.jnew(JR.call(p_orderHistoryHashMap, :jm_get, [OrderHistoryData.jstatic_SHIPPINGCOST()])))
        JR.rput(this, :taxes, Money.jnew(JR.call(p_orderHistoryHashMap, :jm_get, [OrderHistoryData.jstatic_TAX()])))
        JR.scall(Order, :jm_setUserComments, [this, JR.call(p_orderHistoryHashMap, :jm_get, [OrderData.jstatic_CUSTOMERCOMMENT()])])
        JR.scall(Order, :jm_setUserCancelComments, [this, JR.call(p_orderHistoryHashMap, :jm_get, [OrderData.jstatic_CUSTOMERCANCELCOMMENT()])])
        JR.scall(Order, :jm_setStoreComments, [this, JR.call(p_orderHistoryHashMap, :jm_get, [OrderData.jstatic_STORECOMMENT()])])
        JR.scall(Order, :jm_setStoreCancelComments, [this, JR.call(p_orderHistoryHashMap, :jm_get, [OrderData.jstatic_STORECANCELCOMMENT()])])
    end)
  end



  def jm_setUserName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :userName, p_value)
    end)
  end

  def jm_setUserName(this, a1), do: JR.scall(Order, :jm_setUserName, [this, a1])


  def jm_setDefaultShippingAddress(this, p_shippingAddress) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :shippingAddress, p_shippingAddress)
    end)
  end


  def jm_setBillingAddress(this, p_billingAddress) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :billingAddress, p_billingAddress)
    end)
  end


  def jm_setPaymentInfo(this, p_payment) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :payment, p_payment)
    end)
  end


  def jm_setShipDate(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :shipDate, p_value)
    end)
  end

  def jm_setShipDate(this, a1), do: JR.scall(Order, :jm_setShipDate, [this, a1])


  def jm_setOrderDate(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :orderDate, p_value)
    end)
  end

  def jm_setOrderDate(this, a1), do: JR.scall(Order, :jm_setOrderDate, [this, a1])


  def jm_setTransDate(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :transDate, p_value)
    end)
  end

  def jm_setTransDate(this, a1), do: JR.scall(Order, :jm_setTransDate, [this, a1])


  def jm_setCancelDate(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :cancelDate, p_value)
    end)
  end

  def jm_setCancelDate(this, a1), do: JR.scall(Order, :jm_setCancelDate, [this, a1])


  def jm_setStatus(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :status, p_value)
    end)
  end

  def jm_setStatus(this, a1), do: JR.scall(Order, :jm_setStatus, [this, a1])


  def jm_setSubTotal(this, p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :subTotal, p_value)
    end)
  end


  def jm_setShippingCost(this, p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :shippingCost, p_value)
    end)
  end


  def jm_setTaxes(this, p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :taxes, p_value)
    end)
  end


  def jm_setTotal(this, p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :total, p_value)
    end)
  end


  def jm_getUserName(this) do
    _ = this
    JR.get(this, :userName)
  end


  def jm_getShippingAddress(this) do
    _ = this
    JR.get(this, :shippingAddress)
  end


  def jm_getBillingAddress(this) do
    _ = this
    JR.get(this, :billingAddress)
  end


  def jm_getPaymentInfo(this) do
    _ = this
    JR.get(this, :payment)
  end


  def jm_getShipDate(this) do
    _ = this
    JR.get(this, :shipDate)
  end


  def jm_getOrderDate(this) do
    _ = this
    JR.get(this, :orderDate)
  end


  def jm_getTransDate(this) do
    _ = this
    JR.get(this, :transDate)
  end


  def jm_getCancelDate(this) do
    _ = this
    JR.get(this, :cancelDate)
  end


  def jm_getStatus(this) do
    _ = this
    JR.get(this, :status)
  end


  def jm_getSubTotal(this) do
    _ = this
    JR.get(this, :subTotal)
  end


  def jm_getShippingCost(this) do
    _ = this
    JR.get(this, :shippingCost)
  end


  def jm_getTaxes(this) do
    _ = this
    JR.get(this, :taxes)
  end


  def jm_getTotal(this) do
    _ = this
    JR.get(this, :total)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [UserData.jstatic_USERNAME(), JR.get(this, :userName)])
        JR.call(l_hashMap, :jm_put, [OrderHistoryData.jstatic_ORDERDATE(), JR.get(this, :orderDate)])
        JR.call(l_hashMap, :jm_put, [OrderHistoryData.jstatic_SHIPPEDDATE(), JR.get(this, :shipDate)])
        JR.call(l_hashMap, :jm_put, [OrderHistoryData.jstatic_TRANSDATE(), JR.get(this, :transDate)])
        JR.call(l_hashMap, :jm_put, [OrderHistoryData.jstatic_CANCELDATE(), JR.get(this, :cancelDate)])
        JR.call(l_hashMap, :jm_put, [OrderHistoryData.jstatic_ORDERDATEFORMATTED(), JR.call(J.Date.jnew(JR.call(JR.get(this, :orderDate), :jm_longValue, [])), :jm_toString, [])])
        JR.call(l_hashMap, :jm_put, [OrderHistoryData.jstatic_SHIPPEDDATEFORMATTED(), JR.call(J.Date.jnew(JR.call(JR.get(this, :shipDate), :jm_longValue, [])), :jm_toString, [])])
        JR.call(l_hashMap, :jm_put, [OrderHistoryData.jstatic_TRANSDATEFORMATTED(), JR.call(J.Date.jnew(JR.call(JR.get(this, :transDate), :jm_longValue, [])), :jm_toString, [])])
        JR.call(l_hashMap, :jm_put, [OrderHistoryData.jstatic_CANCELDATEFORMATTED(), JR.call(J.Date.jnew(JR.call(JR.get(this, :cancelDate), :jm_longValue, [])), :jm_toString, [])])
        JR.call(l_hashMap, :jm_put, [OrderHistoryData.jstatic_STATUS(), JR.get(this, :status)])
        JR.call(l_hashMap, :jm_put, [OrderHistoryData.jstatic_SUBTOTAL(), JR.call(JR.get(this, :subTotal), :jm_toString, [])])
        JR.call(l_hashMap, :jm_put, [OrderHistoryData.jstatic_TOTAL(), JR.call(JR.get(this, :total), :jm_toString, [])])
        JR.call(l_hashMap, :jm_put, [OrderHistoryData.jstatic_SHIPPINGCOST(), JR.call(JR.get(this, :shippingCost), :jm_toString, [])])
        JR.call(l_hashMap, :jm_put, [OrderHistoryData.jstatic_TAX(), JR.call(JR.get(this, :taxes), :jm_toString, [])])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_hashMap = JR.call(this, :jm_toHashMap, [])
        l_keySet = JR.call(l_hashMap, :jm_keySet, [])
        l_keyArray = JR.call(l_keySet, :jm_toArray, [])
        l_size = JR.alength(l_keyArray)
        l_node = JR.call(p_document, :jm_createElement, [OrderHistoryData.jstatic_ORDERHISTORY()])
        JR.call(l_node, :jm_appendChild, [JR.scall(Order, :jm_toXmlNode, [this, p_document])])
        l_billingAddressNode = JR.call(p_document, :jm_createElement, [BillingAddressData.jstatic_BILLINGADDRESS()])
        JR.call(l_billingAddressNode, :jm_appendChild, [JR.call(JR.get(this, :billingAddress), :jm_toXmlNode, [p_document])])
        l_shippingAddressNode = JR.call(p_document, :jm_createElement, [ShippingAddressData.jstatic_SHIPPINGADDRESS()])
        JR.call(l_shippingAddressNode, :jm_appendChild, [JR.call(JR.get(this, :shippingAddress), :jm_toXmlNode, [p_document])])
        JR.call(l_node, :jm_appendChild, [l_billingAddressNode])
        JR.call(l_node, :jm_appendChild, [l_shippingAddressNode])
        JR.call(l_node, :jm_appendChild, [JR.call(JR.get(this, :payment), :jm_toXmlNode, [p_document])])
        (jloop_n79211 = fn jloop_n79211, l_i ->
          if (l_i < l_size) do
            l_name = JR.aget(l_keyArray, l_i)
            JR.lset(f, :value, JR.call(l_hashMap, :jm_get, [l_name]))
            JR.lset(f, :value, JR.call(StringUtil.jm_getInstance(), :jm_getNonNull, [JR.lget(f, :value)]))
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, l_name, JR.lget(f, :value))])
            jloop_n79211.(jloop_n79211, JR.int32(l_i + 1))
          end
        end
        jloop_n79211.(jloop_n79211, 0))
        throw({:jreturn, l_node})
    end)
  end


  def jm_getPaymentMethod(this) do
    _ = this
    JR.scall(Order, :jm_getPaymentMethod, [this])
  end
end


