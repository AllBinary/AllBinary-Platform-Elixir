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
# package org.allbinary.logic.communication.http

defmodule AcceptableResponseGenerator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_get), do: HttpServletRequest
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AcceptableResponseGenerator.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AcceptableResponseGenerator.jstatic_instance()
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


  def jm_get(this, p_httpServletRequest) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_commonStrings = CommonStrings.jm_getInstance()
        try do
            l_acceptableResponseUtil = AcceptableResponseUtil.jm_getInstance()
            l_acceptable = JR.call(p_httpServletRequest, :jm_getHeader, ["accept"])
            JR.lset(f, :result, JR.call(l_acceptableResponseUtil, :jm_getTagName, [0]))
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTP)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Request Type: " <> JR.str(l_acceptable), this, JR.get(l_commonStrings, :GET)])
            end
            if (l_acceptable != nil) do
                l_size = JR.call(l_acceptableResponseUtil, :jm_size, [])
                (jloop_n68791 = fn jloop_n68791, l_index ->
                  if (l_index < l_size) do
                    if (JR.call(l_acceptable, :jm_compareTo, [JR.call(l_acceptableResponseUtil, :jm_get, [l_index])]) == 0) do
                        JR.lset(f, :result, JR.call(l_acceptableResponseUtil, :jm_getTagName, [l_index]))
                    end
                    jloop_n68791.(jloop_n68791, JR.int32(l_index + 1))
                  end
                end
                jloop_n68791.(jloop_n68791, 0))
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTP)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Response Type: " <> JR.str(JR.lget(f, :result)), this, JR.get(l_commonStrings, :GET)])
            end
            throw({:jreturn, JR.lget(f, :result)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :HTTPERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :GET), JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


