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
# package views.admin.orderhistory

defmodule UserNameOrderHistoryView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HttpStoreComponentView
  def jinterfaces(), do: [ValidationComponentInterface, DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :request, nil)
    JR.put(this, :userName, nil)
    JR.put(this, :shipped, nil)
    JR.put(this, :partiallyShipped, nil)
    JR.put(this, :processing, nil)
    JR.put(this, :preprocessing, nil)
    JR.put(this, :cancelled, nil)
    JR.put(this, :ON, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        
        
        JR.rput(this, :ON, "on")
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
        UserNameOrderHistoryView.jinitfields(this)
        JR.rput(this, :request, JR.call(JR.call(this, :jm_getPageContext, []), :jm_getRequest, []))
        JR.rput(this, :userName, JR.call(JR.get(this, :request), :jm_getParameter, [UserData.jstatic_USERNAME()]))
        JR.rput(this, :preprocessing, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_PREPROCESSINGNAME()]))
        JR.rput(this, :shipped, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_SHIPPEDNAME()]))
        JR.rput(this, :partiallyShipped, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME()]))
        JR.rput(this, :processing, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_PROCESSINGNAME()]))
        JR.rput(this, :cancelled, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_CANCELLEDNAME()]))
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
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "view()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_node = JR.call(p_document, :jm_createElement, [OrderData.jstatic_ORDERS()])
            l_orderHistoryEntity = OrderHistoryEntity.jnew()
            l_orderReviewVector = JR.call(l_orderHistoryEntity, :jm_getOrders, [JR.get(this, :userName)])
            l_size = JR.call(l_orderReviewVector, :jm_size, [])
            (jloop_n78402 = fn jloop_n78402, l_index ->
              if (l_index < l_size) do
                l_orderHistory = JR.call(l_orderReviewVector, :jm_get, [l_index])
                l_orderHistoryNode = JR.call(l_orderHistory, :jm_toXmlNode, [p_document])
                l_orderNode = JR.call(p_document, :jm_createElement, [JR.call(l_orderHistory, :jm_getPaymentMethod, [])])
                JR.call(l_node, :jm_appendChild, [JR.call(l_orderHistory, :jm_toXmlNode, [p_document])])
                jloop_n78402.(jloop_n78402, JR.int32(l_index + 1))
              end
            end
            jloop_n78402.(jloop_n78402, 0))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Attempt to View a users order history", this, "view"])
            end
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, OrderHistoryData.jstatic_PREPROCESSINGNAME(), OrderHistoryData.jstatic_PREPROCESSING())])
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, OrderHistoryData.jstatic_PROCESSINGNAME(), OrderHistoryData.jstatic_PROCESSING())])
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, OrderHistoryData.jstatic_CANCELLEDNAME(), OrderHistoryData.jstatic_CANCELLED())])
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME(), OrderHistoryData.jstatic_PARTIALLYSHIPPED())])
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, OrderHistoryData.jstatic_SHIPPEDNAME(), OrderHistoryData.jstatic_SHIPPED())])
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, GLOBALS2.jstatic_VIEWNAME(), GLOBALS2.jstatic_VIEW())])
            throw({:jreturn, l_node})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :XSLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "toXmlNode", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Started", this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
        end
        if (JR.call(UserName.jm_getInstance(), :jm_isValid, [JR.get(this, :userName)]) == true) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_toValidationInfoDoc(this) do
    _ = this
    nil
  end


  def jm_toValidationInfoNode(this, p_document) do
    _ = this
    nil
  end


  def jm_validationInfo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :userName) == nil) do
            throw({:jreturn, "No User Name Specified<br />"})
        end
        if (JR.call(UserName.jm_getInstance(), :jm_isValid, [JR.get(this, :userName)]) == false) do
            throw({:jreturn, "Invalid User Name<br />"})
        end
        throw({:jreturn, "Unknown Error<br />"})
    end)
  end


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.scall(HttpStoreComponentView, :jm_getTransformInfoInterface, [this])
  end
end


