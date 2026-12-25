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
# package org.allbinary.business.advertisement.search

defmodule AdvertisementSearchInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setCategory), do: AdvertisementCategoryInterface
  def jparam_type(:jm_setSizeConstraints), do: TwoDimensionalConstraintInterface
  def jparam_type(:jm_setPricingConstraints), do: PriceConstraintInterface
  def jparam_type(:jm_setSearchParams), do: J.HashMap
  def jparam_type(_), do: nil



  def jm_getWebSite(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getWebSite")})
    end)
  end


  def jm_getCategory(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getCategory")})
    end)
  end


  def jm_getSizeConstraints(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getSizeConstraints")})
    end)
  end


  def jm_getPricingConstraints(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getPricingConstraints")})
    end)
  end


  def jm_getPageNumber(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getPageNumber")})
    end)
  end


  def jm_getProductsPerPage(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getProductsPerPage")})
    end)
  end


  def jm_getSearchParams(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getSearchParams")})
    end)
  end


  def jm_setCategory(this, p_advertisementCategoryInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setCategory")})
    end)
  end


  def jm_setSizeConstraints(this, p_twoDimensionConstraintsInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setSizeConstraints")})
    end)
  end


  def jm_setPricingConstraints(this, p_priceConstraintInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setPricingConstraints")})
    end)
  end


  def jm_setPageNumber(this, p_pageNumber) when is_integer(p_pageNumber) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setPageNumber")})
    end)
  end


  def jm_setProductsPerPage(this, p_productsPerPage) when is_integer(p_productsPerPage) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setProductsPerPage")})
    end)
  end


  def jm_setSearchParams(this, p_columnAndKeywordHashMap) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setSearchParams")})
    end)
  end
end


