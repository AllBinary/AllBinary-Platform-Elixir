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

defmodule ScoreComparator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [RecordComparator]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :isHighestBest, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_isHighestBest) when is_boolean(p_isHighestBest) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_isHighestBest)
    this
  end

  def jinit(this, p_isHighestBest) when is_boolean(p_isHighestBest) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :isHighestBest, p_isHighestBest)
    end)
  end


  def jm_getBestScore(this) do
    _ = this
    (if JR.get(this, :isHighestBest), do: J.Long.jstatic_MAX_VALUE(), else: 0)
  end


  def jm_compare(this, p_recordOne, p_recordTwo) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_byteArrayInputStreamOne = ByteArrayInputStream.jnew(p_recordOne)
        l_inputStreamOne = DataInputStream.jnew(l_byteArrayInputStreamOne)
        l_byteArrayInputStreamTwo = ByteArrayInputStream.jnew(p_recordTwo)
        l_inputStreamTwo = DataInputStream.jnew(l_byteArrayInputStreamTwo)
        JR.lset(f, :scoreOne, 0)
        JR.lset(f, :scoreTwo, 0)
        try do
            JR.call(l_inputStreamOne, :jm_readUTF, [])
            JR.call(l_inputStreamTwo, :jm_readUTF, [])
            JR.lset(f, :scoreOne, JR.call(l_inputStreamOne, :jm_readLong, []))
            JR.lset(f, :scoreTwo, JR.call(l_inputStreamTwo, :jm_readLong, []))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "EOFException", J.EOFException) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, "compare", JR.lget(f, :e)])
                    JR.exception_is(jexception, "IOException", J.IOException) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, "compare", JR.lget(f, :e)])
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, "compare", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
        if JR.get(this, :isHighestBest) do
            throw({:jreturn, JR.call(this, :jm_getHighTooLow, [JR.lget(f, :scoreOne), JR.lget(f, :scoreTwo)])})
        else
            throw({:jreturn, JR.call(this, :jm_getLowTooHigh, [JR.lget(f, :scoreOne), JR.lget(f, :scoreTwo)])})
        end
    end)
  end


  def jm_getHighTooLow(this, p_scoreOne, p_scoreTwo) when is_integer(p_scoreOne) and is_integer(p_scoreTwo) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_scoreOne > p_scoreTwo) do
            throw({:jreturn, RecordComparator.jstatic_PRECEDES()})
        else
            if (p_scoreOne < p_scoreTwo) do
            throw({:jreturn, RecordComparator.jstatic_FOLLOWS()})
        else
            throw({:jreturn, RecordComparator.jstatic_EQUIVALENT()})
        end
        end
    end)
  end


  def jm_getLowTooHigh(this, p_scoreOne, p_scoreTwo) when is_integer(p_scoreOne) and is_integer(p_scoreTwo) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_scoreOne < p_scoreTwo) do
            throw({:jreturn, RecordComparator.jstatic_PRECEDES()})
        else
            if (p_scoreOne > p_scoreTwo) do
            throw({:jreturn, RecordComparator.jstatic_FOLLOWS()})
        else
            throw({:jreturn, RecordComparator.jstatic_EQUIVALENT()})
        end
        end
    end)
  end
end


