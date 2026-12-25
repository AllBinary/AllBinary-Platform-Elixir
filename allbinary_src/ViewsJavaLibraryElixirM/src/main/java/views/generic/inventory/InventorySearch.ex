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
# package views.generic.inventory

defmodule InventorySearch do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [InventoryViewSearchInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getProduct), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :basicItemData, nil)
    JR.put(this, :searchRequest, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :basicItemData, BasicItemData.jm_getInstance())
        
    nil
  end


  def jnew(p_searchRequest) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_searchRequest)
    this
  end

  def jinit(this, p_searchRequest) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JObject.jinit(this)
        InventorySearch.jinitfields(this)
        JR.rput(this, :searchRequest, p_searchRequest)
    end)
  end


  def jm_searchSingleStaticPage(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_storeFront = JR.call(JR.get(this, :searchRequest), :jm_getStoreFront, [])
            l_searchParams = JR.call(JR.get(this, :searchRequest), :jm_getParams, [])
            l_columnValueHashMap = JR.call(l_searchParams, :jm_get, [])
            l_file = JR.call(StaticPagesEntity.jnew(), :jm_getFile, [JR.call(l_storeFront, :jm_getName, []), JR.call(Replace.jnew("-", JR.get(CommonSeps.jm_getInstance(), :SPACE)), :jm_all, [JR.call(l_columnValueHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :KEYWORDS)])])])
            if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_file]) do
                throw({:jreturn, nil})
            else
                l_stringBuffer = StringMaker.jnew()
                JR.call(l_stringBuffer, :jm_append, [JR.call(l_storeFront, :jm_getCurrentHostName, [])])
                JR.call(l_stringBuffer, :jm_append, [JR.call(l_storeFront, :jm_getCurrentHostNamePath, [])])
                JR.call(l_stringBuffer, :jm_append, [JR.call(l_storeFront, :jm_getStaticPath, [])])
                JR.call(l_stringBuffer, :jm_append, [l_file])
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(JR.get(this, :searchRequest), :jm_getParams, []), :jm_getEndPage, [])])
                JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP)])
                JR.call(l_stringBuffer, :jm_append, [JR.get(InputOutputTypeData.jm_getInstance(), :DEFAULT)])
                l_filePath = JR.call(Replace.jnew(JR.get(CommonSeps.jm_getInstance(), :SPACE), "%20"), :jm_all, [JR.call(l_stringBuffer, :jm_toString, [])])
                throw({:jreturn, l_filePath})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRODUCTSEARCHLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "searchSingleStaticPage", JR.lget(f, :e)])
            end
            throw({:jexception, JR.exception("Exception", "Failed retrieve Single Product Page Static")})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_searchSingleDynamicPage(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_str = JR.call(this, :jm_search, [])
            throw({:jreturn, JR.aget(l_str, JR.call(JR.call(JR.call(JR.get(this, :searchRequest), :jm_getParams, []), :jm_getStartPageInt, []), :jm_intValue, []))})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRODUCTSEARCHLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "searchSingleDynamicPage", JR.lget(f, :e)])
            end
            throw({:jexception, JR.exception("Exception", "Failed retrieve Single Product Page Dynamically")})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_search(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_abeClientInformation = ServiceClientInformationInterfaceFactory.jm_getInstance()
        l_inventorySearchUtil = InventorySearchUtil.jm_getInstance()
        l_vector = JR.call(l_inventorySearchUtil, :jm_getBasicItemIdColumn, [JR.get(this, :searchRequest)])
        throw({:jreturn, JR.call(l_inventorySearchUtil, :jm_search, [l_abeClientInformation, JR.get(this, :searchRequest), l_vector])})
    end)
  end


  def jm_getProduct(this, p_product) when (is_binary(p_product) or is_nil(p_product)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_abeClientInformation = ServiceClientInformationInterfaceFactory.jm_getInstance()
        throw({:jreturn, JR.call(InventorySearchProductUtil.jm_getInstance(), :jm_getProduct, [l_abeClientInformation, JR.get(this, :searchRequest), p_product])})
    end)
  end
end


