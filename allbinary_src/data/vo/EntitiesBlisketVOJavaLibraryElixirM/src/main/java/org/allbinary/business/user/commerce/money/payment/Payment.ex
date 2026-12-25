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
# package org.allbinary.business.user.commerce.money.payment

defmodule Payment do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [PaymentInterface, DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setTenderType), do: String
  def jparam_type(:jm_setTransactionType), do: String
  def jparam_type(:jm_setAuthorizationCode), do: String
  def jparam_type(:jm_setCheckType), do: String
  def jparam_type(:jm_setCheckNumber), do: String
  def jparam_type(:jm_setDriversLicense), do: String
  def jparam_type(:jm_setMagneticInkCheckReader), do: String
  def jparam_type(:jm_setAba), do: String
  def jparam_type(:jm_setAccountType), do: String
  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setType), do: String
  def jparam_type(:jm_setExpiration), do: String
  def jparam_type(:jm_setNumber), do: String
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :expiration, nil)
    JR.put(this, :encryption, nil)
    JR.put(this, :number, nil)
    JR.put(this, :id, nil)
    JR.put(this, :type, nil)
    JR.put(this, :tenderType, nil)
    JR.put(this, :transactionType, nil)
    JR.put(this, :aba, nil)
    JR.put(this, :account, nil)
    JR.put(this, :accountType, nil)
    JR.put(this, :authorizationCode, nil)
    JR.put(this, :checkNumber, nil)
    JR.put(this, :checkType, nil)
    JR.put(this, :driversLicense, nil)
    JR.put(this, :magneticInkCheckReader, nil)
    JR.put(this, :isDefault, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        JR.put(this, :isDefault, false)
    nil
  end


  def jnew(p_payment) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_payment)
    this
  end

  def jinit(this, p_payment) do
    cond do
      JR.instance_of(p_payment, J.HashMap) -> jctor_N70963(this, p_payment)
      true -> jctor_N72378(this, p_payment)
    end
  end
  def jctors_1(), do: [{:jctor_N70963, [J.HashMap]}, {:jctor_N72378, [ServletRequest]}]


  def jctor_N70963(this, p_payment) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, JR.call(p_payment, :jm_get, [PaymentData.jstatic_NAME()]))
        JR.rput(this, :type, JR.call(p_payment, :jm_get, [PaymentData.jstatic_TYPE()]))
        JR.rput(this, :expiration, JR.call(p_payment, :jm_get, [PaymentData.jstatic_EXPIRATION()]))
        JR.rput(this, :encryption, JR.call(p_payment, :jm_get, [JR.get(EntryData.jm_getInstance(), :ENCRYPTION)]))
        JR.rput(this, :number, JR.call(SuperCrypt.jnew(JR.call(JR.get(this, :encryption), :jm_intValue, [])), :jm_decrypt, [JR.call(p_payment, :jm_get, [PaymentData.jstatic_NUMBER()])]))
        JR.rput(this, :id, JR.call(p_payment, :jm_get, [PaymentData.jstatic_ID()]))
        l_def = JR.call(p_payment, :jm_get, [JR.get(EntryData.jm_getInstance(), :DEFAULT)])
        if ((l_def != nil) && (JR.call(l_def, :jm_compareTo, [JR.get(EntryData.jm_getInstance(), :DEFAULT)]) == 0)) do
            JR.put(this, :isDefault, true)
        else
            JR.put(this, :isDefault, false)
        end
        JR.rput(this, :tenderType, JR.call(p_payment, :jm_get, [PaymentData.jstatic_TENDERTYPE()]))
        JR.rput(this, :transactionType, JR.call(p_payment, :jm_get, [PaymentData.jstatic_TRANSACTIONTYPE()]))
        JR.rput(this, :aba, JR.call(p_payment, :jm_get, [PaymentData.jstatic_ABA()]))
        JR.rput(this, :account, JR.call(p_payment, :jm_get, [PaymentData.jstatic_ACCOUNT()]))
        JR.rput(this, :accountType, JR.call(p_payment, :jm_get, [PaymentData.jstatic_ACCOUNTTYPE()]))
        JR.rput(this, :authorizationCode, JR.call(p_payment, :jm_get, [PaymentData.jstatic_AUTHORIZATIONCODE()]))
        JR.rput(this, :checkNumber, JR.call(p_payment, :jm_get, [PaymentData.jstatic_CHECKNUMBER()]))
        JR.rput(this, :checkType, JR.call(p_payment, :jm_get, [PaymentData.jstatic_CHECKTYPE()]))
        JR.rput(this, :driversLicense, JR.call(p_payment, :jm_get, [PaymentData.jstatic_DRIVERSLICENSE()]))
        JR.rput(this, :magneticInkCheckReader, JR.call(p_payment, :jm_get, [PaymentData.jstatic_MAGNETICINKCHECKREADER()]))
    end)
  end

  def jctor_N72378(this, p_request) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, JR.call(p_request, :jm_getParameter, [PaymentData.jstatic_NAME()]))
        JR.rput(this, :type, JR.call(p_request, :jm_getParameter, [PaymentData.jstatic_TYPE()]))
        JR.rput(this, :expiration, JR.call(p_request, :jm_getParameter, [PaymentData.jstatic_EXPIRATION()]))
        JR.rput(this, :number, JR.call(p_request, :jm_getParameter, [PaymentData.jstatic_NUMBER()]))
        JR.rput(this, :tenderType, JR.call(p_request, :jm_getParameter, [PaymentData.jstatic_TENDERTYPE()]))
        JR.rput(this, :transactionType, JR.call(p_request, :jm_getParameter, [PaymentData.jstatic_TRANSACTIONTYPE()]))
        JR.rput(this, :aba, JR.call(p_request, :jm_getParameter, [PaymentData.jstatic_ABA()]))
        JR.rput(this, :account, JR.call(p_request, :jm_getParameter, [PaymentData.jstatic_ACCOUNT()]))
        JR.rput(this, :accountType, JR.call(p_request, :jm_getParameter, [PaymentData.jstatic_ACCOUNTTYPE()]))
        JR.rput(this, :authorizationCode, JR.call(p_request, :jm_getParameter, [PaymentData.jstatic_AUTHORIZATIONCODE()]))
        JR.rput(this, :checkNumber, JR.call(p_request, :jm_getParameter, [PaymentData.jstatic_CHECKNUMBER()]))
        JR.rput(this, :checkType, JR.call(p_request, :jm_getParameter, [PaymentData.jstatic_CHECKTYPE()]))
        JR.rput(this, :driversLicense, JR.call(p_request, :jm_getParameter, [PaymentData.jstatic_DRIVERSLICENSE()]))
        JR.rput(this, :magneticInkCheckReader, JR.call(p_request, :jm_getParameter, [PaymentData.jstatic_MAGNETICINKCHECKREADER()]))
    end)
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


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringUtil = StringUtil.jm_getInstance()
        l_aFalse = false
        if ((JR.get(this, :name) == nil) || (JR.call(JR.get(this, :name), :jm_compareTo, [JR.get(l_stringUtil, :EMPTY_STRING)]) == 0)) do
            throw({:jreturn, l_aFalse})
        end
        if ((JR.get(this, :type) == nil) || (JR.call(JR.get(this, :type), :jm_compareTo, [JR.get(l_stringUtil, :EMPTY_STRING)]) == 0)) do
            throw({:jreturn, l_aFalse})
        end
        if ((JR.get(this, :expiration) == nil) || (JR.call(JR.get(this, :expiration), :jm_compareTo, [JR.get(l_stringUtil, :EMPTY_STRING)]) == 0)) do
            throw({:jreturn, l_aFalse})
        end
        if ((JR.get(this, :number) == nil) || (JR.call(JR.get(this, :number), :jm_compareTo, [JR.get(l_stringUtil, :EMPTY_STRING)]) == 0)) do
            throw({:jreturn, l_aFalse})
        end
        if (JR.string_length(JR.get(this, :number)) > CreditCardType.jstatic_MAXLEN()) do
            throw({:jreturn, l_aFalse})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_setTenderType(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :tenderType, p_value)
    end)
  end


  def jm_setTransactionType(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :transactionType, p_value)
    end)
  end


  def jm_setAuthorizationCode(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :authorizationCode, p_value)
    end)
  end


  def jm_setCheckType(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :checkType, p_value)
    end)
  end


  def jm_setCheckNumber(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :checkNumber, p_value)
    end)
  end


  def jm_setDriversLicense(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :driversLicense, p_value)
    end)
  end


  def jm_setMagneticInkCheckReader(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :magneticInkCheckReader, p_value)
    end)
  end


  def jm_setAba(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :aba, p_value)
    end)
  end


  def jm_setAccountType(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :accountType, p_value)
    end)
  end


  def jm_setName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_value)
    end)
  end


  def jm_setType(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :type, p_value)
    end)
  end


  def jm_setExpiration(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :expiration, p_value)
    end)
  end


  def jm_setNumber(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :number, p_value)
    end)
  end


  def jm_getId(this) do
    _ = this
    JR.get(this, :id)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getType(this) do
    _ = this
    JR.get(this, :type)
  end


  def jm_getExpiration(this) do
    _ = this
    JR.get(this, :expiration)
  end


  def jm_getEncryption(this) do
    _ = this
    JR.get(this, :encryption)
  end


  def jm_getNumber(this) do
    _ = this
    JR.get(this, :number)
  end


  def jm_getTenderType(this) do
    _ = this
    JR.get(this, :tenderType)
  end


  def jm_getTransactionType(this) do
    _ = this
    JR.get(this, :transactionType)
  end


  def jm_getAba(this) do
    _ = this
    JR.get(this, :aba)
  end


  def jm_getAccount(this) do
    _ = this
    JR.get(this, :account)
  end


  def jm_getAccountType(this) do
    _ = this
    JR.get(this, :accountType)
  end


  def jm_getAuthorizationCode(this) do
    _ = this
    JR.get(this, :authorizationCode)
  end


  def jm_getCheckNumber(this) do
    _ = this
    JR.get(this, :checkNumber)
  end


  def jm_getCheckType(this) do
    _ = this
    JR.get(this, :checkType)
  end


  def jm_getDriversLicense(this) do
    _ = this
    JR.get(this, :driversLicense)
  end


  def jm_getMagneticInkCheckReader(this) do
    _ = this
    JR.get(this, :magneticInkCheckReader)
  end


  def jm_getLastFour(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.string_length(JR.get(this, :number)) > PaymentData.jstatic_MIN()) && (JR.string_length(JR.get(this, :number)) <= PaymentData.jstatic_MAX())) do
            throw({:jreturn, JR.substring(JR.get(this, :number), JR.int32(JR.string_length(JR.get(this, :number)) - 4))})
        else
            throw({:jreturn, "Invalid \#"})
        end
    end)
  end


  def jm_isDefault(this) do
    _ = this
    JR.get(this, :isDefault)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [PaymentData.jstatic_NAME(), JR.get(this, :name)])
        JR.call(l_hashMap, :jm_put, [PaymentData.jstatic_TYPE(), JR.get(this, :type)])
        JR.call(l_hashMap, :jm_put, [PaymentData.jstatic_EXPIRATION(), JR.get(this, :expiration)])
        JR.call(l_hashMap, :jm_put, [PaymentData.jstatic_NUMBER(), JR.call(this, :jm_getLastFour, [])])
        JR.call(l_hashMap, :jm_put, [PaymentData.jstatic_TENDERTYPE(), JR.get(this, :tenderType)])
        JR.call(l_hashMap, :jm_put, [PaymentData.jstatic_TRANSACTIONTYPE(), JR.get(this, :transactionType)])
        JR.call(l_hashMap, :jm_put, [PaymentData.jstatic_ABA(), JR.get(this, :aba)])
        JR.call(l_hashMap, :jm_put, [PaymentData.jstatic_ACCOUNT(), JR.get(this, :account)])
        JR.call(l_hashMap, :jm_put, [PaymentData.jstatic_ACCOUNTTYPE(), JR.get(this, :accountType)])
        JR.call(l_hashMap, :jm_put, [PaymentData.jstatic_AUTHORIZATIONCODE(), JR.get(this, :authorizationCode)])
        JR.call(l_hashMap, :jm_put, [PaymentData.jstatic_CHECKNUMBER(), JR.get(this, :checkNumber)])
        JR.call(l_hashMap, :jm_put, [PaymentData.jstatic_DRIVERSLICENSE(), JR.get(this, :driversLicense)])
        JR.call(l_hashMap, :jm_put, [PaymentData.jstatic_MAGNETICINKCHECKREADER(), JR.get(this, :magneticInkCheckReader)])
        if JR.get(this, :isDefault) do
            JR.call(l_hashMap, :jm_put, [JR.get(EntryData.jm_getInstance(), :DEFAULT), JR.get(EntryData.jm_getInstance(), :DEFAULT)])
        else
            JR.call(l_hashMap, :jm_put, [JR.get(EntryData.jm_getInstance(), :DEFAULT), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
        end
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(this, :jm_toHashMap, [])
        l_node = ModDomHelper.jm_createNameValueNodes(p_document, PaymentData.jstatic_PAYMENT(), l_hashMap)
        throw({:jreturn, l_node})
    end)
  end


  def jm_toXmlDoc(this) do
    _ = this
    nil
  end


  def jm_view(this) do
    _ = this
    nil
  end


  def jm_toValidationInfoDoc(this) do
    _ = this
    nil
  end


  def jm_toValidationInfoNode(this, p_document) do
    _ = this
    nil
  end


  def jm_validationInfo(this) do
    _ = this
    nil
  end
end


