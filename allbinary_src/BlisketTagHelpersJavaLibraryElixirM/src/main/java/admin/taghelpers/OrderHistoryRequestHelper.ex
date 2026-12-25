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

defmodule OrderHistoryRequestHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TagHelper
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setOrderStatus), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :request, nil)
    JR.put(this, :id, nil)
    JR.put(this, :groupId, nil)
    JR.put(this, :status, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :abeClientInformation, ServiceClientInformationInterfaceFactory.jm_getInstance())
        
        
        
        
    nil
  end


  def jnew(p_hashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap, p_pageContext)
    this
  end

  def jinit(this, p_hashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      TagHelper.jinit(this)
      jinitfields(this)
        JR.rput(this, :request, JR.call(p_pageContext, :jm_getRequest, []))
        __MODULE__.jm_getFormData(this)
    end)
  end


  def jm_getFormData(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :id, JR.call(JR.get(this, :request), :jm_getParameter, [OrderData.jstatic_ID()]))
        JR.rput(this, :groupId, JR.call(JR.get(this, :request), :jm_getParameter, [ShippingMethodData.jstatic_GROUP()]))
        JR.rput(this, :status, JR.call(JR.get(this, :request), :jm_getParameter, [OrderHistoryData.jstatic_STATUS()]))
    end)
  end


  def jm_setOrderStatus(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (JR.call(JR.get(this, :groupId), :jm_compareTo, [JR.get(CommonPhoneStrings.jm_getInstance(), :ZERO)]) != 0) do
                if JR.call(OrderItemsEntityFactory.jm_getInstance(), :jm_isEverythingShipped, [JR.get(this, :id)]) do
                    JR.rput(this, :status, OrderHistoryData.jstatic_SHIPPED())
                else
                    JR.rput(this, :status, OrderHistoryData.jstatic_PARTIALLYSHIPPED())
                end
            end
            l_success = "Status successfully set to: " <> JR.str(JR.get(this, :status))
            JR.call(OrderHistoryEntityFactory.jm_getInstance(), :jm_setStatus, [JR.get(this, :id), JR.get(this, :status)])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Success", this, "setOrderStatus()"])
            end
            throw({:jreturn, l_success})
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
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_setOrderStatus(this, p_newStatus) when (is_binary(p_newStatus) or is_nil(p_newStatus)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :newStatus, p_newStatus)
        try do
            if (JR.lget(f, :newStatus) == nil) do
                JR.lset(f, :newStatus, JR.get(this, :status))
            end
            l_success = "Status successfully set to: " <> JR.str(JR.lget(f, :newStatus))
            JR.call(OrderHistoryEntityFactory.jm_getInstance(), :jm_setStatus, [JR.get(this, :id), JR.lget(f, :newStatus)])
            l_orderHistory = JR.call(OrderHistoryEntityFactory.jm_getInstance(), :jm_getOrder, [JR.get(this, :id)])
            JR.call(OrderStatusEmail.jnew(JR.get(this, :abeClientInformation), l_orderHistory), :jm_process, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Success", this, "setOrderStatus()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to view order table"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "setOrderStatus(newStatus)", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_setOrderStatus(this, a1), do: JR.scall(TagHelper, :jm_setOrderStatus, [this, a1])
end


