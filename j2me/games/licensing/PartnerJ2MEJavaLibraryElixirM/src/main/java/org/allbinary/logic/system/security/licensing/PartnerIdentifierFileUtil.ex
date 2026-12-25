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
# package org.allbinary.logic.system.security.licensing

defmodule PartnerIdentifierFileUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(PartnerIdentifierFileUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :FILE_NAME, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :FILE_NAME, "partner.txt")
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
    JR.class_init(__MODULE__)
    PartnerIdentifierFileUtil.jstatic_instance()
  end


  def jm_get(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_resourceUtil = ResourceUtil.jm_getInstance()
            l_inputStream = JR.call(l_resourceUtil, :jm_getResourceAsStream, [JR.get(this, :FILE_NAME)])
            l_inputStreamReader = InputStreamReader.jnew(l_inputStream)
            l_chars = JR.anew(30, 0, "C")
            l_size = JR.call(l_inputStreamReader, :jm_read, [l_chars])
            JR.lset(f, :partnerString, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            if (l_size > 0) do
                JR.lset(f, :partnerString, JR.from_chars(l_chars, 0, l_size))
            end
            JR.call(l_inputStreamReader, :jm_close, [])
            throw({:jreturn, JR.lget(f, :partnerString)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :GET), JR.lget(f, :e)])
            throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :NULL_STRING)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


