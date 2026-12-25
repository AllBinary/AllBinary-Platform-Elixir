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

defmodule BasicCrypt do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [CryptInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :byteUtil, nil)
    JR.put(this, :key, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :byteUtil, ByteUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_keyAsString) when (is_binary(p_keyAsString) or is_nil(p_keyAsString)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_keyAsString)
    this
  end

  def jinit(this, p_keyAsString) when (is_binary(p_keyAsString) or is_nil(p_keyAsString)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.lset(f, :key, JR.get(NullUtil.jm_getInstance(), :NULL_BYTE_ARRAY))
        try do
            JR.lset(f, :key, JR.call(TsUtil.jm_getInstance(), :jm_getByteArray, [p_keyAsString]))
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
        JR.rput(this, :key, JR.lget(f, :key))
    end)
  end


  def jm_encrypt(this, p_array) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, JR.call(this, :jm_mutilate, [p_array])})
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
            throw({:jreturn, JR.call(this, :jm_mutilate, [p_array])})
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


  def jm_mutilate(this, p_array) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :array, p_array)
        JR.lset(f, :value, 0)
        (jloop_n67774 = fn jloop_n67774, l_index ->
          if (l_index < JR.alength(JR.get(this, :key))) do
            JR.lset(f, :value, JR.aget(JR.get(this, :key), l_index))
            JR.lset(f, :array, JR.call(JR.get(this, :byteUtil), :jm_xor, [JR.lget(f, :array), JR.lget(f, :value)]))
            jloop_n67774.(jloop_n67774, JR.int32(l_index + 1))
          end
        end
        jloop_n67774.(jloop_n67774, 0))
        throw({:jreturn, JR.lget(f, :array)})
    end)
  end
end


