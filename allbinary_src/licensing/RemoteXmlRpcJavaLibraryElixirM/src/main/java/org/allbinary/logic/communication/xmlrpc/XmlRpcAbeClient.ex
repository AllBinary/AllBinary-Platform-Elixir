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
# package org.allbinary.logic.communication.xmlrpc

defmodule XmlRpcAbeClient do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_get), do: JObject
  def jparam_type(:jm_tryAnother), do: JObject
  def jparam_type(:jm_setClient), do: XmlRpcClient
  def jparam_type(_), do: nil

def jstatic_isOnline(), do: JR.static_get(__MODULE__, :isOnline, fn -> true end)
  def jstatic_set_isOnline(value), do: JR.static_put(__MODULE__, :isOnline, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :remoteMethod, nil)
    JR.put(this, :clientInfo, nil)
    JR.put(this, :client, nil)
    JR.put(this, :server, 0)
    JR.put(this, :start, 0)
    JR.put(this, :maxServers, 0)
    JR.put(this, :isDone, false)
    JR.put(this, :START_SERVER, nil)
    JR.put(this, :TRYING, nil)
    JR.put(this, :SEP, nil)
    JR.put(this, :CLIENT_INFO, nil)
    JR.put(this, :RESULT, nil)
    JR.put(this, :INVALID, nil)
    JR.put(this, :EXCEPTION_IN_CLIENT, nil)
    JR.put(this, :SERVER_REPORTED_ERROR, nil)
    JR.put(this, :UNKNOWN_ERROR, nil)
    JR.put(this, :TRYING_OTHER_SERVERS, nil)
    JR.put(this, :HOST_NOT_RESOLVED_MSG, nil)
    JR.put(this, :HOST_NOT_RESOLVED, nil)
    JR.put(this, :myRandomFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        JR.put(this, :client, NullXmlRpcHandler.jstatic_NULL_XML_RPC_HANDLER())
        
        
        
        
        JR.put(this, :START_SERVER, "Start With Server \#")
        JR.put(this, :TRYING, "Trying Server \#")
        JR.put(this, :SEP, JR.get(CommonLabels.jm_getInstance(), :COLON_SEP))
        JR.put(this, :CLIENT_INFO, "Client Info: \n")
        JR.put(this, :RESULT, JR.add(JR.get(CommonLabels.jm_getInstance(), :RESULT_), JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)))
        JR.put(this, :INVALID, "License data is Invalid Trying Other Servers")
        JR.put(this, :EXCEPTION_IN_CLIENT, "Exception in client")
        JR.put(this, :SERVER_REPORTED_ERROR, "Server reported error")
        JR.put(this, :UNKNOWN_ERROR, "Unknown License Retrieval Failure")
        JR.put(this, :TRYING_OTHER_SERVERS, "IOException Trying Other Servers")
        JR.put(this, :HOST_NOT_RESOLVED_MSG, "Not Trying Again Since Host Unresolved")
        JR.put(this, :HOST_NOT_RESOLVED, "Host is unresolved")
        JR.put(this, :myRandomFactory, MyRandomFactory.jm_getInstance())
    nil
  end


  def jnew(p_clientInfo, p_remoteMethod) when (is_binary(p_remoteMethod) or is_nil(p_remoteMethod)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_clientInfo, p_remoteMethod)
    this
  end

  def jinit(this, p_clientInfo, p_remoteMethod) when (is_binary(p_remoteMethod) or is_nil(p_remoteMethod)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :clientInfo, p_clientInfo)
      JR.lset(f, :remoteMethod, p_remoteMethod)
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :remoteMethod, JR.lget(f, :remoteMethod))
        JR.put(this, :clientInfo, JR.lget(f, :clientInfo))
        if (JR.call(JR.lget(f, :clientInfo), :jm_getNumberOfLicenseServers, []) > 1) do
            JR.put(this, :maxServers, (JR.call(JR.lget(f, :clientInfo), :jm_getNumberOfLicenseServers, []) - 2))
            JR.put(this, :start, JR.add(JR.call(JR.get(this, :myRandomFactory), :jm_getAbsoluteNextInt, [JR.get(this, :maxServers)]), 1))
        else
            if (JR.call(JR.lget(f, :clientInfo), :jm_getNumberOfLicenseServers, []) == 1) do
            JR.put(this, :maxServers, 0)
            JR.put(this, :start, 0)
        end
        end
        JR.put(this, :isDone, false)
        JR.put(this, :server, JR.get(this, :start))
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :START_SERVER)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(this, :jm_getServer, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :SEP)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :clientInfo), :jm_getLicenseServer, [JR.call(this, :jm_getServer, [])])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
    end)
  end


  def jm_get(this, p_anyType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :anyType, p_anyType)
        ForcedLogUtil.jm_log(JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED), this)
        throw({:jreturn, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)})
    end)
  end


  def jm_tryAnother(this, p_anyType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :anyType, p_anyType)
        if (JR.implicit(this, __MODULE__, :jm_getServer, []) < JR.implicit(this, __MODULE__, :jm_getMaxServers, [])) do
            JR.call(this, :jm_setServer, [JR.int32(JR.implicit(this, __MODULE__, :jm_getServer, []) + 1)])
        else
            JR.call(this, :jm_setServer, [0])
        end
        if ((JR.implicit(this, __MODULE__, :jm_getServer, []) != JR.implicit(this, __MODULE__, :jm_getStart, [])) && !JR.implicit(this, __MODULE__, :jm_isIsDone, [])) do
            throw({:jreturn, JR.call(this, :jm_get, [JR.lget(f, :anyType)])})
        else
            JR.call(this, :jm_setIsDone, [true])
        end
        throw({:jexception, JR.exception("Exception", "Tried All Servers But Still Failed")})
    end)
  end


  def jm_getClientInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :clientInfo)})
    end)
  end


  def jm_getClient(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :client)})
    end)
  end


  def jm_setClient(this, p_client) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :client, p_client)
        JR.put(this, :client, JR.lget(f, :client))
    end)
  end


  def jm_getServer(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :server)})
    end)
  end


  def jm_setServer(this, p_server) when is_integer(p_server) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :server, p_server)
        JR.put(this, :server, JR.lget(f, :server))
    end)
  end


  def jm_getStart(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :start)})
    end)
  end


  def jm_setStart(this, p_start) when is_integer(p_start) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :start, p_start)
        JR.put(this, :start, JR.lget(f, :start))
    end)
  end


  def jm_getMaxServers(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :maxServers)})
    end)
  end


  def jm_setMaxServers(this, p_maxServers) when is_integer(p_maxServers) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :maxServers, p_maxServers)
        JR.put(this, :maxServers, JR.lget(f, :maxServers))
    end)
  end


  def jm_isIsDone(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :isDone)})
    end)
  end


  def jm_setIsDone(this, p_isDone) when is_boolean(p_isDone) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :isDone, p_isDone)
        JR.put(this, :isDone, JR.lget(f, :isDone))
    end)
  end


  def jm_getRemoteMethod(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :remoteMethod)})
    end)
  end
end


