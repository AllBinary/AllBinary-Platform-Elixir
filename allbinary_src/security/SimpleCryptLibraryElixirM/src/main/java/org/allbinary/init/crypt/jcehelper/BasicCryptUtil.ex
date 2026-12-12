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
# package org.allbinary.init.crypt.jcehelper

defmodule BasicCryptUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> BasicCryptUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :XML_START, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :tsUtil, TsUtil.jm_getInstance())
        JR.put(this, :XML_START, "<?xml")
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
    BasicCryptUtil.jstatic_instance()
  end


  def jm_getDecryptedInputStream(this, p_inputStream, p_cryptInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_buffer = J.ByteArrayOutputStream.jnew()
        JR.lset(f, :ch, 0)
        JR.jwhile(fn -> true end, fn ->
            JR.lset(f, :ch, JR.call(p_inputStream, :jm_read, []))
            if (JR.lget(f, :ch) == -1) do
                throw(:jbreak)
            end
            JR.call(l_buffer, :jm_write, [JR.lget(f, :ch)])
        end)
        l_decrypted = JR.call(p_cryptInterface, :jm_decrypt, [JR.call(l_buffer, :jm_toByteArray, [])])
        JR.lset(f, :decryptedString, JR.new_string(l_decrypted))
        l_index = JR.index_of(JR.lget(f, :decryptedString), JR.get(this, :XML_START))
        if (l_index > 0) do
            JR.lset(f, :decryptedString, JR.substring(JR.lget(f, :decryptedString), l_index))
        end
        throw({:jreturn, ByteArrayInputStream.jnew(JR.call(JR.get(this, :tsUtil), :jm_getByteArray, [JR.lget(f, :decryptedString)]))})
    end)
  end
end


