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

defmodule KeySpecFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(KeySpecFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :DES, nil)
    JR.put(this, :DESEDE, nil)
    JR.put(this, :BLOWFISH, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :DES, "DES")
        JR.rput(this, :DESEDE, "DESede")
        JR.rput(this, :BLOWFISH, "Blowfish")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    KeySpecFactory.jstatic_instance()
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


  def jm_getInstance(this, p_algorithm, p_keyData) when (is_binary(p_algorithm) or is_nil(p_algorithm)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_tsUtil = TsUtil.jm_getInstance()
            if (JR.call(l_tsUtil, :jm_compareTo, [p_algorithm, JR.get(this, :DES)]) == 0) do
                throw({:jreturn, DESKeySpec.jnew(p_keyData)})
            else
                if (JR.call(l_tsUtil, :jm_compareTo, [p_algorithm, JR.get(this, :DESEDE)]) == 0) do
                throw({:jreturn, DESedeKeySpec.jnew(p_keyData)})
            else
                throw({:jexception, JR.exception("RuntimeException", "")})
            end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            PreLogUtil.jm_putOE(JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :GET_INSTANCE), JR.lget(f, :e))
            throw({:jexception, JR.exception("RuntimeException", "")})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


