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
# package org.allbinary.data.tables.user.quoterequest

defmodule QuoteRequestEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBean
  def jinterfaces(), do: [QuoteRequestEntityInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_insert), do: BasicArrayList
  def jparam_type(:jm_getIds), do: String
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
        JR.rput(this, :tableName, "quoterequest")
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
        QuoteRequestEntity.jinitfields(this)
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


  def jm_get(this, p_userName, p_id) when (is_binary(p_userName) or is_nil(p_userName)) and is_integer(p_id) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_row = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_row, :jm_put, [UserData.jstatic_USERNAME(), p_userName])
        JR.call(l_row, :jm_put, [JR.get(QuoteRequestData.jm_getInstance(), :ID), JR.str(p_id)])
        l_quoteRequestHashMap = JR.scall(AbSqlBean, :jm_getRow, [this, l_row])
        if (l_quoteRequestHashMap != nil) do
            throw({:jreturn, QuoteRequest.jnew(l_quoteRequestHashMap)})
        else
            throw({:jreturn, nil})
        end
    end)
  end

  def jm_get(this, a1, a2), do: JR.scall(AbSqlBean, :jm_get, [this, a1, a2])


  def jm_getIds(this, p_userName) when (is_binary(p_userName) or is_nil(p_userName)) do
    _ = this
    JR.scall(AbSqlBean, :jm_getColumnWhere, [this, JR.get(QuoteRequestData.jm_getInstance(), :ID), UserData.jstatic_USERNAME(), p_userName])
  end

  def jm_getIds(this, a1), do: JR.scall(AbSqlBean, :jm_getIds, [this, a1])


  def jm_deleteWhere(this, p_key, p_value) when (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.scall(AbSqlBean, :jm_deleteWhere, [this, p_key, p_value])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :SUCCESS), this, "deleteWhere"])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "deleteWhere", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_deleteWhere(this, a1, a2), do: JR.scall(AbSqlBean, :jm_deleteWhere, [this, a1, a2])


  def jm_createTableStatement(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_quoteRequestData = QuoteRequestData.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CREATE_TABLE)]), :jm_append, [JR.get(this, :tableName)]), :jm_append, [JR.get(JR.get(this, :sqlStrings), :START)])
        JR.call(JR.call(l_stringBuffer, :jm_append, [JR.get(l_quoteRequestData, :ID)]), :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [UserData.jstatic_USERNAME()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_CHAR_COLUMN_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_quoteRequestData, :PROJECT_INFO)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_quoteRequestData, :CUSTOMER_COMMENTS)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_quoteRequestData, :BUDGET)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_quoteRequestData, :TIMEFRAME)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_quoteRequestData, :COMMENTS)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :BLOB_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(EntryData.jm_getInstance(), :TIMECREATED)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlTypeStrings), :MAX_BIG_INT_UNSIGNED_NOT_NULL)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :PRIMARY_KEY)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_quoteRequestData, :ID)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :END)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_createTable(this) do
    _ = this
    JR.scall(AbSqlBean, :jm_createTable, [this, __MODULE__.jm_createTableStatement(this)])
  end


  def jm_dropTable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_result = JR.new_string(JR.scall(AbSqlBean, :jm_dropTable, [this]))
        throw({:jreturn, l_result})
    end)
  end


  def jm_update(this, p_userName, p_updatedValues) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AbSqlBean, :jm_updateWhere, [this, UserData.jstatic_USERNAME(), p_userName, p_updatedValues])
    end)
  end

  def jm_update(this, a1, a2), do: JR.scall(AbSqlBean, :jm_update, [this, a1, a2])
end


