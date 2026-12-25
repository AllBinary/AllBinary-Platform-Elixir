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
# package org.allbinary.content

defmodule CommandUriAction do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process), do: Command
  def jparam_type(:jm_getIntent), do: Command
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CommandUriAction.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :hashtable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :hashtable, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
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
    CommandUriAction.jstatic_instance()
  end


  def jm_add(this, p_command, p_url) when (is_binary(p_url) or is_nil(p_url)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :hashtable), :jm_put, [p_command, p_url])
    end)
  end


  def jm_process(this, p_command) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_intent = JR.call(this, :jm_getIntent, [p_command])
            JR.call(JR.call(ResourceUtil.jm_getInstance(), :jm_getContext, []), :jm_startActivity, [l_intent])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :PROCESS), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getIntent(this, p_command) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_url = JR.call(JR.get(this, :hashtable), :jm_get, [p_command])
        l_uri = Uri.jm_parse(l_url)
        l_intent = Intent.jnew(Intent.jstatic_ACTION_VIEW(), l_uri)
        throw({:jreturn, l_intent})
    end)
  end
end


