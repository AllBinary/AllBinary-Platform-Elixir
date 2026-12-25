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

defmodule WeblisketSession do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [WeblisketSessionInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setPassword), do: String
  def jparam_type(:jm_setUserName), do: String
  def jparam_type(:jm_setPaymentMethod), do: String
  def jparam_type(:jm_setRole), do: UserRole
  def jparam_type(:jm_setAttempts), do: J.Integer
  def jparam_type(:jm_setTimeout), do: String
  def jparam_type(:jm_setStoreName), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :session, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_hashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap, p_pageContext)
    this
  end

  def jinit(this, p_hashMap, p_pageContext) do
    cond do
      JR.instance_of(p_pageContext, PageContext) -> jctor_N70708(this, p_hashMap, p_pageContext)
      true -> jctor_N70815(this, p_hashMap, p_pageContext)
    end
  end
  def jctors_2(), do: [{:jctor_N70708, [J.HashMap, PageContext]}, {:jctor_N70815, [J.HashMap, HttpServletRequest]}]


  def jctor_N70708(this, p_hashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        WeblisketSession.jinit(this, p_hashMap, JR.call(p_pageContext, :jm_getRequest, []))
    end)
  end

  def jctor_N70815(this, p_hashMap, p_httpServletRequest) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_propertiesHashMap = p_hashMap
        l_request = p_httpServletRequest
        JR.rput(this, :session, JR.call(l_request, :jm_getSession, [true]))
        if (JR.call(this, :jm_getStoreName, []) == nil) do
            JR.call(this, :jm_setStoreName, [JR.call(l_propertiesHashMap, :jm_get, [JR.get(StoreFrontData.jm_getInstance(), :NAME)])])
        end
    end)
  end



  def jm_getId(this) do
    _ = this
    JR.call(JR.get(this, :session), :jm_getId, [])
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


  def jm_setRole(this, p_aRole) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :session), :jm_setAttribute, [JR.call(UserRoleData.jstatic_NAME(), :jm_toString, []), p_aRole])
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


  def jm_getRole(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_userRole = JR.call(JR.get(this, :session), :jm_getAttribute, [JR.call(UserRoleData.jstatic_NAME(), :jm_toString, [])])
        if (l_userRole != nil) do
            throw({:jreturn, UserRoleB.jm_getRole(JR.call(JR.call(l_userRole, :jm_getBasicUserRole, []), :jm_getRole, []))})
        else
            throw({:jreturn, nil})
        end
    end)
  end


  def jm_getOrder(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_storeFrontInterface = StoreFrontFactory.jm_getInstance(JR.call(this, :jm_getStoreName, []))
        l_basketName = JR.call(l_storeFrontInterface, :jm_getBasketName, [])
        if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_basketName]) do
            JR.lset(f, :orderInterface, JR.call(JR.get(this, :session), :jm_getAttribute, [l_basketName]))
            if (JR.lget(f, :orderInterface) == nil) do
                JR.lset(f, :orderInterface, Order.jnew(Basket.jnew()))
            end
            JR.call(JR.get(this, :session), :jm_setAttribute, [l_basketName, JR.lget(f, :orderInterface)])
            throw({:jreturn, JR.lget(f, :orderInterface)})
        else
            throw({:jexception, JR.exception("Exception", "Basket Name Not Found")})
        end
    end)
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
        JR.call(JR.get(this, :session), :jm_removeAttribute, [JR.call(UserRoleData.jstatic_NAME(), :jm_toString, [])])
        JR.call(JR.get(this, :session), :jm_removeAttribute, [UserData.jstatic_USERNAME()])
    end)
  end


  def jm_getCreationTime(this) do
    _ = this
    JR.call(JR.get(this, :session), :jm_getCreationTime, [])
  end


  def jm_getLastAccessedTime(this) do
    _ = this
    JR.call(JR.get(this, :session), :jm_getLastAccessedTime, [])
  end


  def jm_removeBasket(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_storeFrontInterface = StoreFrontFactory.jm_getInstance(JR.call(this, :jm_getStoreName, []))
        l_basketName = JR.call(l_storeFrontInterface, :jm_getBasketName, [])
        if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_basketName]) do
            JR.call(JR.get(this, :session), :jm_removeAttribute, [l_basketName])
        end
    end)
  end
end


