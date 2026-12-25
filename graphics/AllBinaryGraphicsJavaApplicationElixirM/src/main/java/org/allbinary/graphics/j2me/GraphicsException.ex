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
# package org.allbinary.graphics.j2me

defmodule GraphicsException do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: J.Exception
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :guiLog, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :guiLog, GuiLog.jm_getInstance())
    nil
  end


  def jnew(p_msg, p_className, p_method) when (is_binary(p_msg) or is_nil(p_msg)) and (is_binary(p_className) or is_nil(p_className)) and (is_binary(p_method) or is_nil(p_method)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_msg, p_className, p_method)
    this
  end

  def jnew(p_msg, p_obj, p_method) when (is_binary(p_msg) or is_nil(p_msg)) and (is_binary(p_method) or is_nil(p_method)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_msg, p_obj, p_method)
    this
  end

  def jinit(this, p_msg, p_className, p_method) when (is_binary(p_msg) or is_nil(p_msg)) and (is_binary(p_className) or is_nil(p_className)) and (is_binary(p_method) or is_nil(p_method)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        J.Exception.jinit(this, p_msg)
        GraphicsException.jinitfields(this)
        try do
            JR.call(JR.get(this, :guiLog), :jm_showDialog, [p_msg])
            JR.call(JR.get(this, :logUtil), :jm_put, [p_msg, p_className, p_method, this])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            nil
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jinit(this, p_msg, p_obj, p_method) when (is_binary(p_msg) or is_nil(p_msg)) and (is_binary(p_method) or is_nil(p_method)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        J.Exception.jinit(this, p_msg)
        GraphicsException.jinitfields(this)
        try do
            JR.call(JR.get(this, :guiLog), :jm_showDialog, [p_msg])
            JR.call(JR.get(this, :logUtil), :jm_put, [p_msg, p_obj, p_method, this])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            nil
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
  def jctors_3(), do: [{:jctor_N67540, [String, JObject, String]}, {:jctor_N67757, [String, String, String]}]


  def jctor_N67540(this, p_msg, p_obj, p_method) when (is_binary(p_msg) or is_nil(p_msg)) and (is_binary(p_method) or is_nil(p_method)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        J.Exception.jinit(this, p_msg)
        GraphicsException.jinitfields(this)
        try do
            JR.call(JR.get(this, :guiLog), :jm_showDialog, [p_msg])
            JR.call(JR.get(this, :logUtil), :jm_put, [p_msg, p_obj, p_method, this])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            nil
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jctor_N67757(this, p_msg, p_className, p_method) when (is_binary(p_msg) or is_nil(p_msg)) and (is_binary(p_className) or is_nil(p_className)) and (is_binary(p_method) or is_nil(p_method)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        J.Exception.jinit(this, p_msg)
        GraphicsException.jinitfields(this)
        try do
            JR.call(JR.get(this, :guiLog), :jm_showDialog, [p_msg])
            JR.call(JR.get(this, :logUtil), :jm_put, [p_msg, p_className, p_method, this])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            nil
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

end


