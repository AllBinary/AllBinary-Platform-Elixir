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

defmodule AbSqlBean do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlRow
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :METHOD_GET_FIELD, nil)
    JR.put(this, :METHOD_IS_SUBSET_OF_ENTRY, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :METHOD_GET_FIELD, "getField")
        JR.rput(this, :METHOD_IS_SUBSET_OF_ENTRY, "isSubsetOfEntry")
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
        AbSqlRow.jinit(this, p_databaseConnectionInfoInterface)
        AbSqlBean.jinitfields(this)
    end)
  end


  def jm_getField(this, p_key, p_value, p_requestedField) when (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_value) or is_nil(p_value)) and (is_binary(p_requestedField) or is_nil(p_requestedField)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SELECT)])
        JR.call(l_stringBuffer, :jm_append, [p_requestedField])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :FROM)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getTableName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :WHERE)])
        JR.call(l_stringBuffer, :jm_append, [p_key])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :EQUAL_QUOTE)])
        JR.call(l_stringBuffer, :jm_append, [p_value])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
        l_sqlStatement = JR.call(l_stringBuffer, :jm_toString, [])
        try do
            JR.lset(f, :field, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
            l_rset = JR.implicit(this, __MODULE__, :jm_executeSQLStatement, [l_sqlStatement])
            JR.jwhile(fn -> JR.call(l_rset, :jm_next, []) end, fn ->
                JR.lset(f, :field, JR.call(l_rset, :jm_getString, [p_requestedField]))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                    JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SQL_STATEMENT_LABEL)])
                    JR.call(l_stringBuffer, :jm_append, [l_sqlStatement])
                    JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :FIELD_VALUE)])
                    JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :field)])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(this, :METHOD_GET_FIELD)])
                end
                throw({:jreturn, JR.lget(f, :field)})
            end)
            throw({:jreturn, nil})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(this, :FAILED_SQL_STATEMENT)) <> JR.str(l_sqlStatement), this, JR.get(this, :METHOD_GET_FIELD), JR.lget(f, :e)])
            end
            throw({:jreturn, JR.str(JR.get(this, :FAILED_SQL_STATEMENT)) <> JR.str(l_sqlStatement)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getField(this, a1, a2, a3), do: JR.scall(AbSqlRow, :jm_getField, [this, a1, a2, a3])


  def jm_getField(this, p_keysAndValues, p_requestedField) when (is_binary(p_requestedField) or is_nil(p_requestedField)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SELECT)])
        JR.call(l_stringBuffer, :jm_append, [p_requestedField])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :FROM)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getTableName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :WHERE)])
        try do
            JR.lset(f, :field, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
            l_set = JR.call(p_keysAndValues, :jm_keySet, [])
            l_keyArray = JR.call(l_set, :jm_toArray, [])
            l_size = JR.alength(l_keyArray)
            JR.lset(f, :key, nil)
            JR.lset(f, :value, nil)
            (jloop_n73399 = fn jloop_n73399, l_i ->
              if (l_i < l_size) do
                JR.lset(f, :key, JR.aget(l_keyArray, l_i))
                JR.lset(f, :value, JR.new_string(JR.call(p_keysAndValues, :jm_get, [JR.lget(f, :key)])))
                JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :key)])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :EQUAL_QUOTE)])
                JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :value)])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
                if (l_i < JR.int32(l_size - 1)) do
                    JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :AND)])
                end
                jloop_n73399.(jloop_n73399, JR.int32(l_i + 1))
              end
            end
            jloop_n73399.(jloop_n73399, 0))
            JR.lset(f, :sqlStatement, JR.call(l_stringBuffer, :jm_toString, []))
            l_rset = JR.implicit(this, __MODULE__, :jm_executeSQLStatement, [JR.lget(f, :sqlStatement)])
            JR.jwhile(fn -> JR.call(l_rset, :jm_next, []) end, fn ->
                JR.lset(f, :field, JR.call(l_rset, :jm_getString, [p_requestedField]))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                    JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SQL_STATEMENT_LABEL)])
                    JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :sqlStatement)])
                    JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :FIELD_VALUE)])
                    JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :field)])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(this, :METHOD_GET_FIELD)])
                end
                throw({:jreturn, JR.lget(f, :field)})
            end)
            throw({:jreturn, nil})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :sqlStatement, JR.call(l_stringBuffer, :jm_toString, []))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(this, :FAILED_SQL_STATEMENT)) <> JR.str(JR.lget(f, :sqlStatement)), this, JR.get(this, :METHOD_GET_FIELD), JR.lget(f, :e)])
            end
            throw({:jreturn, JR.str(JR.get(this, :FAILED_SQL_STATEMENT)) <> JR.str(JR.lget(f, :sqlStatement))})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getField(this, a1, a2), do: JR.scall(AbSqlRow, :jm_getField, [this, a1, a2])


  def jm_isSubsetOfEntry(this, p_key, p_value, p_columnsAndValues) when (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SELECT)])
        try do
            l_keyArray = JR.call(JR.call(p_columnsAndValues, :jm_keySet, []), :jm_toArray, [])
            l_size = JR.alength(l_keyArray)
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
            JR.call(l_stringBuffer, :jm_append, [p_key])
            (jloop_n74924 = fn jloop_n74924, l_i ->
              if (l_i < l_size) do
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.aget(l_keyArray, l_i), :jm_toString, [])])
                jloop_n74924.(jloop_n74924, JR.int32(l_i + 1))
              end
            end
            jloop_n74924.(jloop_n74924, 0))
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :FROM)])
            JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getTableName, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :WHERE)])
            JR.call(l_stringBuffer, :jm_append, [p_key])
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :EQUAL_QUOTE)])
            JR.call(l_stringBuffer, :jm_append, [p_value])
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
            JR.lset(f, :sqlStatement, JR.call(l_stringBuffer, :jm_toString, []))
            l_rset = JR.implicit(this, __MODULE__, :jm_executeSQLStatement, [JR.lget(f, :sqlStatement)])
            JR.lset(f, :columnName, nil)
            JR.lset(f, :field, nil)
            JR.jwhile(fn -> JR.call(l_rset, :jm_next, []) end, fn ->
                l_keyArray2 = JR.call(JR.call(p_columnsAndValues, :jm_keySet, []), :jm_toArray, [])
                l_size2 = JR.alength(l_keyArray2)
                (jloop_n75615 = fn jloop_n75615, l_i ->
                  if (l_i < l_size2) do
                    JR.lset(f, :columnName, JR.call(JR.aget(l_keyArray2, l_i), :jm_toString, []))
                    JR.lset(f, :field, JR.call(JR.call(l_rset, :jm_getObject, [JR.lget(f, :columnName)]), :jm_toString, []))
                    if (JR.call(JR.lget(f, :field), :jm_compareTo, [JR.call(p_columnsAndValues, :jm_get, [JR.lget(f, :columnName)])]) != 0) do
                        throw({:jreturn, GLOBALS2.jstatic_NOTASUBSET()})
                    end
                    jloop_n75615.(jloop_n75615, JR.int32(l_i + 1))
                  end
                end
                jloop_n75615.(jloop_n75615, 0))
            end)
            if (JR.call(l_rset, :jm_getRow, []) != 1) do
                throw({:jreturn, GLOBALS2.jstatic_NOTASUBSET()})
            else
                throw({:jreturn, GLOBALS2.jstatic_ISASUBSET()})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :sqlStatement, JR.call(l_stringBuffer, :jm_toString, []))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(this, :FAILED_SQL_STATEMENT)) <> JR.str(JR.lget(f, :sqlStatement)), this, JR.get(this, :METHOD_IS_SUBSET_OF_ENTRY), JR.lget(f, :e)])
            end
            throw({:jreturn, JR.str(JR.get(this, :FAILED_SQL_STATEMENT)) <> JR.str(JR.lget(f, :sqlStatement))})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_isSubsetOfEntry(this, a1, a2, a3), do: JR.scall(AbSqlRow, :jm_isSubsetOfEntry, [this, a1, a2, a3])
end


