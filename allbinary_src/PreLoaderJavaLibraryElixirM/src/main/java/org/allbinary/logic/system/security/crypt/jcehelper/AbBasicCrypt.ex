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
# package org.allbinary.logic.system.security.crypt.jcehelper

defmodule AbBasicCrypt do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [CryptInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :cipher, nil)
    JR.put(this, :secretKey, nil)
    JR.put(this, :algorithm, nil)
    JR.put(this, :key, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_algorithm, p_key) when (is_binary(p_algorithm) or is_nil(p_algorithm)) and (is_binary(p_key) or is_nil(p_key)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_algorithm, p_key)
    this
  end

  def jinit(this, p_algorithm, p_key) when (is_binary(p_algorithm) or is_nil(p_algorithm)) and (is_binary(p_key) or is_nil(p_key)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        try do
            JR.rput(this, :algorithm, p_algorithm)
            JR.rput(this, :key, JR.call(p_key, :jm_getBytes, []))
            __MODULE__.jm_init(this)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            PreLogUtil.jm_putOE(JR.get(l_commonStrings, :EXCEPTION), this, "AbCrypt(alg,key)", JR.lget(f, :e))
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_sunJce = SunJCE.jnew()
            Security.jm_addProvider(l_sunJce)
            l_keySpec = JR.call(KeySpecFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :algorithm), JR.get(this, :key)])
            l_keyFactory = SecretKeyFactory.jm_getInstance(JR.get(this, :algorithm))
            JR.rput(this, :secretKey, JR.call(l_keyFactory, :jm_generateSecret, [l_keySpec]))
            JR.rput(this, :cipher, Cipher.jm_getInstance(JR.get(this, :algorithm)))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            PreLogUtil.jm_putOE("init Failed", this, JR.get(l_commonStrings, :INIT), JR.lget(f, :e))
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_encrypt(this, p_array) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :cipher), :jm_init, [Cipher.jstatic_ENCRYPT_MODE(), JR.get(this, :secretKey)])
            l_ivArray = JR.call(JR.get(this, :secretKey), :jm_getEncoded, [])
            l_encrypted = JR.call(JR.get(this, :cipher), :jm_doFinal, [p_array])
            l_result = JR.anew(JR.int32(JR.alength(l_ivArray) + JR.alength(l_encrypted)), 0, "B")
            PreLogUtil.jm_put("ivArray Length: " <> JR.str(JR.alength(l_ivArray)), this, "encrypt")
            (jloop_n67842 = fn jloop_n67842, l_index ->
              if (l_index < JR.alength(l_ivArray)) do
                JR.aset(l_result, l_index, JR.aget(l_ivArray, l_index))
                jloop_n67842.(jloop_n67842, JR.int32(l_index + 1))
              end
            end
            jloop_n67842.(jloop_n67842, 0))
            (jloop_n67977 = fn jloop_n67977, l_index ->
              if (l_index < JR.alength(l_encrypted)) do
                JR.aset(l_result, JR.int32(l_index + JR.alength(l_ivArray)), JR.aget(l_encrypted, l_index))
                jloop_n67977.(jloop_n67977, JR.int32(l_index + 1))
              end
            end
            jloop_n67977.(jloop_n67977, 0))
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putOE("Encrypt Failed", this, "encrypt", JR.lget(f, :e))
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_decrypt(this, p_array) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :cipher), :jm_init, [Cipher.jstatic_DECRYPT_MODE(), JR.get(this, :secretKey)])
            l_ivArray = JR.anew(8, 0, "B")
            (jloop_n68389 = fn jloop_n68389, l_index ->
              if (l_index < 8) do
                JR.aset(l_ivArray, l_index, JR.aget(p_array, l_index))
                jloop_n68389.(jloop_n68389, JR.int32(l_index + 1))
              end
            end
            jloop_n68389.(jloop_n68389, 0))
            PreLogUtil.jm_put("ivArray Length: " <> JR.str(JR.alength(l_ivArray)), this, "encrypt")
            l_result = JR.anew(JR.int32(JR.alength(p_array) - JR.alength(l_ivArray)), 0, "B")
            (jloop_n68651 = fn jloop_n68651, l_index ->
              if (l_index < JR.alength(p_array)) do
                JR.aset(l_result, JR.int32(l_index - JR.alength(l_ivArray)), JR.aget(p_array, l_index))
                jloop_n68651.(jloop_n68651, JR.int32(l_index + 1))
              end
            end
            jloop_n68651.(jloop_n68651, JR.alength(l_ivArray)))
            l_decrypted = JR.call(JR.get(this, :cipher), :jm_doFinal, [l_result])
            throw({:jreturn, l_result})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putOE("decrypt Failed", this, "decrypt", JR.lget(f, :e))
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


