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
# package admin.taghelpers

defmodule OrderHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TagHelper
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :weblisketSession, nil)
    JR.put(this, :storeFrontInterface, nil)
    JR.put(this, :propertiesHashMap, nil)
    JR.put(this, :pageContext, nil)
    JR.put(this, :request, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
    nil
  end


  def jnew(p_propertiesHashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_propertiesHashMap, p_pageContext)
    this
  end

  def jinit(this, p_propertiesHashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      TagHelper.jinit(this)
      jinitfields(this)
        JR.rput(this, :propertiesHashMap, p_propertiesHashMap)
        JR.rput(this, :pageContext, p_pageContext)
        JR.rput(this, :request, JR.call(p_pageContext, :jm_getRequest, []))
        l_storeName = JR.call(p_propertiesHashMap, :jm_get, [JR.get(StoreFrontData.jm_getInstance(), :NAME)])
        if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_storeName]) do
            JR.rput(this, :storeFrontInterface, StoreFrontFactory.jm_getInstance(l_storeName))
        end
        JR.rput(this, :weblisketSession, WeblisketSession.jnew(JR.get(this, :propertiesHashMap), JR.get(this, :pageContext)))
    end)
  end


  def jm_setPaymentGateway(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :paymentGatewayBoolean, false)
            JR.lset(f, :orderInterface, JR.call(JR.get(this, :weblisketSession), :jm_getOrder, []))
            l_requestPaymentGateway = JR.call(JR.get(this, :request), :jm_getParameter, [JR.call(PaymentGatewayData.jstatic_NAME(), :jm_toString, [])])
            if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_requestPaymentGateway]) do
                JR.call(JR.get(this, :weblisketSession), :jm_setPaymentMethod, [l_requestPaymentGateway])
                JR.call(JR.lget(f, :orderInterface), :jm_setPaymentMethod, [l_requestPaymentGateway])
                JR.lset(f, :paymentGatewayBoolean, true)
            end
            l_paymentGatewayEntityInterface = PaymentGatewayEntityFactory.jm_getInstance()
            l_paymentTypeVector = JR.call(l_paymentGatewayEntityInterface, :jm_findPaymentTypeVectorByStore, [JR.call(JR.get(this, :weblisketSession), :jm_getStoreName, [])])
            if (JR.call(l_paymentTypeVector, :jm_size, []) == 1) do
                l_paymentType = JR.call(l_paymentTypeVector, :jm_get, [0])
                l_paymentGatewayInterface = JR.call(l_paymentGatewayEntityInterface, :jm_getPaymentGatewayInterface, [JR.call(JR.get(this, :weblisketSession), :jm_getStoreName, []), l_paymentType])
                l_paymentGateway = JR.call(l_paymentGatewayInterface, :jm_getName, [])
                JR.call(JR.get(this, :weblisketSession), :jm_setPaymentMethod, [l_paymentGateway])
                JR.call(JR.lget(f, :orderInterface), :jm_setPaymentMethod, [l_paymentGateway])
                JR.lset(f, :paymentGatewayBoolean, true)
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Successfully set PaymentGateway Order: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :orderInterface), :jm_getId, [])])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [" to: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :orderInterface), :jm_getPaymentMethod, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "setPaymentGateway()"])
            end
            throw({:jreturn, JR.lget(f, :paymentGatewayBoolean)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Failed to set PaymentGateway for Order: "])
                try do
                    JR.lset(f, :orderInterface, JR.call(JR.get(this, :weblisketSession), :jm_getOrder, []))
                    if (JR.lget(f, :orderInterface) != nil) do
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :orderInterface), :jm_getId, [])])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" to: "])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :orderInterface), :jm_getPaymentMethod, [])])
                    end
                catch
                    jkind, jreason ->
                        jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                        cond do
                            JR.exception_is(jexception, "Exception", J.Exception) ->
                                JR.lset(f, :ex, jexception)
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Exception Getting"])
                            true -> throw({:jexception, jexception})
                        end
                end
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "setPaymentGateway()", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_order = JR.call(JR.get(this, :weblisketSession), :jm_getOrder, [])
            JR.call(l_order, :jm_setStoreName, [JR.call(JR.get(this, :storeFrontInterface), :jm_getName, [])])
            l_result = JR.call(OrderProcessorUtil.jm_getInstance(), :jm_process, [JR.call(JR.get(this, :weblisketSession), :jm_getUserName, []), l_order])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Successfully Processed Order: " <> JR.str(l_result), this, "processOrder()"])
            end
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["Failed to Process Order: "])
            try do
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(JR.get(this, :weblisketSession), :jm_getOrder, []), :jm_getId, [])])
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :ex, jexception)
                JR.call(l_stringBuffer, :jm_append, [" Exception Getting Id"])
                        true -> throw({:jexception, jexception})
                    end
            end
            l_error = JR.call(l_stringBuffer, :jm_toString, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


