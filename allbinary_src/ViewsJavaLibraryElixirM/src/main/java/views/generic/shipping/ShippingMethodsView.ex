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
# package views.generic.shipping

defmodule ShippingMethodsView do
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
    JR.put(this, :shippingMethods, nil)
    JR.put(this, :storeFrontInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
    nil
  end


  def jnew(p_transformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface)
    this
  end

  def jinit(this, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HttpStoreComponentView.jinit(this, p_transformInfoInterface)
        ShippingMethodsView.jinitfields(this)
        JR.rput(this, :storeFrontInterface, StoreFrontFactory.jm_getInstance(JR.call(JR.call(this, :jm_getTransformInfoInterface, []), :jm_getStoreName, [])))
        JR.rput(this, :shippingMethods, ShippingMethods.jnew(JR.get(this, :abeClientInformation), JR.get(this, :storeFrontInterface)))
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_shippingMethodsNode = JR.call(p_document, :jm_createElement, [ShippingMethodsData.jstatic_SHIPPINGMETHODSORDERSUMMARIES()])
            l_order = JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getOrder, [])
            l_basket = JR.call(JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getOrder, []), :jm_getBasket, [])
            l_shippingAddressesEntityInterface = JR.call(ShippingAddressesEntityFactory.jm_getInstance(), :jm_getInstance, [JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getUserName, [])])
            l_streetAddress = JR.call(l_shippingAddressesEntityInterface, :jm_getDefault, [])
            l_shippingVector = JR.call(JR.get(this, :shippingMethods), :jm_get, [])
            l_size = JR.call(l_shippingVector, :jm_size, [])
            (jloop_n74944 = fn jloop_n74944, l_index ->
              if (l_index < l_size) do
                l_shippingMethodNode = JR.call(p_document, :jm_createElement, [ShippingMethodsData.jstatic_SHIPPINGMETHODORDERSUMMARY()])
                l_shipping = JR.call(l_shippingVector, :jm_get, [l_index])
                l_shippingView = l_shipping
                JR.call(l_shippingMethodNode, :jm_appendChild, [JR.call(l_shippingView, :jm_toXmlNode, [p_document])])
                l_shippingCost = JR.call(l_shipping, :jm_getCost, [l_order])
                l_subTotal = JR.call(l_basket, :jm_getSubTotal, [])
                l_taxRate = JR.call(JR.call(TaxFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :abeClientInformation), JR.get(this, :storeFrontInterface)]), :jm_getTaxRate, [l_streetAddress, JR.get(this, :storeFrontInterface)])
                l_tax = Money.jnew()
                l_total = Money.jnew()
                JR.call(l_total, :jm_add, [JR.call(l_shippingCost, :jm_toString, [])])
                JR.call(l_total, :jm_add, [JR.call(l_subTotal, :jm_toString, [])])
                JR.call(l_tax, :jm_add, [JR.call(l_total, :jm_toString, [])])
                JR.call(l_tax, :jm_multiply, [l_taxRate])
                JR.call(l_total, :jm_add, [JR.call(l_tax, :jm_toString, [])])
                JR.call(l_shippingMethodNode, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, ShippingMethodsData.jstatic_SHIPPINGCOST(), JR.call(l_shippingCost, :jm_toString, []))])
                JR.call(l_shippingMethodNode, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, ShippingMethodsData.jstatic_TAXRATE(), JR.call(l_taxRate, :jm_toString, []))])
                JR.call(l_shippingMethodNode, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, ShippingMethodsData.jstatic_SUBTOTAL(), JR.call(l_subTotal, :jm_toString, []))])
                JR.call(l_shippingMethodNode, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, ShippingMethodsData.jstatic_TAX(), JR.call(l_tax, :jm_toString, []))])
                JR.call(l_shippingMethodNode, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, ShippingMethodsData.jstatic_TOTAL(), JR.call(l_total, :jm_toString, []))])
                JR.call(l_shippingMethodNode, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, JR.get(EntryData.jm_getInstance(), :DEFAULT), JR.call(JR.call(JR.get(this, :shippingMethods), :jm_getDefault, []), :jm_getName, []))])
                JR.call(l_shippingMethodsNode, :jm_appendChild, [l_shippingMethodNode])
                jloop_n74944.(jloop_n74944, JR.int32(l_index + 1))
              end
            end
            jloop_n74944.(jloop_n74944, 0))
            throw({:jreturn, l_shippingMethodsNode})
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
            l_error = "Failed to view ShippingMethods"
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


