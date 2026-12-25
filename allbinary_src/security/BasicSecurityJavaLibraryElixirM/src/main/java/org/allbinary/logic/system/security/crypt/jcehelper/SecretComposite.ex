# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

defmodule SecretComposite do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseSecretComposite
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :byteUtil, nil)
    JR.put(this, :cipher, nil)
    JR.put(this, :secretKey, nil)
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


  def jnew(p_secretKey, p_cipher, p_key) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_secretKey, p_cipher, p_key)
    this
  end

  def jinit(this, p_secretKey, p_cipher, p_key) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      BaseSecretComposite.jinit(this)
      jinitfields(this)
        JR.rput(this, :secretKey, p_secretKey)
        JR.rput(this, :cipher, p_cipher)
        JR.rput(this, :key, p_key)
    end)
  end


  def jm_encrypt(this, p_array) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :array, p_array)
        JR.lset(f, :array, __MODULE__.jm_mutilate(this, JR.lget(f, :array)))
        JR.call(JR.get(this, :cipher), :jm_init, [Cipher.jstatic_ENCRYPT_MODE(), JR.get(this, :secretKey)])
        throw({:jreturn, JR.call(JR.get(this, :cipher), :jm_doFinal, [JR.lget(f, :array)])})
    end)
  end


  def jm_decrypt(this, p_array) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :cipher), :jm_init, [Cipher.jstatic_DECRYPT_MODE(), JR.get(this, :secretKey)])
        throw({:jreturn, __MODULE__.jm_mutilate(this, JR.call(JR.get(this, :cipher), :jm_doFinal, [p_array]))})
    end)
  end


  def jm_mutilate(this, p_array) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :array, p_array)
        (jloop_n66890 = fn jloop_n66890, l_index ->
          if (l_index < JR.alength(JR.get(this, :key))) do
            l_value = JR.aget(JR.get(this, :key), l_index)
            if ((JR.int32(l_value) < 8) && (JR.int32(l_value) > 0)) do
                JR.lset(f, :array, JR.call(JR.get(this, :byteUtil), :jm_xorByte, [JR.lget(f, :array), JR.int32(l_value)]))
            end
            jloop_n66890.(jloop_n66890, JR.int32(l_index + 1))
          end
        end
        jloop_n66890.(jloop_n66890, 0))
        throw({:jreturn, JR.lget(f, :array)})
    end)
  end
end


