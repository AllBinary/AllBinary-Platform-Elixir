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
# package org.allbinary.game.score.displayable

defmodule HighScoreRunnable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ARunnable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :highScoresCanvas, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_highScoresCanvas) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_highScoresCanvas)
    this
  end

  def jinit(this, p_highScoresCanvas) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      ARunnable.jinit(this)
      jinitfields(this)
        JR.rput(this, :highScoresCanvas, p_highScoresCanvas)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_commonStrings = CommonStrings.jm_getInstance()
        l_logUtil = LogUtil.jm_getInstance()
        l_highScoresCanvas = JR.get(this, :highScoresCanvas)
        try do
            l_isHTML = J2MEUtil.jm_isHTML()
            if !l_isHTML do
                JR.jwhile(fn -> !JR.get(l_highScoresCanvas, :hasPainted) end, fn ->
                    nil
                end)
                JR.put(l_highScoresCanvas, :hasPainted, false)
            end
            l_stringMaker = StringMaker.jnew()
            l_systemWrapper = ABSystemWrapper.jm_getInstance()
            l_currentTimeMillis = JR.call(l_systemWrapper, :jm_currentTimeMillis, [])
            JR.call(l_logUtil, :jm_putF, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, ["HighScoresCanvas - Request repaint to be sure: "]), :jm_appendlong, [l_currentTimeMillis]), :jm_toString, []), this, JR.get(l_commonStrings, :RUN)])
            JR.call(JR.get(l_highScoresCanvas, :repaintBehavior), :jm_onChangeRepaint, [l_highScoresCanvas])
            if !l_isHTML do
                JR.jwhile(fn -> !JR.get(l_highScoresCanvas, :hasPainted) end, fn ->
                    nil
                end)
            end
            JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
            JR.call(l_logUtil, :jm_putF, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, ["HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: "]), :jm_appendlong, [l_currentTimeMillis]), :jm_toString, []), this, JR.get(l_commonStrings, :RUN)])
            JR.call(l_highScoresCanvas, :jm_executeUpdate, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(l_logUtil, :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :RUN), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


