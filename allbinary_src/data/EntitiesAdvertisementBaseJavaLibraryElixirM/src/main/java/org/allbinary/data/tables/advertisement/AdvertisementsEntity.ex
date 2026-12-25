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
# package org.allbinary.data.tables.advertisement

defmodule AdvertisementsEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBean
  def jinterfaces(), do: [AdvertisementsEntityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_delete), do: String
  def jparam_type(:jm_get), do: String
  def jparam_type(:jm_update), do: J.HashMap
  def jparam_type(:jm_insert), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :tableName, nil)
    JR.put(this, :_INDEX, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :tableName, "advertisements")
        JR.rput(this, :_INDEX, "_index")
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
        AbSqlBean.jinit(this, UserDbInitInfo.jnew())
        AdvertisementsEntity.jinitfields(this)
        JR.call(this, :jm_setTableName, [JR.get(this, :tableName)])
    end)
  end


  def jm_delete(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.scall(AbSqlBean, :jm_deleteWhere, [this, JR.get(EntryData.jm_getInstance(), :ID), p_value])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, JR.get(JR.get(this, :commonStrings), :delete)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, JR.get(JR.get(this, :commonStrings), :delete), JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_delete(this, a1), do: JR.scall(AbSqlBean, :jm_delete, [this, a1])


  def jm_get(this, p_storeName) when (is_binary(p_storeName) or is_nil(p_storeName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_keysAndValues = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_keysAndValues, :jm_put, [JR.get(StoreFrontData.jm_getInstance(), :NAME), p_storeName])
        l_hashMapVector = JR.scall(AbSqlBean, :jm_getRows, [this, l_keysAndValues])
        l_vector = BasicArrayListD.jnew()
        l_size = JR.call(l_hashMapVector, :jm_size, [])
        (jloop_n74239 = fn jloop_n74239, l_index ->
          if (l_index < l_size) do
            l_hashMap = JR.call(l_hashMapVector, :jm_get, [l_index])
            jloop_n74239.(jloop_n74239, JR.int32(l_index + 1))
          end
        end
        jloop_n74239.(jloop_n74239, 0))
        throw({:jreturn, l_vector})
    end)
  end

  def jm_get(this, a1), do: JR.scall(AbSqlBean, :jm_get, [this, a1])


  def jm_get(this, p_storeName, p_advertismentName) when (is_binary(p_storeName) or is_nil(p_storeName)) and (is_binary(p_advertismentName) or is_nil(p_advertismentName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_keysAndValues = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_keysAndValues, :jm_put, [JR.get(StoreFrontData.jm_getInstance(), :NAME), p_storeName])
        JR.call(l_keysAndValues, :jm_put, [JR.get(AdvertisementData.jm_getInstance(), :NAME), p_advertismentName])
        l_hashMap = JR.scall(AbSqlBean, :jm_getRow, [this, l_keysAndValues])
        throw({:jreturn, nil})
    end)
  end

  def jm_get(this, a1, a2), do: JR.scall(AbSqlBean, :jm_get, [this, a1, a2])


  def jm_createTableStatement(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_advertisementData = AdvertisementData.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CREATE_TABLE)])
        JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getTableName, [])]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :START)]), :jm_append, [JR.get(l_advertisementData, :NAME)]), :jm_append, [JR.get(this, :_INDEX)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(l_advertisementData, :NAME)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [JR.get(StoreFrontData.jm_getInstance(), :NAME)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [JR.get(l_advertisementData, :DESCRIPTION)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [DynamicObjectData.jstatic_NAME()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [JR.get(EntryData.jm_getInstance(), :TIMECREATED)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :PRIMARY_KEY)]), :jm_append, [JR.get(l_advertisementData, :NAME)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :END)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_createTable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_returnStr = JR.scall(AbSqlBean, :jm_createTable, [this, __MODULE__.jm_createTableStatement(this)])
        throw({:jreturn, l_returnStr})
    end)
  end


  def jm_update(this, p_updatedValues) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AbSqlBean, :jm_updateWhere, [this, JR.get(EntryData.jm_getInstance(), :ID), JR.call(p_updatedValues, :jm_get, [JR.get(EntryData.jm_getInstance(), :ID)]), p_updatedValues])
    end)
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


