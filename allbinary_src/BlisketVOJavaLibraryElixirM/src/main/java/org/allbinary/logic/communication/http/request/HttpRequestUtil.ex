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
# package org.allbinary.logic.communication.http.request

defmodule HttpRequestUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getLastSeparatorIndex), do: String
  def jparam_type(:jm_generateFileName), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(HttpRequestUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    HttpRequestUtil.jstatic_instance()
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


  def jm_getLastSeparatorIndex(this, p_requestPath) when (is_binary(p_requestPath) or is_nil(p_requestPath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :beginIndex, JR.call(p_requestPath, :jm_lastIndexOf, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR)]))
        if (JR.lget(f, :beginIndex) < 0) do
            JR.lset(f, :beginIndex, JR.call(p_requestPath, :jm_lastIndexOf, ["\\"]))
        end
        throw({:jreturn, JR.lget(f, :beginIndex)})
    end)
  end


  def jm_generateFileName(this, p_requestPath) when (is_binary(p_requestPath) or is_nil(p_requestPath)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_beginIndex = JR.call(this, :jm_getLastSeparatorIndex, [p_requestPath])
        if (l_beginIndex < 0) do
            throw({:jreturn, p_requestPath})
        else
            throw({:jreturn, JR.substring(p_requestPath, JR.int32(l_beginIndex + 1))})
        end
    end)
  end
end


