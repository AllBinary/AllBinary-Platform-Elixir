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

defmodule TransactionTypeFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TransactionTypeFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :SALE, nil)
    JR.put(this, :CREDIT, nil)
    JR.put(this, :AUTHORIZATION, nil)
    JR.put(this, :DELAYEDCAPTURE, nil)
    JR.put(this, :VOID, nil)
    JR.put(this, :INQUIRY, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :SALE, TransactionType.jnew("Sale"))
        JR.rput(this, :CREDIT, TransactionType.jnew("Credit"))
        JR.rput(this, :AUTHORIZATION, TransactionType.jnew("Authorization"))
        JR.rput(this, :DELAYEDCAPTURE, TransactionType.jnew("Delayed Capture"))
        JR.rput(this, :VOID, TransactionType.jnew("Void"))
        JR.rput(this, :INQUIRY, TransactionType.jnew("Inquiry"))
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
    TransactionTypeFactory.jstatic_instance()
  end
end


