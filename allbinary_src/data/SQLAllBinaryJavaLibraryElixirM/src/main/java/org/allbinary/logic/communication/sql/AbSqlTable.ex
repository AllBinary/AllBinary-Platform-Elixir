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

defmodule AbSqlTable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBasic
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setTableName), do: String
  def jparam_type(:jm_createTable), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :tableName, nil)
    JR.put(this, :METHOD_CREATED_TABLE, nil)
    JR.put(this, :METHOD_DROP_TABLE, nil)
    JR.put(this, :TABLE_CREATION_SUCCESS, nil)
    JR.put(this, :DROPPED_SUCCESS, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        JR.rput(this, :METHOD_CREATED_TABLE, "createTable()")
        JR.rput(this, :METHOD_DROP_TABLE, "dropTable()")
        JR.rput(this, :TABLE_CREATION_SUCCESS, "Table Creation Successful: ")
        JR.rput(this, :DROPPED_SUCCESS, " Dropped Successfully")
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
        AbSqlBasic.jinit(this, p_databaseConnectionInfoInterface)
        AbSqlTable.jinitfields(this)
    end)
  end


  def jm_setTableName(this, p_tableName) when (is_binary(p_tableName) or is_nil(p_tableName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :tableName, p_tableName)
    end)
  end

  def jm_setTableName(this, a1), do: JR.scall(AbSqlBasic, :jm_setTableName, [this, a1])


  def jm_getTableName(this) do
    _ = this
    JR.get(this, :tableName)
  end


  def jm_createTable(this, p_data) when (is_binary(p_data) or is_nil(p_data)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(this, :jm_executeSQLStatement, [p_data])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :TABLE_CREATION_SUCCESS)) <> JR.str(JR.get(this, :tableName)) <> " with statement: " <> JR.str(p_data), this, JR.get(this, :METHOD_CREATED_TABLE)])
            end
            throw({:jreturn, JR.str(JR.get(this, :tableName)) <> JR.str(JR.get(JR.get(this, :sqlStrings), :CREATE_RETURN))})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Table Creation Failed: " <> JR.str(JR.get(this, :tableName)) <> " with statement: " <> JR.str(p_data), this, JR.get(this, :METHOD_CREATED_TABLE), JR.lget(f, :e)])
            end
            throw({:jreturn, "Failed to Create " <> JR.str(JR.get(this, :tableName)) <> " table."})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_createTable(this, a1), do: JR.scall(AbSqlBasic, :jm_createTable, [this, a1])


  def jm_dropTable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_sqlStatement = JR.str(JR.get(JR.get(this, :sqlStrings), :DROP_TABLE)) <> JR.str(JR.get(this, :tableName))
        try do
            JR.call(this, :jm_executeSQLStatement, [l_sqlStatement])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :SUCCESS_SQL_STATEMENT)) <> JR.str(l_sqlStatement), this, JR.get(this, :METHOD_DROP_TABLE)])
            end
            throw({:jreturn, JR.str(JR.get(this, :tableName)) <> JR.str(JR.get(this, :DROPPED_SUCCESS))})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(this, :FAILED_SQL_STATEMENT)) <> JR.str(l_sqlStatement), this, JR.get(this, :METHOD_DROP_TABLE), JR.lget(f, :e)])
            end
            throw({:jreturn, "Failed to Drop " <> JR.str(JR.get(this, :tableName)) <> " table."})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


