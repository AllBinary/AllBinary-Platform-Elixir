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
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

defmodule PaymentTransactionInterfaceFactoryInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstance), do: OrderHistory
  def jparam_type(:jm_getSaleTransaction), do: TenderType
  def jparam_type(:jm_getCreditTransaction), do: TenderType
  def jparam_type(:jm_getAuthorizationTransaction), do: TenderType
  def jparam_type(:jm_getCaptureDelayedTransaction), do: TenderType
  def jparam_type(:jm_getVoidTransaction), do: TenderType
  def jparam_type(:jm_getInquiryTransaction), do: TenderType
  def jparam_type(_), do: nil



  def jm_getInstance(this, p_orderHistory) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getInstance")})
    end)
  end


  def jm_getSaleTransaction(this, p_tenderType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getSaleTransaction")})
    end)
  end


  def jm_getCreditTransaction(this, p_tenderType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getCreditTransaction")})
    end)
  end


  def jm_getAuthorizationTransaction(this, p_tenderType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getAuthorizationTransaction")})
    end)
  end


  def jm_getCaptureDelayedTransaction(this, p_tenderType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getCaptureDelayedTransaction")})
    end)
  end


  def jm_getVoidTransaction(this, p_tenderType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getVoidTransaction")})
    end)
  end


  def jm_getInquiryTransaction(this, p_tenderType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getInquiryTransaction")})
    end)
  end
end


