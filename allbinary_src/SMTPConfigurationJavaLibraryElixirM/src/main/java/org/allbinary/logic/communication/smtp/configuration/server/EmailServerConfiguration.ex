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
# package org.allbinary.logic.communication.smtp.configuration.server

defmodule EmailServerConfiguration do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [EmailServerConfigurationInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setSmtpServer), do: String
  def jparam_type(:jm_setAccountName), do: String
  def jparam_type(:jm_setPassword), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :accountName, nil)
    JR.put(this, :password, nil)
    JR.put(this, :smtpServer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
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
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(l_commonStrings, :START), this, JR.get(l_commonStrings, :CONSTRUCTOR)])
        end
        JR.call(this, :jm_setSmtpServer, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
    end)
  end


  def jnew(p_hashMap) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap)
    this
  end

  def jinit(this, p_hashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(l_commonStrings, :START), this, "EmailServerConfiguration(HashMap)"])
        end
        JR.call(this, :jm_setAccountName, [JR.call(p_hashMap, :jm_get, [EmailServerConfigurationData.jstatic_ACCOUNT()])])
        JR.call(this, :jm_setPassword, [JR.call(p_hashMap, :jm_get, [EmailServerConfigurationData.jstatic_PASSWORD()])])
        JR.call(this, :jm_setSmtpServer, [JR.call(p_hashMap, :jm_get, [EmailServerConfigurationData.jstatic_SERVER()])])
        JR.call(this, :jm_log, [])
    end)
  end


  def jnew(p_account, p_password, p_server) when (is_binary(p_account) or is_nil(p_account)) and (is_binary(p_password) or is_nil(p_password)) and (is_binary(p_server) or is_nil(p_server)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_account, p_password, p_server)
    this
  end

  def jinit(this, p_account, p_password, p_server) when (is_binary(p_account) or is_nil(p_account)) and (is_binary(p_password) or is_nil(p_password)) and (is_binary(p_server) or is_nil(p_server)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(l_commonStrings, :START), this, "EmailServerConfiguration(HashMap)"])
        end
        JR.call(this, :jm_setAccountName, [p_account])
        JR.call(this, :jm_setPassword, [p_password])
        JR.call(this, :jm_setSmtpServer, [p_server])
        JR.call(this, :jm_log, [])
    end)
  end


  def jm_setSmtpServer(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :smtpServer, p_value)
    end)
  end


  def jm_getSmtpServer(this) do
    _ = this
    JR.get(this, :smtpServer)
  end


  def jm_getAccountName(this) do
    _ = this
    JR.get(this, :accountName)
  end


  def jm_setAccountName(this, p_accountName) when (is_binary(p_accountName) or is_nil(p_accountName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :accountName, p_accountName)
    end)
  end


  def jm_getPassword(this) do
    _ = this
    JR.get(this, :password)
  end


  def jm_setPassword(this, p_password) when (is_binary(p_password) or is_nil(p_password)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :password, p_password)
    end)
  end


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(this, :jm_toString, []), this, "EmailServerConfiguration"])
        end
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, "Email Server Configuration:\n" <> "Smtp Server: \n" <> JR.str(JR.call(this, :jm_getSmtpServer, [])) <> "\nAccount Name: " <> JR.str(JR.call(this, :jm_getAccountName, [])) <> "\nPassword: " <> JR.str(JR.call(this, :jm_getPassword, []))})
    end)
  end
end


