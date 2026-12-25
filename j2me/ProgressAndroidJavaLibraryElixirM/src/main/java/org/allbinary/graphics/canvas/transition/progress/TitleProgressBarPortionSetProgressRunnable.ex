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
# package org.allbinary.graphics.canvas.transition.progress

defmodule TitleProgressBarPortionSetProgressRunnable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ProgressRunnable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jnew(p_midletActivity, p_progressCanvas) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_midletActivity, p_progressCanvas)
    this
  end

  def jinit(this, p_midletActivity, p_progressCanvas) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ProgressRunnable.jinit(this, p_midletActivity, p_progressCanvas)
        TitleProgressBarPortionSetProgressRunnable.jinitfields(this)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_progressCanvas = JR.get(this, :progressCanvas)
            JR.call(JR.get(this, :midletActivity), :jm_onSetProgress, [JR.int32(JR.d2i(((JR.call(JR.get(this, :progressCanvas), :jm_getValue, []) + JR.fdiv(JR.call(JR.get(this, :progressCanvas), :jm_getMaxValue, []), JR.i2f(JR.call(l_progressCanvas, :jm_getPortion, []))))))), JR.call(JR.get(this, :progressCanvas), :jm_getText, [])])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :RUN), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


