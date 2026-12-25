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

defmodule TransactionResult do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [TransactionResultInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :keyValuePairs, nil)
    JR.put(this, :result, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
    nil
  end


  def jnew(p_result) when (is_binary(p_result) or is_nil(p_result)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_result)
    this
  end

  def jnew(p_keyValuePairs) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_keyValuePairs)
    this
  end

  def jinit(this, p_result) when (is_binary(p_result) or is_nil(p_result)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        try do
            JR.rput(this, :result, p_result)
            l_tokenizer = Tokenizer.jnew(JR.get(CommonSeps.jm_getInstance(), :AMPERSAND))
            l_tokens = JR.call(l_tokenizer, :jm_getTokensFromString, [p_result, BasicArrayListD.jnew()])
            l_tokenizer2 = Tokenizer.jnew(JR.get(CommonSeps.jm_getInstance(), :EQUALS))
            l_hashtable = JR.call(l_tokenizer2, :jm_getTokens, [l_tokens])
            JR.call(JR.get(this, :keyValuePairs), :jm_putAll, [l_hashtable])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_exceptionMessage = "TransactionResult Constructor Failed"
            JR.call(JR.get(this, :logUtil), :jm_putF, [l_exceptionMessage, this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jinit(this, p_keyValuePairs) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :keyValuePairs, p_keyValuePairs)
      JObject.jinit(this)
      jinitfields(this)
        JR.lset(f, :keyValuePairs, JR.lget(f, :keyValuePairs))
        JR.rput(this, :result, "Needs to have the hashmap converted to string for other constructor")
    end)
  end
  def jctors_1(), do: [{:jctor_N70928, [String]}, {:jctor_N71451, [J.HashMap]}]


  def jctor_N70928(this, p_result) when (is_binary(p_result) or is_nil(p_result)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        try do
            JR.rput(this, :result, p_result)
            l_tokenizer = Tokenizer.jnew(JR.get(CommonSeps.jm_getInstance(), :AMPERSAND))
            l_tokens = JR.call(l_tokenizer, :jm_getTokensFromString, [p_result, BasicArrayListD.jnew()])
            l_tokenizer2 = Tokenizer.jnew(JR.get(CommonSeps.jm_getInstance(), :EQUALS))
            l_hashtable = JR.call(l_tokenizer2, :jm_getTokens, [l_tokens])
            JR.call(JR.get(this, :keyValuePairs), :jm_putAll, [l_hashtable])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_exceptionMessage = "TransactionResult Constructor Failed"
            JR.call(JR.get(this, :logUtil), :jm_putF, [l_exceptionMessage, this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jctor_N71451(this, p_keyValuePairs) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :keyValuePairs, p_keyValuePairs)
      JObject.jinit(this)
      jinitfields(this)
        JR.lset(f, :keyValuePairs, JR.lget(f, :keyValuePairs))
        JR.rput(this, :result, "Needs to have the hashmap converted to string for other constructor")
    end)
  end



  def jm_toString(this) do
    _ = this
    JR.get(this, :result)
  end


  def jm_toHashMap(this) do
    _ = this
    JR.get(this, :keyValuePairs)
  end


  def jm_getAllPossibleKeys(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_paymentTransactionKeysFactory = PaymentTransactionKeysFactory.jm_getInstance()
        l_verisignResponseKeys = BasicArrayListD.jnew()
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :RESULT), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :PNREF), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :RESPMSG), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :AUTHCODE), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :AVSADDR), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :AVSZIP), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :ORIGRESULT), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :STATUS), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :FRAUDCODE), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :FRAUDMSG), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :ERRCODE), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :SCORE), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :REASON1), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :REASON2), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :REASON3), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :EXCEPTION1), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :EXCEPTION2), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :EXCEPTION3), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :EXCEPTION4), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :EXCEPTION5), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :EXCEPTION6), :jm_toString, [])])
        JR.call(l_verisignResponseKeys, :jm_add, [JR.call(JR.get(l_paymentTransactionKeysFactory, :EXCEPTION7), :jm_toString, [])])
        throw({:jreturn, l_verisignResponseKeys})
    end)
  end


  def jm_getValues(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_keyVector = __MODULE__.jm_getAllPossibleKeys(this)
        l_valueVector = BasicArrayListD.jnew()
        l_size = JR.call(l_keyVector, :jm_size, [])
        (jloop_n72914 = fn jloop_n72914, l_i ->
          if (l_i < l_size) do
            l_key = JR.call(l_keyVector, :jm_get, [l_i])
            if JR.call(JR.get(this, :keyValuePairs), :jm_containsKey, [l_key]) do
                JR.call(l_valueVector, :jm_add, [JR.call(JR.get(this, :keyValuePairs), :jm_get, [l_key])])
            else
                l_stringUtil = StringUtil.jm_getInstance()
                JR.call(l_valueVector, :jm_add, [JR.get(l_stringUtil, :EMPTY_STRING)])
            end
            jloop_n72914.(jloop_n72914, JR.int32(l_i + 1))
          end
        end
        jloop_n72914.(jloop_n72914, 0))
        throw({:jreturn, l_valueVector})
    end)
  end


  def jm_getPnRef(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :PNREF), :jm_toString, [])])
  end


  def jm_getRespMsg(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :RESPMSG), :jm_toString, [])])
  end


  def jm_getResult(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :RESULT), :jm_toString, [])])
  end


  def jm_getScore(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :SCORE), :jm_toString, [])])
  end


  def jm_getStatus(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :STATUS), :jm_toString, [])])
  end


  def jm_getFraudCode(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :FRAUDCODE), :jm_toString, [])])
  end


  def jm_getFraudMsg(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :FRAUDMSG), :jm_toString, [])])
  end


  def jm_getOrigResult(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :ORIGRESULT), :jm_toString, [])])
  end


  def jm_getAvsAddr(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :AVSADDR), :jm_toString, [])])
  end


  def jm_getAvsZip(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :AVSZIP), :jm_toString, [])])
  end


  def jm_getErrCode(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :ERRCODE), :jm_toString, [])])
  end


  def jm_getException1(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :EXCEPTION1), :jm_toString, [])])
  end


  def jm_getException2(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :EXCEPTION2), :jm_toString, [])])
  end


  def jm_getException3(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :EXCEPTION3), :jm_toString, [])])
  end


  def jm_getException4(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :EXCEPTION4), :jm_toString, [])])
  end


  def jm_getException5(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :EXCEPTION5), :jm_toString, [])])
  end


  def jm_getException6(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :EXCEPTION6), :jm_toString, [])])
  end


  def jm_getException7(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :EXCEPTION7), :jm_toString, [])])
  end


  def jm_getReason1(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :REASON1), :jm_toString, [])])
  end


  def jm_getReason2(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :REASON2), :jm_toString, [])])
  end


  def jm_getReason3(this) do
    _ = this
    JR.call(JR.get(this, :keyValuePairs), :jm_get, [JR.call(JR.get(PaymentTransactionKeysFactory.jm_getInstance(), :REASON3), :jm_toString, [])])
  end
end


