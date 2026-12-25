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
# package org.allbinary.business.init.db

defmodule DbConnectionInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DatabaseConnectionInfoInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setJdbcDriver), do: String
  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setUserName), do: String
  def jparam_type(:jm_setPassword), do: String
  def jparam_type(:jm_setSchema), do: String
  def jparam_type(:jm_setServer), do: String
  def jparam_type(:jm_setPort), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jdbcDriver, nil)
    JR.put(this, :name, nil)
    JR.put(this, :userName, nil)
    JR.put(this, :password, nil)
    JR.put(this, :schema, nil)
    JR.put(this, :server, nil)
    JR.put(this, :port, nil)
    JR.put(this, :url, nil)
    JR.put(this, :host, nil)
    JR.put(this, :SCHEMA_SEP, nil)
    JR.put(this, :USER_NAME_KEY, nil)
    JR.put(this, :PASSWORD_KEY, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        JR.rput(this, :SCHEMA_SEP, "://")
        JR.rput(this, :USER_NAME_KEY, "?user=")
        JR.rput(this, :PASSWORD_KEY, "&password=")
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


  def jm_updateUrl(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateHost(this)
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getHost, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_getUserNameKey(this)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getUserName, [])])
        JR.call(l_stringBuffer, :jm_append, [__MODULE__.jm_getPasswordKey(this)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getPassword, [])])
        JR.rput(this, :url, JR.call(l_stringBuffer, :jm_toString, []))
    end)
  end


  def jm_getUrl(this) do
    _ = this
    JR.get(this, :url)
  end


  def jm_getJdbcDriver(this) do
    _ = this
    JR.get(this, :jdbcDriver)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getUserName(this) do
    _ = this
    JR.get(this, :userName)
  end


  def jm_getPassword(this) do
    _ = this
    JR.get(this, :password)
  end


  def jm_updateHost(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getSchema, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :SCHEMA_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getServer, [])])
        if ((JR.call(this, :jm_getPort, []) != nil) && (JR.string_length(JR.call(this, :jm_getPort, [])) > 1)) do
            JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COLON)])
            JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getPort, [])])
        end
        JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
        JR.rput(this, :host, JR.call(l_stringBuffer, :jm_toString, []))
    end)
  end


  def jm_getHost(this) do
    _ = this
    JR.get(this, :host)
  end


  def jm_getSchema(this) do
    _ = this
    JR.get(this, :schema)
  end


  def jm_getServer(this) do
    _ = this
    JR.get(this, :server)
  end


  def jm_getPort(this) do
    _ = this
    JR.get(this, :port)
  end


  def jm_setJdbcDriver(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :jdbcDriver, p_value)
    end)
  end


  def jm_setName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_value)
        __MODULE__.jm_updateUrl(this)
    end)
  end


  def jm_setUserName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :userName, p_value)
        __MODULE__.jm_updateUrl(this)
    end)
  end


  def jm_setPassword(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :password, p_value)
        __MODULE__.jm_updateUrl(this)
    end)
  end


  def jm_setSchema(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :schema, p_value)
        __MODULE__.jm_updateUrl(this)
    end)
  end


  def jm_setServer(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :server, p_value)
        __MODULE__.jm_updateUrl(this)
    end)
  end


  def jm_setPort(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :port, p_value)
        __MODULE__.jm_updateUrl(this)
    end)
  end


  def jm_getUserNameKey(this) do
    _ = this
    JR.get(this, :USER_NAME_KEY)
  end


  def jm_getPasswordKey(this) do
    _ = this
    JR.get(this, :PASSWORD_KEY)
  end
end


