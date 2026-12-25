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
# package org.allbinary.logic.control.search

defmodule SearchParams do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setOrder), do: String
  def jparam_type(:jm_setSortBy), do: String
  def jparam_type(:jm_setLength), do: String
  def jparam_type(:jm_setStartPage), do: String
  def jparam_type(:jm_setEndPage), do: String
  def jparam_type(:jm_getParamsNode), do: Document
  def jparam_type(:jm_getFieldsNode), do: Document
  def jparam_type(:jm_getOrderNode), do: Document
  def jparam_type(:jm_getSortByNode), do: Document
  def jparam_type(:jm_getLengthNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :columnsAndSearchValues, nil)
    JR.put(this, :order, nil)
    JR.put(this, :sortBy, nil)
    JR.put(this, :listLength, nil)
    JR.put(this, :startPage, nil)
    JR.put(this, :endPage, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
    nil
  end


  def jnew(p_request) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_request)
    this
  end

  def jinit(this, p_request) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :columnsAndSearchValues, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
        JR.call(this, :jm_setLength, [JR.call(p_request, :jm_getParameter, [SearchData.jstatic_LENGTH()])])
        JR.call(this, :jm_setOrder, [JR.call(p_request, :jm_getParameter, [SearchData.jstatic_ORDER()])])
        l_page = JR.call(p_request, :jm_getParameter, [SearchData.jstatic_PAGE()])
        JR.call(this, :jm_setStartPage, [l_page])
        JR.call(this, :jm_setEndPage, [l_page])
        JR.call(this, :jm_setSortBy, [JR.call(p_request, :jm_getParameter, [SearchData.jstatic_SORTBY()])])
        JR.lset(f, :index, 0)
        JR.lset(f, :columnName, JR.call(p_request, :jm_getParameter, [JR.str(SearchData.jstatic_COLUMNNAME()) <> "[0]"]))
        JR.lset(f, :columnValue, JR.call(p_request, :jm_getParameter, [JR.str(SearchData.jstatic_COLUMNVALUE()) <> "[0]"]))
        JR.jwhile(fn -> (JR.lget(f, :columnName) != nil) end, fn ->
            JR.call(this, :jm_add, [JR.lget(f, :columnName), JR.lget(f, :columnValue)])
            JR.lpostinc(f, :index, 1, :int32)
            JR.lset(f, :columnName, JR.call(p_request, :jm_getParameter, [JR.str(SearchData.jstatic_COLUMNNAME()) <> "[" <> JR.str(JR.lget(f, :index)) <> "]"]))
            JR.lset(f, :columnValue, JR.call(p_request, :jm_getParameter, [JR.str(SearchData.jstatic_COLUMNVALUE()) <> "[" <> JR.str(JR.lget(f, :index)) <> "]"]))
        end)
    end)
  end


  def jm_add(this, p_column, p_value) when (is_binary(p_column) or is_nil(p_column)) and (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :columnsAndSearchValues), :jm_put, [p_column, p_value])
    end)
  end


  def jm_setOrder(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :order, p_value)
    end)
  end


  def jm_setSortBy(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :sortBy, p_value)
    end)
  end


  def jm_setLength(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :listLength, p_value)
    end)
  end


  def jm_setStartPage(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :startPage, p_value)
    end)
  end


  def jm_setEndPage(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :endPage, p_value)
    end)
  end


  def jm_get(this) do
    _ = this
    JR.get(this, :columnsAndSearchValues)
  end


  def jm_getOrder(this) do
    _ = this
    JR.get(this, :order)
  end


  def jm_getSortBy(this) do
    _ = this
    JR.get(this, :sortBy)
  end


  def jm_getLength(this) do
    _ = this
    JR.get(this, :listLength)
  end


  def jm_getLengthInt(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :listLength) != nil) do
            throw({:jreturn, JR.get(this, :listLength)})
        else
            throw({:jreturn, 0})
        end
    end)
  end


  def jm_getStartPage(this) do
    _ = this
    JR.get(this, :startPage)
  end


  def jm_getEndPage(this) do
    _ = this
    JR.get(this, :endPage)
  end


  def jm_getStartPageInt(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :startPage) != nil) do
            throw({:jreturn, JR.get(this, :startPage)})
        else
            throw({:jreturn, 0})
        end
    end)
  end


  def jm_getEndPageInt(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :endPage) != nil) do
            throw({:jreturn, JR.get(this, :endPage)})
        else
            throw({:jreturn, 0})
        end
    end)
  end


  def jm_getParamsNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_paramsNode = ModDomHelper.jm_createNameValueNodes(p_document, SearchData.jstatic_PARAMS(), SearchData.jstatic_PARAMS())
        JR.call(l_paramsNode, :jm_appendChild, [__MODULE__.jm_getFieldsNode(this, p_document)])
        JR.call(l_paramsNode, :jm_appendChild, [__MODULE__.jm_getOrderNode(this, p_document)])
        JR.call(l_paramsNode, :jm_appendChild, [__MODULE__.jm_getSortByNode(this, p_document)])
        JR.call(l_paramsNode, :jm_appendChild, [__MODULE__.jm_getLengthNode(this, p_document)])
        throw({:jreturn, l_paramsNode})
    end)
  end


  def jm_getFieldsNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fieldsNode = ModDomHelper.jm_createNameValueNodes(p_document, SearchData.jstatic_FIELDS(), JR.call(JR.call(JR.get(this, :columnsAndSearchValues), :jm_size, []), :jm_toString, []))
        l_set = JR.call(JR.get(this, :columnsAndSearchValues), :jm_keySet, [])
        l_searchValueArray = JR.call(l_set, :jm_toArray, [])
        l_size = JR.alength(l_searchValueArray)
        (jloop_n72220 = fn jloop_n72220, l_index ->
          if (l_index < l_size) do
            l_key = JR.aget(l_searchValueArray, l_index)
            l_searchValue = JR.call(JR.get(this, :columnsAndSearchValues), :jm_get, [l_key])
            JR.call(l_fieldsNode, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, SearchData.jstatic_FIELD(), l_key, ToDomHelper.jm_convertNull(l_searchValue))])
            jloop_n72220.(jloop_n72220, JR.int32(l_index + 1))
          end
        end
        jloop_n72220.(jloop_n72220, 0))
        throw({:jreturn, l_fieldsNode})
    end)
  end


  def jm_getOrderNode(this, p_document) do
    _ = this
    ModDomHelper.jm_createNameValueNodes(p_document, SearchData.jstatic_ORDER(), ToDomHelper.jm_convertNull(JR.call(this, :jm_getOrder, [])))
  end


  def jm_getSortByNode(this, p_document) do
    _ = this
    ModDomHelper.jm_createNameValueNodes(p_document, SearchData.jstatic_SORTBY(), ToDomHelper.jm_convertNull(JR.call(this, :jm_getSortBy, [])))
  end


  def jm_getLengthNode(this, p_document) do
    _ = this
    ModDomHelper.jm_createNameValueNodes(p_document, SearchData.jstatic_LENGTH(), ToDomHelper.jm_convertNull(JR.call(this, :jm_getLength, [])))
  end
end


