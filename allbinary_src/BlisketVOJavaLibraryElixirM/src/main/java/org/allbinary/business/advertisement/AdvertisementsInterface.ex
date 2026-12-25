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
# package org.allbinary.business.advertisement

defmodule AdvertisementsInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: AdvertisementInterface
  def jparam_type(:jm_setErrorDescription), do: String
  def jparam_type(:jm_setErrorNum), do: String
  def jparam_type(_), do: nil



  def jm_add(this, p_advertisementInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "add")})
    end)
  end


  def jm_get(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "get")})
    end)
  end


  def jm_getCurrentPageNum(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getCurrentPageNum")})
    end)
  end


  def jm_getErrorDescription(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getErrorDescription")})
    end)
  end


  def jm_getErrorNum(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getErrorNum")})
    end)
  end


  def jm_getNumberOfPosters(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getNumberOfPosters")})
    end)
  end


  def jm_getNumberOfProductsInPage(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getNumberOfProductsInPage")})
    end)
  end


  def jm_getStatusCode(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getStatusCode")})
    end)
  end


  def jm_getTotalNumberOfProducts(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTotalNumberOfProducts")})
    end)
  end


  def jm_isSearchValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isSearchValid")})
    end)
  end


  def jm_setCurrentPageNum(this, p_currentPageNum) when is_integer(p_currentPageNum) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setCurrentPageNum")})
    end)
  end


  def jm_setErrorDescription(this, p_errorDescription) when (is_binary(p_errorDescription) or is_nil(p_errorDescription)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setErrorDescription")})
    end)
  end


  def jm_setErrorNum(this, p_errorNum) when (is_binary(p_errorNum) or is_nil(p_errorNum)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setErrorNum")})
    end)
  end


  def jm_setNumberOfProductsInPage(this, p_numberOfProductsInPage) when is_integer(p_numberOfProductsInPage) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setNumberOfProductsInPage")})
    end)
  end


  def jm_setStatusCode(this, p_statusCode) when is_integer(p_statusCode) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setStatusCode")})
    end)
  end


  def jm_setTotalNumberOfProducts(this, p_totalNumberOfProducts) when is_integer(p_totalNumberOfProducts) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setTotalNumberOfProducts")})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "toString")})
    end)
  end
end


