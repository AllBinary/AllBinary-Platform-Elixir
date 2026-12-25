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

#Warning you must have sql root access
defmodule InitDb do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setHelper), do: JObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :anyType, nil)
    JR.put(this, :METHOD_CALL_GET_HOST_NAME, nil)
    JR.put(this, :METHOD_CALL_ADD_USERS, nil)
    JR.put(this, :METHOD_CALL_ADD_DATABASES, nil)
    JR.put(this, :METHOD_CALL_ADD_TABLES, nil)
    JR.put(this, :METHOD_CALL_TEMP_MAIN_PATH, nil)
    JR.put(this, :METHOD_CALL_MAIN_PATH, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :METHOD_CALL_GET_HOST_NAME, "getHostName")
        JR.rput(this, :METHOD_CALL_ADD_USERS, "addUsers")
        JR.rput(this, :METHOD_CALL_ADD_DATABASES, "addDatabases")
        JR.rput(this, :METHOD_CALL_ADD_TABLES, "addTables")
        JR.rput(this, :METHOD_CALL_TEMP_MAIN_PATH, "useTemporaryMainPath")
        JR.rput(this, :METHOD_CALL_MAIN_PATH, "useNormalMainPath")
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jnew(p_dbConnectionInfo) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_dbConnectionInfo)
    this
  end

  def jinit(this, p_dbConnectionInfo) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_setHelper(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :anyType, p_anyType)
    end)
  end


  def jm_getHelper(this) do
    _ = this
    JR.get(this, :anyType)
  end


  def jm_getHostName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_dynamicClass = JR.class_name(JR.get(this, :anyType))
            l_method = JR.call(l_dynamicClass, :jm_getMethod, [JR.get(this, :METHOD_CALL_GET_HOST_NAME), nil])
            l_result = JR.call(l_method, :jm_invoke, [JR.get(this, :anyType), nil])
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_addUsers(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_dynamicClass = JR.class_name(JR.get(this, :anyType))
            l_method = JR.call(l_dynamicClass, :jm_getMethod, [JR.get(this, :METHOD_CALL_ADD_USERS), nil])
            l_result = JR.call(l_method, :jm_invoke, [JR.get(this, :anyType), nil])
            throw({:jreturn, JR.call(l_result, :jm_booleanValue, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_addDatabases(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_dynamicClass = JR.class_name(JR.get(this, :anyType))
            l_method = JR.call(l_dynamicClass, :jm_getMethod, [JR.get(this, :METHOD_CALL_ADD_DATABASES), nil])
            l_result = JR.call(l_method, :jm_invoke, [JR.get(this, :anyType), nil])
            throw({:jreturn, JR.call(l_result, :jm_booleanValue, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_addTables(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_dynamicClass = JR.class_name(JR.get(this, :anyType))
            l_method = JR.call(l_dynamicClass, :jm_getMethod, [JR.get(this, :METHOD_CALL_ADD_TABLES), nil])
            l_result = JR.call(l_method, :jm_invoke, [JR.get(this, :anyType), nil])
            throw({:jreturn, JR.call(l_result, :jm_booleanValue, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_useTemporaryMainPath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_dynamicClass = JR.class_name(JR.get(this, :anyType))
            l_method = JR.call(l_dynamicClass, :jm_getMethod, [JR.get(this, :METHOD_CALL_TEMP_MAIN_PATH), nil])
            l_result = JR.call(l_method, :jm_invoke, [JR.get(this, :anyType), nil])
            throw({:jreturn, JR.call(l_result, :jm_booleanValue, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_useNormalMainPath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_dynamicClass = JR.class_name(JR.get(this, :anyType))
            l_method = JR.call(l_dynamicClass, :jm_getMethod, [JR.get(this, :METHOD_CALL_MAIN_PATH), nil])
            l_result = JR.call(l_method, :jm_invoke, [JR.get(this, :anyType), nil])
            throw({:jreturn, JR.call(l_result, :jm_booleanValue, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


