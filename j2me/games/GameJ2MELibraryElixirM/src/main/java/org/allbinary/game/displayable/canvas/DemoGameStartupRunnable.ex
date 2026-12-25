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
# package org.allbinary.game.displayable.canvas

defmodule DemoGameStartupRunnable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ABRunnable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_TYPE(), do: 4
  def jstatic_set_TYPE(value), do: JR.static_put(__MODULE__, :TYPE, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :demoCanvas, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_demoCanvas) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_demoCanvas)
    this
  end

  def jinit(this, p_demoCanvas) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      ABRunnable.jinit(this)
      jinitfields(this)
        JR.rput(this, :demoCanvas, p_demoCanvas)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(this, :jm_setRunning, [true])
            JR.call(JR.get(this, :demoCanvas), :jm_stopGameDemo, [])
            JR.call(JR.get(this, :demoCanvas), :jm_create, [])
            JR.call(JR.get(this, :demoCanvas), :jm_start, [])
            JR.call(this, :jm_setRunning, [false])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(this, :jm_setRunning, [false])
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :RUN), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getType(this) do
    _ = this
    DemoGameStartupRunnable.jstatic_TYPE()
  end
end


