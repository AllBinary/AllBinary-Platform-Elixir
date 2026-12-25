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
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

defmodule PaymentTransactionInterfaceRequestFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstance), do: TransformInfoInterface
  def jparam_type(:jm_generateFromTestData), do: TransformInfoInterface
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(PaymentTransactionInterfaceRequestFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    PaymentTransactionInterfaceRequestFactory.jstatic_instance()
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


  def jm_getInstance(this, p_transformInfoInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_httpTransformInfoInterface = p_transformInfoInterface
            l_pageContext = JR.call(l_httpTransformInfoInterface, :jm_getPageContext, [])
            l_httpServletRequest = JR.call(l_pageContext, :jm_getRequest, [])
            l_command = JR.call(l_httpServletRequest, :jm_getParameter, [GLOBALS2.jstatic_ADMINCOMMAND()])
            if ((l_command != nil) && (JR.call(l_command, :jm_compareTo, [GLOBALS2.jstatic_AUTHORIZEFORMEVALBODYONERROR()]) == 0)) do
                throw({:jreturn, __MODULE__.jm_generateFromTestData(this, p_transformInfoInterface)})
            else
                l_propertiesHashMap = JR.call(l_httpTransformInfoInterface, :jm_getPropertiesHashMap, [])
                l_weblisketSession = WeblisketSession.jnew(l_propertiesHashMap, l_pageContext)
                l_storeFrontInterface = StoreFrontFactory.jm_getInstance(JR.call(l_weblisketSession, :jm_getStoreName, []))
                l_order = JR.call(l_weblisketSession, :jm_getOrder, [])
                l_orderId = JR.call(l_order, :jm_getId, [])
                l_orderHistoryEntityInterface = OrderHistoryEntityFactory.jm_getInstance()
                l_orderReview = JR.call(l_orderHistoryEntityInterface, :jm_getOrder, [l_orderId])
                l_orderPaymentInfo = JR.call(l_orderReview, :jm_getPaymentInfo, [])
                JR.call(l_orderPaymentInfo, :jm_setTransactionType, [JR.call(JR.get(TransactionTypeFactory.jm_getInstance(), :SALE), :jm_toString, [])])
                JR.call(l_orderPaymentInfo, :jm_setTenderType, [JR.call(JR.get(TenderTypeFactory.jm_getInstance(), :CREDITCARD), :jm_toString, [])])
                JR.call(l_orderReview, :jm_setPaymentInfo, [l_orderPaymentInfo])
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PAYMENT)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_orderReview, :jm_getId, []), this, "getPaymentTransactionInterface()"])
                end
                l_paymentTransactionInterface = JR.call(PaymentTransactionInterfaceFactory.jm_getInstance(), :jm_getInstance, [l_orderReview])
                throw({:jreturn, l_paymentTransactionInterface})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PAYMENTERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "getPaymentTransactionInterface()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_generateFromTestData(this, p_transformInfoInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_httpTransformInfoInterface = p_transformInfoInterface
            l_propertiesHashMap = JR.call(l_httpTransformInfoInterface, :jm_getPropertiesHashMap, [])
            l_pageContext = JR.call(l_httpTransformInfoInterface, :jm_getPageContext, [])
            l_weblisketSession = WeblisketSession.jnew(l_propertiesHashMap, l_pageContext)
            l_storeFrontInterface = StoreFrontFactory.jm_getInstance(JR.call(l_weblisketSession, :jm_getStoreName, []))
            l_httpServletRequest = JR.call(l_pageContext, :jm_getRequest, [])
            JR.lset(f, :gatewayName, JR.call(l_weblisketSession, :jm_getPaymentMethod, []))
            if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.lget(f, :gatewayName)]) do
                JR.lset(f, :gatewayName, JR.call(l_httpServletRequest, :jm_getParameter, [JR.call(PaymentGatewayData.jstatic_NAME(), :jm_toString, [])]))
            end
            l_transactionType = JR.call(l_httpServletRequest, :jm_getParameter, [PaymentData.jstatic_TRANSACTIONTYPE()])
            l_tenderType = JR.call(l_httpServletRequest, :jm_getParameter, [PaymentData.jstatic_TENDERTYPE()])
            l_payment = Payment.jnew()
            JR.call(l_payment, :jm_setTransactionType, [l_transactionType])
            JR.call(l_payment, :jm_setTenderType, [l_tenderType])
            l_orderReview = OrderHistory.jnew(Basket.jnew())
            JR.call(l_orderReview, :jm_setStoreName, [JR.call(l_storeFrontInterface, :jm_getName, [])])
            JR.call(l_orderReview, :jm_setPaymentMethod, [JR.lget(f, :gatewayName)])
            JR.call(l_orderReview, :jm_setUserName, ["testing"])
            JR.lset(f, :orderId, JR.call(l_httpServletRequest, :jm_getParameter, ["orderNumber"]))
            if ((JR.lget(f, :orderId) == nil) || (JR.call(JR.lget(f, :orderId), :jm_compareTo, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)]) == 0)) do
                JR.lset(f, :orderId, JR.call(OrderIdGenerator.jnew(), :jm_getNext, []))
                JR.call(l_orderReview, :jm_setId, [JR.lget(f, :orderId)])
                l_account = JR.call(l_httpServletRequest, :jm_getParameter, ["account"])
                l_expirationDate = JR.call(l_httpServletRequest, :jm_getParameter, ["expirationDate"])
                l_checkNumber = JR.call(l_httpServletRequest, :jm_getParameter, ["checkNumber"])
                l_driversLicense = JR.call(l_httpServletRequest, :jm_getParameter, ["driversLicense"])
                l_magneticInkCheckReader = JR.call(l_httpServletRequest, :jm_getParameter, ["magneticInkCheckReader"])
                l_aba = JR.call(l_httpServletRequest, :jm_getParameter, ["aba"])
                l_accountType = JR.call(l_httpServletRequest, :jm_getParameter, ["accountType"])
                l_name = JR.call(l_httpServletRequest, :jm_getParameter, ["name"])
                JR.call(l_payment, :jm_setName, [l_name])
                JR.call(l_payment, :jm_setNumber, [l_account])
                JR.call(l_payment, :jm_setExpiration, [l_expirationDate])
                JR.call(l_payment, :jm_setCheckNumber, [l_checkNumber])
                JR.call(l_payment, :jm_setDriversLicense, [l_driversLicense])
                JR.call(l_payment, :jm_setMagneticInkCheckReader, [l_magneticInkCheckReader])
                JR.call(l_payment, :jm_setAba, [l_aba])
                JR.call(l_payment, :jm_setAccountType, [l_accountType])
                l_street = JR.call(l_httpServletRequest, :jm_getParameter, ["street"])
                l_city = JR.call(l_httpServletRequest, :jm_getParameter, ["city"])
                l_state = JR.call(l_httpServletRequest, :jm_getParameter, ["state"])
                l_zip = JR.call(l_httpServletRequest, :jm_getParameter, ["zip"])
                l_streetAddress = StreetAddress.jnew()
                JR.call(l_streetAddress, :jm_setName, [l_name])
                JR.call(l_streetAddress, :jm_setStreet, [l_street])
                JR.call(l_streetAddress, :jm_setCity, [l_city])
                JR.call(l_streetAddress, :jm_setState, [l_state])
                JR.call(l_streetAddress, :jm_setCode, [l_zip])
                l_email = JR.call(l_httpServletRequest, :jm_getParameter, ["email"])
                l_amount = JR.call(l_httpServletRequest, :jm_getParameter, ["amount"])
                JR.call(l_orderReview, :jm_setTotal, [Money.jnew(l_amount)])
                JR.call(l_orderReview, :jm_setBillingAddress, [l_streetAddress])
            else
                JR.call(l_orderReview, :jm_setId, [JR.lget(f, :orderId)])
            end
            JR.call(l_orderReview, :jm_setPaymentInfo, [l_payment])
            l_paymentTransactionInterface = JR.call(PaymentTransactionInterfaceFactory.jm_getInstance(), :jm_getInstance, [l_orderReview])
            throw({:jreturn, l_paymentTransactionInterface})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PAYMENTERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "generatePaymentTransactionInterfaceFromTestData()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


