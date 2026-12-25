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
# package org.allbinary.logic.communication.sql.connection.pool

defmodule SqlConnectionPool do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_get), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(SqlConnectionPool.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :stdUtil, nil)
    JR.put(this, :connectionHashMap, nil)
    JR.put(this, :FIRST_NEW_CONNECTION_CREATED, nil)
    JR.put(this, :FIRST, nil)
    JR.put(this, :NEW_CONNECTION_FOR, nil)
    JR.put(this, :CREATED, nil)
    JR.put(this, :NUMBER_OF_SQL_CONNECTIONS_FOR, nil)
    JR.put(this, :NUMBER_OF_SQL_CONNECTION_VECTORS, nil)
    JR.put(this, :IS, nil)
    JR.put(this, :CONNECTION_ALLREADY_CLOSED, nil)
    JR.put(this, :METHOD_GET, nil)
    JR.put(this, :METHOD_ADD, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :stdUtil, StdUtil.jm_getInstance())
        JR.rput(this, :connectionHashMap, nil)
        JR.rput(this, :FIRST_NEW_CONNECTION_CREATED, "First New Connection Created: ")
        JR.rput(this, :FIRST, "First ")
        JR.rput(this, :NEW_CONNECTION_FOR, "New Connection For ")
        JR.rput(this, :CREATED, " Created")
        JR.rput(this, :NUMBER_OF_SQL_CONNECTIONS_FOR, "Number Of Sql Connections for: ")
        JR.rput(this, :NUMBER_OF_SQL_CONNECTION_VECTORS, "Number Of Sql Connection Vectors: ")
        JR.rput(this, :IS, " is ")
        JR.rput(this, :CONNECTION_ALLREADY_CLOSED, "Connection AllReady Closed")
        JR.rput(this, :METHOD_GET, "get()")
        JR.rput(this, :METHOD_ADD, "add()")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    SqlConnectionPool.jstatic_instance()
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


  def jm_get(this, p_url) when (is_binary(p_url) or is_nil(p_url)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.get(this, :connectionHashMap) == nil) do
            JR.rput(this, :connectionHashMap, JR.call(JR.get(this, :stdUtil), :jm_createHashMap, []))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGPOOL)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :FIRST_NEW_CONNECTION_CREATED)) <> JR.str(p_url), this, JR.get(this, :METHOD_GET)])
            end
            throw({:jreturn, DriverManager.jm_getConnection(p_url)})
        else
            JR.lset(f, :connectionVector, JR.call(JR.get(this, :connectionHashMap), :jm_get, [p_url]))
            if (JR.lget(f, :connectionVector) == nil) do
                JR.lset(f, :connectionVector, BasicArrayListD.jnew())
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGPOOL)]) do
                    JR.lset(f, :stringBuffer, StringMaker.jnew())
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :FIRST)])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :NEW_CONNECTION_FOR)])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [p_url])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :CREATED)])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(this, :METHOD_GET)])
                end
                throw({:jreturn, DriverManager.jm_getConnection(p_url)})
            else
                if (JR.call(JR.lget(f, :connectionVector), :jm_size, []) == 0) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGPOOL)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :NEW_CONNECTION_FOR)]), :jm_append, [p_url]), :jm_append, [JR.get(this, :CREATED)]), :jm_toString, []), this, JR.get(this, :METHOD_GET)])
                end
                throw({:jreturn, DriverManager.jm_getConnection(p_url)})
            else
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                l_size = JR.call(JR.lget(f, :connectionVector), :jm_size, [])
                (jloop_n74235 = fn jloop_n74235, l_i ->
                  if (l_i < l_size) do
                    l_sqlConnection = JR.call(JR.lget(f, :connectionVector), :jm_get, [l_i])
                    if !JR.call(l_sqlConnection, :jm_isClosed, []) do
                        JR.call(JR.lget(f, :connectionVector), :jm_remove, [l_sqlConnection])
                        JR.call(JR.get(this, :connectionHashMap), :jm_put, [p_url, JR.lget(f, :connectionVector)])
                        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGPOOL)]) do
                            JR.call(JR.lget(f, :stringBuffer), :jm_delete, [0, JR.call(JR.lget(f, :stringBuffer), :jm_length, [])])
                            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :NUMBER_OF_SQL_CONNECTIONS_FOR)])
                            JR.call(JR.lget(f, :stringBuffer), :jm_append, [p_url])
                            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :IS)])
                            JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(JR.lget(f, :connectionVector), :jm_size, [])])
                            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :NUMBER_OF_SQL_CONNECTION_VECTORS)) <> JR.str(JR.call(JR.get(this, :connectionHashMap), :jm_size, [])), this, JR.get(this, :METHOD_GET)])
                            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(this, :METHOD_GET)])
                        end
                        throw({:jreturn, l_sqlConnection})
                    end
                    jloop_n74235.(jloop_n74235, JR.int32(l_i + 1))
                  end
                end
                jloop_n74235.(jloop_n74235, 0))
            end
            end
        end
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGPOOL)]) do
            JR.lset(f, :stringBuffer, StringMaker.jnew())
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :NEW_CONNECTION_FOR)])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [p_url])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :CREATED)])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(this, :METHOD_GET)])
        end
        throw({:jreturn, DriverManager.jm_getConnection(p_url)})
    end)
  end


  def jm_add(this, p_url, p_sqlConnection) when (is_binary(p_url) or is_nil(p_url)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !JR.call(p_sqlConnection, :jm_isClosed, []) do
            JR.lset(f, :connectionVector, nil)
            if (JR.get(this, :connectionHashMap) == nil) do
                JR.rput(this, :connectionHashMap, JR.call(JR.get(this, :stdUtil), :jm_createHashMap, []))
                JR.lset(f, :connectionVector, BasicArrayListD.jnew())
                JR.call(JR.lget(f, :connectionVector), :jm_add, [p_sqlConnection])
            else
                JR.lset(f, :connectionVector, JR.call(JR.get(this, :connectionHashMap), :jm_get, [p_url]))
                if (JR.lget(f, :connectionVector) == nil) do
                    JR.lset(f, :connectionVector, BasicArrayListD.jnew())
                end
                JR.call(JR.lget(f, :connectionVector), :jm_add, [p_sqlConnection])
                JR.call(JR.get(this, :connectionHashMap), :jm_put, [p_url, JR.lget(f, :connectionVector)])
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGPOOL)]) do
                l_stringBuffer = StringMaker.jnew()
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :NUMBER_OF_SQL_CONNECTIONS_FOR)])
                JR.call(l_stringBuffer, :jm_append, [p_url])
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :IS)])
                JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.lget(f, :connectionVector), :jm_size, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :NUMBER_OF_SQL_CONNECTION_VECTORS)) <> JR.str(JR.call(JR.get(this, :connectionHashMap), :jm_size, [])), this, JR.get(this, :METHOD_ADD)])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(this, :METHOD_ADD)])
            end
        end
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGINGPOOL)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :CONNECTION_ALLREADY_CLOSED), this, JR.get(this, :METHOD_ADD)])
        end
    end)
  end
end


