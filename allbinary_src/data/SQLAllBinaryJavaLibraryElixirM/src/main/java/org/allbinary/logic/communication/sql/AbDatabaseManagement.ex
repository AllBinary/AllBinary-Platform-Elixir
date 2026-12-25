# 
# To change this license header, choose License Headers in Project Properties. 
# To change this template file, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

defmodule AbDatabaseManagement do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbSqlBean
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addDb), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :sqlCommandLog, nil)
    JR.put(this, :GRANT_ALL, nil)
    JR.put(this, :DOT_STAR, nil)
    JR.put(this, :TO, nil)
    JR.put(this, :AT_LOCALHOST, nil)
    JR.put(this, :IDENTIFIED_BY, nil)
    JR.put(this, :WITH_GRANT_OPTION, nil)
    JR.put(this, :FAILED, nil)
    JR.put(this, :GET_HOST_NAME, nil)
    JR.put(this, :METHOD_ADD_USER, nil)
    JR.put(this, :METHOD_ADD_USERS, nil)
    JR.put(this, :METHOD_ADD_DB, nil)
    JR.put(this, :METHOD_ADD_DATABASES, nil)
    JR.put(this, :METHOD_ADD_TABLES, nil)
    JR.put(this, :UNABLE_TO_CREATE_USER, nil)
    JR.put(this, :UNABLE_TO_CREATE_DATABASE, nil)
    JR.put(this, :UNABLE_TO_CREATE_TABLES, nil)
    JR.put(this, :ADD_TABLES_RESULTS_LABEL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :sqlCommandLog, StringMaker.jnew())
        JR.rput(this, :GRANT_ALL, "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON ")
        JR.rput(this, :DOT_STAR, ".*")
        JR.rput(this, :TO, " TO ")
        JR.rput(this, :AT_LOCALHOST, "@localhost")
        JR.rput(this, :IDENTIFIED_BY, " IDENTIFIED BY '")
        JR.rput(this, :WITH_GRANT_OPTION, "' WITH GRANT OPTION")
        JR.rput(this, :FAILED, "Failed")
        JR.rput(this, :GET_HOST_NAME, "getHostName()")
        JR.rput(this, :METHOD_ADD_USER, "addUser()")
        JR.rput(this, :METHOD_ADD_USERS, "addUsers()")
        JR.rput(this, :METHOD_ADD_DB, "addDb()")
        JR.rput(this, :METHOD_ADD_DATABASES, "addDatabases()")
        JR.rput(this, :METHOD_ADD_TABLES, "addTables()")
        JR.rput(this, :UNABLE_TO_CREATE_USER, "Unable to Create User: ")
        JR.rput(this, :UNABLE_TO_CREATE_DATABASE, "Unable to Create Database: ")
        JR.rput(this, :UNABLE_TO_CREATE_TABLES, "Unable to Create Tables")
        JR.rput(this, :ADD_TABLES_RESULTS_LABEL, "Add Table Results: ")
    nil
  end


  def jnew(p_databaseConnectionInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_databaseConnectionInfoInterface)
    this
  end

  def jinit(this, p_databaseConnectionInfoInterface) do
    cond do
      JR.instance_of(p_databaseConnectionInfoInterface, DatabaseConnectionInfoInterface) -> jctor_N71270(this, p_databaseConnectionInfoInterface)
      true -> jctor_N71340(this, p_databaseConnectionInfoInterface)
    end
  end
  def jctors_1(), do: [{:jctor_N71270, [DatabaseConnectionInfoInterface]}, {:jctor_N71340, [DbConnectionInfo]}]


  def jctor_N71270(this, p_databaseConnectionInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbSqlBean.jinit(this, p_databaseConnectionInfoInterface)
        AbDatabaseManagement.jinitfields(this)
    end)
  end

  def jctor_N71340(this, p_connectionInfo) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AbSqlBean.jinit(this, p_connectionInfo)
        AbDatabaseManagement.jinitfields(this)
    end)
  end



  def jm_getHostName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_addr = InetAddress.jm_getLocalHost()
            throw({:jreturn, JR.call(l_addr, :jm_getHostName, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(this, :FAILED), this, JR.get(this, :GET_HOST_NAME), JR.lget(f, :e)])
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_addDbUser(this, p_hostName, p_db, p_userName, p_password) when (is_binary(p_hostName) or is_nil(p_hostName)) and (is_binary(p_db) or is_nil(p_db)) and (is_binary(p_userName) or is_nil(p_userName)) and (is_binary(p_password) or is_nil(p_password)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :GRANT_ALL)])
        JR.call(l_stringBuffer, :jm_append, [p_db])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :DOT_STAR)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :TO)])
        JR.call(l_stringBuffer, :jm_append, [p_userName])
        JR.call(l_stringBuffer, :jm_append, [p_hostName])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :IDENTIFIED_BY)])
        JR.call(l_stringBuffer, :jm_append, [p_password])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :WITH_GRANT_OPTION)])
        l_sqlStatement = JR.call(l_stringBuffer, :jm_toString, [])
        JR.call(JR.get(this, :sqlCommandLog), :jm_append, [l_sqlStatement])
        JR.call(JR.get(this, :sqlCommandLog), :jm_append, [JR.get(JR.get(this, :commonSeps), :NEW_LINE)])
        JR.scall(AbSqlBean, :jm_executeSQLStatement, [this, l_sqlStatement])
        throw({:jreturn, true})
    end)
  end

  def jm_addDbUser(this, a1, a2, a3, a4), do: JR.scall(AbSqlBean, :jm_addDbUser, [this, a1, a2, a3, a4])


  def jm_addDbUser(this, p_db, p_userName, p_password) when (is_binary(p_db) or is_nil(p_db)) and (is_binary(p_userName) or is_nil(p_userName)) and (is_binary(p_password) or is_nil(p_password)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(this, :jm_addDbUser, [JR.get(this, :AT_LOCALHOST), p_db, p_userName, p_password])
            l_hostName = __MODULE__.jm_getHostName(this)
            if (l_hostName != nil) do
                JR.call(this, :jm_addDbUser, [l_hostName, p_db, p_userName, p_password])
            end
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(this, :UNABLE_TO_CREATE_USER)) <> JR.str(p_userName), this, JR.get(this, :METHOD_ADD_USER), JR.lget(f, :e)])
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_addDbUser(this, a1, a2, a3), do: JR.scall(AbSqlBean, :jm_addDbUser, [this, a1, a2, a3])


  def jm_addDb(this, p_db) when (is_binary(p_db) or is_nil(p_db)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_sqlStatement = JR.str(JR.get(JR.get(this, :sqlStrings), :CREATE_DATABASE)) <> JR.str(p_db)
            JR.call(JR.get(this, :sqlCommandLog), :jm_append, [l_sqlStatement])
            JR.call(JR.get(this, :sqlCommandLog), :jm_append, [JR.get(JR.get(this, :commonSeps), :NEW_LINE)])
            JR.scall(AbSqlBean, :jm_executeSQLStatement, [this, l_sqlStatement])
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(this, :UNABLE_TO_CREATE_DATABASE)) <> JR.str(p_db), this, JR.get(this, :METHOD_ADD_DB), JR.lget(f, :e)])
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_addDb(this, a1), do: JR.scall(AbSqlBean, :jm_addDb, [this, a1])
end


