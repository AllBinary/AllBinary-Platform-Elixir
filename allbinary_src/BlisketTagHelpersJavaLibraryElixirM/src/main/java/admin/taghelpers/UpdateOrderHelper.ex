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
# package admin.taghelpers

defmodule UpdateOrderHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TagHelper
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :request, nil)
    JR.put(this, :entryId, nil)
    JR.put(this, :orderId, nil)
    JR.put(this, :userName, nil)
    JR.put(this, :storeName, nil)
    JR.put(this, :shipDate, nil)
    JR.put(this, :orderDate, nil)
    JR.put(this, :transDate, nil)
    JR.put(this, :cancelDate, nil)
    JR.put(this, :status, nil)
    JR.put(this, :paymentMethod, nil)
    JR.put(this, :name, nil)
    JR.put(this, :type, nil)
    JR.put(this, :expiration, nil)
    JR.put(this, :number, nil)
    JR.put(this, :encryption, nil)
    JR.put(this, :billingName, nil)
    JR.put(this, :billingStreet, nil)
    JR.put(this, :billingCity, nil)
    JR.put(this, :billingState, nil)
    JR.put(this, :billingCode, nil)
    JR.put(this, :billingCountry, nil)
    JR.put(this, :shippingName, nil)
    JR.put(this, :shippingStreet, nil)
    JR.put(this, :shippingCity, nil)
    JR.put(this, :shippingState, nil)
    JR.put(this, :shippingCode, nil)
    JR.put(this, :shippingCountry, nil)
    JR.put(this, :shippingMethodName, nil)
    JR.put(this, :subTotal, nil)
    JR.put(this, :shippingCost, nil)
    JR.put(this, :tax, nil)
    JR.put(this, :total, nil)
    JR.put(this, :special, nil)
    JR.put(this, :userComment, nil)
    JR.put(this, :userCancelComment, nil)
    JR.put(this, :storeComment, nil)
    JR.put(this, :storeCancelComment, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_hashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap, p_pageContext)
    this
  end

  def jinit(this, p_hashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      TagHelper.jinit(this)
      jinitfields(this)
        JR.rput(this, :request, JR.call(p_pageContext, :jm_getRequest, []))
        __MODULE__.jm_getFormData(this)
    end)
  end


  def jm_getFormData(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :entryId, JR.call(JR.get(this, :request), :jm_getParameter, [JR.get(EntryData.jm_getInstance(), :ID)]))
        JR.rput(this, :orderId, JR.call(JR.get(this, :request), :jm_getParameter, [OrderData.jstatic_ID()]))
        JR.rput(this, :userName, JR.call(JR.get(this, :request), :jm_getParameter, [UserData.jstatic_USERNAME()]))
        JR.rput(this, :storeName, JR.call(JR.get(this, :request), :jm_getParameter, [JR.get(StoreFrontData.jm_getInstance(), :NAME)]))
        JR.rput(this, :shipDate, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_SHIPPEDDATE()]))
        JR.rput(this, :orderDate, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_ORDERDATE()]))
        JR.rput(this, :transDate, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_TRANSDATE()]))
        JR.rput(this, :cancelDate, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_CANCELDATE()]))
        JR.rput(this, :status, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_STATUS()]))
        JR.rput(this, :paymentMethod, JR.call(JR.get(this, :request), :jm_getParameter, [PaymentData.jstatic_METHOD()]))
        JR.rput(this, :name, JR.call(JR.get(this, :request), :jm_getParameter, [PaymentData.jstatic_NAME()]))
        JR.rput(this, :type, JR.call(JR.get(this, :request), :jm_getParameter, [PaymentData.jstatic_TYPE()]))
        JR.rput(this, :expiration, JR.call(JR.get(this, :request), :jm_getParameter, [PaymentData.jstatic_EXPIRATION()]))
        JR.rput(this, :number, JR.call(JR.get(this, :request), :jm_getParameter, [PaymentData.jstatic_NUMBER()]))
        JR.rput(this, :encryption, JR.call(JR.get(this, :request), :jm_getParameter, [JR.get(EntryData.jm_getInstance(), :ENCRYPTION)]))
        JR.rput(this, :billingName, JR.call(JR.get(this, :request), :jm_getParameter, [BillingAddressData.jstatic_NAME()]))
        JR.rput(this, :billingStreet, JR.call(JR.get(this, :request), :jm_getParameter, [BillingAddressData.jstatic_STREET()]))
        JR.rput(this, :billingCity, JR.call(JR.get(this, :request), :jm_getParameter, [BillingAddressData.jstatic_CITY()]))
        JR.rput(this, :billingState, JR.call(JR.get(this, :request), :jm_getParameter, [BillingAddressData.jstatic_STATE()]))
        JR.rput(this, :billingCode, JR.call(JR.get(this, :request), :jm_getParameter, [BillingAddressData.jstatic_CODE()]))
        JR.rput(this, :billingCountry, JR.call(JR.get(this, :request), :jm_getParameter, [BillingAddressData.jstatic_COUNTRY()]))
        JR.rput(this, :shippingName, JR.call(JR.get(this, :request), :jm_getParameter, [ShippingAddressData.jstatic_NAME()]))
        JR.rput(this, :shippingStreet, JR.call(JR.get(this, :request), :jm_getParameter, [ShippingAddressData.jstatic_STREET()]))
        JR.rput(this, :shippingCity, JR.call(JR.get(this, :request), :jm_getParameter, [ShippingAddressData.jstatic_CITY()]))
        JR.rput(this, :shippingState, JR.call(JR.get(this, :request), :jm_getParameter, [ShippingAddressData.jstatic_STATE()]))
        JR.rput(this, :shippingCode, JR.call(JR.get(this, :request), :jm_getParameter, [ShippingAddressData.jstatic_CODE()]))
        JR.rput(this, :shippingCountry, JR.call(JR.get(this, :request), :jm_getParameter, [ShippingAddressData.jstatic_COUNTRY()]))
        JR.rput(this, :shippingMethodName, JR.call(JR.get(this, :request), :jm_getParameter, [ShippingMethodData.jstatic_NAME()]))
        JR.rput(this, :subTotal, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_SUBTOTAL()]))
        JR.rput(this, :shippingCost, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_SHIPPINGCOST()]))
        JR.rput(this, :tax, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_TAX()]))
        JR.rput(this, :total, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_TOTAL()]))
        JR.rput(this, :special, JR.call(JR.get(this, :request), :jm_getParameter, [JR.get(EntryData.jm_getInstance(), :SPECIAL)]))
        JR.rput(this, :userComment, JR.call(JR.get(this, :request), :jm_getParameter, [OrderData.jstatic_CUSTOMERCOMMENT()]))
        JR.rput(this, :userCancelComment, JR.call(JR.get(this, :request), :jm_getParameter, [OrderData.jstatic_CUSTOMERCANCELCOMMENT()]))
        JR.rput(this, :storeComment, JR.call(JR.get(this, :request), :jm_getParameter, [OrderData.jstatic_STORECOMMENT()]))
        JR.rput(this, :storeCancelComment, JR.call(JR.get(this, :request), :jm_getParameter, [OrderData.jstatic_STORECANCELCOMMENT()]))
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = "Successful update"
            l_orderHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            l_whereHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_orderHashMap, :jm_put, [JR.get(EntryData.jm_getInstance(), :ID), JR.get(this, :entryId)])
            JR.call(l_orderHashMap, :jm_put, [OrderData.jstatic_ID(), JR.get(this, :orderId)])
            JR.call(l_orderHashMap, :jm_put, [UserData.jstatic_USERNAME(), JR.get(this, :userName)])
            JR.call(l_orderHashMap, :jm_put, [JR.get(StoreFrontData.jm_getInstance(), :NAME), JR.get(this, :storeName)])
            JR.call(l_orderHashMap, :jm_put, [OrderHistoryData.jstatic_SHIPPEDDATE(), JR.get(this, :shipDate)])
            JR.call(l_orderHashMap, :jm_put, [OrderHistoryData.jstatic_ORDERDATE(), JR.get(this, :orderDate)])
            JR.call(l_orderHashMap, :jm_put, [OrderHistoryData.jstatic_TRANSDATE(), JR.get(this, :transDate)])
            JR.call(l_orderHashMap, :jm_put, [OrderHistoryData.jstatic_CANCELDATE(), JR.get(this, :cancelDate)])
            JR.call(l_orderHashMap, :jm_put, [OrderHistoryData.jstatic_STATUS(), JR.get(this, :status)])
            JR.call(l_orderHashMap, :jm_put, [PaymentData.jstatic_METHOD(), JR.get(this, :paymentMethod)])
            JR.call(l_orderHashMap, :jm_put, [PaymentData.jstatic_NAME(), JR.get(this, :name)])
            JR.call(l_orderHashMap, :jm_put, [PaymentData.jstatic_TYPE(), JR.get(this, :type)])
            JR.call(l_orderHashMap, :jm_put, [PaymentData.jstatic_EXPIRATION(), JR.get(this, :expiration)])
            JR.call(l_orderHashMap, :jm_put, [BillingAddressData.jstatic_NAME(), JR.get(this, :billingName)])
            JR.call(l_orderHashMap, :jm_put, [BillingAddressData.jstatic_STREET(), JR.get(this, :billingStreet)])
            JR.call(l_orderHashMap, :jm_put, [BillingAddressData.jstatic_CITY(), JR.get(this, :billingCity)])
            JR.call(l_orderHashMap, :jm_put, [BillingAddressData.jstatic_STATE(), JR.get(this, :billingState)])
            JR.call(l_orderHashMap, :jm_put, [BillingAddressData.jstatic_CODE(), JR.get(this, :billingCode)])
            JR.call(l_orderHashMap, :jm_put, [BillingAddressData.jstatic_COUNTRY(), JR.get(this, :billingCountry)])
            JR.call(l_orderHashMap, :jm_put, [ShippingAddressData.jstatic_NAME(), JR.get(this, :shippingName)])
            JR.call(l_orderHashMap, :jm_put, [ShippingAddressData.jstatic_STREET(), JR.get(this, :shippingStreet)])
            JR.call(l_orderHashMap, :jm_put, [ShippingAddressData.jstatic_CITY(), JR.get(this, :shippingCity)])
            JR.call(l_orderHashMap, :jm_put, [ShippingAddressData.jstatic_STATE(), JR.get(this, :shippingState)])
            JR.call(l_orderHashMap, :jm_put, [ShippingAddressData.jstatic_CODE(), JR.get(this, :shippingCode)])
            JR.call(l_orderHashMap, :jm_put, [ShippingAddressData.jstatic_COUNTRY(), JR.get(this, :shippingCountry)])
            JR.call(l_orderHashMap, :jm_put, [ShippingMethodData.jstatic_NAME(), JR.get(this, :shippingMethodName)])
            JR.call(l_orderHashMap, :jm_put, [OrderHistoryData.jstatic_SUBTOTAL(), JR.get(this, :subTotal)])
            JR.call(l_orderHashMap, :jm_put, [OrderHistoryData.jstatic_SHIPPINGCOST(), JR.get(this, :shippingCost)])
            JR.call(l_orderHashMap, :jm_put, [OrderHistoryData.jstatic_TAX(), JR.get(this, :tax)])
            JR.call(l_orderHashMap, :jm_put, [OrderHistoryData.jstatic_TOTAL(), JR.get(this, :total)])
            JR.call(l_orderHashMap, :jm_put, [JR.get(EntryData.jm_getInstance(), :SPECIAL), JR.get(this, :special)])
            JR.call(l_orderHashMap, :jm_put, [OrderData.jstatic_CUSTOMERCOMMENT(), JR.get(this, :userComment)])
            JR.call(l_orderHashMap, :jm_put, [OrderData.jstatic_CUSTOMERCANCELCOMMENT(), JR.get(this, :userCancelComment)])
            JR.call(l_orderHashMap, :jm_put, [OrderData.jstatic_STORECOMMENT(), JR.get(this, :storeComment)])
            JR.call(l_orderHashMap, :jm_put, [OrderData.jstatic_STORECANCELCOMMENT(), JR.get(this, :storeCancelComment)])
            JR.call(l_whereHashMap, :jm_put, [OrderData.jstatic_ID(), JR.get(this, :orderId)])
            JR.call(OrderHistoryEntityFactory.jm_getInstance(), :jm_update, [l_whereHashMap, l_orderHashMap])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "update()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to update order table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "update()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


