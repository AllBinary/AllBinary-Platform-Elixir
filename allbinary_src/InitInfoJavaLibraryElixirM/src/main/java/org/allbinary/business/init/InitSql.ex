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
# package org.allbinary.business.init

defmodule InitSql do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setTable), do: String
  def jparam_type(:jm_setDatabaseConnectionInfoInterface), do: DbConnectionInfo
  def jparam_type(:jm_createTable), do: String
  def jparam_type(:jm_getRow), do: J.HashMap
  def jparam_type(:jm_insert), do: BasicArrayList
  def jparam_type(:jm_getValue), do: String
  def jparam_type(:jm_executeSQLStatement), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :stringUtil, nil)
    JR.put(this, :commonSeps, nil)
    JR.put(this, :sqlTypeStrings, nil)
    JR.put(this, :sqlStrings, nil)
    JR.put(this, :stdUtil, nil)
    JR.put(this, :INSERT, nil)
    JR.put(this, :UPDATE, nil)
    JR.put(this, :databaseConnectionInfoInterface, nil)
    JR.put(this, :userid, nil)
    JR.put(this, :password, nil)
    JR.put(this, :tableName, nil)
    JR.put(this, :conn, nil)
    JR.put(this, :useridAndPassword, false)
    JR.put(this, :SUCCESS_SQL_STATEMENT, nil)
    JR.put(this, :FAILED_SQL_STATEMENT, nil)
    JR.put(this, :INIT_SQL, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :EQUAL_QUOTE, nil)
    JR.put(this, :METHOD_GET_ROW, nil)
    JR.put(this, :METHOD_UPDATE_WHERE, nil)
    JR.put(this, :ROW_VALUE_LABEL, nil)
    JR.put(this, :NO_RESULTS_IN_RESULT_SET, nil)
    JR.put(this, :INSERT_END, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :sqlTypeStrings, SqlTypeStrings.jm_getInstance())
        JR.rput(this, :sqlStrings, SqlStrings.jm_getInstance())
        JR.rput(this, :stdUtil, StdUtil.jm_getInstance())
        JR.rput(this, :INSERT, "insert")
        JR.rput(this, :UPDATE, "update")
        
        
        
        
        
        
        JR.rput(this, :SUCCESS_SQL_STATEMENT, "Success\nSQL Statement: ")
        JR.rput(this, :FAILED_SQL_STATEMENT, "Failed\nSQL Statement: ")
        JR.rput(this, :INIT_SQL, "InitSql")
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :EQUAL_QUOTE, "=\"")
        JR.rput(this, :METHOD_GET_ROW, "getRow()")
        JR.rput(this, :METHOD_UPDATE_WHERE, "updateWhere()")
        JR.rput(this, :ROW_VALUE_LABEL, "Row Value: ")
        JR.rput(this, :NO_RESULTS_IN_RESULT_SET, "No Results in ResultSet")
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
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setDatabaseConnectionInfoInterface, [p_databaseConnectionInfoInterface])
    end)
  end


  def jm_setTable(this, p_tableName) when (is_binary(p_tableName) or is_nil(p_tableName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :tableName, p_tableName)
    end)
  end


  def jm_setDatabaseConnectionInfoInterface(this, p_databaseConnectionInfoInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :databaseConnectionInfoInterface, p_databaseConnectionInfoInterface)
    end)
  end


  def jm_createTable(this, p_tableData) when (is_binary(p_tableData) or is_nil(p_tableData)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["Creating Table: "])
            JR.call(l_stringBuffer, :jm_append, [p_tableData])
            PreLogUtil.jm_put(JR.call(l_stringBuffer, :jm_toString, []), JR.get(this, :INIT_SQL), "createTable()")
            JR.call(this, :jm_executeSQLStatement, [p_tableData])
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), JR.get(this, :INIT_SQL), "createTable()", JR.lget(f, :e))
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_dropTable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_sqlStatement = JR.str(JR.get(JR.get(this, :sqlStrings), :DROP_TABLE)) <> JR.str(JR.get(this, :tableName))
        try do
            JR.call(this, :jm_executeSQLStatement, [l_sqlStatement])
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), JR.get(this, :INIT_SQL), "dropTables()", JR.lget(f, :e))
            end
            throw({:jreturn, false})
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
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :tableName)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :WHERE)])
        try do
            JR.lset(f, :result, nil)
            l_set = JR.call(p_keysAndValues, :jm_keySet, [])
            l_keyArray = JR.call(l_set, :jm_toArray, [])
            l_size = JR.alength(l_keyArray)
            (jloop_n76682 = fn jloop_n76682, l_i ->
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
                jloop_n76682.(jloop_n76682, JR.int32(l_i + 1))
              end
            end
            jloop_n76682.(jloop_n76682, 0))
            l_sqlStatement = JR.call(l_stringBuffer, :jm_toString, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                PreLogUtil.jm_put(JR.str(JR.get(JR.get(this, :sqlStrings), :SQL_STATEMENT_LABEL)) <> JR.str(l_sqlStatement), JR.get(this, :INIT_SQL), JR.get(this, :METHOD_GET_ROW))
            end
            l_rset = JR.call(this, :jm_executeSQLStatement, [l_sqlStatement])
            l_resultSetMetaData = JR.call(l_rset, :jm_getMetaData, [])
            JR.jwhile(fn -> JR.call(l_rset, :jm_next, []) end, fn ->
                JR.lset(f, :result, JR.call(JR.get(this, :stdUtil), :jm_createHashMap, []))
                l_columnCount = JR.call(l_resultSetMetaData, :jm_getColumnCount, [])
                (jloop_n77497 = fn jloop_n77497, l_index ->
                  if (l_index <= l_columnCount) do
                    l_columnName = JR.call(l_resultSetMetaData, :jm_getColumnName, [l_index])
                    l_field = JR.call(l_rset, :jm_getString, [l_columnName])
                    JR.call(JR.lget(f, :result), :jm_put, [l_columnName, l_field])
                    jloop_n77497.(jloop_n77497, JR.int32(l_index + 1))
                  end
                end
                jloop_n77497.(jloop_n77497, 1))
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    PreLogUtil.jm_put(JR.str(JR.get(this, :ROW_VALUE_LABEL)) <> JR.str(JR.call(JR.lget(f, :result), :jm_toString, [])), JR.get(this, :INIT_SQL), JR.get(this, :METHOD_GET_ROW))
                end
                throw({:jreturn, JR.lget(f, :result)})
            end)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                PreLogUtil.jm_put(JR.get(this, :NO_RESULTS_IN_RESULT_SET), JR.get(this, :INIT_SQL), JR.get(this, :METHOD_GET_ROW))
            end
            throw({:jreturn, nil})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                PreLogUtil.jm_putOE(JR.str(JR.get(this, :FAILED_SQL_STATEMENT)) <> JR.str(l_stringBuffer), JR.get(this, :INIT_SQL), JR.get(this, :METHOD_GET_ROW), JR.lget(f, :e))
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_updateWhere(this, p_key, p_value, p_updatedKeyValuePairs) when (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :UPDATE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :tableName)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SET)])
        try do
            l_columnArray = JR.call(JR.call(p_updatedKeyValuePairs, :jm_keySet, []), :jm_toArray, [])
            l_size = JR.alength(l_columnArray)
            (jloop_n78503 = fn jloop_n78503, l_i ->
              if (l_i < l_size) do
                l_columnName = JR.call(JR.aget(l_columnArray, l_i), :jm_toString, [])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
                JR.call(l_stringBuffer, :jm_append, [l_columnName])
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :EQUAL_QUOTE)])
                JR.lset(f, :columnValue, JR.call(p_updatedKeyValuePairs, :jm_get, [l_columnName]))
                if (JR.lget(f, :columnValue) == nil) do
                    JR.lset(f, :columnValue, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
                else
                    nil
                end
                JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_getValue(this, JR.lget(f, :columnValue))])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
                if (l_i < JR.int32(l_size - 1)) do
                    JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :COMMA)])
                end
                jloop_n78503.(jloop_n78503, JR.int32(l_i + 1))
              end
            end
            jloop_n78503.(jloop_n78503, 0))
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :WHERE)])
            JR.call(l_stringBuffer, :jm_append, [p_key])
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :EQUAL_QUOTE)])
            JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_getValue(this, p_value)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :CLOSE_QUOTE)])
            l_sqlStatement = JR.call(l_stringBuffer, :jm_toString, [])
            JR.call(this, :jm_executeSQLStatement, [l_sqlStatement])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                PreLogUtil.jm_put(JR.str(JR.get(this, :SUCCESS_SQL_STATEMENT)) <> JR.str(l_sqlStatement), JR.get(this, :INIT_SQL), JR.get(this, :METHOD_UPDATE_WHERE))
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                PreLogUtil.jm_putOE(JR.str(JR.get(this, :FAILED_SQL_STATEMENT)) <> JR.str(l_stringBuffer), JR.get(this, :INIT_SQL), JR.get(this, :METHOD_UPDATE_WHERE), JR.lget(f, :e))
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
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :tableName)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :VALUES)])
        try do
            l_size = JR.call(p_values, :jm_size, [])
            (jloop_n79911 = fn jloop_n79911, l_i ->
              if (l_i < JR.int32(l_size - 1)) do
                JR.lset(f, :value, __MODULE__.jm_getValue(this, JR.call(p_values, :jm_get, [l_i])))
                JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :value)])
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sqlStrings), :SINGLE_QUOTE_COMMA_SEP)])
                jloop_n79911.(jloop_n79911, JR.int32(l_i + 1))
              end
            end
            jloop_n79911.(jloop_n79911, 0))
            JR.lset(f, :value, __MODULE__.jm_getValue(this, JR.call(p_values, :jm_get, [JR.int32(JR.call(p_values, :jm_size, []) - 1)])))
            JR.call(l_stringBuffer, :jm_append, [JR.lget(f, :value)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :INSERT_END)])
            l_sqlStatement = JR.call(l_stringBuffer, :jm_toString, [])
            JR.call(this, :jm_executeSQLStatement, [l_sqlStatement])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                PreLogUtil.jm_put(JR.str(JR.get(this, :SUCCESS_SQL_STATEMENT)) <> JR.str(l_sqlStatement), JR.get(this, :INIT_SQL), JR.get(this, :INSERT))
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                PreLogUtil.jm_putOE(JR.str(JR.get(this, :FAILED_SQL_STATEMENT)) <> JR.str(JR.call(l_stringBuffer, :jm_toString, [])), JR.get(this, :INIT_SQL), JR.get(this, :INSERT), JR.lget(f, :e))
            end
                    true -> throw({:jexception, jexception})
                end
        end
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


  def jm_executeSQLStatement(this, p_statement) when (is_binary(p_statement) or is_nil(p_statement)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (JR.get(this, :conn) == nil) do
                __MODULE__.jm_initialize(this)
            end
            l_stmt = JR.call(JR.get(this, :conn), :jm_createStatement, [])
            JR.call(l_stmt, :jm_execute, [p_statement])
            l_rset = JR.call(l_stmt, :jm_getResultSet, [])
            JR.call(l_stmt, :jm_close, [])
            throw({:jreturn, l_rset})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "SQLException", SQLException) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), JR.get(this, :INIT_SQL), "executeSQLStatement()", JR.lget(f, :e))
            end
            throw({:jexception, JR.lget(f, :e)})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), JR.get(this, :INIT_SQL), "executeSQLStatement()", JR.lget(f, :e))
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_createConnection(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (JR.get(this, :useridAndPassword) == true) do
                JR.rput(this, :conn, DriverManager.jm_getConnection(JR.call(JR.get(this, :databaseConnectionInfoInterface), :jm_getUrl, []), JR.get(this, :userid), JR.get(this, :password)))
            else
                JR.rput(this, :conn, DriverManager.jm_getConnection(JR.call(JR.get(this, :databaseConnectionInfoInterface), :jm_getUrl, [])))
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "SQLException", SQLException) ->
                        JR.lset(f, :se, jexception)
            PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), JR.get(this, :INIT_SQL), "createConnection()", JR.lget(f, :se))
            throw({:jexception, JR.lget(f, :se)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_initialize(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            try do
                l_jdbcDriver = JR.call(JR.get(this, :databaseConnectionInfoInterface), :jm_getJdbcDriver, [])
                PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Loading DbConnnectionInfo: "]), :jm_append, [JR.class_name(JR.get(this, :databaseConnectionInfoInterface))]), :jm_append, [" Driver: "]), :jm_append, [l_jdbcDriver]), :jm_toString, []), JR.get(this, :INIT_SQL), "initialize()")
                JR.call(Class.jm_forName(l_jdbcDriver), :jm_newInstance, [])
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                    PreLogUtil.jm_putOE("LoadDriver Failed: " <> JR.str(JR.call(JR.get(this, :databaseConnectionInfoInterface), :jm_getJdbcDriver, [])), JR.get(this, :INIT_SQL), "initialize()", JR.lget(f, :e))
                end
                throw({:jexception, JR.lget(f, :e)})
                        true -> throw({:jexception, jexception})
                    end
            end
            if ((JR.get(this, :userid) == nil) && (JR.get(this, :password) == nil)) do
                JR.put(this, :useridAndPassword, true)
            end
            __MODULE__.jm_createConnection(this)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :se, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), JR.get(this, :INIT_SQL), "initialize()", JR.lget(f, :se))
            end
            throw({:jexception, JR.lget(f, :se)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getDatabaseConnectionInfoInterface(this) do
    _ = this
    JR.get(this, :databaseConnectionInfoInterface)
  end
end


