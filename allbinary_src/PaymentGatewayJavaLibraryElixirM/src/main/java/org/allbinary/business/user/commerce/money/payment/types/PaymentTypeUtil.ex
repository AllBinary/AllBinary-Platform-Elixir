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

defmodule PaymentTypeUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: PaymentType
  def jparam_type(:jm_get), do: String
  def jparam_type(:jm_initDefault), do: String
  def jparam_type(:jm_getDefault), do: String
  def jparam_type(:jm_isContain), do: PaymentType
  def jparam_type(:jm_difference), do: BasicArrayList
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(PaymentTypeUtil.jnew()) end)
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
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :PAYMENTGATEWAYFILEPATHSTRING, nil)
    JR.put(this, :SHIPPINGMETHODSFILENAME, nil)
    JR.put(this, :defaultName, nil)
    JR.put(this, :paymentTypeVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        JR.rput(this, :SHIPPINGMETHODSFILENAME, "paymentGatewayTypes.xml")
        JR.rput(this, :defaultName, nil)
        JR.rput(this, :paymentTypeVector, BasicArrayListD.jnew())
    nil
  end



  def jm_getInstance() do
    JR.class_init(__MODULE__)
    PaymentTypeUtil.jstatic_instance()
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
        l_stringBuffer = StringMaker.jnew()
        l_sep = JR.get(AbPathData.jm_getInstance(), :SEPARATOR)
        JR.call(l_stringBuffer, :jm_append, [l_sep])
        JR.call(l_stringBuffer, :jm_append, ["generic"])
        JR.call(l_stringBuffer, :jm_append, [l_sep])
        JR.call(l_stringBuffer, :jm_append, ["user"])
        JR.call(l_stringBuffer, :jm_append, [l_sep])
        JR.call(l_stringBuffer, :jm_append, ["commerce"])
        JR.call(l_stringBuffer, :jm_append, [l_sep])
        JR.call(l_stringBuffer, :jm_append, ["money"])
        JR.call(l_stringBuffer, :jm_append, [l_sep])
        JR.call(l_stringBuffer, :jm_append, ["payment"])
        JR.call(l_stringBuffer, :jm_append, [l_sep])
        JR.call(l_stringBuffer, :jm_append, ["gateway"])
        JR.call(l_stringBuffer, :jm_append, [l_sep])
        JR.rput(this, :PAYMENTGATEWAYFILEPATHSTRING, JR.call(l_stringBuffer, :jm_toString, []))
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
        (jloop_n74376 = fn jloop_n74376, l_i ->
          if (l_i < l_size) do
            l_paymentType = JR.call(JR.get(this, :paymentTypeVector), :jm_get, [l_i])
            if (JR.call(JR.call(JR.call(l_paymentType, :jm_getBasicPaymentType, []), :jm_getName, []), :jm_compareTo, [p_paymentTypeString]) == 0) do
                throw({:jreturn, l_paymentType})
            end
            jloop_n74376.(jloop_n74376, JR.int32(l_i + 1))
          end
        end
        jloop_n74376.(jloop_n74376, 0))
        throw({:jexception, JR.exception("Exception", "Unknown PaymentType: " <> JR.str(p_paymentTypeString))})
    end)
  end


  def jm_initDefault(this, p_storeName) when (is_binary(p_storeName) or is_nil(p_storeName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PAYMENT)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["initDefault Payment: " <> JR.str(JR.get(this, :defaultName)), this, "initDefault"])
        end
        if JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.get(this, :defaultName)]) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getMainPath()])
            JR.call(l_stringBuffer, :jm_append, [JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :XSLPATH)])
            JR.call(l_stringBuffer, :jm_append, [p_storeName])
            JR.call(l_stringBuffer, :jm_append, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :PAYMENTGATEWAYFILEPATHSTRING)])
            l_abPath = AbPath.jnew(JR.call(l_stringBuffer, :jm_toString, []), JR.get(this, :SHIPPINGMETHODSFILENAME))
            l_data = JR.call(CryptFileReader.jnew(JR.get(TransformInfoObjectConfigData.jm_getInstance(), :UNCRYPTED_EXTENSION), JR.get(TransformInfoObjectConfigData.jm_getInstance(), :ENCRYPTED_EXTENSION)), :jm_get, [l_abPath])
            l_document = DomDocumentHelper.jm_create(l_data)
            l_nodeList = JR.call(l_document, :jm_getElementsByTagName, [PaymentGatewaysData.jstatic_NAME()])
            (jloop_n75395 = fn jloop_n75395, l_index ->
              if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
                l_node = JR.call(l_nodeList, :jm_item, [l_index])
                l_defaultPaymentGatewayNode = DomSearchHelper.jm_getNode(JR.get(EntryData.jm_getInstance(), :DEFAULT), JR.call(l_node, :jm_getChildNodes, []))
                l_defaultPaymentGatewayNodeValue = DomNodeHelper.jm_getTextNodeValue(l_defaultPaymentGatewayNode)
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PAYMENT)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["DefaultPaymentGatewayNodeValue: " <> JR.str(l_defaultPaymentGatewayNodeValue), this, "initDefault"])
                end
                if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_defaultPaymentGatewayNodeValue]) do
                    JR.rput(this, :defaultName, l_defaultPaymentGatewayNodeValue)
                end
                jloop_n75395.(jloop_n75395, JR.int32(l_index + 1))
              end
            end
            jloop_n75395.(jloop_n75395, 0))
        end
    end)
  end


  def jm_getDefault(this, p_storeName) when (is_binary(p_storeName) or is_nil(p_storeName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PAYMENT)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "getDefault"])
        end
        JR.call(this, :jm_initDefault, [p_storeName])
        if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.get(this, :defaultName)]) do
            throw({:jreturn, JR.call(this, :jm_get, [JR.get(this, :defaultName)])})
        end
        throw({:jexception, JR.exception("Exception", "No Default: " <> JR.str(JR.get(this, :defaultName)))})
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
        (jloop_n76413 = fn jloop_n76413, l_i ->
          if (l_i < l_size) do
            l_paymentType = JR.call(JR.get(this, :paymentTypeVector), :jm_get, [l_i])
            if !JR.call(p_a_PaymentTypeVector, :jm_contains, [l_paymentType]) do
                JR.call(l_diff, :jm_add, [l_paymentType])
            end
            jloop_n76413.(jloop_n76413, JR.int32(l_i + 1))
          end
        end
        jloop_n76413.(jloop_n76413, 0))
        throw({:jreturn, l_diff})
    end)
  end
end


