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

defmodule Initializer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getFormData), do: J.HashMap
  def jparam_type(:jm_isJdbcDriverValid), do: String
  def jparam_type(:jm_getJdbcDriverValidationInfo), do: String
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
    JR.put(this, :userJdbcDriver, nil)
    JR.put(this, :userName, nil)
    JR.put(this, :userUserName, nil)
    JR.put(this, :userPassword, nil)
    JR.put(this, :userSchema, nil)
    JR.put(this, :userServer, nil)
    JR.put(this, :userPort, nil)
    JR.put(this, :historyJdbcDriver, nil)
    JR.put(this, :historyName, nil)
    JR.put(this, :historyUserName, nil)
    JR.put(this, :historyPassword, nil)
    JR.put(this, :historySchema, nil)
    JR.put(this, :historyServer, nil)
    JR.put(this, :historyPort, nil)
    JR.put(this, :logJdbcDriver, nil)
    JR.put(this, :logName, nil)
    JR.put(this, :logUserName, nil)
    JR.put(this, :logPassword, nil)
    JR.put(this, :logSchema, nil)
    JR.put(this, :logServer, nil)
    JR.put(this, :logPort, nil)
    JR.put(this, :inventoryJdbcDriver, nil)
    JR.put(this, :inventoryName, nil)
    JR.put(this, :inventoryUserName, nil)
    JR.put(this, :inventoryPassword, nil)
    JR.put(this, :inventorySchema, nil)
    JR.put(this, :inventoryServer, nil)
    JR.put(this, :inventoryPort, nil)
    JR.put(this, :staticPagesJdbcDriver, nil)
    JR.put(this, :staticPagesName, nil)
    JR.put(this, :staticPagesUserName, nil)
    JR.put(this, :staticPagesPassword, nil)
    JR.put(this, :staticPagesSchema, nil)
    JR.put(this, :staticPagesServer, nil)
    JR.put(this, :staticPagesPort, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_map) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_map)
    this
  end

  def jinit(this, p_map) do
    cond do
      JR.instance_of(p_map, Map) -> jctor_N72732(this, p_map)
      true -> jctor_N73547(this, p_map)
    end
  end
  def jctors_1(), do: [{:jctor_N72732, [Map]}, {:jctor_N73547, [J.HashMap]}]


  def jctor_N72732(this, p_map) do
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
        (jloop_n72985 = fn jloop_n72985, l_index ->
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
            jloop_n72985.(jloop_n72985, JR.int32(l_index + 1))
          end
        end
        jloop_n72985.(jloop_n72985, 0))
        JR.call(this, :jm_getFormData, [l_hashMap])
    end)
  end

  def jctor_N73547(this, p_initHashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_getFormData, [p_initHashMap])
    end)
  end



  def jm_getFormData(this, p_hashMap) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_initializerData = InitializerData.jm_getInstance()
            JR.rput(this, :userJdbcDriver, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :CUSTOMERJDBCDRIVER)]))
            JR.rput(this, :userName, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :CUSTOMERNAME)]))
            JR.rput(this, :userUserName, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :CUSTOMERUSERNAME)]))
            JR.rput(this, :userPassword, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :CUSTOMERPASSWORD)]))
            JR.rput(this, :userSchema, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :CUSTOMERSCHEMA)]))
            JR.rput(this, :userServer, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :CUSTOMERSERVER)]))
            JR.rput(this, :userPort, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :CUSTOMERPORT)]))
            JR.rput(this, :historyJdbcDriver, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :HISTORYJDBCDRIVER)]))
            JR.rput(this, :historyName, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :HISTORYNAME)]))
            JR.rput(this, :historyUserName, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :HISTORYUSERNAME)]))
            JR.rput(this, :historyPassword, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :HISTORYPASSWORD)]))
            JR.rput(this, :historySchema, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :HISTORYSCHEMA)]))
            JR.rput(this, :historyServer, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :HISTORYSERVER)]))
            JR.rput(this, :historyPort, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :HISTORYPORT)]))
            JR.rput(this, :logJdbcDriver, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :LOGJDBCDRIVER)]))
            JR.rput(this, :logName, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :LOGNAME)]))
            JR.rput(this, :logUserName, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :LOGUSERNAME)]))
            JR.rput(this, :logPassword, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :LOGPASSWORD)]))
            JR.rput(this, :logSchema, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :LOGSCHEMA)]))
            JR.rput(this, :logServer, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :LOGSERVER)]))
            JR.rput(this, :logPort, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :LOGPORT)]))
            JR.rput(this, :inventoryJdbcDriver, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :INVENTORYJDBCDRIVER)]))
            JR.rput(this, :inventoryName, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :INVENTORYNAME)]))
            JR.rput(this, :inventoryUserName, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :INVENTORYUSERNAME)]))
            JR.rput(this, :inventoryPassword, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :INVENTORYPASSWORD)]))
            JR.rput(this, :inventorySchema, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :INVENTORYSCHEMA)]))
            JR.rput(this, :inventoryServer, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :INVENTORYSERVER)]))
            JR.rput(this, :inventoryPort, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :INVENTORYPORT)]))
            JR.rput(this, :staticPagesJdbcDriver, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :STATICPAGESJDBCDRIVER)]))
            JR.rput(this, :staticPagesName, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :STATICPAGESNAME)]))
            JR.rput(this, :staticPagesUserName, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :STATICPAGESUSERNAME)]))
            JR.rput(this, :staticPagesPassword, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :STATICPAGESPASSWORD)]))
            JR.rput(this, :staticPagesSchema, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :STATICPAGESSCHEMA)]))
            JR.rput(this, :staticPagesServer, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :STATICPAGESSERVER)]))
            JR.rput(this, :staticPagesPort, JR.call(p_hashMap, :jm_get, [JR.get(l_initializerData, :STATICPAGESPORT)]))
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
        if !__MODULE__.jm_isJdbcDriverValid(this, JR.get(this, :userJdbcDriver)) do
            JR.lset(f, :isValid, false)
        end
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :userName), Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB()]) do
            JR.lset(f, :isValid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :userUserName), Initializer.jstatic_MIN(), Initializer.jstatic_MAX()]) do
            JR.lset(f, :isValid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :userPassword), Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX()]) do
            JR.lset(f, :isValid, false)
        end
        if !__MODULE__.jm_isJdbcDriverValid(this, JR.get(this, :historyJdbcDriver)) do
            JR.lset(f, :isValid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :historyName), Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB()]) do
            JR.lset(f, :isValid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :historyUserName), Initializer.jstatic_MIN(), Initializer.jstatic_MAX()]) do
            JR.lset(f, :isValid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :historyPassword), Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX()]) do
            JR.lset(f, :isValid, false)
        end
        if !__MODULE__.jm_isJdbcDriverValid(this, JR.get(this, :logJdbcDriver)) do
            JR.lset(f, :isValid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :logName), Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB()]) do
            JR.lset(f, :isValid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :logUserName), Initializer.jstatic_MIN(), Initializer.jstatic_MAX()]) do
            JR.lset(f, :isValid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :logPassword), Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX()]) do
            JR.lset(f, :isValid, false)
        end
        if !__MODULE__.jm_isJdbcDriverValid(this, JR.get(this, :inventoryJdbcDriver)) do
            JR.lset(f, :isValid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :inventoryName), Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB()]) do
            JR.lset(f, :isValid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :inventoryUserName), Initializer.jstatic_MIN(), Initializer.jstatic_MAX()]) do
            JR.lset(f, :isValid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :inventoryPassword), Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX()]) do
            JR.lset(f, :isValid, false)
        end
        if !__MODULE__.jm_isJdbcDriverValid(this, JR.get(this, :staticPagesJdbcDriver)) do
            JR.lset(f, :isValid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :staticPagesName), Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB()]) do
            JR.lset(f, :isValid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :staticPagesUserName), Initializer.jstatic_MIN(), Initializer.jstatic_MAX()]) do
            JR.lset(f, :isValid, false)
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :staticPagesPassword), Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX()]) do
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


  def jm_getJdbcDriverSolutionInfo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>"])
        JR.call(l_stringBuffer, :jm_append, ["1. A JDBC driver you specified is not in your classpath.<br/>"])
        JR.call(l_stringBuffer, :jm_append, ["Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>"])
        JR.call(l_stringBuffer, :jm_append, ["Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>"])
        JR.call(l_stringBuffer, :jm_append, ["Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>"])
        JR.call(l_stringBuffer, :jm_append, ["2. The JDBC driver you specified does not exit.<br/>"])
        JR.call(l_stringBuffer, :jm_append, ["Solution: Get a JDBC driver. <br/>"])
        JR.call(l_stringBuffer, :jm_append, ["3. The JDBC driver you specified is not valid.<br/>"])
        JR.call(l_stringBuffer, :jm_append, ["Solution: Use a valid JDBC driver.<p/>"])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_getInvalidInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :isJdbcDriversValid, true)
        l_stringBuffer = StringMaker.jnew()
        if !__MODULE__.jm_isJdbcDriverValid(this, JR.get(this, :userJdbcDriver)) do
            JR.lset(f, :isJdbcDriversValid, false)
            JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_getJdbcDriverValidationInfo(this, JR.get(this, :userJdbcDriver))])
        end
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :userName), Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB()]) do
            JR.call(l_stringBuffer, :jm_append, ["User db name should be < " <> JR.str(Initializer.jstatic_MAXDB()) <> " and > " <> JR.str(Initializer.jstatic_MIN()) <> " characters in length.<br />"])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :userUserName), Initializer.jstatic_MIN(), Initializer.jstatic_MAX()]) do
            JR.call(l_stringBuffer, :jm_append, ["User db username should be < " <> JR.str(Initializer.jstatic_MAX()) <> " and > " <> JR.str(Initializer.jstatic_MIN()) <> " characters in length.<br />"])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :userPassword), Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX()]) do
            JR.call(l_stringBuffer, :jm_append, ["User DB password should be < " <> JR.str(Initializer.jstatic_MAX()) <> " and > " <> JR.str(Initializer.jstatic_MINPASSWORD()) <> " characters in length.<br />"])
        end
        if !__MODULE__.jm_isJdbcDriverValid(this, JR.get(this, :historyJdbcDriver)) do
            JR.lset(f, :isJdbcDriversValid, false)
            JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_getJdbcDriverValidationInfo(this, JR.get(this, :historyJdbcDriver))])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :historyName), Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB()]) do
            JR.call(l_stringBuffer, :jm_append, ["History db should be < " <> JR.str(Initializer.jstatic_MAXDB()) <> " and > " <> JR.str(Initializer.jstatic_MIN()) <> " characters in length.<br />"])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :historyUserName), Initializer.jstatic_MIN(), Initializer.jstatic_MAX()]) do
            JR.call(l_stringBuffer, :jm_append, ["History db username should be < " <> JR.str(Initializer.jstatic_MAX()) <> " and > " <> JR.str(Initializer.jstatic_MIN()) <> " characters in length.<br />"])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :historyPassword), Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX()]) do
            JR.call(l_stringBuffer, :jm_append, ["History db password should be < " <> JR.str(Initializer.jstatic_MAX()) <> " and > " <> JR.str(Initializer.jstatic_MINPASSWORD()) <> " characters in length.<br />"])
        end
        if !__MODULE__.jm_isJdbcDriverValid(this, JR.get(this, :logJdbcDriver)) do
            JR.lset(f, :isJdbcDriversValid, false)
            JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_getJdbcDriverValidationInfo(this, JR.get(this, :logJdbcDriver))])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :logName), Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB()]) do
            JR.call(l_stringBuffer, :jm_append, ["Log db should be < " <> JR.str(Initializer.jstatic_MAXDB()) <> " and > " <> JR.str(Initializer.jstatic_MIN()) <> " characters in length.<br />"])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :logUserName), Initializer.jstatic_MIN(), Initializer.jstatic_MAX()]) do
            JR.call(l_stringBuffer, :jm_append, ["Log db username should be < " <> JR.str(Initializer.jstatic_MAX()) <> " and > " <> JR.str(Initializer.jstatic_MIN()) <> " characters in length.<br />"])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :logPassword), Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX()]) do
            JR.call(l_stringBuffer, :jm_append, ["Log db password should be < " <> JR.str(Initializer.jstatic_MAX()) <> " and > " <> JR.str(Initializer.jstatic_MINPASSWORD()) <> " characters in length.<br />"])
        end
        if !__MODULE__.jm_isJdbcDriverValid(this, JR.get(this, :inventoryJdbcDriver)) do
            JR.lset(f, :isJdbcDriversValid, false)
            JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_getJdbcDriverValidationInfo(this, JR.get(this, :inventoryJdbcDriver))])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :inventoryName), Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB()]) do
            JR.call(l_stringBuffer, :jm_append, ["Inventory db should be < " <> JR.str(Initializer.jstatic_MAXDB()) <> " and > " <> JR.str(Initializer.jstatic_MIN()) <> " characters in length.<br />"])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :inventoryUserName), Initializer.jstatic_MIN(), Initializer.jstatic_MAX()]) do
            JR.call(l_stringBuffer, :jm_append, ["Inventory db username should be < " <> JR.str(Initializer.jstatic_MAX()) <> " and > " <> JR.str(Initializer.jstatic_MIN()) <> " characters in length.<br />"])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :inventoryPassword), Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX()]) do
            JR.call(l_stringBuffer, :jm_append, ["Inventory DB password should be < " <> JR.str(Initializer.jstatic_MAX()) <> " and > " <> JR.str(Initializer.jstatic_MINPASSWORD()) <> " characters in length.<br />"])
        end
        if !__MODULE__.jm_isJdbcDriverValid(this, JR.get(this, :staticPagesJdbcDriver)) do
            JR.lset(f, :isJdbcDriversValid, false)
            JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_getJdbcDriverValidationInfo(this, JR.get(this, :staticPagesJdbcDriver))])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :staticPagesName), Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB()]) do
            JR.call(l_stringBuffer, :jm_append, ["Static Pages db should be < " <> JR.str(Initializer.jstatic_MAXDB()) <> " and > " <> JR.str(Initializer.jstatic_MIN()) <> " characters in length.<br />"])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidRequired, [JR.get(this, :staticPagesUserName), Initializer.jstatic_MIN(), Initializer.jstatic_MAX()]) do
            JR.call(l_stringBuffer, :jm_append, ["Static Pages db username should be < " <> JR.str(Initializer.jstatic_MAX()) <> " and > " <> JR.str(Initializer.jstatic_MIN()) <> " characters in length.<br />"])
        end
        if !JR.call(l_stringValidationUtil, :jm_isValidNotRequired, [JR.get(this, :staticPagesPassword), Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX()]) do
            JR.call(l_stringBuffer, :jm_append, ["Static Pages DB password should be < " <> JR.str(Initializer.jstatic_MAX()) <> " and > " <> JR.str(Initializer.jstatic_MINPASSWORD()) <> " characters in length.<br />"])
        end
        if !JR.lget(f, :isJdbcDriversValid) do
            JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_getJdbcDriverSolutionInfo(this)])
        end
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_set(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Creating DB connection files", this, "set()"])
        l_userDbInitInfo = UserDbInitInfo.jnew(false)
        JR.call(l_userDbInitInfo, :jm_setJdbcDriver, [JR.get(this, :userJdbcDriver)])
        JR.call(l_userDbInitInfo, :jm_setName, [JR.get(this, :userName)])
        JR.call(l_userDbInitInfo, :jm_setUserName, [JR.get(this, :userUserName)])
        JR.call(l_userDbInitInfo, :jm_setPassword, [JR.get(this, :userPassword)])
        JR.call(l_userDbInitInfo, :jm_setSchema, [JR.get(this, :userSchema)])
        JR.call(l_userDbInitInfo, :jm_setServer, [JR.get(this, :userServer)])
        JR.call(l_userDbInitInfo, :jm_setPort, [JR.get(this, :userPort)])
        JR.call(l_userDbInitInfo, :jm_setHasRead, [true])
        JR.call(l_userDbInitInfo, :jm_write, [])
        l_historyDbInitInfo = HistoryDbInitInfo.jnew(false)
        JR.call(l_historyDbInitInfo, :jm_setJdbcDriver, [JR.get(this, :historyJdbcDriver)])
        JR.call(l_historyDbInitInfo, :jm_setName, [JR.get(this, :historyName)])
        JR.call(l_historyDbInitInfo, :jm_setUserName, [JR.get(this, :historyUserName)])
        JR.call(l_historyDbInitInfo, :jm_setPassword, [JR.get(this, :historyPassword)])
        JR.call(l_historyDbInitInfo, :jm_setSchema, [JR.get(this, :historySchema)])
        JR.call(l_historyDbInitInfo, :jm_setServer, [JR.get(this, :historyServer)])
        JR.call(l_historyDbInitInfo, :jm_setPort, [JR.get(this, :historyPort)])
        JR.call(l_historyDbInitInfo, :jm_setHasRead, [true])
        JR.call(l_historyDbInitInfo, :jm_write, [])
        l_logDbInitInfo = LogDbInitInfo.jnew(false)
        JR.call(l_logDbInitInfo, :jm_setJdbcDriver, [JR.get(this, :logJdbcDriver)])
        JR.call(l_logDbInitInfo, :jm_setName, [JR.get(this, :logName)])
        JR.call(l_logDbInitInfo, :jm_setUserName, [JR.get(this, :logUserName)])
        JR.call(l_logDbInitInfo, :jm_setPassword, [JR.get(this, :logPassword)])
        JR.call(l_logDbInitInfo, :jm_setSchema, [JR.get(this, :logSchema)])
        JR.call(l_logDbInitInfo, :jm_setServer, [JR.get(this, :logServer)])
        JR.call(l_logDbInitInfo, :jm_setPort, [JR.get(this, :logPort)])
        JR.call(l_logDbInitInfo, :jm_setHasRead, [true])
        JR.call(l_logDbInitInfo, :jm_write, [])
        l_staticPagesDbInitInfo = StaticPagesDbInitInfo.jnew(false)
        JR.call(l_staticPagesDbInitInfo, :jm_setJdbcDriver, [JR.get(this, :staticPagesJdbcDriver)])
        JR.call(l_staticPagesDbInitInfo, :jm_setName, [JR.get(this, :staticPagesName)])
        JR.call(l_staticPagesDbInitInfo, :jm_setUserName, [JR.get(this, :staticPagesUserName)])
        JR.call(l_staticPagesDbInitInfo, :jm_setPassword, [JR.get(this, :staticPagesPassword)])
        JR.call(l_staticPagesDbInitInfo, :jm_setSchema, [JR.get(this, :staticPagesSchema)])
        JR.call(l_staticPagesDbInitInfo, :jm_setServer, [JR.get(this, :staticPagesServer)])
        JR.call(l_staticPagesDbInitInfo, :jm_setPort, [JR.get(this, :staticPagesPort)])
        JR.call(l_staticPagesDbInitInfo, :jm_setHasRead, [true])
        JR.call(l_staticPagesDbInitInfo, :jm_write, [])
        l_inventoryDbInitInfo = InventoryDbInitInfo.jnew(false)
        JR.call(l_inventoryDbInitInfo, :jm_setJdbcDriver, [JR.get(this, :inventoryJdbcDriver)])
        JR.call(l_inventoryDbInitInfo, :jm_setName, [JR.get(this, :inventoryName)])
        JR.call(l_inventoryDbInitInfo, :jm_setUserName, [JR.get(this, :inventoryUserName)])
        JR.call(l_inventoryDbInitInfo, :jm_setPassword, [JR.get(this, :inventoryPassword)])
        JR.call(l_inventoryDbInitInfo, :jm_setSchema, [JR.get(this, :inventorySchema)])
        JR.call(l_inventoryDbInitInfo, :jm_setServer, [JR.get(this, :inventoryServer)])
        JR.call(l_inventoryDbInitInfo, :jm_setPort, [JR.get(this, :inventoryPort)])
        JR.call(l_inventoryDbInitInfo, :jm_setHasRead, [true])
        JR.call(l_inventoryDbInitInfo, :jm_write, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Created DB connection files", this, "set()"])
    end)
  end
end


