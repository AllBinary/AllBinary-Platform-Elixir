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
# package org.allbinary.data.tables.user.commerce.inventory.item.downloads

defmodule DownloadItemsEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBean
  def jinterfaces(), do: [DownloadItemsEntityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_insert), do: BasicArrayList
  def jparam_type(:jm_delete), do: String
  def jparam_type(:jm_update), do: J.HashMap
  def jparam_type(:jm_getForItem), do: String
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
        JR.rput(this, :tableName, "downloaditems")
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
        AbSqlBean.jinit(this, InventoryDbInitInfo.jnew())
        DownloadItemsEntity.jinitfields(this)
        JR.call(this, :jm_setTableName, [JR.get(this, :tableName)])
    end)
  end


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


  def jm_delete(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.scall(AbSqlBean, :jm_deleteWhere, [this, DownloadItemData.jstatic_ID(), p_value])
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


  def jm_update(this, p_updatedValues) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AbSqlBean, :jm_updateWhere, [this, DownloadItemData.jstatic_ID(), JR.call(p_updatedValues, :jm_get, [DownloadItemData.jstatic_ID()]), p_updatedValues])
    end)
  end


  def jm_getForItem(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_returnVector = BasicArrayListD.jnew()
        l_keysAndValues = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_keysAndValues, :jm_put, [JR.get(JR.get(this, :basicItemData), :ID), p_id])
        l_vector = JR.scall(AbSqlBean, :jm_getRows, [this, l_keysAndValues])
        l_size = JR.call(l_vector, :jm_size, [])
        (jloop_n74699 = fn jloop_n74699, l_index ->
          if (l_index < l_size) do
            l_hashMap = JR.call(l_vector, :jm_get, [l_index])
            JR.call(l_returnVector, :jm_add, [DownloadableItem.jnew(l_hashMap)])
            jloop_n74699.(jloop_n74699, JR.int32(l_index + 1))
          end
        end
        jloop_n74699.(jloop_n74699, 0))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Found: " <> JR.str(l_size), this, "getForItem"])
        end
        throw({:jreturn, l_returnVector})
    end)
  end

  def jm_getForItem(this, a1), do: JR.scall(AbSqlBean, :jm_getForItem, [this, a1])


  def jm_getForItem(this, p_id, p_downloadItemId) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_downloadItemId) or is_nil(p_downloadItemId)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_returnVector = BasicArrayListD.jnew()
        l_keysAndValues = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_keysAndValues, :jm_put, [JR.get(JR.get(this, :basicItemData), :ID), p_id])
        JR.call(l_keysAndValues, :jm_put, [DownloadItemData.jstatic_ID(), p_downloadItemId])
        l_vector = JR.scall(AbSqlBean, :jm_getRows, [this, l_keysAndValues])
        l_size = JR.call(l_vector, :jm_size, [])
        (jloop_n75338 = fn jloop_n75338, l_index ->
          if (l_index < l_size) do
            l_hashMap = JR.call(l_vector, :jm_get, [l_index])
            JR.call(l_returnVector, :jm_add, [DownloadableItem.jnew(l_hashMap)])
            jloop_n75338.(jloop_n75338, JR.int32(l_index + 1))
          end
        end
        jloop_n75338.(jloop_n75338, 0))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Found: " <> JR.str(l_size), this, "getForItem"])
        end
        throw({:jreturn, l_returnVector})
    end)
  end

  def jm_getForItem(this, a1, a2), do: JR.scall(AbSqlBean, :jm_getForItem, [this, a1, a2])


  def jm_createTableStatement(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CREATE_TABLE)]), :jm_append, [JR.get(this, :tableName)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :START)]), :jm_append, [DownloadItemData.jstatic_ID()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(JR.get(this, :basicItemData), :ID)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(EntryData.jm_getInstance(), :ENABLE)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [DownloadItemData.jstatic_SPECIAL_NAME()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [DownloadItemData.jstatic_VERSION()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [DownloadItemData.jstatic_CHANGES()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)]), :jm_append, [DownloadItemData.jstatic_SYSTEM()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [DownloadItemData.jstatic_PLATFORM()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [DownloadItemData.jstatic_LICENSE_FILE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [DownloadItemData.jstatic_FILE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)]), :jm_append, [DownloadItemData.jstatic_SIZE()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [DownloadItemData.jstatic_VALID_TIME()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [DownloadItemData.jstatic_RETRIES()]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(EntryData.jm_getInstance(), :TIMECREATED)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :PRIMARY_KEY)]), :jm_append, [DownloadItemData.jstatic_ID()]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :END)])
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
end


