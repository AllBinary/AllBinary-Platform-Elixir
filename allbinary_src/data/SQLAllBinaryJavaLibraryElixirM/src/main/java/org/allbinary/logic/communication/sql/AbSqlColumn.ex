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

defmodule AbSqlColumn do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlTable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getColumn), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :LARGEST_INT_VALUE_IN_COLUMN, nil)
    JR.put(this, :METHOD_GET_LARGETS_INTEGER_IN_COLUMN, nil)
    JR.put(this, :METHOD_GET_COLUMN, nil)
    JR.put(this, :METHOD_GET_COLUMN_WHERE, nil)
    JR.put(this, :INVALID_RESULT, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :LARGEST_INT_VALUE_IN_COLUMN, "\nLargest Int Value in column: ")
        JR.rput(this, :METHOD_GET_LARGETS_INTEGER_IN_COLUMN, "getLargestIntegerInColumn")
        JR.rput(this, :METHOD_GET_COLUMN, "getColumn")
        JR.rput(this, :METHOD_GET_COLUMN_WHERE, "getColumnWhere")
        JR.rput(this, :INVALID_RESULT, "-1")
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
        AbSqlTable.jinit(this, p_databaseConnectionInfoInterface)
        AbSqlColumn.jinitfields(this)
    end)
  end


  def jm_getLargestIntegerInColumnWhere(this, p_columnName, p_key, p_value) when (is_binary(p_columnName) or is_nil(p_columnName)) and (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SELECT)])
        JR.call(l_stringBuffer, :jm_append, [p_columnName])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :FROM)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getTableName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :WHERE)])
        JR.call(l_stringBuffer, :jm_append, [p_key])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :EQUAL_QUOTE)])
        JR.call(l_stringBuffer, :jm_append, [p_value])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
        l_sqlStatement = JR.call(l_stringBuffer, :jm_toString, [])
        try do
            JR.lset(f, :largest, 0)
            l_rset = JR.implicit(this, __MODULE__, :jm_executeSQLStatement, [l_sqlStatement])
            JR.jwhile(fn -> JR.call(l_rset, :jm_next, []) end, fn ->
                l_intValue = JR.call(l_rset, :jm_getInt, [p_columnName])
                if (l_intValue > JR.lget(f, :largest)) do
                    JR.lset(f, :largest, l_intValue)
                end
            end)
            l_largestAsString = JR.call(JR.lget(f, :largest), :jm_toString, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SQL_STATEMENT_LABEL)])
                JR.call(l_stringBuffer, :jm_append, [l_sqlStatement])
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :LARGEST_INT_VALUE_IN_COLUMN)])
                JR.call(l_stringBuffer, :jm_append, [l_largestAsString])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(this, :METHOD_GET_LARGETS_INTEGER_IN_COLUMN)])
            end
            throw({:jreturn, l_largestAsString})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(this, :FAILED_SQL_STATEMENT)) <> JR.str(l_sqlStatement), this, JR.get(this, :METHOD_GET_LARGETS_INTEGER_IN_COLUMN), JR.lget(f, :e)])
            end
            throw({:jreturn, JR.get(this, :INVALID_RESULT)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getLargestIntegerInColumnWhere(this, a1, a2, a3), do: JR.scall(AbSqlTable, :jm_getLargestIntegerInColumnWhere, [this, a1, a2, a3])


  def jm_getColumn(this, p_columnName) when (is_binary(p_columnName) or is_nil(p_columnName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_column = BasicArrayListD.jnew()
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SELECT)])
        JR.call(l_stringBuffer, :jm_append, [p_columnName])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :FROM)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getTableName, [])])
        l_sqlStatement = JR.call(l_stringBuffer, :jm_toString, [])
        try do
            l_rset = JR.implicit(this, __MODULE__, :jm_executeSQLStatement, [l_sqlStatement])
            JR.jwhile(fn -> JR.call(l_rset, :jm_next, []) end, fn ->
                l_field = JR.call(JR.call(l_rset, :jm_getObject, [p_columnName]), :jm_toString, [])
                JR.call(l_column, :jm_add, [l_field])
            end)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SQL_STATEMENT_LABEL)])
                JR.call(l_stringBuffer, :jm_append, [l_sqlStatement])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :COLUMN_VALUE)])
                JR.call(l_stringBuffer, :jm_append, [JR.call(l_column, :jm_toString, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(this, :METHOD_GET_COLUMN)])
            end
            throw({:jreturn, l_column})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(this, :FAILED_SQL_STATEMENT)) <> JR.str(l_sqlStatement), this, JR.get(this, :METHOD_GET_COLUMN), JR.lget(f, :e)])
            end
            throw({:jreturn, l_column})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getColumn(this, a1), do: JR.scall(AbSqlTable, :jm_getColumn, [this, a1])


  def jm_getColumnWhere(this, p_columnName, p_key, p_value) when (is_binary(p_columnName) or is_nil(p_columnName)) and (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SELECT)])
        JR.call(l_stringBuffer, :jm_append, [p_columnName])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :FROM)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getTableName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :WHERE)])
        JR.call(l_stringBuffer, :jm_append, [p_key])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :EQUAL_QUOTE)])
        JR.call(l_stringBuffer, :jm_append, [p_value])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
        l_sqlStatement = JR.call(l_stringBuffer, :jm_toString, [])
        l_column = BasicArrayListD.jnew()
        JR.lset(f, :rset, nil)
        JR.lset(f, :field, nil)
        try do
            JR.lset(f, :rset, JR.implicit(this, __MODULE__, :jm_executeSQLStatement, [l_sqlStatement]))
            JR.jwhile(fn -> JR.call(JR.lget(f, :rset), :jm_next, []) end, fn ->
                JR.lset(f, :field, JR.call(JR.call(JR.lget(f, :rset), :jm_getObject, [p_columnName]), :jm_toString, []))
                JR.call(l_column, :jm_add, [JR.lget(f, :field)])
            end)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SQL_STATEMENT_LABEL)])
                JR.call(l_stringBuffer, :jm_append, [l_sqlStatement])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :COLUMN_VALUE)])
                JR.call(l_stringBuffer, :jm_append, [JR.call(l_column, :jm_toString, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(this, :METHOD_GET_COLUMN_WHERE)])
            end
            throw({:jreturn, l_column})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(this, :FAILED_SQL_STATEMENT)) <> JR.str(l_sqlStatement), this, JR.get(this, :METHOD_GET_COLUMN_WHERE), JR.lget(f, :e)])
            end
            throw({:jreturn, l_column})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getColumnWhere(this, a1, a2, a3), do: JR.scall(AbSqlTable, :jm_getColumnWhere, [this, a1, a2, a3])
end


