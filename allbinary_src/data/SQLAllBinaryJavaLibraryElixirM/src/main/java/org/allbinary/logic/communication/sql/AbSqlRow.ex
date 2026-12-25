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
# package org.allbinary.logic.communication.sql

defmodule AbSqlRow do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlColumn
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getValue), do: String
  def jparam_type(:jm_deleteWhere), do: J.HashMap
  def jparam_type(:jm_insert), do: BasicArrayList
  def jparam_type(:jm_getRow), do: J.HashMap
  def jparam_type(:jm_getRows), do: J.HashMap
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :EQUAL_QUOTE, nil)
    JR.put(this, :ESCAPE_QUOTES, nil)
    JR.put(this, :GET_ROW, nil)
    JR.put(this, :METHOD_GET_ROW, nil)
    JR.put(this, :METHOD_GET_ROWS, nil)
    JR.put(this, :METHOD_GET_ALL_ROWS, nil)
    JR.put(this, :METHOD_UPDATE_WHERE, nil)
    JR.put(this, :METHOD_GET_ROWS_WHERE_BETWEEN, nil)
    JR.put(this, :METHOD_DELETE_WHERE, nil)
    JR.put(this, :ROW_VALUE_LABEL, nil)
    JR.put(this, :ROW_VALUES_LABEL, nil)
    JR.put(this, :NO_RESULTS_IN_RESULT_SET, nil)
    JR.put(this, :COLUMN_NAME_LABEL, nil)
    JR.put(this, :INSERT_END, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :EQUAL_QUOTE, "=\"")
        JR.rput(this, :ESCAPE_QUOTES, "\\\"")
        JR.rput(this, :GET_ROW, "Row Value: ")
        JR.rput(this, :METHOD_GET_ROW, "getRow()")
        JR.rput(this, :METHOD_GET_ROWS, "getRows()")
        JR.rput(this, :METHOD_GET_ALL_ROWS, "getAllRows()")
        JR.rput(this, :METHOD_UPDATE_WHERE, "updateWhere()")
        JR.rput(this, :METHOD_GET_ROWS_WHERE_BETWEEN, "getRowsWhereBetween()")
        JR.rput(this, :METHOD_DELETE_WHERE, "deleteWhere()")
        JR.rput(this, :ROW_VALUE_LABEL, "Row Value: ")
        JR.rput(this, :ROW_VALUES_LABEL, "Row Values: ")
        JR.rput(this, :NO_RESULTS_IN_RESULT_SET, "No Results in ResultSet")
        JR.rput(this, :COLUMN_NAME_LABEL, "columnName: ")
        JR.rput(this, :INSERT_END, "')")
    nil
  end


  def jnew(p_databaseConnectionInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_databaseConnectionInfoInterface)
    this
  end

  def jinit(this, p_databaseConnectionInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbSqlColumn.jinit(this, p_databaseConnectionInfoInterface)
        AbSqlRow.jinitfields(this)
    end)
  end


  def jm_getValue(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [p_value]) do
            throw({:jreturn, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)})
        else
            throw({:jreturn, p_value})
        end
    end)
  end

  def jm_getValue(this, a1), do: JR.scall(AbSqlColumn, :jm_getValue, [this, a1])


  def jm_updateWhere(this, p_key, p_value, p_updatedKeyValuePairs) when (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :UPDATE)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getTableName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SET)])
        try do
            l_keyArray = JR.call(JR.call(p_updatedKeyValuePairs, :jm_keySet, []), :jm_toArray, [])
            l_size = JR.alength(l_keyArray)
            (jloop_n72770 = fn jloop_n72770, l_i ->
              if (l_i < l_size) do
                l_columnName = JR.call(JR.aget(l_keyArray, l_i), :jm_toString, [])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
                JR.call(l_stringBuffer, :jm_append, [l_columnName])
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :EQUAL_QUOTE)])
                JR.lset(f, :columnValue, JR.call(p_updatedKeyValuePairs, :jm_get, [l_columnName]))
                if (JR.lget(f, :columnValue) == nil) do
                    JR.lset(f, :columnValue, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
                else
                    JR.lset(f, :columnValue, JR.call(Replace.jnew(JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE), JR.get(this, :ESCAPE_QUOTES)), :jm_all, [JR.lget(f, :columnValue)]))
                end
                JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_getValue(this, JR.lget(f, :columnValue))])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
                if (l_i < JR.int32(l_size - 1)) do
                    JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :COMMA)])
                end
                jloop_n72770.(jloop_n72770, JR.int32(l_i + 1))
              end
            end
            jloop_n72770.(jloop_n72770, 0))
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :WHERE)])
            JR.call(l_stringBuffer, :jm_append, [p_key])
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :EQUAL_QUOTE)])
            JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_getValue(this, p_value)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
            l_sqlStatement = JR.call(l_stringBuffer, :jm_toString, [])
            JR.call(this, :jm_executeSQLStatement, [l_sqlStatement])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :SUCCESS_SQL_STATEMENT)) <> JR.str(l_sqlStatement), this, JR.get(this, :METHOD_UPDATE_WHERE)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.add(JR.get(this, :FAILED_SQL_STATEMENT), l_stringBuffer), this, JR.get(this, :METHOD_UPDATE_WHERE), JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_updateWhere(this, a1, a2, a3), do: JR.scall(AbSqlColumn, :jm_updateWhere, [this, a1, a2, a3])


  def jm_updateWhere(this, p_whereKeyValuePairs, p_updatedKeyValuePairs) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :UPDATE)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getTableName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SET)])
        try do
            l_keyArray = JR.call(JR.call(p_updatedKeyValuePairs, :jm_keySet, []), :jm_toArray, [])
            l_size = JR.alength(l_keyArray)
            (jloop_n74354 = fn jloop_n74354, l_i ->
              if (l_i < l_size) do
                l_columnName = JR.call(JR.aget(l_keyArray, l_i), :jm_toString, [])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
                JR.call(l_stringBuffer, :jm_append, [l_columnName])
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :EQUAL_QUOTE)])
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :COLUMN_NAME_LABEL)) <> JR.str(l_columnName), this, JR.get(this, :METHOD_UPDATE_WHERE)])
                end
                JR.lset(f, :columnValue, JR.call(p_updatedKeyValuePairs, :jm_get, [l_columnName]))
                if (JR.lget(f, :columnValue) == nil) do
                    JR.lset(f, :columnValue, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
                else
                    JR.lset(f, :columnValue, JR.call(Replace.jnew(JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE), JR.get(this, :ESCAPE_QUOTES)), :jm_all, [JR.lget(f, :columnValue)]))
                end
                JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_getValue(this, JR.lget(f, :columnValue))])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
                if (l_i < JR.int32(l_size - 1)) do
                    JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :COMMA)])
                end
                jloop_n74354.(jloop_n74354, JR.int32(l_i + 1))
              end
            end
            jloop_n74354.(jloop_n74354, 0))
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :WHERE)])
            l_set = JR.call(p_whereKeyValuePairs, :jm_keySet, [])
            l_keyArray2 = JR.call(l_set, :jm_toArray, [])
            l_size2 = JR.alength(l_keyArray2)
            (jloop_n75303 = fn jloop_n75303, l_i ->
              if (l_i < l_size2) do
                l_key = JR.aget(l_keyArray2, l_i)
                l_value = JR.call(p_whereKeyValuePairs, :jm_get, [l_key])
                (
                    JR.call(l_stringBuffer, :jm_append, [l_key])
                    JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :EQUAL_QUOTE)])
                    JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_getValue(this, l_value)])
                    JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
                    if (l_i < JR.int32(l_size2 - 1)) do
                        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :AND)])
                    end
                )
                jloop_n75303.(jloop_n75303, JR.int32(l_i + 1))
              end
            end
            jloop_n75303.(jloop_n75303, 0))
            l_sqlStatement = JR.call(l_stringBuffer, :jm_toString, [])
            JR.call(this, :jm_executeSQLStatement, [l_sqlStatement])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :SUCCESS_SQL_STATEMENT)) <> JR.str(l_sqlStatement), this, JR.get(this, :METHOD_UPDATE_WHERE)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.add(JR.get(this, :FAILED_SQL_STATEMENT), l_stringBuffer), this, JR.get(this, :METHOD_UPDATE_WHERE), JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_deleteWhere(this, p_key, p_value) when (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :DELETE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :FROM)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getTableName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :WHERE)])
        JR.call(l_stringBuffer, :jm_append, [p_key])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :EQUAL_QUOTE)])
        JR.call(l_stringBuffer, :jm_append, [p_value])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
        try do
            l_sqlStatement = JR.call(l_stringBuffer, :jm_toString, [])
            JR.call(this, :jm_executeSQLStatement, [l_sqlStatement])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :SUCCESS_SQL_STATEMENT)) <> JR.str(l_sqlStatement), this, JR.get(this, :METHOD_DELETE_WHERE)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(this, :FAILED_SQL_STATEMENT)) <> JR.str(JR.call(l_stringBuffer, :jm_toString, [])), this, JR.get(this, :METHOD_DELETE_WHERE), JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_deleteWhere(this, a1, a2), do: JR.scall(AbSqlColumn, :jm_deleteWhere, [this, a1, a2])


  def jm_deleteWhere(this, p_keysAndValues) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :DELETE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :FROM)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getTableName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :WHERE)])
        try do
            l_set = JR.call(p_keysAndValues, :jm_keySet, [])
            l_keyArray = JR.call(l_set, :jm_toArray, [])
            l_size = JR.alength(l_keyArray)
            (jloop_n77423 = fn jloop_n77423, l_i ->
              if (l_i < l_size) do
                l_key = JR.aget(l_keyArray, l_i)
                l_value = JR.new_string(JR.call(p_keysAndValues, :jm_get, [l_key]))
                JR.call(l_stringBuffer, :jm_append, [l_key])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :EQUAL_QUOTE)])
                JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_getValue(this, l_value)])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
                if (l_i < JR.int32(l_size - 1)) do
                    JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :AND)])
                end
                jloop_n77423.(jloop_n77423, JR.int32(l_i + 1))
              end
            end
            jloop_n77423.(jloop_n77423, 0))
            l_sqlStatement = JR.call(l_stringBuffer, :jm_toString, [])
            JR.call(this, :jm_executeSQLStatement, [l_sqlStatement])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :SUCCESS_SQL_STATEMENT)) <> JR.str(l_sqlStatement), this, JR.get(this, :METHOD_DELETE_WHERE)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(this, :FAILED_SQL_STATEMENT)) <> JR.str(JR.call(l_stringBuffer, :jm_toString, [])), this, JR.get(this, :METHOD_DELETE_WHERE), JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_insert(this, p_values) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :INSERT_INTO)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getTableName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :VALUES)])
        try do
            (jloop_n78486 = fn jloop_n78486, l_i ->
              if (l_i < JR.int32(JR.call(p_values, :jm_size, []) - 1)) do
                JR.lset(f, :value, __MODULE__.jm_getValue(this, JR.call(p_values, :jm_get, [l_i])))
                JR.lset(f, :value, JR.call(Replace.jnew(JR.get(JR.get(this, :sqlStrings), :ESCAPE), JR.get(JR.get(this, :sqlStrings), :DOUBLE_ESCAPE)), :jm_all, [JR.lget(f, :value)]))
                JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :value)])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SINGLE_QUOTE_COMMA_SEP)])
                jloop_n78486.(jloop_n78486, JR.int32(l_i + 1))
              end
            end
            jloop_n78486.(jloop_n78486, 0))
            JR.lset(f, :value, __MODULE__.jm_getValue(this, JR.call(p_values, :jm_get, [JR.int32(JR.call(p_values, :jm_size, []) - 1)])))
            JR.lset(f, :value, JR.call(Replace.jnew(JR.get(JR.get(this, :sqlStrings), :ESCAPE), JR.get(JR.get(this, :sqlStrings), :DOUBLE_ESCAPE)), :jm_all, [JR.lget(f, :value)]))
            JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :value)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :INSERT_END)])
            l_sqlStatement = JR.call(l_stringBuffer, :jm_toString, [])
            JR.call(this, :jm_executeSQLStatement, [l_sqlStatement])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :SUCCESS_SQL_STATEMENT)) <> JR.str(l_sqlStatement), this, JR.get(this, :INSERT)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(this, :FAILED_SQL_STATEMENT)) <> JR.str(JR.call(l_stringBuffer, :jm_toString, [])), this, JR.get(this, :INSERT), JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getRow(this, p_keysAndValues) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SELECT_ALL_FROM)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getTableName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :WHERE)])
        try do
            JR.lset(f, :result, nil)
            l_set = JR.call(p_keysAndValues, :jm_keySet, [])
            l_keyArray = JR.call(l_set, :jm_toArray, [])
            l_size = JR.alength(l_keyArray)
            (jloop_n79843 = fn jloop_n79843, l_index ->
              if (l_index < l_size) do
                l_key = JR.aget(l_keyArray, l_index)
                l_value = JR.new_string(JR.call(p_keysAndValues, :jm_get, [l_key]))
                JR.call(l_stringBuffer, :jm_append, [l_key])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :EQUAL_QUOTE)])
                JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_getValue(this, l_value)])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
                if (l_index < JR.int32(l_size - 1)) do
                    JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :AND)])
                end
                jloop_n79843.(jloop_n79843, JR.int32(l_index + 1))
              end
            end
            jloop_n79843.(jloop_n79843, 0))
            l_sqlStatement = JR.call(l_stringBuffer, :jm_toString, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(JR.get(this, :sqlStrings), :SQL_STATEMENT_LABEL)) <> JR.str(l_sqlStatement), this, JR.get(this, :METHOD_GET_ROW)])
            end
            l_rset = JR.call(this, :jm_executeSQLStatement, [l_sqlStatement])
            l_resultSetMetaData = JR.call(l_rset, :jm_getMetaData, [])
            JR.jwhile(fn -> JR.call(l_rset, :jm_next, []) end, fn ->
                JR.lset(f, :result, JR.call(JR.get(this, :stdUtil), :jm_createHashMap, []))
                l_columnCount = JR.call(l_resultSetMetaData, :jm_getColumnCount, [])
                (jloop_n80691 = fn jloop_n80691, l_index ->
                  if (l_index <= l_columnCount) do
                    l_columnName = JR.call(l_resultSetMetaData, :jm_getColumnName, [l_index])
                    l_field = JR.call(l_rset, :jm_getString, [l_columnName])
                    JR.call(JR.lget(f, :result), :jm_put, [l_columnName, l_field])
                    jloop_n80691.(jloop_n80691, JR.int32(l_index + 1))
                  end
                end
                jloop_n80691.(jloop_n80691, 1))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :ROW_VALUE_LABEL)) <> JR.str(JR.call(JR.lget(f, :result), :jm_toString, [])), this, JR.get(this, :METHOD_GET_ROW)])
                end
                throw({:jreturn, JR.lget(f, :result)})
            end)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :NO_RESULTS_IN_RESULT_SET), this, JR.get(this, :METHOD_GET_ROW)])
            end
            throw({:jreturn, nil})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.add(JR.get(this, :FAILED_SQL_STATEMENT), l_stringBuffer), this, JR.get(this, :METHOD_GET_ROW), JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getRows(this, p_keysAndValues) do
    _ = this
    JR.call(this, :jm_getRows, [p_keysAndValues, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
  end


  def jm_getRows(this, p_keysAndValues, p_more) when (is_binary(p_more) or is_nil(p_more)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SELECT_ALL_FROM)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getTableName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :WHERE)])
        try do
            l_rows = BasicArrayListD.jnew()
            l_set = JR.call(p_keysAndValues, :jm_keySet, [])
            l_keyArray = JR.call(l_set, :jm_toArray, [])
            l_size = JR.alength(l_keyArray)
            (jloop_n81905 = fn jloop_n81905, l_index ->
              if (l_index < l_size) do
                l_key = JR.aget(l_keyArray, l_index)
                l_value = JR.new_string(JR.call(p_keysAndValues, :jm_get, [l_key]))
                JR.call(l_stringBuffer, :jm_append, [l_key])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :EQUAL_QUOTE)])
                JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_getValue(this, l_value)])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
                if (l_index < JR.int32(l_size - 1)) do
                    JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :AND)])
                end
                jloop_n81905.(jloop_n81905, JR.int32(l_index + 1))
              end
            end
            jloop_n81905.(jloop_n81905, 0))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(JR.get(this, :sqlStrings), :SQL_STATEMENT_LABEL)) <> JR.str(l_stringBuffer), this, JR.get(this, :METHOD_GET_ROWS)])
            end
            JR.call(l_stringBuffer, :jm_append, [p_more])
            l_sqlStatement = JR.call(l_stringBuffer, :jm_toString, [])
            l_rset = JR.call(this, :jm_executeSQLStatement, [l_sqlStatement])
            l_resultSetMetaData = JR.call(l_rset, :jm_getMetaData, [])
            JR.jwhile(fn -> JR.call(l_rset, :jm_next, []) end, fn ->
                l_result = JR.call(JR.get(this, :stdUtil), :jm_createHashMap, [])
                l_columnCount = JR.call(l_resultSetMetaData, :jm_getColumnCount, [])
                (jloop_n82808 = fn jloop_n82808, l_index ->
                  if (l_index <= l_columnCount) do
                    l_columnName = JR.call(l_resultSetMetaData, :jm_getColumnName, [l_index])
                    l_field = JR.call(l_rset, :jm_getString, [l_columnName])
                    JR.call(l_result, :jm_put, [l_columnName, l_field])
                    jloop_n82808.(jloop_n82808, JR.int32(l_index + 1))
                  end
                end
                jloop_n82808.(jloop_n82808, 1))
                l_resultAsString = JR.call(l_result, :jm_toString, [])
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :GET_ROW)) <> JR.str(l_resultAsString), this, JR.get(this, :METHOD_GET_ROWS)])
                end
                JR.call(l_rows, :jm_add, [l_result])
            end)
            throw({:jreturn, l_rows})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.add(JR.get(this, :FAILED_SQL_STATEMENT), l_stringBuffer), this, JR.get(this, :METHOD_GET_ROWS), JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getRows(this, a1, a2), do: JR.scall(AbSqlColumn, :jm_getRows, [this, a1, a2])


  def jm_getAllRows(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SELECT_ALL_FROM)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getTableName, [])])
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(JR.get(this, :sqlStrings), :SQL_STATEMENT_LABEL)) <> JR.str(l_stringBuffer), this, JR.get(this, :METHOD_GET_ALL_ROWS)])
            end
            l_rows = BasicArrayListD.jnew()
            l_sqlStatement = JR.call(l_stringBuffer, :jm_toString, [])
            l_rset = JR.call(this, :jm_executeSQLStatement, [l_sqlStatement])
            l_resultSetMetaData = JR.call(l_rset, :jm_getMetaData, [])
            JR.jwhile(fn -> JR.call(l_rset, :jm_next, []) end, fn ->
                l_result = JR.call(JR.get(this, :stdUtil), :jm_createHashMap, [])
                l_columnCount = JR.call(l_resultSetMetaData, :jm_getColumnCount, [])
                (jloop_n84111 = fn jloop_n84111, l_index ->
                  if (l_index <= l_columnCount) do
                    l_columnName = JR.call(l_resultSetMetaData, :jm_getColumnName, [l_index])
                    l_field = JR.call(l_rset, :jm_getString, [l_columnName])
                    JR.call(l_result, :jm_put, [l_columnName, l_field])
                    jloop_n84111.(jloop_n84111, JR.int32(l_index + 1))
                  end
                end
                jloop_n84111.(jloop_n84111, 1))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :ROW_VALUES_LABEL)) <> JR.str(JR.call(l_result, :jm_toString, [])), this, JR.get(this, :METHOD_GET_ALL_ROWS)])
                end
                JR.call(l_rows, :jm_add, [l_result])
            end)
            throw({:jreturn, l_rows})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.add(JR.get(this, :FAILED_SQL_STATEMENT), l_stringBuffer), this, JR.get(this, :METHOD_GET_ALL_ROWS), JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getRowsWhereBetween(this, p_whereKeyValuePairs, p_betweenColumn, p_smallest, p_largest) when (is_binary(p_betweenColumn) or is_nil(p_betweenColumn)) and (is_binary(p_smallest) or is_nil(p_smallest)) and (is_binary(p_largest) or is_nil(p_largest)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SELECT_ALL_FROM)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getTableName, [])])
        try do
            l_rows = BasicArrayListD.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :WHERE)])
            l_set = JR.call(p_whereKeyValuePairs, :jm_keySet, [])
            JR.lset(f, :key, nil)
            JR.lset(f, :value, nil)
            l_keyArray = JR.call(l_set, :jm_toArray, [])
            l_size = JR.alength(l_keyArray)
            (jloop_n85170 = fn jloop_n85170, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :key, JR.aget(l_keyArray, l_index))
                JR.lset(f, :value, JR.call(p_whereKeyValuePairs, :jm_get, [JR.lget(f, :key)]))
                JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :key)])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :EQUAL_QUOTE)])
                JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_getValue(this, JR.lget(f, :value))])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :AND)])
                jloop_n85170.(jloop_n85170, JR.int32(l_index + 1))
              end
            end
            jloop_n85170.(jloop_n85170, 0))
            JR.call(l_stringBuffer, :jm_append, [p_betweenColumn])
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :MORE_THAN_QUOTE)])
            JR.call(l_stringBuffer, :jm_append, [p_smallest])
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :AND)])
            JR.call(l_stringBuffer, :jm_append, [p_betweenColumn])
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :LESS_THAN_QUOTE)])
            JR.call(l_stringBuffer, :jm_append, [p_largest])
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
            l_sqlStatement = JR.call(l_stringBuffer, :jm_toString, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(JR.get(this, :sqlStrings), :SQL_STATEMENT_LABEL)) <> JR.str(l_sqlStatement), this, JR.get(this, :METHOD_GET_ROWS_WHERE_BETWEEN)])
            end
            l_rset = JR.call(this, :jm_executeSQLStatement, [l_sqlStatement])
            l_resultSetMetaData = JR.call(l_rset, :jm_getMetaData, [])
            JR.lset(f, :result, nil)
            JR.lset(f, :columnNames, nil)
            JR.lset(f, :columnCount, 0)
            JR.lset(f, :columnName, nil)
            JR.lset(f, :field, nil)
            JR.jwhile(fn -> JR.call(l_rset, :jm_next, []) end, fn ->
                JR.lset(f, :result, JR.call(JR.get(this, :stdUtil), :jm_createHashMap, []))
                JR.lset(f, :columnNames, BasicArrayListD.jnew())
                JR.lset(f, :columnCount, JR.call(l_resultSetMetaData, :jm_getColumnCount, []))
                (jloop_n86412 = fn jloop_n86412, l_index ->
                  if (l_index <= JR.lget(f, :columnCount)) do
                    JR.lset(f, :columnName, JR.call(l_resultSetMetaData, :jm_getColumnName, [l_index]))
                    JR.lset(f, :field, JR.call(l_rset, :jm_getString, [JR.lget(f, :columnName)]))
                    JR.call(JR.lget(f, :result), :jm_put, [JR.lget(f, :columnName), JR.lget(f, :field)])
                    jloop_n86412.(jloop_n86412, JR.int32(l_index + 1))
                  end
                end
                jloop_n86412.(jloop_n86412, 1))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :ROW_VALUE_LABEL)) <> JR.str(JR.call(JR.lget(f, :result), :jm_toString, [])), this, JR.get(this, :METHOD_GET_ROWS_WHERE_BETWEEN)])
                end
                JR.call(l_rows, :jm_add, [JR.lget(f, :result)])
            end)
            throw({:jreturn, l_rows})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.add(JR.get(this, :FAILED_SQL_STATEMENT), l_stringBuffer), this, JR.get(this, :METHOD_GET_ROWS_WHERE_BETWEEN), JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getRowsWhereBetween(this, a1, a2, a3, a4), do: JR.scall(AbSqlColumn, :jm_getRowsWhereBetween, [this, a1, a2, a3, a4])


  def jm_getRowsWhereBetween(this, p_betweenColumn, p_smallest, p_largest) when (is_binary(p_betweenColumn) or is_nil(p_betweenColumn)) and (is_binary(p_smallest) or is_nil(p_smallest)) and (is_binary(p_largest) or is_nil(p_largest)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SELECT_ALL_FROM)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getTableName, [])])
        try do
            l_rows = BasicArrayListD.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :WHERE)])
            JR.call(l_stringBuffer, :jm_append, [p_betweenColumn])
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :MORE_THAN_QUOTE)])
            JR.call(l_stringBuffer, :jm_append, [p_smallest])
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :AND)])
            JR.call(l_stringBuffer, :jm_append, [p_betweenColumn])
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :LESS_THAN_QUOTE)])
            JR.call(l_stringBuffer, :jm_append, [p_largest])
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
            l_sqlStatement = JR.call(l_stringBuffer, :jm_toString, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(JR.get(this, :sqlStrings), :SQL_STATEMENT_LABEL)) <> JR.str(l_sqlStatement), this, JR.get(this, :METHOD_GET_ROWS_WHERE_BETWEEN)])
            end
            l_rset = JR.call(this, :jm_executeSQLStatement, [l_sqlStatement])
            l_resultSetMetaData = JR.call(l_rset, :jm_getMetaData, [])
            JR.lset(f, :columnName, nil)
            JR.lset(f, :field, nil)
            JR.lset(f, :result, nil)
            JR.lset(f, :columnNames, nil)
            JR.lset(f, :columnCount, 0)
            JR.jwhile(fn -> JR.call(l_rset, :jm_next, []) end, fn ->
                JR.lset(f, :result, JR.call(JR.get(this, :stdUtil), :jm_createHashMap, []))
                JR.lset(f, :columnNames, BasicArrayListD.jnew())
                JR.lset(f, :columnCount, JR.call(l_resultSetMetaData, :jm_getColumnCount, []))
                (jloop_n88193 = fn jloop_n88193, l_index ->
                  if (l_index <= JR.lget(f, :columnCount)) do
                    JR.lset(f, :columnName, JR.call(l_resultSetMetaData, :jm_getColumnName, [l_index]))
                    JR.lset(f, :field, JR.call(l_rset, :jm_getString, [JR.lget(f, :columnName)]))
                    JR.call(JR.lget(f, :result), :jm_put, [JR.lget(f, :columnName), JR.lget(f, :field)])
                    jloop_n88193.(jloop_n88193, JR.int32(l_index + 1))
                  end
                end
                jloop_n88193.(jloop_n88193, 1))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :ROW_VALUE_LABEL)) <> JR.str(JR.call(JR.lget(f, :result), :jm_toString, [])), this, JR.get(this, :METHOD_GET_ROWS_WHERE_BETWEEN)])
                end
                JR.call(l_rows, :jm_add, [JR.lget(f, :result)])
            end)
            throw({:jreturn, l_rows})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.add(JR.get(this, :FAILED_SQL_STATEMENT), l_stringBuffer), this, JR.get(this, :METHOD_GET_ROWS_WHERE_BETWEEN), JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getRowsWhereBetween(this, a1, a2, a3), do: JR.scall(AbSqlColumn, :jm_getRowsWhereBetween, [this, a1, a2, a3])
end


