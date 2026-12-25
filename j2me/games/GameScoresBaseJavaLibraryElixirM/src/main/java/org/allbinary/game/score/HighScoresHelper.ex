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
# package org.allbinary.game.score

defmodule HighScoresHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HighScoresHelperBase
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :circularIndexUtil, nil)
    JR.put(this, :lastIndex, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :circularIndexUtil, CircularIndexUtil.jm_createInstanceAt(0, 0))
        JR.put(this, :lastIndex, -1)
    nil
  end

  def jinit(this) do
    HighScoresHelperBase.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_setHighScoresArray(this, p_highScoresArrayP) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(HighScoresHelperBase, :jm_setHighScoresArray, [this, p_highScoresArrayP])
        JR.call(JR.get(this, :circularIndexUtil), :jm_setSize, [JR.alength(JR.get(this, :highScoresArrayP))])
    end)
  end


  def jm_getNextHighScores(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :highScores, JR.aget(JR.get(this, :highScoresArrayP), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])))
        JR.lset(f, :index, 0)
        JR.jwhile(fn -> ((((JR.call(JR.lget(f, :highScores), :jm_getTotal, []) < 1) || (JR.get(this, :lastIndex) == JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])))) && (JR.lget(f, :index) < JR.alength(JR.get(this, :highScoresArrayP)))) end, fn ->
            JR.call(JR.get(this, :circularIndexUtil), :jm_next, [])
            JR.lset(f, :highScores, JR.aget(JR.get(this, :highScoresArrayP), JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])))
            JR.lpostinc(f, :index, 1, :int32)
        end)
        JR.put(this, :lastIndex, JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, []))
        throw({:jreturn, JR.lget(f, :highScores)})
    end)
  end


  def jm_isAnyHighScores(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.alength(JR.get(this, :highScoresArrayP)) < 1) do
            throw({:jreturn, false})
        end
        JR.lset(f, :anyScores, false)
        JR.lset(f, :highScores, nil)
        (jloop_n67301 = fn jloop_n67301, l_index ->
          if (l_index >= 0) do
            JR.lset(f, :highScores, JR.aget(JR.get(this, :highScoresArrayP), l_index))
            if (JR.call(JR.lget(f, :highScores), :jm_getTotal, []) > 0) do
                JR.lset(f, :anyScores, true)
            end
            jloop_n67301.(jloop_n67301, JR.int32(l_index - 1))
          end
        end
        jloop_n67301.(jloop_n67301, JR.int32(JR.alength(JR.get(this, :highScoresArrayP)) - 1)))
        throw({:jreturn, JR.lget(f, :anyScores)})
    end)
  end
end


