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
# package org.allbinary.data.tables.user.commerce.inventory.order

defmodule OrderHistoryEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBean
  def jinterfaces(), do: [OrderHistoryEntityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_insert), do: BasicArrayList
  def jparam_type(:jm_getStoreOrders), do: StoreFrontInterface
  def jparam_type(:jm_getOrders), do: String
  def jparam_type(:jm_getOrder), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :tableName, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :tableName, "orderhistory")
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
        AbSqlBean.jinit(this, HistoryDbInitInfo.jnew())
        OrderHistoryEntity.jinitfields(this)
        JR.call(this, :jm_setTableName, [JR.get(this, :tableName)])
    end)
  end


  def jm_insert(this, p_userName, p_order) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_vector = BasicArrayListD.jnew()
        try do
            l_paymentInterface = JR.call(PaymentEntity.jnew(), :jm_getDefault, [p_userName])
            l_billingAddress = JR.call(BillingAddressesEntity.jnew(p_userName), :jm_getDefault, [])
            l_shippingAddress = JR.call(ShippingAddressesEntity.jnew(p_userName), :jm_getDefault, [])
            l_abeClientInformation = ServiceClientInformationInterfaceFactory.jm_getInstance()
            l_storeFrontInterface = StoreFrontFactory.jm_getInstance(JR.call(p_order, :jm_getStoreName, []))
            l_shippingInterface = JR.call(ShippingMethods.jnew(l_abeClientInformation, l_storeFrontInterface), :jm_getShippingInterface, [JR.call(p_order, :jm_getShippingMethod, [])])
            l_shippingCost = JR.call(l_shippingInterface, :jm_getCost, [p_order])
            l_basketInterface = JR.call(p_order, :jm_getBasket, [])
            l_subTotal = JR.call(l_basketInterface, :jm_getSubTotal, [])
            l_taxRate = JR.call(JR.call(TaxFactory.jm_getInstance(), :jm_getInstance, [l_abeClientInformation, l_storeFrontInterface]), :jm_getTaxRate, [l_shippingAddress, l_storeFrontInterface])
            l_tax = Money.jnew()
            l_total = Money.jnew()
            JR.call(l_total, :jm_add, [JR.call(l_shippingCost, :jm_toString, [])])
            JR.call(l_total, :jm_add, [JR.call(l_subTotal, :jm_toString, [])])
            JR.call(l_tax, :jm_add, [JR.call(l_total, :jm_toString, [])])
            JR.call(l_tax, :jm_multiply, [l_taxRate])
            JR.call(l_total, :jm_add, [JR.call(l_tax, :jm_toString, [])])
            l_empty = JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
            JR.call(l_vector, :jm_add, [JR.call(OrderHistoryIdGenerator.jnew(), :jm_getNext, [])])
            l_ZERO = JR.get(TableDataFactory.jm_getInstance(), :ZERO_STRING)
            JR.call(l_vector, :jm_add, [JR.call(p_order, :jm_getId, [])])
            JR.call(l_vector, :jm_add, [p_userName])
            JR.call(l_vector, :jm_add, [JR.call(p_order, :jm_getStoreName, [])])
            l_calendar = J.Calendar.jm_getInstance()
            l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
            JR.call(l_vector, :jm_add, [l_ZERO])
            JR.call(l_vector, :jm_add, [l_time])
            JR.call(l_vector, :jm_add, [l_ZERO])
            JR.call(l_vector, :jm_add, [l_ZERO])
            JR.call(l_vector, :jm_add, [OrderHistoryData.jstatic_PREPROCESSING()])
            JR.call(l_vector, :jm_add, [JR.call(p_order, :jm_getPaymentMethod, [])])
            if (l_paymentInterface != nil) do
                JR.call(l_vector, :jm_add, [JR.call(l_paymentInterface, :jm_getName, [])])
                JR.call(l_vector, :jm_add, [JR.call(l_paymentInterface, :jm_getType, [])])
                JR.call(l_vector, :jm_add, [JR.call(l_paymentInterface, :jm_getExpiration, [])])
                l_random = JR.call(J.Random.jnew(), :jm_nextInt, [SuperCrypt.jstatic_KEYMAX()])
                JR.call(l_vector, :jm_add, [JR.call(SuperCrypt.jnew(l_random), :jm_encrypt, [JR.call(l_paymentInterface, :jm_getNumber, [])])])
                JR.call(l_vector, :jm_add, [JR.call(l_random, :jm_toString, [])])
            else
                JR.call(l_vector, :jm_add, [l_empty])
                JR.call(l_vector, :jm_add, [l_empty])
                JR.call(l_vector, :jm_add, [l_empty])
                JR.call(l_vector, :jm_add, [l_empty])
                JR.call(l_vector, :jm_add, [l_ZERO])
            end
            if (l_billingAddress != nil) do
                JR.call(l_vector, :jm_add, [JR.call(l_billingAddress, :jm_getName, [])])
                JR.call(l_vector, :jm_add, [JR.call(l_billingAddress, :jm_getStreet, [])])
                JR.call(l_vector, :jm_add, [JR.call(l_billingAddress, :jm_getCity, [])])
                JR.call(l_vector, :jm_add, [JR.call(l_billingAddress, :jm_getState, [])])
                JR.call(l_vector, :jm_add, [JR.call(l_billingAddress, :jm_getCode, [])])
                JR.call(l_vector, :jm_add, [JR.call(l_billingAddress, :jm_getCountry, [])])
            else
                JR.call(l_vector, :jm_add, [l_empty])
                JR.call(l_vector, :jm_add, [l_empty])
                JR.call(l_vector, :jm_add, [l_empty])
                JR.call(l_vector, :jm_add, [l_empty])
                JR.call(l_vector, :jm_add, [l_empty])
                JR.call(l_vector, :jm_add, [l_empty])
            end
            if (l_shippingAddress != nil) do
                JR.call(l_vector, :jm_add, [JR.call(l_shippingAddress, :jm_getName, [])])
                JR.call(l_vector, :jm_add, [JR.call(l_shippingAddress, :jm_getStreet, [])])
                JR.call(l_vector, :jm_add, [JR.call(l_shippingAddress, :jm_getCity, [])])
                JR.call(l_vector, :jm_add, [JR.call(l_shippingAddress, :jm_getState, [])])
                JR.call(l_vector, :jm_add, [JR.call(l_shippingAddress, :jm_getCode, [])])
                JR.call(l_vector, :jm_add, [JR.call(l_shippingAddress, :jm_getCountry, [])])
            else
                JR.call(l_vector, :jm_add, [l_empty])
                JR.call(l_vector, :jm_add, [l_empty])
                JR.call(l_vector, :jm_add, [l_empty])
                JR.call(l_vector, :jm_add, [l_empty])
                JR.call(l_vector, :jm_add, [l_empty])
                JR.call(l_vector, :jm_add, [l_empty])
            end
            JR.call(l_vector, :jm_add, [JR.call(p_order, :jm_getShippingMethod, [])])
            JR.call(l_vector, :jm_add, [JR.call(l_subTotal, :jm_toString, [])])
            JR.call(l_vector, :jm_add, [JR.call(l_shippingCost, :jm_toString, [])])
            JR.call(l_vector, :jm_add, [JR.call(l_tax, :jm_toString, [])])
            JR.call(l_vector, :jm_add, [JR.call(l_total, :jm_toString, [])])
            JR.call(l_vector, :jm_add, [JR.call(p_order, :jm_getSpecial, [])])
            JR.call(l_vector, :jm_add, [JR.call(p_order, :jm_getUserComments, [])])
            JR.call(l_vector, :jm_add, [JR.call(p_order, :jm_getUserCancelComments, [])])
            JR.call(l_vector, :jm_add, [JR.call(p_order, :jm_getStoreComments, [])])
            JR.call(l_vector, :jm_add, [JR.call(p_order, :jm_getStoreCancelComments, [])])
            JR.call(this, :jm_insert, [l_vector])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, JR.get(this, :INSERT)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Command Failed: " <> JR.str(l_vector), this, JR.get(this, :INSERT), JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_insert(this, a1, a2), do: JR.scall(AbSqlBean, :jm_insert, [this, a1, a2])


  def jm_insert(this, p_values) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.scall(AbSqlBean, :jm_insert, [this, p_values])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, JR.get(this, :INSERT)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(this, :INSERT), JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_setStatus(this, p_orderId, p_status) when (is_binary(p_orderId) or is_nil(p_orderId)) and (is_binary(p_status) or is_nil(p_status)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_calendar = J.Calendar.jm_getInstance()
            l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
            l_updateHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_updateHashMap, :jm_put, [OrderHistoryData.jstatic_STATUS(), p_status])
            if (JR.call(p_status, :jm_compareTo, [OrderHistoryData.jstatic_CANCELLED()]) == 0) do
                JR.call(l_updateHashMap, :jm_put, [OrderHistoryData.jstatic_CANCELDATE(), l_time])
            else
                if (JR.call(p_status, :jm_compareTo, [OrderHistoryData.jstatic_SHIPPED()]) == 0) do
                JR.call(l_updateHashMap, :jm_put, [OrderHistoryData.jstatic_SHIPPEDDATE(), l_time])
            end
            end
            JR.scall(AbSqlBean, :jm_updateWhere, [this, OrderData.jstatic_ID(), p_orderId, l_updateHashMap])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "setStatus", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_setStatus(this, a1, a2), do: JR.scall(AbSqlBean, :jm_setStatus, [this, a1, a2])


  def jm_setPaymentMethod(this, p_orderId, p_paymentMethod) when (is_binary(p_orderId) or is_nil(p_orderId)) and (is_binary(p_paymentMethod) or is_nil(p_paymentMethod)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_calendar = J.Calendar.jm_getInstance()
            l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
            l_updateHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_updateHashMap, :jm_put, [PaymentData.jstatic_METHOD(), p_paymentMethod])
            JR.call(l_updateHashMap, :jm_put, [OrderHistoryData.jstatic_TRANSDATE(), l_time])
            JR.scall(AbSqlBean, :jm_updateWhere, [this, OrderData.jstatic_ID(), p_orderId, l_updateHashMap])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "setPaymentMethod", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_setPaymentMethod(this, a1, a2), do: JR.scall(AbSqlBean, :jm_setPaymentMethod, [this, a1, a2])


  def jm_getStoreOrders(this, p_storeFrontInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_orderReviewVector = BasicArrayListD.jnew()
        l_whereHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_whereHashMap, :jm_put, [JR.get(StoreFrontData.jm_getInstance(), :NAME), JR.call(p_storeFrontInterface, :jm_getName, [])])
        l_orderHashMapVector = JR.scall(AbSqlBean, :jm_getRows, [this, l_whereHashMap])
        l_size = JR.call(l_orderHashMapVector, :jm_size, [])
        (jloop_n86571 = fn jloop_n86571, l_i ->
          if (l_i < l_size) do
            l_orderReviewHashMap = JR.call(l_orderHashMapVector, :jm_get, [l_i])
            l_orderReview = OrderHistory.jnew(Basket.jnew(), l_orderReviewHashMap)
            JR.call(l_orderReviewVector, :jm_add, [l_orderReview])
            jloop_n86571.(jloop_n86571, JR.int32(l_i + 1))
          end
        end
        jloop_n86571.(jloop_n86571, 0))
        throw({:jreturn, l_orderReviewVector})
    end)
  end


  def jm_getOrders(this, p_userName) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_orderReviewVector = BasicArrayListD.jnew()
        l_whereHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_whereHashMap, :jm_put, [UserData.jstatic_USERNAME(), p_userName])
        l_orderHashMapVector = JR.scall(AbSqlBean, :jm_getRows, [this, l_whereHashMap])
        l_size = JR.call(l_orderHashMapVector, :jm_size, [])
        (jloop_n87113 = fn jloop_n87113, l_index ->
          if (l_index < l_size) do
            l_orderReviewHashMap = JR.call(l_orderHashMapVector, :jm_get, [l_index])
            l_orderReview = OrderHistory.jnew(Basket.jnew(), l_orderReviewHashMap)
            JR.call(l_orderReviewVector, :jm_add, [l_orderReview])
            jloop_n87113.(jloop_n87113, JR.int32(l_index + 1))
          end
        end
        jloop_n87113.(jloop_n87113, 0))
        throw({:jreturn, l_orderReviewVector})
    end)
  end

  def jm_getOrders(this, a1), do: JR.scall(AbSqlBean, :jm_getOrders, [this, a1])


  def jm_getOrders(this, p_status, p_fromDate, p_toDate) when (is_binary(p_status) or is_nil(p_status)) and (is_binary(p_fromDate) or is_nil(p_fromDate)) and (is_binary(p_toDate) or is_nil(p_toDate)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_orderReviewVector = BasicArrayListD.jnew()
        l_whereHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_whereHashMap, :jm_put, [OrderHistoryData.jstatic_STATUS(), p_status])
        l_orderHashMapVector = JR.scall(AbSqlBean, :jm_getRowsWhereBetween, [this, l_whereHashMap, OrderHistoryData.jstatic_ORDERDATE(), p_fromDate, p_toDate])
        l_size = JR.call(l_orderHashMapVector, :jm_size, [])
        (jloop_n87683 = fn jloop_n87683, l_index ->
          if (l_index < l_size) do
            l_orderReviewHashMap = JR.call(l_orderHashMapVector, :jm_get, [l_index])
            l_orderReview = OrderHistory.jnew(Basket.jnew(), l_orderReviewHashMap)
            JR.call(l_orderReviewVector, :jm_add, [l_orderReview])
            jloop_n87683.(jloop_n87683, JR.int32(l_index + 1))
          end
        end
        jloop_n87683.(jloop_n87683, 0))
        throw({:jreturn, l_orderReviewVector})
    end)
  end

  def jm_getOrders(this, a1, a2, a3), do: JR.scall(AbSqlBean, :jm_getOrders, [this, a1, a2, a3])


  def jm_getOrders(this, p_fromDate, p_toDate) when (is_binary(p_fromDate) or is_nil(p_fromDate)) and (is_binary(p_toDate) or is_nil(p_toDate)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_orderReviewVector = BasicArrayListD.jnew()
        l_orderHashMapVector = JR.scall(AbSqlBean, :jm_getRowsWhereBetween, [this, OrderHistoryData.jstatic_ORDERDATE(), p_fromDate, p_toDate])
        l_size = JR.call(l_orderHashMapVector, :jm_size, [])
        (jloop_n88181 = fn jloop_n88181, l_index ->
          if (l_index < l_size) do
            l_orderReviewHashMap = JR.call(l_orderHashMapVector, :jm_get, [l_index])
            l_orderReview = OrderHistory.jnew(Basket.jnew(), l_orderReviewHashMap)
            JR.call(l_orderReviewVector, :jm_add, [l_orderReview])
            jloop_n88181.(jloop_n88181, JR.int32(l_index + 1))
          end
        end
        jloop_n88181.(jloop_n88181, 0))
        throw({:jreturn, l_orderReviewVector})
    end)
  end

  def jm_getOrders(this, a1, a2), do: JR.scall(AbSqlBean, :jm_getOrders, [this, a1, a2])


  def jm_getOrder(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_whereHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_whereHashMap, :jm_put, [OrderData.jstatic_ID(), p_id])
        l_orderReviewHashMap = JR.scall(AbSqlBean, :jm_getRow, [this, l_whereHashMap])
        if (l_orderReviewHashMap != nil) do
            l_orderHistory = OrderHistory.jnew(Basket.jnew(), l_orderReviewHashMap)
            throw({:jreturn, l_orderHistory})
        else
            throw({:jreturn, nil})
        end
    end)
  end

  def jm_getOrder(this, a1), do: JR.scall(AbSqlBean, :jm_getOrder, [this, a1])


  def jm_createTableStatement(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_entryData = EntryData.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["CREATE TABLE "])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :tableName)])
        JR.call(l_stringBuffer, :jm_append, [" ("])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_entryData, :ID)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [OrderData.jstatic_ID()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [UserData.jstatic_USERNAME()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(StoreFrontData.jm_getInstance(), :NAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [OrderHistoryData.jstatic_SHIPPEDDATE()])
        JR.call(l_stringBuffer, :jm_append, [" BIGINT(19) UNSIGNED ,"])
        JR.call(l_stringBuffer, :jm_append, [OrderHistoryData.jstatic_ORDERDATE()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [OrderHistoryData.jstatic_TRANSDATE()])
        JR.call(l_stringBuffer, :jm_append, [" BIGINT(19) UNSIGNED ,"])
        JR.call(l_stringBuffer, :jm_append, [OrderHistoryData.jstatic_CANCELDATE()])
        JR.call(l_stringBuffer, :jm_append, [" BIGINT(19) UNSIGNED ,"])
        JR.call(l_stringBuffer, :jm_append, [OrderHistoryData.jstatic_STATUS()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [PaymentData.jstatic_METHOD()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [PaymentData.jstatic_NAME()])
        JR.call(l_stringBuffer, :jm_append, [" VARCHAR(255) ,"])
        JR.call(l_stringBuffer, :jm_append, [PaymentData.jstatic_TYPE()])
        JR.call(l_stringBuffer, :jm_append, [" VARCHAR(255) ,"])
        JR.call(l_stringBuffer, :jm_append, [PaymentData.jstatic_EXPIRATION()])
        JR.call(l_stringBuffer, :jm_append, [" VARCHAR(255) ,"])
        JR.call(l_stringBuffer, :jm_append, [PaymentData.jstatic_NUMBER()])
        JR.call(l_stringBuffer, :jm_append, [" VARCHAR(255) ,"])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_entryData, :ENCRYPTION)])
        JR.call(l_stringBuffer, :jm_append, [" BIGINT(19) UNSIGNED ,"])
        JR.call(l_stringBuffer, :jm_append, [BillingAddressData.jstatic_NAME()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [BillingAddressData.jstatic_STREET()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [BillingAddressData.jstatic_CITY()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [BillingAddressData.jstatic_STATE()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [BillingAddressData.jstatic_CODE()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [BillingAddressData.jstatic_COUNTRY()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [ShippingAddressData.jstatic_NAME()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [ShippingAddressData.jstatic_STREET()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [ShippingAddressData.jstatic_CITY()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [ShippingAddressData.jstatic_STATE()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [ShippingAddressData.jstatic_CODE()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [ShippingAddressData.jstatic_COUNTRY()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [ShippingMethodData.jstatic_NAME()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [OrderHistoryData.jstatic_SUBTOTAL()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [OrderHistoryData.jstatic_SHIPPINGCOST()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [OrderHistoryData.jstatic_TAX()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [OrderHistoryData.jstatic_TOTAL()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_entryData, :SPECIAL)])
        JR.call(l_stringBuffer, :jm_append, [" VARCHAR(255) ,"])
        JR.call(l_stringBuffer, :jm_append, [OrderData.jstatic_CUSTOMERCOMMENT()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [OrderData.jstatic_CUSTOMERCANCELCOMMENT()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [OrderData.jstatic_STORECOMMENT()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [OrderData.jstatic_STORECANCELCOMMENT()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, ["PRIMARY KEY("])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_entryData, :ID)])
        JR.call(l_stringBuffer, :jm_append, [") )"])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_createTable(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_createTable, [this, __MODULE__.jm_createTableStatement(this)])
  end


  def jm_dropTable(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_dropTable, [this])
  end


  def jm_update(this, p_whereHashMap, p_orderHashMap) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.implicit(this, __MODULE__, :jm_updateWhere, [p_whereHashMap, p_orderHashMap])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


