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
# package org.allbinary.logic.system.security

defmodule AbCryptUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AbCryptUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :streamUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :streamUtil, StreamUtil.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AbCryptUtil.jstatic_instance()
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


  def jm_decrypt(this, p_inputStream, p_key) when (is_binary(p_key) or is_nil(p_key)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :outputStream, nil)
        try do
            JR.lset(f, :outputStream, JR.call(JR.get(this, :streamUtil), :jm_get, [p_inputStream, J.ByteArrayOutputStream.jnew(), JR.anew(16384, 0, "B")]))
            l_abCrypt = AbCrypt.jnew(JR.get(KeySpecFactory.jm_getInstance(), :DESEDE))
            JR.call(l_abCrypt, :jm_init, [p_key])
            throw({:jreturn, JR.call(l_abCrypt, :jm_decrypt, [JR.call(JR.lget(f, :outputStream), :jm_toByteArray, [])])})
        after
            JR.call(JR.get(this, :streamUtil), :jm_close, [JR.lget(f, :outputStream)])
            JR.call(JR.get(this, :streamUtil), :jm_close, [p_inputStream])
        end
    end)
  end
end


