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
# package taghelpers

defmodule OrderHistoryHelper do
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
    JR.put(this, :streetAddress, nil)
    JR.put(this, :id, nil)
    JR.put(this, :groupId, nil)
    JR.put(this, :status, nil)
    JR.put(this, :newStatus, nil)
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
        JR.rput(this, :newStatus, JR.call(p_propertiesHashMap, :jm_get, [OrderHistoryData.jstatic_STATUS()]))
        if (l_storeName != nil) do
            JR.rput(this, :storeFrontInterface, StoreFrontFactory.jm_getInstance(l_storeName))
        end
        __MODULE__.jm_getFormData(this)
    end)
  end


  def jm_getFormData(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :id, JR.call(JR.get(this, :request), :jm_getParameter, [OrderData.jstatic_ID()]))
        JR.rput(this, :groupId, JR.call(JR.get(this, :request), :jm_getParameter, [ShippingMethodData.jstatic_GROUP()]))
        if (JR.get(this, :newStatus) == nil) do
            JR.rput(this, :newStatus, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_STATUS()]))
        end
    end)
  end


  def jm_setOrderStatus(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = "Status successfully set to: " <> JR.str(JR.get(this, :status))
            l_orderReviewInterface = OrderHistoryFactory.jm_getInstance(JR.get(this, :id))
            l_status = JR.call(l_orderReviewInterface, :jm_getStatus, [])
            if (JR.call(l_status, :jm_compareTo, [OrderHistoryData.jstatic_CANCELLED()]) == 0) do
                throw({:jreturn, "Order " <> JR.str(JR.get(this, :id)) <> " Already Cancelled<br/>"})
            else
                if (JR.call(l_status, :jm_compareTo, [OrderHistoryData.jstatic_SHIPPED()]) == 0) do
                throw({:jreturn, "Order " <> JR.str(JR.get(this, :id)) <> " Already Shipped. You can't cancel a shipped order.<br/>"})
            else
                if (JR.call(l_status, :jm_compareTo, [OrderHistoryData.jstatic_PREPROCESSING()]) == 0) do
                throw({:jreturn, "Order " <> JR.str(JR.get(this, :id)) <> " has been cancelled.<br/>"})
            else
                if (JR.call(l_status, :jm_compareTo, [OrderHistoryData.jstatic_PARTIALLYSHIPPED()]) == 0) do
                throw({:jreturn, "Order " <> JR.str(JR.get(this, :id)) <> " Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>"})
            else
                if (JR.call(l_status, :jm_compareTo, [OrderHistoryData.jstatic_PROCESSING()]) == 0) do
                l_orderHistoryEntityInterface = OrderHistoryEntityFactory.jm_getInstance()
                JR.call(l_orderHistoryEntityInterface, :jm_setStatus, [JR.get(this, :id), JR.get(this, :newStatus)])
                throw({:jreturn, "Order " <> JR.str(JR.get(this, :id)) <> " has been cancelled.<br/>"})
            end
            end
            end
            end
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "setOrderStatus()"])
            end
            throw({:jreturn, "Error Setting Order Status"})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to set order status"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "setOrderStatus()", JR.lget(f, :e)])
            end
            throw({:jreturn, JR.str(l_error) <> "<br/>" <> "Exception: " <> JR.str(JR.lget(f, :e)) <> "<br/>"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


