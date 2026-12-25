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

defmodule GameFrameRunnable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GameRunnable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :gameTickDisplayInfoSingleton, nil)
    JR.put(this, :allBinaryGameCanvas, nil)
    JR.put(this, :gameTickTimeDelayHelper, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :gameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.jm_getInstance())
        
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
    nil
  end


  def jnew(p_allBinaryGameCanvas) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_allBinaryGameCanvas)
    this
  end

  def jinit(this, p_allBinaryGameCanvas) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      GameRunnable.jinit(this)
      jinitfields(this)
        JR.rput(this, :allBinaryGameCanvas, p_allBinaryGameCanvas)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_allBinaryGameCanvas = JR.get(this, :allBinaryGameCanvas)
            JR.call(JR.call(l_allBinaryGameCanvas, :jm_getLoopTimeHelperP, []), :jm_setStartTime, [JR.call(JR.get(this, :gameTickTimeDelayHelper), :jm_setStartTime, [])])
            JR.call(JR.get(this, :gameTickDisplayInfoSingleton), :jm_update, [])
            JR.call(l_allBinaryGameCanvas, :jm_processGame, [])
            if (!JR.call(l_allBinaryGameCanvas, :jm_isRunning, []) || JR.call(l_allBinaryGameCanvas, :jm_isPaused, [])) do
                JR.call(l_allBinaryGameCanvas, :jm_notifyDonePainting, [])
            end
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


