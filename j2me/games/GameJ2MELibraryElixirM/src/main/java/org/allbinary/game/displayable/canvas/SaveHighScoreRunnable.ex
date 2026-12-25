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

defmodule SaveHighScoreRunnable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [J.Runnable]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :progressCanvas, nil)
    JR.put(this, :isLast, false)
    JR.put(this, :textBox, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :progressCanvas, ProgressCanvasFactory.jm_getInstance())
        
        
    nil
  end


  def jnew(p_isLast, p_textBox) when is_boolean(p_isLast) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_isLast, p_textBox)
    this
  end

  def jinit(this, p_isLast, p_textBox) when is_boolean(p_isLast) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :isLast, p_isLast)
        JR.rput(this, :textBox, p_textBox)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        try do
            if JR.get(this, :isLast) do
                JR.call(JR.get(this, :textBox), :jm_submit, [])
            else
                JR.call(JR.get(this, :textBox), :jm_saveHighScore, [])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(l_logUtil, :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "run", JR.lget(f, :e)])
            JR.call(JR.get(this, :progressCanvas), :jm_end, [])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


