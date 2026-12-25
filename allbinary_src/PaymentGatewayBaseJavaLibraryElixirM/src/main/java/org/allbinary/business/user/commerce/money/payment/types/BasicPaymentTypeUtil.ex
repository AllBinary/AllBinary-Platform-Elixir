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

defmodule BasicPaymentTypeUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: BasicPaymentType
  def jparam_type(:jm_get), do: String
  def jparam_type(:jm_isContain), do: BasicPaymentType
  def jparam_type(:jm_difference), do: BasicArrayList
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(BasicPaymentTypeUtil.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
        nil
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :paymentTypeVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :paymentTypeVector, BasicArrayListD.jnew())
    nil
  end



  def jm_getInstance() do
    JR.class_init(__MODULE__)
    BasicPaymentTypeUtil.jstatic_instance()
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


  def jm_add(this, p_paymentType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :paymentTypeVector), :jm_add, [p_paymentType])
    end)
  end


  def jm_get(this, p_paymentTypeString) when (is_binary(p_paymentTypeString) or is_nil(p_paymentTypeString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(JR.get(this, :paymentTypeVector), :jm_size, [])
        (jloop_n67849 = fn jloop_n67849, l_i ->
          if (l_i < l_size) do
            l_paymentType = JR.call(JR.get(this, :paymentTypeVector), :jm_get, [l_i])
            if (JR.call(JR.call(l_paymentType, :jm_getName, []), :jm_compareTo, [p_paymentTypeString]) == 0) do
                throw({:jreturn, l_paymentType})
            end
            jloop_n67849.(jloop_n67849, JR.int32(l_i + 1))
          end
        end
        jloop_n67849.(jloop_n67849, 0))
        throw({:jexception, JR.exception("Exception", "Unknown PaymentType: " <> JR.str(p_paymentTypeString))})
    end)
  end


  def jm_isContain(this, p_paymentType) do
    _ = this
    JR.call(JR.get(this, :paymentTypeVector), :jm_contains, [p_paymentType])
  end


  def jm_difference(this, p_a_PaymentTypeVector) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_diff = BasicArrayListD.jnew()
        l_size = JR.call(JR.get(this, :paymentTypeVector), :jm_size, [])
        (jloop_n68317 = fn jloop_n68317, l_i ->
          if (l_i < l_size) do
            l_paymentType = JR.call(JR.get(this, :paymentTypeVector), :jm_get, [l_i])
            if !JR.call(p_a_PaymentTypeVector, :jm_contains, [l_paymentType]) do
                JR.call(l_diff, :jm_add, [l_paymentType])
            end
            jloop_n68317.(jloop_n68317, JR.int32(l_i + 1))
          end
        end
        jloop_n68317.(jloop_n68317, 0))
        throw({:jreturn, l_diff})
    end)
  end
end


