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

defmodule AbCrypt do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [CryptInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :tsUtil, nil)
    JR.put(this, :secretComposite, nil)
    JR.put(this, :algorithm, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :secretComposite, BaseSecretComposite.jstatic_NULL_SECRET_COMPOSITE())
        
    nil
  end


  def jnew(p_algorithm) when (is_binary(p_algorithm) or is_nil(p_algorithm)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_algorithm)
    this
  end

  def jinit(this, p_algorithm) when (is_binary(p_algorithm) or is_nil(p_algorithm)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :algorithm, p_algorithm)
    end)
  end


  def jm_init(this, p_keyAsString) when (is_binary(p_keyAsString) or is_nil(p_keyAsString)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_commonStrings = CommonStrings.jm_getInstance()
        try do
            try do
                Security.jm_addProvider(BouncyCastleProvider.jnew())
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                PreLogUtil.jm_putOE(JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :INIT), JR.lget(f, :e))
                        true -> throw({:jexception, jexception})
                    end
            end
            l_key = JR.call(JR.get(this, :tsUtil), :jm_getByteArray, [p_keyAsString])
            l_keySpec = JR.call(KeySpecFactory.jm_getInstance(), :jm_getInstance, [JR.get(this, :algorithm), l_key])
            l_keyFactory = SecretKeyFactory.jm_getInstance(JR.get(this, :algorithm))
            l_secretKey = JR.call(l_keyFactory, :jm_generateSecret, [l_keySpec])
            l_cipher = Cipher.jm_getInstance(JR.get(this, :algorithm))
            JR.rput(this, :secretComposite, SecretComposite.jnew(l_secretKey, l_cipher, l_key))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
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
            throw({:jreturn, JR.call(JR.get(this, :secretComposite), :jm_encrypt, [p_array])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putOE("Encrypt Failed", this, "encrypt", JR.lget(f, :e))
            throw({:jreturn, JR.get(NullUtil.jm_getInstance(), :NULL_BYTE_ARRAY)})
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
            throw({:jreturn, JR.call(JR.get(this, :secretComposite), :jm_decrypt, [p_array])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putOE("decrypt Failed", this, "decrypt", JR.lget(f, :e))
            throw({:jreturn, JR.get(NullUtil.jm_getInstance(), :NULL_BYTE_ARRAY)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


