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
# package org.allbinary.business.user.commerce.money.payment.gateway

defmodule PaymentGateway do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [PaymentGatewayInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getFormData), do: J.HashMap
  def jparam_type(:jm_setEnable), do: String
  def jparam_type(:jm_setStoreName), do: String
  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setPaymentMethod), do: String
  def jparam_type(:jm_setMode), do: String
  def jparam_type(:jm_setTestProtocol), do: String
  def jparam_type(:jm_setTestServer), do: String
  def jparam_type(:jm_setTestPort), do: String
  def jparam_type(:jm_setTestPath), do: String
  def jparam_type(:jm_setServerProtocol), do: String
  def jparam_type(:jm_setServer), do: String
  def jparam_type(:jm_setServerPort), do: String
  def jparam_type(:jm_setServerPath), do: String
  def jparam_type(:jm_setTimeout), do: String
  def jparam_type(:jm_setUserName), do: String
  def jparam_type(:jm_setPassword), do: String
  def jparam_type(:jm_setProxyProtocol), do: String
  def jparam_type(:jm_setProxyServer), do: String
  def jparam_type(:jm_setProxyPort), do: String
  def jparam_type(:jm_setProxyPath), do: String
  def jparam_type(:jm_setProxyUserName), do: String
  def jparam_type(:jm_setProxyPassword), do: String
  def jparam_type(:jm_setProxyTimeout), do: String
  def jparam_type(:jm_setSpecial1), do: String
  def jparam_type(:jm_setSpecial2), do: String
  def jparam_type(:jm_setSpecial3), do: String
  def jparam_type(:jm_setSpecial4), do: String
  def jparam_type(:jm_setSpecial5), do: String
  def jparam_type(:jm_setSpecial6), do: String
  def jparam_type(:jm_setSpecial7), do: String
  def jparam_type(:jm_setSpecial8), do: String
  def jparam_type(:jm_setSpecial9), do: String
  def jparam_type(:jm_setLastModified), do: String
  def jparam_type(:jm_setTimeEntered), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :storeName, nil)
    JR.put(this, :name, nil)
    JR.put(this, :enable, nil)
    JR.put(this, :paymentMethod, nil)
    JR.put(this, :mode, nil)
    JR.put(this, :testProtocol, nil)
    JR.put(this, :testServer, nil)
    JR.put(this, :testPort, nil)
    JR.put(this, :testPath, nil)
    JR.put(this, :serverProtocol, nil)
    JR.put(this, :server, nil)
    JR.put(this, :serverPort, nil)
    JR.put(this, :serverPath, nil)
    JR.put(this, :timeout, nil)
    JR.put(this, :userName, nil)
    JR.put(this, :password, nil)
    JR.put(this, :proxyProtocol, nil)
    JR.put(this, :proxyServer, nil)
    JR.put(this, :proxyPort, nil)
    JR.put(this, :proxyPath, nil)
    JR.put(this, :proxyUserName, nil)
    JR.put(this, :proxyPassword, nil)
    JR.put(this, :proxyTimeout, nil)
    JR.put(this, :special1, nil)
    JR.put(this, :special2, nil)
    JR.put(this, :special3, nil)
    JR.put(this, :special4, nil)
    JR.put(this, :special5, nil)
    JR.put(this, :special6, nil)
    JR.put(this, :special7, nil)
    JR.put(this, :special8, nil)
    JR.put(this, :special9, nil)
    JR.put(this, :lastModified, nil)
    JR.put(this, :timeEntered, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
    nil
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
        JR.call(this, :jm_getFormData, [p_hashMap])
    end)
  end


  def jm_getFormData(this, p_hashMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringUtil = StringUtil.jm_getInstance()
        l_empty = JR.get(l_stringUtil, :EMPTY_STRING)
        JR.rput(this, :storeName, JR.call(p_hashMap, :jm_get, [JR.call(JR.get(StoreFrontData.jm_getInstance(), :NAME), :jm_toString, [])]))
        JR.rput(this, :name, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_NAME(), :jm_toString, [])]))
        JR.rput(this, :enable, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_hashMap, :jm_get, [JR.call(JR.get(EntryData.jm_getInstance(), :ENABLE), :jm_toString, [])])]))
        JR.rput(this, :paymentMethod, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_hashMap, :jm_get, [JR.call(PaymentData.jstatic_METHOD(), :jm_toString, [])])]))
        JR.rput(this, :mode, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_MODE(), :jm_toString, [])])]))
        JR.rput(this, :testProtocol, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_TESTPROTOCOL(), :jm_toString, [])])]))
        JR.rput(this, :testServer, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_TESTSERVER(), :jm_toString, [])])]))
        JR.rput(this, :testPort, JR.call(l_stringUtil, :jm_getNonNull, [JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_TESTPORT(), :jm_toString, [])])]))
        JR.rput(this, :testPath, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_TESTPATH(), :jm_toString, [])]))
        if (JR.get(this, :testPath) == nil) do
            JR.rput(this, :testPath, l_empty)
        end
        JR.rput(this, :serverProtocol, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_SERVERPROTOCOL(), :jm_toString, [])]))
        if (JR.get(this, :serverProtocol) == nil) do
            JR.rput(this, :serverProtocol, l_empty)
        end
        JR.rput(this, :server, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_SERVER(), :jm_toString, [])]))
        if (JR.get(this, :server) == nil) do
            JR.rput(this, :server, l_empty)
        end
        JR.rput(this, :serverPort, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_SERVERPORT(), :jm_toString, [])]))
        if (JR.get(this, :serverPort) == nil) do
            JR.rput(this, :serverPort, l_empty)
        end
        JR.rput(this, :serverPath, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_SERVERPATH(), :jm_toString, [])]))
        if (JR.get(this, :serverPath) == nil) do
            JR.rput(this, :serverPath, l_empty)
        end
        JR.rput(this, :userName, JR.call(p_hashMap, :jm_get, [JR.call(UserData.jstatic_USERNAME(), :jm_toString, [])]))
        if (JR.get(this, :userName) == nil) do
            JR.rput(this, :userName, l_empty)
        end
        JR.rput(this, :password, JR.call(p_hashMap, :jm_get, [JR.call(UserData.jstatic_PASSWORD(), :jm_toString, [])]))
        if (JR.get(this, :password) == nil) do
            JR.rput(this, :password, l_empty)
        end
        JR.rput(this, :timeout, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_TIMEOUT(), :jm_toString, [])]))
        if (JR.get(this, :timeout) == nil) do
            JR.rput(this, :timeout, l_empty)
        end
        JR.rput(this, :proxyProtocol, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_PROXYPROTOCOL(), :jm_toString, [])]))
        if (JR.get(this, :proxyProtocol) == nil) do
            JR.rput(this, :proxyProtocol, l_empty)
        end
        JR.rput(this, :proxyServer, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_PROXYSERVER(), :jm_toString, [])]))
        if (JR.get(this, :proxyServer) == nil) do
            JR.rput(this, :proxyServer, l_empty)
        end
        JR.rput(this, :proxyPort, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_PROXYPORT(), :jm_toString, [])]))
        if (JR.get(this, :proxyPort) == nil) do
            JR.rput(this, :proxyPort, l_empty)
        end
        JR.rput(this, :proxyPath, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_PROXYPATH(), :jm_toString, [])]))
        if (JR.get(this, :proxyPath) == nil) do
            JR.rput(this, :proxyPath, l_empty)
        end
        JR.rput(this, :proxyUserName, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_PROXYUSERNAME(), :jm_toString, [])]))
        if (JR.get(this, :proxyUserName) == nil) do
            JR.rput(this, :proxyUserName, l_empty)
        end
        JR.rput(this, :proxyPassword, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_PROXYPASSWORD(), :jm_toString, [])]))
        if (JR.get(this, :proxyPassword) == nil) do
            JR.rput(this, :proxyPassword, l_empty)
        end
        JR.rput(this, :proxyTimeout, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_PROXYTIMEOUT(), :jm_toString, [])]))
        if (JR.get(this, :proxyTimeout) == nil) do
            JR.rput(this, :proxyTimeout, l_empty)
        end
        JR.rput(this, :special1, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_SPECIAL1(), :jm_toString, [])]))
        if (JR.get(this, :special1) == nil) do
            JR.rput(this, :special1, l_empty)
        end
        JR.rput(this, :special2, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_SPECIAL2(), :jm_toString, [])]))
        if (JR.get(this, :special2) == nil) do
            JR.rput(this, :special2, l_empty)
        end
        JR.rput(this, :special3, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_SPECIAL3(), :jm_toString, [])]))
        if (JR.get(this, :special3) == nil) do
            JR.rput(this, :special3, l_empty)
        end
        JR.rput(this, :special4, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_SPECIAL4(), :jm_toString, [])]))
        if (JR.get(this, :special4) == nil) do
            JR.rput(this, :special4, l_empty)
        end
        JR.rput(this, :special5, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_SPECIAL5(), :jm_toString, [])]))
        if (JR.get(this, :special5) == nil) do
            JR.rput(this, :special5, l_empty)
        end
        JR.rput(this, :special6, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_SPECIAL6(), :jm_toString, [])]))
        if (JR.get(this, :special6) == nil) do
            JR.rput(this, :special6, l_empty)
        end
        JR.rput(this, :special7, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_SPECIAL7(), :jm_toString, [])]))
        if (JR.get(this, :special7) == nil) do
            JR.rput(this, :special7, l_empty)
        end
        JR.rput(this, :special8, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_SPECIAL8(), :jm_toString, [])]))
        if (JR.get(this, :special8) == nil) do
            JR.rput(this, :special8, l_empty)
        end
        JR.rput(this, :special9, JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_SPECIAL9(), :jm_toString, [])]))
        if (JR.get(this, :special9) == nil) do
            JR.rput(this, :special9, l_empty)
        end
        JR.rput(this, :lastModified, JR.call(p_hashMap, :jm_get, [JR.call(JR.get(EntryData.jm_getInstance(), :LASTMODIFIED), :jm_toString, [])]))
        if (JR.get(this, :lastModified) == nil) do
            JR.rput(this, :lastModified, l_empty)
        end
        JR.rput(this, :timeEntered, JR.call(p_hashMap, :jm_get, [JR.call(JR.get(EntryData.jm_getInstance(), :TIMECREATED), :jm_toString, [])]))
        if (JR.get(this, :timeEntered) == nil) do
            JR.rput(this, :timeEntered, l_empty)
        end
    end)
  end


  def jm_getStoreName(this) do
    _ = this
    JR.get(this, :storeName)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getEnable(this) do
    _ = this
    JR.get(this, :enable)
  end


  def jm_getPaymentMethod(this) do
    _ = this
    JR.get(this, :paymentMethod)
  end


  def jm_getMode(this) do
    _ = this
    JR.get(this, :mode)
  end


  def jm_getTestProtocol(this) do
    _ = this
    JR.get(this, :testProtocol)
  end


  def jm_getTestServer(this) do
    _ = this
    JR.get(this, :testServer)
  end


  def jm_getTestPort(this) do
    _ = this
    JR.get(this, :testPort)
  end


  def jm_getTestPath(this) do
    _ = this
    JR.get(this, :testPath)
  end


  def jm_getServerProtocol(this) do
    _ = this
    JR.get(this, :serverProtocol)
  end


  def jm_getServer(this) do
    _ = this
    JR.get(this, :server)
  end


  def jm_getServerPort(this) do
    _ = this
    JR.get(this, :serverPort)
  end


  def jm_getServerPath(this) do
    _ = this
    JR.get(this, :serverPath)
  end


  def jm_getUserName(this) do
    _ = this
    JR.get(this, :userName)
  end


  def jm_getPassword(this) do
    _ = this
    JR.get(this, :password)
  end


  def jm_getProxyProtocol(this) do
    _ = this
    JR.get(this, :proxyProtocol)
  end


  def jm_getProxyServer(this) do
    _ = this
    JR.get(this, :proxyServer)
  end


  def jm_getProxyPath(this) do
    _ = this
    JR.get(this, :proxyPath)
  end


  def jm_getProxyPort(this) do
    _ = this
    JR.get(this, :proxyPort)
  end


  def jm_getProxyUserName(this) do
    _ = this
    JR.get(this, :proxyUserName)
  end


  def jm_getProxyPassword(this) do
    _ = this
    JR.get(this, :proxyPassword)
  end


  def jm_getTimeout(this) do
    _ = this
    JR.get(this, :timeout)
  end


  def jm_getProxyTimeout(this) do
    _ = this
    JR.get(this, :proxyTimeout)
  end


  def jm_getSpecial1(this) do
    _ = this
    JR.get(this, :special1)
  end


  def jm_getSpecial2(this) do
    _ = this
    JR.get(this, :special2)
  end


  def jm_getSpecial3(this) do
    _ = this
    JR.get(this, :special3)
  end


  def jm_getSpecial4(this) do
    _ = this
    JR.get(this, :special4)
  end


  def jm_getSpecial5(this) do
    _ = this
    JR.get(this, :special5)
  end


  def jm_getSpecial6(this) do
    _ = this
    JR.get(this, :special6)
  end


  def jm_getSpecial7(this) do
    _ = this
    JR.get(this, :special7)
  end


  def jm_getSpecial8(this) do
    _ = this
    JR.get(this, :special8)
  end


  def jm_getSpecial9(this) do
    _ = this
    JR.get(this, :special9)
  end


  def jm_getLastModified(this) do
    _ = this
    JR.get(this, :lastModified)
  end


  def jm_getTimeEntered(this) do
    _ = this
    JR.get(this, :timeEntered)
  end


  def jm_setEnable(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :enable, p_value)
    end)
  end


  def jm_setStoreName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :storeName, p_value)
    end)
  end


  def jm_setName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_value)
    end)
  end


  def jm_setPaymentMethod(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :paymentMethod, p_value)
    end)
  end


  def jm_setMode(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :mode, p_value)
    end)
  end


  def jm_setTestProtocol(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :testProtocol, p_value)
    end)
  end


  def jm_setTestServer(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :testServer, p_value)
    end)
  end


  def jm_setTestPort(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :testPort, p_value)
    end)
  end


  def jm_setTestPath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :testPath, p_value)
    end)
  end


  def jm_setServerProtocol(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :serverProtocol, p_value)
    end)
  end


  def jm_setServer(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :server, p_value)
    end)
  end


  def jm_setServerPort(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :serverPort, p_value)
    end)
  end


  def jm_setServerPath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :serverPath, p_value)
    end)
  end


  def jm_setTimeout(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :timeout, p_value)
    end)
  end


  def jm_setUserName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :userName, p_value)
    end)
  end


  def jm_setPassword(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :password, p_value)
    end)
  end


  def jm_setProxyProtocol(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :proxyProtocol, p_value)
    end)
  end


  def jm_setProxyServer(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :proxyServer, p_value)
    end)
  end


  def jm_setProxyPort(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :proxyPort, p_value)
    end)
  end


  def jm_setProxyPath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :proxyPath, p_value)
    end)
  end


  def jm_setProxyUserName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :proxyUserName, p_value)
    end)
  end


  def jm_setProxyPassword(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :proxyPassword, p_value)
    end)
  end


  def jm_setProxyTimeout(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :proxyTimeout, p_value)
    end)
  end


  def jm_setSpecial1(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :special1, p_value)
    end)
  end


  def jm_setSpecial2(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :special2, p_value)
    end)
  end


  def jm_setSpecial3(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :special3, p_value)
    end)
  end


  def jm_setSpecial4(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :special4, p_value)
    end)
  end


  def jm_setSpecial5(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :special5, p_value)
    end)
  end


  def jm_setSpecial6(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :special6, p_value)
    end)
  end


  def jm_setSpecial7(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :special7, p_value)
    end)
  end


  def jm_setSpecial8(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :special8, p_value)
    end)
  end


  def jm_setSpecial9(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :special9, p_value)
    end)
  end


  def jm_setLastModified(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :lastModified, p_value)
    end)
  end


  def jm_setTimeEntered(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :timeEntered, p_value)
    end)
  end


  def jm_toHashMap(this) do
    _ = this
    JR.call(this, :jm_toHashMap, [true])
  end


  def jm_toHashMap(this, p_isEncrypted) when is_boolean(p_isEncrypted) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_paymentGatewayHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.get(EntryData.jm_getInstance(), :ENABLE), JR.get(this, :enable)])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(JR.get(StoreFrontData.jm_getInstance(), :NAME), :jm_toString, []), JR.get(this, :storeName)])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_NAME(), :jm_toString, []), JR.call(this, :jm_getName, [])])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentData.jstatic_METHOD(), :jm_toString, []), JR.get(this, :paymentMethod)])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_MODE(), :jm_toString, []), JR.get(this, :mode)])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_TESTPROTOCOL(), :jm_toString, []), JR.get(this, :testProtocol)])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_TESTSERVER(), :jm_toString, []), JR.get(this, :testServer)])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_TESTPORT(), :jm_toString, []), JR.get(this, :testPort)])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_TESTPATH(), :jm_toString, []), JR.get(this, :testPath)])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SERVERPROTOCOL(), :jm_toString, []), JR.get(this, :serverProtocol)])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SERVER(), :jm_toString, []), JR.get(this, :server)])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SERVERPORT(), :jm_toString, []), JR.get(this, :serverPort)])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SERVERPATH(), :jm_toString, []), JR.get(this, :serverPath)])
        if p_isEncrypted do
            JR.lset(f, :superCrypt, SuperCrypt.jnew(PaymentGatewayData.jstatic_CRYPTNUM()))
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(UserData.jstatic_USERNAME(), :jm_toString, []), JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :userName)])])
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(UserData.jstatic_PASSWORD(), :jm_toString, []), JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :password)])])
        else
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(UserData.jstatic_USERNAME(), :jm_toString, []), JR.get(this, :userName)])
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(UserData.jstatic_PASSWORD(), :jm_toString, []), JR.get(this, :password)])
        end
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_TIMEOUT(), :jm_toString, []), JR.get(this, :timeout)])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_PROXYPROTOCOL(), :jm_toString, []), JR.get(this, :proxyProtocol)])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_PROXYSERVER(), :jm_toString, []), JR.get(this, :proxyServer)])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_PROXYPORT(), :jm_toString, []), JR.get(this, :proxyPort)])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_PROXYPATH(), :jm_toString, []), JR.get(this, :proxyPath)])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_PROXYUSERNAME(), :jm_toString, []), JR.get(this, :proxyUserName)])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_PROXYPASSWORD(), :jm_toString, []), JR.get(this, :proxyPassword)])
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_PROXYTIMEOUT(), :jm_toString, []), JR.get(this, :proxyTimeout)])
        if p_isEncrypted do
            JR.lset(f, :superCrypt, SuperCrypt.jnew(PaymentGatewayData.jstatic_CRYPTNUM()))
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL1(), :jm_toString, []), JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :special1)])])
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL2(), :jm_toString, []), JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :special2)])])
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL3(), :jm_toString, []), JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :special3)])])
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL4(), :jm_toString, []), JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :special4)])])
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL5(), :jm_toString, []), JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :special5)])])
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL6(), :jm_toString, []), JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :special6)])])
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL7(), :jm_toString, []), JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :special7)])])
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL8(), :jm_toString, []), JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :special8)])])
        else
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL1(), :jm_toString, []), JR.get(this, :special1)])
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL2(), :jm_toString, []), JR.get(this, :special2)])
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL3(), :jm_toString, []), JR.get(this, :special3)])
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL4(), :jm_toString, []), JR.get(this, :special4)])
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL5(), :jm_toString, []), JR.get(this, :special5)])
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL6(), :jm_toString, []), JR.get(this, :special6)])
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL7(), :jm_toString, []), JR.get(this, :special7)])
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL8(), :jm_toString, []), JR.get(this, :special8)])
            JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_SPECIAL9(), :jm_toString, []), JR.get(this, :special9)])
        end
        JR.call(l_paymentGatewayHashMap, :jm_put, [JR.call(JR.get(EntryData.jm_getInstance(), :LASTMODIFIED), :jm_toString, []), JR.get(this, :lastModified)])
        throw({:jreturn, l_paymentGatewayHashMap})
    end)
  end


  def jm_toVector(this) do
    _ = this
    JR.call(this, :jm_toVector, [true])
  end


  def jm_toVector(this, p_isEncrypted) when is_boolean(p_isEncrypted) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_updateVector = BasicArrayListD.jnew()
        JR.call(l_updateVector, :jm_add, [JR.get(this, :enable)])
        JR.call(l_updateVector, :jm_add, [JR.get(this, :storeName)])
        JR.call(l_updateVector, :jm_add, [JR.call(this, :jm_getName, [])])
        JR.call(l_updateVector, :jm_add, [JR.get(this, :paymentMethod)])
        JR.call(l_updateVector, :jm_add, [JR.get(this, :mode)])
        JR.call(l_updateVector, :jm_add, [JR.get(this, :testProtocol)])
        JR.call(l_updateVector, :jm_add, [JR.get(this, :testServer)])
        JR.call(l_updateVector, :jm_add, [JR.get(this, :testPort)])
        JR.call(l_updateVector, :jm_add, [JR.get(this, :testPath)])
        JR.call(l_updateVector, :jm_add, [JR.get(this, :serverProtocol)])
        JR.call(l_updateVector, :jm_add, [JR.get(this, :server)])
        JR.call(l_updateVector, :jm_add, [JR.get(this, :serverPort)])
        JR.call(l_updateVector, :jm_add, [JR.get(this, :serverPath)])
        if p_isEncrypted do
            JR.lset(f, :superCrypt, SuperCrypt.jnew(PaymentGatewayData.jstatic_CRYPTNUM()))
            JR.call(l_updateVector, :jm_add, [JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :userName)])])
            JR.call(l_updateVector, :jm_add, [JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :password)])])
        else
            JR.call(l_updateVector, :jm_add, [JR.get(this, :userName)])
            JR.call(l_updateVector, :jm_add, [JR.get(this, :password)])
        end
        JR.call(l_updateVector, :jm_add, [JR.get(this, :timeout)])
        JR.call(l_updateVector, :jm_add, [JR.get(this, :proxyProtocol)])
        JR.call(l_updateVector, :jm_add, [JR.get(this, :proxyServer)])
        JR.call(l_updateVector, :jm_add, [JR.get(this, :proxyPort)])
        JR.call(l_updateVector, :jm_add, [JR.get(this, :proxyPath)])
        JR.call(l_updateVector, :jm_add, [JR.get(this, :proxyUserName)])
        JR.call(l_updateVector, :jm_add, [JR.get(this, :proxyPassword)])
        JR.call(l_updateVector, :jm_add, [JR.get(this, :proxyTimeout)])
        if p_isEncrypted do
            JR.lset(f, :superCrypt, SuperCrypt.jnew(PaymentGatewayData.jstatic_CRYPTNUM()))
            JR.call(l_updateVector, :jm_add, [JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :special1)])])
            JR.call(l_updateVector, :jm_add, [JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :special2)])])
            JR.call(l_updateVector, :jm_add, [JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :special3)])])
            JR.call(l_updateVector, :jm_add, [JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :special4)])])
            JR.call(l_updateVector, :jm_add, [JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :special5)])])
            JR.call(l_updateVector, :jm_add, [JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :special6)])])
            JR.call(l_updateVector, :jm_add, [JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :special7)])])
            JR.call(l_updateVector, :jm_add, [JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :special8)])])
            JR.call(l_updateVector, :jm_add, [JR.call(JR.lget(f, :superCrypt), :jm_encrypt, [JR.get(this, :special9)])])
        else
            JR.call(l_updateVector, :jm_add, [JR.get(this, :special1)])
            JR.call(l_updateVector, :jm_add, [JR.get(this, :special2)])
            JR.call(l_updateVector, :jm_add, [JR.get(this, :special3)])
            JR.call(l_updateVector, :jm_add, [JR.get(this, :special4)])
            JR.call(l_updateVector, :jm_add, [JR.get(this, :special5)])
            JR.call(l_updateVector, :jm_add, [JR.get(this, :special6)])
            JR.call(l_updateVector, :jm_add, [JR.get(this, :special7)])
            JR.call(l_updateVector, :jm_add, [JR.get(this, :special8)])
            JR.call(l_updateVector, :jm_add, [JR.get(this, :special9)])
        end
        throw({:jreturn, l_updateVector})
    end)
  end


  def jm_getKey(this) do
    _ = this
    PaymentGatewayPrimaryKey.jnew(JR.call(this, :jm_getStoreName, []), JR.call(this, :jm_getName, []))
  end
end


