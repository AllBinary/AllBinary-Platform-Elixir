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

defmodule SearchData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_TOTAL_NUMBER_PAGES(), do: "SEARCHDATA_TOTALNUMBEROFPAGES"
  def jstatic_set_TOTAL_NUMBER_PAGES(value), do: JR.static_put(__MODULE__, :TOTAL_NUMBER_PAGES, value)
def jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE(), do: "SEARCHDATA_TOTALNUMBEROFITEMSONTHISPAGE"
  def jstatic_set_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE(value), do: JR.static_put(__MODULE__, :TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, value)
def jstatic_TOTAL_NUMBER_ITEMS(), do: "SEARCHDATA_TOTALNUMBEROFITEMS"
  def jstatic_set_TOTAL_NUMBER_ITEMS(value), do: JR.static_put(__MODULE__, :TOTAL_NUMBER_ITEMS, value)
def jstatic_DEFAULT_PAGE_LENGTH(), do: 10
  def jstatic_set_DEFAULT_PAGE_LENGTH(value), do: JR.static_put(__MODULE__, :DEFAULT_PAGE_LENGTH, value)
def jstatic_GENERATESTATICPAGES(), do: "Generate Static Pages"
  def jstatic_set_GENERATESTATICPAGES(value), do: JR.static_put(__MODULE__, :GENERATESTATICPAGES, value)
def jstatic_SEARCHBYSUMMARY(), do: "Search By Summary"
  def jstatic_set_SEARCHBYSUMMARY(value), do: JR.static_put(__MODULE__, :SEARCHBYSUMMARY, value)
def jstatic_SEARCHBYDESCRIPTION(), do: "Search By Description"
  def jstatic_set_SEARCHBYDESCRIPTION(value), do: JR.static_put(__MODULE__, :SEARCHBYDESCRIPTION, value)
def jstatic_SEARCHBYCATEGORY(), do: "Search By Category"
  def jstatic_set_SEARCHBYCATEGORY(value), do: JR.static_put(__MODULE__, :SEARCHBYCATEGORY, value)
def jstatic_SEARCHCATEGORIES(), do: "Search Categories"
  def jstatic_set_SEARCHCATEGORIES(value), do: JR.static_put(__MODULE__, :SEARCHCATEGORIES, value)
def jstatic_FILENAME(), do: "SEARCHDATA_BASEFILENAME"
  def jstatic_set_FILENAME(value), do: JR.static_put(__MODULE__, :FILENAME, value)
def jstatic_COLUMNNAME(), do: "COLUMN_NAME"
  def jstatic_set_COLUMNNAME(value), do: JR.static_put(__MODULE__, :COLUMNNAME, value)
def jstatic_COLUMNVALUE(), do: "COLUMN_VALUE"
  def jstatic_set_COLUMNVALUE(value), do: JR.static_put(__MODULE__, :COLUMNVALUE, value)
def jstatic_PARAMS(), do: "SEARCHDATA_PARAMS"
  def jstatic_set_PARAMS(value), do: JR.static_put(__MODULE__, :PARAMS, value)
def jstatic_LENGTH(), do: "SEARCHDATA_LENGTH"
  def jstatic_set_LENGTH(value), do: JR.static_put(__MODULE__, :LENGTH, value)
def jstatic_ORDER(), do: "SEARCHDATA_ORDER"
  def jstatic_set_ORDER(value), do: JR.static_put(__MODULE__, :ORDER, value)
def jstatic_PAGE(), do: "SEARCHDATA_PAGE"
  def jstatic_set_PAGE(value), do: JR.static_put(__MODULE__, :PAGE, value)
def jstatic_FIELDS(), do: "SEARCHDATA_FIELDS"
  def jstatic_set_FIELDS(value), do: JR.static_put(__MODULE__, :FIELDS, value)
def jstatic_FIELD(), do: "SEARCHDATA_FIELD"
  def jstatic_set_FIELD(value), do: JR.static_put(__MODULE__, :FIELD, value)
def jstatic_SORTBY(), do: "SEARCHDATA_SORTBY"
  def jstatic_set_SORTBY(value), do: JR.static_put(__MODULE__, :SORTBY, value)
def jstatic_TYPE(), do: "SEARCHDATA_TYPE"
  def jstatic_set_TYPE(value), do: JR.static_put(__MODULE__, :TYPE, value)
def jstatic_PAGE_INFO(), do: "pageInfo"
  def jstatic_set_PAGE_INFO(value), do: JR.static_put(__MODULE__, :PAGE_INFO, value)
def jstatic_SEARCH(), do: "search"
  def jstatic_set_SEARCH(value), do: JR.static_put(__MODULE__, :SEARCH, value)
def jstatic_MAKEPUBLIC(), do: "Make Public"
  def jstatic_set_MAKEPUBLIC(value), do: JR.static_put(__MODULE__, :MAKEPUBLIC, value)

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end
end


