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

defmodule ShippingHelper do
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
    JR.put(this, :shippingType, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        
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
        JR.rput(this, :pageContext, p_pageContext)
        JR.rput(this, :request, JR.call(p_pageContext, :jm_getRequest, []))
        l_storeName = JR.call(p_hashMap, :jm_get, [JR.get(StoreFrontData.jm_getInstance(), :NAME)])
        if (l_storeName != nil) do
            JR.rput(this, :storeFrontInterface, StoreFrontFactory.jm_getInstance(l_storeName))
        end
        JR.rput(this, :weblisketSession, WeblisketSession.jnew(p_hashMap, p_pageContext))
        __MODULE__.jm_getFormData(this)
    end)
  end


  def jm_getFormData(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :shippingType, JR.call(JR.get(this, :request), :jm_getParameter, [ShippingMethodData.jstatic_NAME()]))
    end)
  end


  def jm_setShippingType(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_success = "Successfully Set Shipping Type"
            l_order = JR.call(JR.get(this, :weblisketSession), :jm_getOrder, [])
            JR.call(l_order, :jm_setShippingMethod, [JR.get(this, :shippingType)])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [l_success, this, "setShippingType()"])
            end
            throw({:jreturn, l_success})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to view Shipping Type"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "setShippingType()", JR.lget(f, :e)])
            end
            throw({:jreturn, l_error})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


