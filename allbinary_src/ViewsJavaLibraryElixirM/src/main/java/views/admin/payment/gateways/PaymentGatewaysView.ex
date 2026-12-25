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
# package views.admin.payment.gateways

defmodule PaymentGatewaysView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HttpStoreComponentView
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :paymentGatewayVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_transformInfoInterface, p_gatewayVector) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface, p_gatewayVector)
    this
  end

  def jinit(this, p_transformInfoInterface, p_gatewayVector) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HttpStoreComponentView.jinit(this, p_transformInfoInterface)
        PaymentGatewaysView.jinitfields(this)
        JR.rput(this, :paymentGatewayVector, p_gatewayVector)
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_storeName = JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getStoreName, [])
            l_paymentGatewaysNode = JR.call(p_document, :jm_createElement, [PaymentGatewaysData.jstatic_NAME()])
            l_size = JR.call(JR.get(this, :paymentGatewayVector), :jm_size, [])
            (jloop_n72500 = fn jloop_n72500, l_index ->
              if (l_index < l_size) do
                l_paymentType = JR.call(JR.get(this, :paymentGatewayVector), :jm_get, [l_index])
                l_hashMap = JR.call(l_paymentType, :jm_toHashMap, [])
                JR.call(l_hashMap, :jm_put, [JR.get(EntryData.jm_getInstance(), :DEFAULT), JR.call(JR.call(JR.call(PaymentTypeUtil.jm_getInstance(), :jm_getDefault, [l_storeName]), :jm_getBasicPaymentType, []), :jm_getName, [])])
                l_paymentGatewayNode = ModDomHelper.jm_createNodeWithValueNodes(p_document, JR.call(PaymentGatewayData.jstatic_NAME(), :jm_toString, []), l_hashMap)
                JR.call(l_paymentGatewaysNode, :jm_appendChild, [l_paymentGatewayNode])
                jloop_n72500.(jloop_n72500, JR.int32(l_index + 1))
              end
            end
            jloop_n72500.(jloop_n72500, 0))
            throw({:jreturn, l_paymentGatewaysNode})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :XSLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "toXmlNode", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_addDomNodeInterfaces(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_addDomNodeInterface, [this])
    end)
  end


  def jm_view(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(this, :jm_addDomNodeInterfaces, [])
            throw({:jreturn, JR.scall(HttpStoreComponentView, :jm_view, [this])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to view payment gateways"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "view()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


