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
# package org.allbinary.logic.communication.http.request.session

defmodule BasicWeblisketSession do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setRole), do: BasicUserRole
  def jparam_type(:jm_setPassword), do: String
  def jparam_type(:jm_setUserName), do: String
  def jparam_type(:jm_setPaymentMethod), do: String
  def jparam_type(:jm_setAttempts), do: J.Integer
  def jparam_type(:jm_setTimeout), do: String
  def jparam_type(:jm_setStoreName), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :session, nil)
    JR.put(this, :pageContext, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_pageContext)
    this
  end

  def jinit(this, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :pageContext, p_pageContext)
        l_request = JR.call(p_pageContext, :jm_getRequest, [])
        JR.rput(this, :session, JR.call(l_request, :jm_getSession, [true]))
    end)
  end


  def jm_setRole(this, p_aRole) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :session), :jm_setAttribute, [JR.call(BasicUserRoleData.jstatic_NAME(), :jm_toString, []), p_aRole])
    end)
  end


  def jm_getRole(this) do
    _ = this
    JR.call(JR.get(this, :session), :jm_getAttribute, [JR.call(BasicUserRoleData.jstatic_NAME(), :jm_toString, [])])
  end


  def jm_setPassword(this, p_password) when (is_binary(p_password) or is_nil(p_password)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :session), :jm_setAttribute, [UserData.jstatic_PASSWORD(), p_password])
    end)
  end


  def jm_setUserName(this, p_userName) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :session), :jm_setAttribute, [UserData.jstatic_USERNAME(), p_userName])
    end)
  end


  def jm_setPaymentMethod(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :session), :jm_setAttribute, [JR.call(PaymentGatewayData.jstatic_NAME(), :jm_toString, []), p_value])
    end)
  end


  def jm_setAuthenticated(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :session), :jm_setAttribute, [WeblisketSessionData.jstatic_AUTHENTICATED(), JR.get(BooleanFactory.jm_getInstance(), :TRUE_STRING)])
    end)
  end


  def jm_setAttempts(this, p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :session), :jm_setAttribute, [WeblisketSessionData.jstatic_ATTEMPTS(), p_value])
    end)
  end


  def jm_setTimeout(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :session), :jm_setAttribute, [WeblisketSessionData.jstatic_TIMEOUT(), p_value])
    end)
  end


  def jm_setStoreName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :session), :jm_setAttribute, [JR.get(StoreFrontData.jm_getInstance(), :NAME), p_value])
    end)
  end


  def jm_getWebAppPath(this) do
    _ = this
    JR.call(JR.get(this, :session), :jm_getAttribute, [GLOBALS2.jstatic_WEBAPPPATH()])
  end


  def jm_getUserName(this) do
    _ = this
    JR.call(JR.get(this, :session), :jm_getAttribute, [UserData.jstatic_USERNAME()])
  end


  def jm_getPassword(this) do
    _ = this
    JR.call(JR.get(this, :session), :jm_getAttribute, [UserData.jstatic_PASSWORD()])
  end


  def jm_getPaymentMethod(this) do
    _ = this
    JR.call(JR.get(this, :session), :jm_getAttribute, [JR.call(PaymentGatewayData.jstatic_NAME(), :jm_toString, [])])
  end


  def jm_getAuthentication(this) do
    _ = this
    JR.call(JR.get(this, :session), :jm_getAttribute, [WeblisketSessionData.jstatic_AUTHENTICATED()])
  end


  def jm_getAttempts(this) do
    _ = this
    JR.call(JR.get(this, :session), :jm_getAttribute, [WeblisketSessionData.jstatic_ATTEMPTS()])
  end


  def jm_getTimeout(this) do
    _ = this
    JR.call(JR.get(this, :session), :jm_getAttribute, [WeblisketSessionData.jstatic_TIMEOUT()])
  end


  def jm_getStoreName(this) do
    _ = this
    JR.call(JR.get(this, :session), :jm_getAttribute, [JR.get(StoreFrontData.jm_getInstance(), :NAME)])
  end


  def jm_setAuthenticated(this, p_value) when is_boolean(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :session), :jm_setAttribute, [WeblisketSessionData.jstatic_AUTHENTICATED(), JR.get(BooleanFactory.jm_getInstance(), :FALSE_STRING)])
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :session), :jm_removeAttribute, [WeblisketSessionData.jstatic_AUTHENTICATED()])
        JR.call(JR.get(this, :session), :jm_removeAttribute, [WeblisketSessionData.jstatic_TIMEOUT()])
        JR.call(JR.get(this, :session), :jm_removeAttribute, [JR.call(BasicUserRoleData.jstatic_NAME(), :jm_toString, [])])
        JR.call(JR.get(this, :session), :jm_removeAttribute, [UserData.jstatic_USERNAME()])
    end)
  end


  def jm_getCreationTime(this) do
    _ = this
    JR.call(JR.get(this, :session), :jm_getCreationTime, [])
  end


  def jm_getLastAccessedTime(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_lastAccessedTime = JR.call(JR.get(this, :session), :jm_getLastAccessedTime, [])
        throw({:jreturn, l_lastAccessedTime})
    end)
  end
end


