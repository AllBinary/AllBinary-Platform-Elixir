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
# package org.allbinary.business.installer

defmodule InitializerDatabase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isJdbcDriverValid), do: String
  def jparam_type(:jm_getJdbcDriverValidationInfo), do: String
  def jparam_type(:jm_setAdminDbUserName), do: String
  def jparam_type(:jm_setAdminDbPassword), do: String
  def jparam_type(:jm_setAdminJdbcDriver), do: String
  def jparam_type(:jm_setAdminSchema), do: String
  def jparam_type(:jm_setAdminServer), do: String
  def jparam_type(:jm_setAdminPort), do: String
  def jparam_type(_), do: nil

def jstatic_MAXDB(), do: 30
  def jstatic_set_MAXDB(value), do: JR.static_put(__MODULE__, :MAXDB, value)
def jstatic_MAX(), do: 16
  def jstatic_set_MAX(value), do: JR.static_put(__MODULE__, :MAX, value)
def jstatic_MIN(), do: 4
  def jstatic_set_MIN(value), do: JR.static_put(__MODULE__, :MIN, value)
def jstatic_MINPASSWORD(), do: 0
  def jstatic_set_MINPASSWORD(value), do: JR.static_put(__MODULE__, :MINPASSWORD, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :adminDbUserName, nil)
    JR.put(this, :adminDbPassword, nil)
    JR.put(this, :adminJdbcDriver, nil)
    JR.put(this, :adminSchema, nil)
    JR.put(this, :adminServer, nil)
    JR.put(this, :adminPort, nil)
    JR.put(this, :initDb, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_abeClientInformation, p_map) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_map)
    this
  end

  def jinit(this, p_abeClientInformation, p_map) do
    cond do
      JR.instance_of(p_map, Map) -> jctor_N71748(this, p_abeClientInformation, p_map)
      true -> jctor_N72630(this, p_abeClientInformation, p_map)
    end
  end
  def jctors_2(), do: [{:jctor_N71748, [AbeClientInformationInterface, Map]}, {:jctor_N72630, [AbeClientInformationInterface, J.HashMap]}]


  def jctor_N71748(this, p_abeClientInformation, p_map) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_stringBuffer = StringMaker.jnew()
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        l_keys = JR.call(p_map, :jm_keySet, [])
        l_keyArray = JR.call(l_keys, :jm_toArray, [])
        l_size = JR.alength(l_keyArray)
        (jloop_n72015 = fn jloop_n72015, l_index ->
          if (l_index < l_size) do
            l_key = JR.aget(l_keyArray, l_index)
            l_values = JR.call(p_map, :jm_get, [l_key])
            JR.call(l_hashMap, :jm_put, [JR.new_string(l_key), JR.new_string(JR.aget(l_values, 0))])
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(l_stringBuffer, :jm_append, ["key: "])
            JR.call(l_stringBuffer, :jm_append, [l_key])
            JR.call(l_stringBuffer, :jm_append, [" Value: "])
            JR.call(l_stringBuffer, :jm_append, [JR.aget(l_values, 0)])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "getFormData()"])
            jloop_n72015.(jloop_n72015, JR.int32(l_index + 1))
          end
        end
        jloop_n72015.(jloop_n72015, 0))
        JR.call(this, :jm_getFormData, [p_abeClientInformation, l_hashMap])
    end)
  end

  def jctor_N72630(this, p_abeClientInformation, p_initHashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_getFormData, [p_abeClientInformation, p_initHashMap])
    end)
  end



  def jm_getFormData(this, p_abeClientInformation, p_hashMap) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_initializerData = InitializerData.jm_getInstance()
            JR.call(this, :jm_setAdminDbUserName, [JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :DBUSER)])])
            JR.call(this, :jm_setAdminDbPassword, [JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :DBPASSWORD)])])
            JR.call(this, :jm_setAdminJdbcDriver, [JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :ADMINJDBCDRIVER)])])
            JR.call(this, :jm_setAdminSchema, [JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :ADMINSCHEMA)])])
            JR.call(this, :jm_setAdminServer, [JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :ADMINSERVER)])])
            JR.call(this, :jm_setAdminPort, [JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :ADMINPORT)])])
            l_dbConnectionInfo = DbConnectionInfo.jnew()
            l_adminDbName = JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
            JR.call(l_dbConnectionInfo, :jm_setJdbcDriver, [JR.implicit(this, __MODULE__, :jm_getAdminJdbcDriver, [])])
            JR.call(l_dbConnectionInfo, :jm_setName, [l_adminDbName])
            JR.call(l_dbConnectionInfo, :jm_setUserName, [JR.implicit(this, __MODULE__, :jm_getAdminDbUserName, [])])
            JR.call(l_dbConnectionInfo, :jm_setPassword, [JR.implicit(this, __MODULE__, :jm_getAdminDbPassword, [])])
            JR.call(l_dbConnectionInfo, :jm_setSchema, [JR.implicit(this, __MODULE__, :jm_getAdminSchema, [])])
            JR.call(l_dbConnectionInfo, :jm_setServer, [JR.implicit(this, __MODULE__, :jm_getAdminServer, [])])
            JR.call(l_dbConnectionInfo, :jm_setPort, [JR.implicit(this, __MODULE__, :jm_getAdminPort, [])])
            JR.rput(this, :initDb, DynamicInitDb.jnew(p_abeClientInformation, l_dbConnectionInfo))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["Unable to get form data", this, "getFormData()", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_isJdbcDriverValid(this, p_jdbcDriverClassPathString) when (is_binary(p_jdbcDriverClassPathString) or is_nil(p_jdbcDriverClassPathString)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(Class.jm_forName(p_jdbcDriverClassPathString), :jm_newInstance, [])
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRELOADERERROR)]) do
                l_commonStrings = CommonStrings.jm_getInstance()
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :IS_VALID), JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :isValid, true)
        if !__MODULE__.jm_isJdbcDriverValid(this, JR.get(this, :adminJdbcDriver)) do
            JR.lset(f, :isValid, false)
        end
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :adminDbUserName), InitializerDatabase.jstatic_MIN(), InitializerDatabase.jstatic_MAX()]) do
            JR.lset(f, :isValid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :adminDbPassword), InitializerDatabase.jstatic_MINPASSWORD(), InitializerDatabase.jstatic_MAX()]) do
            JR.lset(f, :isValid, false)
        end
        throw({:jreturn, JR.lget(f, :isValid)})
    end)
  end


  def jm_getJdbcDriverValidationInfo(this, p_jdbcDriver) when (is_binary(p_jdbcDriver) or is_nil(p_jdbcDriver)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["The JDBC driver ("])
        JR.call(l_stringBuffer, :jm_append, [p_jdbcDriver])
        JR.call(l_stringBuffer, :jm_append, [") you have provided is not valid.<br/>"])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_getInvalidInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_isValid = true
        JR.lset(f, :isJdbcDriversValid, true)
        l_stringBuffer = StringMaker.jnew()
        if !__MODULE__.jm_isJdbcDriverValid(this, JR.get(this, :adminJdbcDriver)) do
            JR.lset(f, :isJdbcDriversValid, false)
            JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_getJdbcDriverValidationInfo(this, JR.call(this, :jm_getAdminJdbcDriver, []))])
        end
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :adminDbUserName), InitializerDatabase.jstatic_MIN(), InitializerDatabase.jstatic_MAX()]) do
            JR.call(l_stringBuffer, :jm_append, ["Admin username should be < " <> JR.str(InitializerDatabase.jstatic_MAX()) <> " and > " <> JR.str(InitializerDatabase.jstatic_MIN()) <> " characters in length.<br />"])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :adminDbPassword), InitializerDatabase.jstatic_MINPASSWORD(), InitializerDatabase.jstatic_MAX()]) do
            JR.call(l_stringBuffer, :jm_append, ["Admin password should be < " <> JR.str(InitializerDatabase.jstatic_MAX()) <> " and > " <> JR.str(InitializerDatabase.jstatic_MINPASSWORD()) <> " characters in length.<br />"])
        end
        if !JR.lget(f, :isJdbcDriversValid) do
            JR.call(l_stringBuffer, :jm_append, [JR.call(InitializerData.jm_getInstance(), :jm_getJdbcDriverSolutionInfo, [])])
        end
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_createUsers(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :initDb), :jm_addUsers, [])
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["Unable to Create Users", this, "createUsers()", JR.lget(f, :e)])
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_createDatabases(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :initDb), :jm_addDatabases, [])
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["Unable to Create Databases", this, "createDatabases()", JR.lget(f, :e)])
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_createTables(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :initDb), :jm_addTables, [])
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["Unable to Create Tables", this, "createTables()", JR.lget(f, :e)])
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getAdminDbUserName(this) do
    _ = this
    JR.get(this, :adminDbUserName)
  end


  def jm_setAdminDbUserName(this, p_adminDbUserName) when (is_binary(p_adminDbUserName) or is_nil(p_adminDbUserName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :adminDbUserName, p_adminDbUserName)
    end)
  end


  def jm_getAdminDbPassword(this) do
    _ = this
    JR.get(this, :adminDbPassword)
  end


  def jm_setAdminDbPassword(this, p_adminDbPassword) when (is_binary(p_adminDbPassword) or is_nil(p_adminDbPassword)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :adminDbPassword, p_adminDbPassword)
    end)
  end


  def jm_getAdminJdbcDriver(this) do
    _ = this
    JR.get(this, :adminJdbcDriver)
  end


  def jm_setAdminJdbcDriver(this, p_adminJdbcDriver) when (is_binary(p_adminJdbcDriver) or is_nil(p_adminJdbcDriver)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :adminJdbcDriver, p_adminJdbcDriver)
    end)
  end


  def jm_getAdminSchema(this) do
    _ = this
    JR.get(this, :adminSchema)
  end


  def jm_setAdminSchema(this, p_adminSchema) when (is_binary(p_adminSchema) or is_nil(p_adminSchema)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :adminSchema, p_adminSchema)
    end)
  end


  def jm_getAdminServer(this) do
    _ = this
    JR.get(this, :adminServer)
  end


  def jm_setAdminServer(this, p_adminServer) when (is_binary(p_adminServer) or is_nil(p_adminServer)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :adminServer, p_adminServer)
    end)
  end


  def jm_getAdminPort(this) do
    _ = this
    JR.get(this, :adminPort)
  end


  def jm_setAdminPort(this, p_adminPort) when (is_binary(p_adminPort) or is_nil(p_adminPort)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :adminPort, p_adminPort)
    end)
  end
end


