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

defmodule PaymentGatewayInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [PaymentGatewayInterfaceFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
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
        nil
    end)
  end


  def jm_getInstance(this, p_httpServletRequest) do
    cond do
      JR.instance_of(p_httpServletRequest, HttpServletRequest) -> jm_getInstance__LHttpServletRequest_2(this, p_httpServletRequest)
      JR.instance_of(p_httpServletRequest, BasicPaymentType) -> jm_getInstance__LBasicPaymentType_2(this, p_httpServletRequest)
      true -> jm_getInstance__LHashMap_2(this, p_httpServletRequest)
    end
  end

  # Java overload getInstance(BasicPaymentType paymentType) has the guards of an earlier clause: that clause picks it by the argument classes

  # Java overload getInstance(HashMap hashMap) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_getInstance__LHttpServletRequest_2(this, p_httpServletRequest) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_commonStrings = CommonStrings.jm_getInstance()
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PAYMENT)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Getting", this, JR.get(l_commonStrings, :GET_INSTANCE)])
            end
            throw({:jreturn, JR.call(this, :jm_getInstance, [JR.call(RequestParams.jnew(p_httpServletRequest), :jm_toHashMap, [])])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PAYMENTERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "getInstance(HttpServletRequest)", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getInstance__LBasicPaymentType_2(this, p_paymentType) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [JR.call(PaymentGatewayData.jstatic_NAME(), :jm_toString, []), JR.call(p_paymentType, :jm_getName, [])])
        throw({:jreturn, JR.call(this, :jm_getInstance, [l_hashMap])})
    end)
  end

  def jm_getInstance__LHashMap_2(this, p_hashMap) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_commonStrings = CommonStrings.jm_getInstance()
        try do
            l_gatewayName = JR.call(p_hashMap, :jm_get, [JR.call(PaymentGatewayData.jstatic_NAME(), :jm_toString, [])])
            l_paymentType = JR.call(BasicPaymentTypeUtil.jm_getInstance(), :jm_get, [l_gatewayName])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PAYMENT)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Getting PaymentGatewayInterface for PaymentType: " <> JR.str(JR.call(l_paymentType, :jm_getName, [])) <> " with: " <> JR.str(p_hashMap), this, JR.get(l_commonStrings, :GET_INSTANCE)])
            end
            l_paymentGatewayInterfaceFactoryInterface = JR.call(l_paymentType, :jm_getPaymentGatewayInterfaceFactoryInterface, [])
            throw({:jreturn, JR.call(l_paymentGatewayInterfaceFactoryInterface, :jm_getInstance, [p_hashMap])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PAYMENTERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :GET_INSTANCE), JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


end


