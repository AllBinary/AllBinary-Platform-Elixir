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

defmodule OrderItemsEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBean
  def jinterfaces(), do: [OrderItemsEntityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isEverythingShipped), do: String
  def jparam_type(:jm_getBasketReview), do: String
  def jparam_type(:jm_insert), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :basicItemData, nil)
    JR.put(this, :tableName, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :basicItemData, BasicItemData.jm_getInstance())
        JR.rput(this, :tableName, "orderitems")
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
        OrderItemsEntity.jinitfields(this)
        JR.call(this, :jm_setTableName, [JR.get(this, :tableName)])
    end)
  end


  def jm_insert(this, p_userName, p_order) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :vector, BasicArrayListD.jnew())
        try do
            l_basket = JR.call(p_order, :jm_getBasket, [])
            l_items = JR.call(l_basket, :jm_getIds, [])
            l_ZERO_STRING = JR.get(TableDataFactory.jm_getInstance(), :ZERO_STRING)
            l_EMPTY_STRING = JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
            l_inventoryEntity = JR.call(InventoryEntityFactory.jm_getInstance(), :jm_getInventoryEntityInstance, [])
            l_itemsArray = JR.call(l_items, :jm_toArray, [])
            l_itemsSize = JR.alength(l_itemsArray)
            (jloop_n79733 = fn jloop_n79733, l_i ->
              if (l_i < l_itemsSize) do
                l_item = JR.aget(l_itemsArray, l_i)
                l_itemInterface = JR.call(l_inventoryEntity, :jm_getItem, [l_item])
                JR.lset(f, :vector, BasicArrayListD.jnew())
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(OrderItemIdGenerator.jnew(), :jm_getNext, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(p_order, :jm_getId, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.get(TableDataFactory.jm_getInstance(), :INTEGER_MAX_VALUE_STRING)])
                JR.call(JR.lget(f, :vector), :jm_add, [p_userName])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(p_order, :jm_getStoreName, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(l_itemInterface, :jm_getId, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(JR.call(l_basket, :jm_getNumberOf, [l_item]), :jm_toString, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(l_itemInterface, :jm_getNewOrUsed, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(l_itemInterface, :jm_getSummary, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(l_itemInterface, :jm_getDistributor, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(l_itemInterface, :jm_getIdUsedByDistributor, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(l_itemInterface, :jm_getProducedBy, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(l_itemInterface, :jm_getProductionDate, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(l_itemInterface, :jm_getStartProductionDate, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(l_itemInterface, :jm_getDescription, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(l_itemInterface, :jm_getKeywords, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(l_itemInterface, :jm_getCategory, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(l_itemInterface, :jm_getType, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(l_itemInterface, :jm_getSmallImage, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(l_itemInterface, :jm_getMediumImage, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(l_itemInterface, :jm_getLargeImage, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(l_itemInterface, :jm_getWeight, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(JR.call(l_itemInterface, :jm_getPrice, []), :jm_toString, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(l_itemInterface, :jm_getComment, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(l_itemInterface, :jm_getCustoms, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [JR.call(l_itemInterface, :jm_getDownloads, [])])
                JR.call(JR.lget(f, :vector), :jm_add, [l_EMPTY_STRING])
                JR.call(JR.lget(f, :vector), :jm_add, [l_EMPTY_STRING])
                JR.call(JR.lget(f, :vector), :jm_add, [l_EMPTY_STRING])
                JR.call(JR.lget(f, :vector), :jm_add, [l_EMPTY_STRING])
                JR.call(JR.lget(f, :vector), :jm_add, [l_EMPTY_STRING])
                JR.call(JR.lget(f, :vector), :jm_add, [l_EMPTY_STRING])
                JR.call(JR.lget(f, :vector), :jm_add, [l_EMPTY_STRING])
                JR.call(JR.lget(f, :vector), :jm_add, [l_EMPTY_STRING])
                JR.call(JR.lget(f, :vector), :jm_add, [l_EMPTY_STRING])
                JR.call(JR.lget(f, :vector), :jm_add, [l_EMPTY_STRING])
                JR.call(JR.lget(f, :vector), :jm_add, [l_EMPTY_STRING])
                JR.call(JR.lget(f, :vector), :jm_add, [l_EMPTY_STRING])
                JR.call(JR.lget(f, :vector), :jm_add, [l_EMPTY_STRING])
                JR.call(JR.lget(f, :vector), :jm_add, [l_ZERO_STRING])
                JR.call(JR.lget(f, :vector), :jm_add, [l_ZERO_STRING])
                JR.call(JR.lget(f, :vector), :jm_add, [l_ZERO_STRING])
                JR.call(JR.lget(f, :vector), :jm_add, [l_ZERO_STRING])
                JR.call(this, :jm_insert, [JR.lget(f, :vector)])
                jloop_n79733.(jloop_n79733, JR.int32(l_i + 1))
              end
            end
            jloop_n79733.(jloop_n79733, 0))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Command Success Added: " <> JR.str(JR.call(l_items, :jm_size, [])), this, JR.get(this, :INSERT)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Command Failed: " <> JR.str(JR.call(JR.lget(f, :vector), :jm_toString, [])), this, JR.get(this, :INSERT), JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_insert(this, a1, a2), do: JR.scall(AbSqlBean, :jm_insert, [this, a1, a2])


  def jm_setStatus(this, p_orderId, p_groupId, p_status) when (is_binary(p_orderId) or is_nil(p_orderId)) and (is_binary(p_groupId) or is_nil(p_groupId)) and (is_binary(p_status) or is_nil(p_status)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_whereHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            l_updateHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_whereHashMap, :jm_put, [OrderData.jstatic_ID(), p_orderId])
            JR.call(l_whereHashMap, :jm_put, [ShippingMethodData.jstatic_GROUP(), p_groupId])
            JR.call(l_updateHashMap, :jm_put, [OrderHistoryData.jstatic_STATUS(), p_status])
            JR.scall(AbSqlBean, :jm_updateWhere, [this, l_whereHashMap, l_updateHashMap])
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

  def jm_setStatus(this, a1, a2, a3), do: JR.scall(AbSqlBean, :jm_setStatus, [this, a1, a2, a3])


  def jm_isEverythingShipped(this, p_orderId) when (is_binary(p_orderId) or is_nil(p_orderId)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_itemStatusVector = JR.scall(AbSqlBean, :jm_getColumnWhere, [this, OrderHistoryData.jstatic_STATUS(), OrderData.jstatic_ID(), p_orderId])
            l_size = JR.call(l_itemStatusVector, :jm_size, [])
            (jloop_n82573 = fn jloop_n82573, l_index ->
              if (l_index < l_size) do
                l_status = JR.call(l_itemStatusVector, :jm_get, [l_index])
                if (JR.call(l_status, :jm_compareTo, [OrderHistoryData.jstatic_SHIPPED()]) != 0) do
                    throw({:jreturn, false})
                end
                jloop_n82573.(jloop_n82573, JR.int32(l_index + 1))
              end
            end
            jloop_n82573.(jloop_n82573, 0))
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "isEverythingShipped", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_isEverythingShipped(this, a1), do: JR.scall(AbSqlBean, :jm_isEverythingShipped, [this, a1])


  def jm_getBasketReview(this, p_orderId) when (is_binary(p_orderId) or is_nil(p_orderId)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_basketReview = BasketReview.jnew()
            l_keyValues = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_keyValues, :jm_put, [OrderData.jstatic_ID(), p_orderId])
            l_items = JR.scall(AbSqlBean, :jm_getRows, [this, l_keyValues])
            l_entryData = EntryData.jm_getInstance()
            if ((l_items != nil) && (JR.call(l_items, :jm_size, []) > 0)) do
                l_EMPTY_STRING = JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
                l_itemsArray = JR.call(l_items, :jm_toArray, [])
                l_itemsSize = JR.alength(l_itemsArray)
                (jloop_n83444 = fn jloop_n83444, l_i ->
                  if (l_i < l_itemsSize) do
                    l_itemHashMap = JR.aget(l_itemsArray, l_i)
                    JR.call(l_itemHashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :INBASKETS), l_EMPTY_STRING])
                    JR.call(l_itemHashMap, :jm_put, [JR.get(l_entryData, :ENABLE), l_EMPTY_STRING])
                    JR.call(l_itemHashMap, :jm_put, [JR.get(l_entryData, :TIMECREATED), l_EMPTY_STRING])
                    JR.call(l_itemHashMap, :jm_put, [JR.get(l_entryData, :LASTMODIFIED), l_EMPTY_STRING])
                    JR.call(l_itemHashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :GROUPS), l_EMPTY_STRING])
                    JR.call(l_itemHashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :OPTIONS), l_EMPTY_STRING])
                    JR.call(l_itemHashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :PERMISSIONS), l_EMPTY_STRING])
                    JR.call(l_itemHashMap, :jm_put, [JR.get(JR.get(this, :basicItemData), :SPECIALS), l_EMPTY_STRING])
                    l_item = Item.jnew(l_itemHashMap)
                    JR.call(l_basketReview, :jm_addItem, [l_item])
                    jloop_n83444.(jloop_n83444, JR.int32(l_i + 1))
                  end
                end
                jloop_n83444.(jloop_n83444, 0))
                throw({:jreturn, l_basketReview})
            else
                throw({:jreturn, nil})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "getBasketReview", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getBasketReview(this, a1), do: JR.scall(AbSqlBean, :jm_getBasketReview, [this, a1])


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
        JR.call(l_stringBuffer, :jm_append, [ShippingMethodData.jstatic_GROUP()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [UserData.jstatic_USERNAME()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(StoreFrontData.jm_getInstance(), :NAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :ID)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :NUMBER)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :NEWORUSED)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :SUMMARY)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :DISTRIBUTOR)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :IDUSEDBYDISTRIBUTOR)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :PRODUCEDBY)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :PRODUCTIONDATE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :STARTPRODUCTIONDATE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :DESCRIPTION)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :KEYWORDS)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :CATEGORY)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :TYPE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :SMALLIMAGE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :MEDIUMIMAGE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :LARGEIMAGE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :WEIGHT)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :PRICE)])
        JR.call(l_stringBuffer, :jm_append, [" VARCHAR(20) NOT NULL,"])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :COMMENT)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :CUSTOMS)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :basicItemData), :DOWNLOADS)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [ShippingMethodData.jstatic_COST()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [OrderHistoryData.jstatic_TAX()])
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
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_entryData, :SPECIAL)])
        JR.call(l_stringBuffer, :jm_append, [" VARCHAR(255) ,"])
        JR.call(l_stringBuffer, :jm_append, [OrderHistoryData.jstatic_STATUS()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [OrderHistoryData.jstatic_CANCELINFO()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [OrderHistoryData.jstatic_CANCELTYPE()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [OrderHistoryData.jstatic_SHIPPEDDATE()])
        JR.call(l_stringBuffer, :jm_append, [" BIGINT(19) UNSIGNED ,"])
        JR.call(l_stringBuffer, :jm_append, [OrderHistoryData.jstatic_ORDERDATE()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [OrderHistoryData.jstatic_TRANSDATE()])
        JR.call(l_stringBuffer, :jm_append, [" BIGINT(19) UNSIGNED ,"])
        JR.call(l_stringBuffer, :jm_append, [OrderHistoryData.jstatic_CANCELDATE()])
        JR.call(l_stringBuffer, :jm_append, [" BIGINT(19) UNSIGNED ,"])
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


  def jm_insert(this, p_values) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AbSqlBean, :jm_insert, [this, p_values])
    end)
  end
end


