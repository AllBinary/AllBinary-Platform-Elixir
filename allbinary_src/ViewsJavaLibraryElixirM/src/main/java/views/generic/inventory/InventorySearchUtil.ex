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

defmodule InventorySearchUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getBasicItemIdColumn), do: SearchRequest
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(InventorySearchUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :commonPhoneStrings, nil)
    JR.put(this, :basicItemData, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :commonPhoneStrings, CommonPhoneStrings.jm_getInstance())
        JR.rput(this, :basicItemData, BasicItemData.jm_getInstance())
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    InventorySearchUtil.jstatic_instance()
  end


  def jm_getBasicItemIdColumn(this, p_searchRequest) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_inventoryEntityInterface = JR.call(InventoryEntityFactory.jm_getInstance(), :jm_getInventoryEntityInstance, [])
        l_storeFrontInterface = JR.call(p_searchRequest, :jm_getStoreFront, [])
        l_inventorySearchUtil = InventoryColumnUtil.jm_getInstance()
        l_column = JR.call(l_inventorySearchUtil, :jm_getColumnWhereLike, [l_inventoryEntityInterface, JR.call(l_storeFrontInterface, :jm_getCategoryPath, []), JR.get(JR.get(this, :basicItemData), :ID)])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRODUCTSEARCHLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Number Of Items Found: " <> JR.str(JR.call(l_column, :jm_size, [])), this, "search"])
        end
        l_subStoreVector = JR.call(l_storeFrontInterface, :jm_getSubStores, [])
        l_size = JR.call(l_subStoreVector, :jm_size, [])
        (jloop_n79310 = fn jloop_n79310, l_index ->
          if (l_index < l_size) do
            l_subStore = JR.call(l_subStoreVector, :jm_get, [l_index])
            l_substoreIdColumn = JR.call(l_inventorySearchUtil, :jm_getColumnWhereLike, [l_inventoryEntityInterface, l_subStore, JR.get(JR.get(this, :basicItemData), :ID)])
            JR.call(l_column, :jm_addAllList, [l_substoreIdColumn])
            jloop_n79310.(jloop_n79310, JR.int32(l_index + 1))
          end
        end
        jloop_n79310.(jloop_n79310, 0))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRODUCTSEARCHLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Number Of Items Found Including SubStores: " <> JR.str(JR.call(l_column, :jm_size, [])), this, "search"])
        end
        throw({:jreturn, l_column})
    end)
  end


  def jm_getNoResults(this, p_viewDocumentInterface, p_inventoryNode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_inventoryNode, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(JR.call(p_viewDocumentInterface, :jm_getDoc, []), SearchData.jstatic_TOTAL_NUMBER_PAGES(), JR.get(JR.get(this, :commonPhoneStrings), :ZERO))])
        JR.call(p_inventoryNode, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(JR.call(p_viewDocumentInterface, :jm_getDoc, []), SearchData.jstatic_TOTAL_NUMBER_ITEMS(), JR.get(JR.get(this, :commonPhoneStrings), :ZERO))])
        l_success = XmlDocumentHelper.jm_toString(JR.call(p_viewDocumentInterface, :jm_getDoc, []))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRODUCTSEARCHLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["No Results Xml: " <> JR.str(l_success), this, "search"])
        end
        throw({:jreturn, l_success})
    end)
  end


  def jm_search(this, p_abeClientInformation, p_searchRequest, p_column) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_inventoryEntityInterface = JR.call(InventoryEntityFactory.jm_getInstance(), :jm_getInventoryEntityInstance, [])
            l_searchParams = JR.call(p_searchRequest, :jm_getParams, [])
            l_startPage = JR.call(JR.call(l_searchParams, :jm_getStartPageInt, []), :jm_intValue, [])
            JR.lset(f, :endPage, JR.call(JR.call(l_searchParams, :jm_getEndPageInt, []), :jm_intValue, []))
            JR.lset(f, :pageLength, JR.call(JR.call(l_searchParams, :jm_getLengthInt, []), :jm_intValue, []))
            JR.lset(f, :savedPagesInRange, 0)
            l_columnValueHashMap = JR.call(l_searchParams, :jm_get, [])
            JR.lset(f, :keyword, JR.call(Replace.jnew("-", JR.get(CommonSeps.jm_getInstance(), :SPACE)), :jm_all, [JR.call(l_columnValueHashMap, :jm_get, [JR.get(JR.get(this, :basicItemData), :KEYWORDS)])]))
            if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.lget(f, :keyword)]) do
                throw({:jreturn, nil})
            end
            l_stringBuffer = StringMaker.jnew()
            if (l_startPage >= 0) do
                if (JR.lget(f, :pageLength) == 0) do
                    JR.lset(f, :pageLength, SearchData.jstatic_DEFAULT_PAGE_LENGTH())
                end
                l_MAXPAGES = 100
                l_productListingPages = JR.anew(l_MAXPAGES, nil)
                l_documents = JR.anew(l_MAXPAGES, nil)
                l_inventoryNodes = JR.anew(l_MAXPAGES, nil)
                JR.lset(f, :keyword, String.upcase(JR.lget(f, :keyword)))
                JR.lset(f, :lastPage, -1)
                JR.lset(f, :numberOfResultsOnCurrentPage, 0)
                JR.lset(f, :numberOfResults, 0)
                JR.lset(f, :viewDocumentInterface, TransformStoreDocumentFactory.jm_getInstance(p_searchRequest))
                JR.lset(f, :inventoryNode, JR.call(JR.call(JR.lget(f, :viewDocumentInterface), :jm_getDoc, []), :jm_createElement, [InventoryData.jstatic_INVENTORY()]))
                JR.call(JR.call(JR.lget(f, :viewDocumentInterface), :jm_getBaseNode, []), :jm_appendChild, [JR.lget(f, :inventoryNode)])
                JR.call(JR.lget(f, :inventoryNode), :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(JR.call(JR.lget(f, :viewDocumentInterface), :jm_getDoc, []), SearchData.jstatic_PAGE(), JR.call(l_startPage, :jm_toString, []))])
                if (JR.call(p_searchRequest, :jm_getFileBaseName, []) != nil) do
                    JR.call(JR.lget(f, :inventoryNode), :jm_appendChild, [JR.call(p_searchRequest, :jm_getFileBaseNameNode, [JR.call(JR.lget(f, :viewDocumentInterface), :jm_getDoc, [])])])
                end
                JR.lset(f, :currentPage, -1)
                l_size = JR.call(p_column, :jm_size, [])
                JR.lset(f, :index, 0)
                JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
                    l_product = JR.new_string(JR.call(p_column, :jm_get, [JR.lget(f, :index)]))
                    l_itemInterface = JR.call(l_inventoryEntityInterface, :jm_getItem, [l_product])
                    JR.lset(f, :keywords, JR.call(l_itemInterface, :jm_getKeywords, []))
                    JR.lset(f, :keywords, String.upcase(JR.lget(f, :keywords)))
                    if (JR.index_of(JR.lget(f, :keywords), JR.lget(f, :keyword)) != -1) do
                        if ((JR.int32(JR.lget(f, :currentPage) + 1) >= l_startPage) && (JR.int32(JR.lget(f, :currentPage) + 1) <= JR.lget(f, :endPage))) do
                            l_itemNode = JR.call(BasicItemView.jnew(l_itemInterface, BasicArrayListD.jnew()), :jm_toXmlNode, [JR.call(JR.lget(f, :viewDocumentInterface), :jm_getDoc, [])])
                            JR.call(l_itemNode, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(JR.call(JR.lget(f, :viewDocumentInterface), :jm_getDoc, []), BasketData.jstatic_ITEMTOTALINBASKET(), JR.get(JR.get(this, :commonPhoneStrings), :ONE))])
                            JR.call(JR.lget(f, :inventoryNode), :jm_appendChild, [JR.call(l_itemNode, :jm_cloneNode, [true])])
                        end
                        JR.lset(f, :currentPage, JR.int32((JR.idiv((JR.int32(JR.lget(f, :numberOfResults) + 1)), JR.lget(f, :pageLength))) - 1))
                        JR.lpostinc(f, :numberOfResultsOnCurrentPage, 1, :int32)
                        if (JR.lget(f, :lastPage) < JR.lget(f, :currentPage)) do
                            if ((JR.lget(f, :currentPage) >= l_startPage) && (JR.lget(f, :currentPage) <= JR.lget(f, :endPage))) do
                                JR.call(JR.lget(f, :inventoryNode), :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(JR.call(JR.lget(f, :viewDocumentInterface), :jm_getDoc, []), SearchData.jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE(), JR.call(JR.lget(f, :numberOfResultsOnCurrentPage), :jm_toString, []))])
                                JR.aset(l_documents, JR.lget(f, :currentPage), JR.call(JR.lget(f, :viewDocumentInterface), :jm_getDoc, []))
                                JR.aset(l_inventoryNodes, JR.lget(f, :currentPage), JR.lget(f, :inventoryNode))
                                JR.lpostinc(f, :savedPagesInRange, 1, :int32)
                                JR.lset(f, :viewDocumentInterface, TransformStoreDocumentFactory.jm_getInstance(p_searchRequest))
                                JR.lset(f, :inventoryNode, JR.call(JR.call(JR.lget(f, :viewDocumentInterface), :jm_getDoc, []), :jm_createElement, [InventoryData.jstatic_INVENTORY()]))
                                JR.call(JR.call(JR.lget(f, :viewDocumentInterface), :jm_getBaseNode, []), :jm_appendChild, [JR.lget(f, :inventoryNode)])
                                JR.call(JR.lget(f, :inventoryNode), :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(JR.call(JR.lget(f, :viewDocumentInterface), :jm_getDoc, []), SearchData.jstatic_PAGE(), JR.call(JR.int32(JR.lget(f, :currentPage) + 1), :jm_toString, []))])
                                if (JR.call(p_searchRequest, :jm_getFileBaseName, []) != nil) do
                                    JR.call(JR.lget(f, :inventoryNode), :jm_appendChild, [JR.call(p_searchRequest, :jm_getFileBaseNameNode, [JR.call(JR.lget(f, :viewDocumentInterface), :jm_getDoc, [])])])
                                end
                            end
                            JR.lset(f, :lastPage, JR.lget(f, :currentPage))
                            JR.lset(f, :numberOfResultsOnCurrentPage, 0)
                        end
                        JR.lpostinc(f, :numberOfResults, 1, :int32)
                        if (JR.lget(f, :lastPage) >= JR.int32(l_MAXPAGES - 1)) do
                            throw(:jbreak)
                        end
                    end
                end)
                if ((JR.lget(f, :numberOfResultsOnCurrentPage) > 0) && (((JR.int32(JR.lget(f, :currentPage) + 1) >= l_startPage) && (JR.int32(JR.lget(f, :currentPage) + 1) <= JR.lget(f, :endPage))))) do
                    JR.call(JR.lget(f, :inventoryNode), :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(JR.call(JR.lget(f, :viewDocumentInterface), :jm_getDoc, []), SearchData.jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE(), JR.call(JR.int32(JR.lget(f, :numberOfResultsOnCurrentPage) - 1), :jm_toString, []))])
                    JR.aset(l_documents, JR.int32(JR.lget(f, :lastPage) + 1), JR.call(JR.lget(f, :viewDocumentInterface), :jm_getDoc, []))
                    JR.aset(l_inventoryNodes, JR.int32(JR.lget(f, :lastPage) + 1), JR.lget(f, :inventoryNode))
                    JR.lpostinc(f, :savedPagesInRange, 1, :int32)
                end
                if (JR.lget(f, :numberOfResultsOnCurrentPage) > 0) do
                    JR.lpostinc(f, :lastPage, 1, :int32)
                end
                if (JR.lget(f, :endPage) > JR.int32(l_MAXPAGES - 1)) do
                    JR.lset(f, :endPage, JR.int32(l_MAXPAGES - 1))
                end
                (jloop_n83603 = fn jloop_n83603, l_index ->
                  if (l_index <= JR.lget(f, :endPage)) do
                    if (l_index <= JR.lget(f, :lastPage)) do
                        l_tempDocument = JR.aget(l_documents, l_index)
                        JR.call(JR.aget(l_inventoryNodes, l_index), :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(l_tempDocument, SearchData.jstatic_TOTAL_NUMBER_PAGES(), JR.call(JR.int32(JR.lget(f, :lastPage) + 1), :jm_toString, []))])
                        JR.call(JR.aget(l_inventoryNodes, l_index), :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(l_tempDocument, SearchData.jstatic_TOTAL_NUMBER_ITEMS(), JR.call(JR.lget(f, :numberOfResults), :jm_toString, []))])
                        (jloop_n83918 = fn jloop_n83918, l_pageIndex ->
                          if (l_pageIndex <= JR.lget(f, :lastPage)) do
                            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                            JR.call(l_stringBuffer, :jm_append, [JR.call(p_searchRequest, :jm_getFileBaseName, [])])
                            if (JR.call(l_stringBuffer, :jm_length, []) > 0) do
                                if (l_pageIndex != 0) do
                                    JR.call(l_stringBuffer, :jm_append, [JR.str(l_pageIndex)])
                                end
                                JR.call(JR.aget(l_inventoryNodes, l_index), :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(l_tempDocument, SearchData.jstatic_PAGE_INFO(), JR.str(l_pageIndex), JR.call(l_stringBuffer, :jm_toString, []))])
                            else
                                JR.call(JR.aget(l_inventoryNodes, l_index), :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(l_tempDocument, SearchData.jstatic_PAGE_INFO(), JR.str(l_pageIndex), SearchData.jstatic_SEARCH())])
                            end
                            jloop_n83918.(jloop_n83918, JR.int32(l_pageIndex + 1))
                          end
                        end
                        jloop_n83918.(jloop_n83918, 0))
                        l_success = XmlDocumentHelper.jm_toString(l_tempDocument)
                        JR.aset(l_productListingPages, l_index, JR.call(StoreTransformer.jnew(p_abeClientInformation, TransformInfoHttpSearch.jnew(p_searchRequest)), :jm_translate, [l_success]))
                    end
                    jloop_n83603.(jloop_n83603, JR.int32(l_index + 1))
                  end
                end
                jloop_n83603.(jloop_n83603, l_startPage))
                if (JR.lget(f, :savedPagesInRange) == 0) do
                    l_result = __MODULE__.jm_getNoResults(this, JR.lget(f, :viewDocumentInterface), JR.lget(f, :inventoryNode))
                    JR.aset(l_productListingPages, 0, JR.call(StoreTransformer.jnew(p_abeClientInformation, TransformInfoHttpSearch.jnew(p_searchRequest)), :jm_translate, [l_result]))
                end
                throw({:jreturn, l_productListingPages})
            else
                throw({:jreturn, nil})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRODUCTSEARCHLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "search", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


