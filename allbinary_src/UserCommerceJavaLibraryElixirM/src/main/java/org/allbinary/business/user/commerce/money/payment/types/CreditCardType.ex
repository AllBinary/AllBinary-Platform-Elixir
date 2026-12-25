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
# package org.allbinary.business.user.commerce.money.payment.types

defmodule CreditCardType do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_MAXLEN(), do: 19
  def jstatic_set_MAXLEN(value), do: JR.static_put(__MODULE__, :MAXLEN, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_cardType) when (is_binary(p_cardType) or is_nil(p_cardType)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_cardType)
    this
  end

  def jinit(this, p_cardType) when (is_binary(p_cardType) or is_nil(p_cardType)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_cardType)
    end)
  end


  def jm_toString(this) do
    _ = this
    JR.get(this, :name)
  end
end


