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

defmodule BasketRequestHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TagHelper
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :basicItemData, nil)
    JR.put(this, :weblisketSession, nil)
    JR.put(this, :storeFrontInterface, nil)
    JR.put(this, :propertiesHashMap, nil)
    JR.put(this, :pageContext, nil)
    JR.put(this, :request, nil)
    JR.put(this, :id, nil)
    JR.put(this, :num, nil)
    JR.put(this, :MAX, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :basicItemData, BasicItemData.jm_getInstance())
        
        
        
        
        
        
        
        JR.put(this, :MAX, 200)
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
        if (l_storeName != nil) do
            JR.rput(this, :storeFrontInterface, StoreFrontFactory.jm_getInstance(l_storeName))
        else
            JR.rput(this, :storeFrontInterface, StoreFront.jnew())
        end
        JR.rput(this, :weblisketSession, WeblisketSession.jnew(p_propertiesHashMap, p_pageContext))
        __MODULE__.jm_getFormData(this)
    end)
  end


  def jm_getFormData(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :id, JR.call(JR.get(this, :request), :jm_getParameter, [JR.get(JR.get(this, :basicItemData), :ID)]))
        JR.rput(this, :num, JR.call(JR.get(this, :request), :jm_getParameter, [BasketData.jstatic_ITEMTOTALINBASKET()]))
    end)
  end


  def jm_addItemToBasket(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if ((JR.get(this, :id) != nil) && (JR.get(this, :num) != nil)) do
                l_basket = JR.call(JR.call(JR.get(this, :weblisketSession), :jm_getOrder, []), :jm_getBasket, [])
                if (JR.call(JR.call(InventoryEntityFactory.jm_getInstance(), :jm_getInventoryEntityInstance, []), :jm_getItem, [JR.get(this, :id)]) == nil) do
                    throw({:jreturn, false})
                end
                JR.call(l_basket, :jm_addItem, [JR.get(this, :id), JR.get(this, :num)])
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Successfully added item to Basket", this, "addItemToBasket()"])
            end
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "addItemToBasket()", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_removeItemFromBasket(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (JR.get(this, :id) != nil) do
                l_basket = JR.call(JR.call(JR.get(this, :weblisketSession), :jm_getOrder, []), :jm_getBasket, [])
                JR.call(l_basket, :jm_removeItem, [JR.get(this, :id)])
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Successfully removed item from Basket", this, "removeItemFromBasket()"])
            end
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "removeItemFromBasket()", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_adjustBasket(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_basket = JR.call(JR.call(JR.get(this, :weblisketSession), :jm_getOrder, []), :jm_getBasket, [])
            if ((JR.get(this, :id) != nil) && (JR.get(this, :num) != nil)) do
                JR.call(l_basket, :jm_adjustItem, [JR.get(this, :id), JR.get(this, :num)])
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Successfull Adjusted Basket", this, "adjustBasket()"])
            end
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "adjustBasket()", JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


