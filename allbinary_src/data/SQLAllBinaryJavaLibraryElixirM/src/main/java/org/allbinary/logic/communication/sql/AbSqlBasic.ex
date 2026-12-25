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

defmodule AbSqlBasic do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_executeSQLStatement), do: String
  def jparam_type(:jm_create), do: String
  def jparam_type(:jm_setDatabaseConnectionInfoInterface), do: DbConnectionInfo
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :sqlConnectionPool, nil)
    JR.put(this, :databaseConnectionInfoInterface, nil)
    JR.put(this, :connectAttemptCounter, 0)
    JR.put(this, :conn, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :commonSeps, nil)
    JR.put(this, :stdUtil, nil)
    JR.put(this, :sqlTypeStrings, nil)
    JR.put(this, :sqlStrings, nil)
    JR.put(this, :INSERT, nil)
    JR.put(this, :UPDATE, nil)
    JR.put(this, :FAILED_SQL_STATEMENT, nil)
    JR.put(this, :SUCCESS_SQL_STATEMENT, nil)
    JR.put(this, :METHOD_EXECUTED_SQL_STATEMENT, nil)
    JR.put(this, :METHOD_CREATE, nil)
    JR.put(this, :DATABASE_CREATED_LABEL, nil)
    JR.put(this, :DATABASE_CREATION_FAILED_LABEL, nil)
    JR.put(this, :SQL_CONNECTION_FAILED, nil)
    JR.put(this, :SQL_CONNECTION_RETRYING, nil)
    JR.put(this, :SQL_CONNECTION_RETRY, nil)
    JR.put(this, :METHOD_CREATE_CONNECTION, nil)
    JR.put(this, :METHOD_INITIALIZE, nil)
    JR.put(this, :LOAD_JDBC_DRIVER_FAILED_LABEL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :sqlConnectionPool, SqlConnectionPool.jm_getInstance())
        
        
        
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :stdUtil, StdUtil.jm_getInstance())
        JR.rput(this, :sqlTypeStrings, SqlTypeStrings.jm_getInstance())
        JR.rput(this, :sqlStrings, SqlStrings.jm_getInstance())
        JR.rput(this, :INSERT, "insert")
        JR.rput(this, :UPDATE, "update")
        JR.rput(this, :FAILED_SQL_STATEMENT, "Failed\nSQL Statement: ")
        JR.rput(this, :SUCCESS_SQL_STATEMENT, "Success\nSQL Statement: ")
        JR.rput(this, :METHOD_EXECUTED_SQL_STATEMENT, "executedSQLStatement")
        JR.rput(this, :METHOD_CREATE, "create")
        JR.rput(this, :DATABASE_CREATED_LABEL, "Database Created: ")
        JR.rput(this, :DATABASE_CREATION_FAILED_LABEL, "Database Creation Failed: ")
        JR.rput(this, :SQL_CONNECTION_FAILED, "SQL Connection Failed")
        JR.rput(this, :SQL_CONNECTION_RETRYING, "SQL Connection Retrying")
        JR.rput(this, :SQL_CONNECTION_RETRY, "SQL Connection Retry")
        JR.rput(this, :METHOD_CREATE_CONNECTION, "createConnection()")
        JR.rput(this, :METHOD_INITIALIZE, "initialize")
        JR.rput(this, :LOAD_JDBC_DRIVER_FAILED_LABEL, "Load JDBC Driver Failed: ")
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
        JR.rput(this, :databaseConnectionInfoInterface, p_databaseConnectionInfoInterface)
        JR.put(this, :connectAttemptCounter, 0)
        JR.rput(this, :conn, nil)
    end)
  end


  def jm_executeSQLStatement(this, p_statement) when (is_binary(p_statement) or is_nil(p_statement)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            __MODULE__.jm_initialize(this)
            l_stmt = JR.call(JR.get(this, :conn), :jm_createStatement, [])
            JR.call(l_stmt, :jm_execute, [p_statement])
            l_rset = JR.call(l_stmt, :jm_getResultSet, [])
            JR.call(l_stmt, :jm_close, [])
            l_tempConnection = JR.get(this, :conn)
            JR.rput(this, :conn, nil)
            JR.call(JR.get(this, :sqlConnectionPool), :jm_add, [JR.call(JR.call(this, :jm_getDatabaseConnectionInfoInterface, []), :jm_getUrl, []), l_tempConnection])
            throw({:jreturn, l_rset})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "SQLException", SQLException) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(this, :FAILED_SQL_STATEMENT)) <> JR.str(p_statement), this, JR.get(this, :METHOD_EXECUTED_SQL_STATEMENT), JR.lget(f, :e)])
            end
            JR.call(JR.get(this, :conn), :jm_close, [])
            JR.rput(this, :conn, nil)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_create(this, p_databaseName) when (is_binary(p_databaseName) or is_nil(p_databaseName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(this, :jm_executeSQLStatement, [JR.str(JR.get(JR.get(this, :sqlStrings), :CREATE_DATABASE)) <> JR.str(p_databaseName)])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :DATABASE_CREATED_LABEL)) <> JR.str(p_databaseName), this, JR.get(this, :METHOD_CREATE)])
            end
            throw({:jreturn, JR.str(p_databaseName) <> JR.str(JR.get(JR.get(this, :sqlStrings), :CREATE_RETURN))})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(this, :DATABASE_CREATION_FAILED_LABEL)) <> JR.str(p_databaseName), this, JR.get(this, :METHOD_CREATE), JR.lget(f, :e)])
            end
            throw({:jreturn, JR.str(JR.get(this, :DATABASE_CREATION_FAILED_LABEL)) <> JR.str(p_databaseName)})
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
            JR.rput(this, :conn, JR.call(JR.get(this, :sqlConnectionPool), :jm_get, [JR.call(JR.call(this, :jm_getDatabaseConnectionInfoInterface, []), :jm_getUrl, [])]))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "SQLException", SQLException) ->
                        JR.lset(f, :se, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(this, :SQL_CONNECTION_RETRYING), this, JR.get(this, :METHOD_CREATE_CONNECTION), JR.lget(f, :se)])
            end
            try do
                JR.call(J.Thread.jm_currentThread(), :jm_sleep, [2000])
                if (JR.get(this, :connectAttemptCounter) < 10) do
                    JR.postinc(this, :connectAttemptCounter, 1, :int32)
                    __MODULE__.jm_initialize(this)
                end
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                    JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(this, :SQL_CONNECTION_RETRY)) <> JR.str(JR.call(JR.lget(f, :se), :jm_getMessage, [])), this, JR.get(this, :METHOD_CREATE_CONNECTION), JR.lget(f, :e)])
                end
                        true -> throw({:jexception, jexception})
                    end
            end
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
            (
                try do
                    l_loader = JR.call(J.Thread.jm_currentThread(), :jm_getContextClassLoader, [])
                    l_jdbcDriverClass = JR.call(l_loader, :jm_loadClass, [JR.call(JR.call(this, :jm_getDatabaseConnectionInfoInterface, []), :jm_getJdbcDriver, [])])
                    JR.call(l_jdbcDriverClass, :jm_newInstance, [])
                catch
                    jkind, jreason ->
                        jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                        cond do
                            JR.exception_is(jexception, "Exception", J.Exception) ->
                                JR.lset(f, :e, jexception)
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                        JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(this, :LOAD_JDBC_DRIVER_FAILED_LABEL)) <> JR.str(JR.call(JR.call(this, :jm_getDatabaseConnectionInfoInterface, []), :jm_getJdbcDriver, [])), this, JR.get(this, :METHOD_INITIALIZE), JR.lget(f, :e)])
                    end
                            true -> throw({:jexception, jexception})
                        end
                end
            )
            __MODULE__.jm_createConnection(this)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :se, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(this, :SQL_CONNECTION_FAILED), this, JR.get(this, :METHOD_INITIALIZE), JR.lget(f, :se)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getDatabaseConnectionInfoInterface(this) do
    _ = this
    JR.get(this, :databaseConnectionInfoInterface)
  end


  def jm_setDatabaseConnectionInfoInterface(this, p_databaseConnectionInfoInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :databaseConnectionInfoInterface, p_databaseConnectionInfoInterface)
    end)
  end
end


