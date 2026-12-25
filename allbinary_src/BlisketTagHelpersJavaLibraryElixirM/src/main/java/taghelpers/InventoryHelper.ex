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

defmodule InventoryHelper do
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
    JR.put(this, :response, nil)
    JR.put(this, :request, nil)
    JR.put(this, :streetAddress, nil)
    JR.put(this, :id, nil)
    JR.put(this, :searchRequest, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :basicItemData, BasicItemData.jm_getInstance())
        
        
        
        
        
        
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
        JR.rput(this, :response, JR.call(p_pageContext, :jm_getResponse, []))
        JR.rput(this, :request, JR.call(p_pageContext, :jm_getRequest, []))
        l_storeName = JR.call(p_propertiesHashMap, :jm_get, [JR.get(StoreFrontData.jm_getInstance(), :NAME)])
        l_xslFile = JR.call(p_propertiesHashMap, :jm_get, [JR.get(TransformInfoData.jm_getInstance(), :TEMPLATEFILENAME)])
        if (l_storeName != nil) do
            l_storeFrontInterface = StoreFrontFactory.jm_getInstance(l_storeName)
            l_contentType = JR.call(AcceptableResponseGenerator.jm_getInstance(), :jm_get, [JR.get(this, :request)])
            l_searchParams = SearchParams.jnew(JR.get(this, :request))
            JR.rput(this, :searchRequest, SearchRequest.jnew(l_storeFrontInterface, l_searchParams, l_xslFile, l_contentType, p_propertiesHashMap, p_pageContext))
        end
        __MODULE__.jm_getFormData(this)
    end)
  end


  def jm_getFormData(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :id, JR.call(JR.get(this, :request), :jm_getParameter, [JR.get(JR.get(this, :basicItemData), :ID)]))
    end)
  end


  def jm_viewSummary(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_inventoryViewSearchInterface = InventoryViewFactory.jm_getInstance(JR.get(this, :searchRequest))
            l_result = JR.call(l_inventoryViewSearchInterface, :jm_getProduct, [JR.get(this, :id)])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Successfull Inventory View Summary", this, "viewSummary()"])
            end
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to View Summary"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "viewSummary()", JR.lget(f, :e)])
            end
            throw({:jreturn, JR.str(l_error) <> "<br>" <> "Exception: " <> JR.str(JR.lget(f, :e)) <> "<br>"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_search(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringUtil = StringUtil.jm_getInstance()
            l_keywords = JR.call(JR.call(JR.call(JR.get(this, :searchRequest), :jm_getParams, []), :jm_get, []), :jm_get, [JR.get(JR.get(this, :basicItemData), :KEYWORDS)])
            if ((l_keywords == nil) || (JR.call(l_keywords, :jm_compareTo, [JR.get(l_stringUtil, :EMPTY_STRING)]) == 0)) do
                throw({:jreturn, "Please enter a keyword in the search field above the Search button."})
            end
            l_inventoryViewSearchInterface = InventoryViewFactory.jm_getInstance(JR.get(this, :searchRequest))
            l_result = JR.call(l_inventoryViewSearchInterface, :jm_searchSingleDynamicPage, [])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGS)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Successful Inventory Dynamic Search", this, "searchSingleDynamicPage()"])
            end
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_error = "Failed to search Inventory by keyword"
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "searchSingleDynamicPage()", JR.lget(f, :e)])
            end
            throw({:jreturn, JR.str(l_error) <> "<br>" <> "Exception: " <> JR.str(JR.lget(f, :e)) <> "<br>"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


