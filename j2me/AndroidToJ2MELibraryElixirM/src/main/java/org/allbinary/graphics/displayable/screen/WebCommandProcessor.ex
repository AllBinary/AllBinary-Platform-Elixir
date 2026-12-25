#
# AllBinary Open License Version 1
# Copyright (c) 2022 AllBinary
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
# package org.allbinary.graphics.displayable.screen

defmodule WebCommandProcessor do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(WebCommandProcessor.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :aboutCommandProcessor, nil)
    JR.put(this, :WEB_VIEW_ACTIVITY, nil)
    JR.put(this, :list, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :aboutCommandProcessor, AboutCommandProcessor.jm_getInstance())
        JR.rput(this, :WEB_VIEW_ACTIVITY, "org.allbinary.android.activity.WebViewActivity")
        JR.rput(this, :list, BasicArrayListD.jnew())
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
    WebCommandProcessor.jstatic_instance()
  end


  def jm_process(this, p_midletCommandListener, p_command, p_canvas) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_context = JR.call(JR.get(this, :aboutCommandProcessor), :jm_getContext, [])
            l_intent = Intent.jnew(l_context, JR.call(JR.call(TsUtil.jm_getInstance(), :jm_getClassClassLoader, [this]), :jm_loadClass, [JR.get(this, :WEB_VIEW_ACTIVITY)]))
            JR.call(l_intent, :jm_putExtra, [JR.get(JR.get(this, :aboutCommandProcessor), :URL), JR.call(JR.get(this, :list), :jm_removeAt, [0])])
            JR.call(l_intent, :jm_setFlags, [Intent.jstatic_FLAG_ACTIVITY_NEW_TASK()])
            JR.call(l_context, :jm_startActivity, [l_intent])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "ClassNotFoundException", J.ClassNotFoundException) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "process", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


