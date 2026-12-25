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
# package org.allbinary.time

defmodule TimeDelayHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :startTime, 0)
    JR.put(this, :elapsedTimeAtPause, 0)
    JR.put(this, :delay, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :startTime, -1)
        JR.put(this, :elapsedTimeAtPause, J.Long.jstatic_MIN_VALUE())
        
    nil
  end


  def jnew(p_delay) when is_integer(p_delay) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_delay)
    this
  end

  def jinit(this, p_delay) when is_integer(p_delay) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :delay, p_delay)
        JR.call(this, :jm_setStartTimeTNT, [])
    end)
  end


  def jm_isTimeTNT(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_currentTime = :os.system_time(:millisecond)
        if (JR.int64(l_currentTime - JR.get(this, :startTime)) > JR.get(this, :delay)) do
            JR.put(this, :startTime, l_currentTime)
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isTimeSinceTNT(this, p_delay) when is_integer(p_delay) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_currentTime = :os.system_time(:millisecond)
        if (JR.int64(l_currentTime - JR.get(this, :startTime)) > p_delay) do
            JR.put(this, :startTime, l_currentTime)
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isTime(this, p_currentTime) when is_integer(p_currentTime) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.int64(p_currentTime - JR.get(this, :startTime)) > JR.get(this, :delay)) do
            JR.put(this, :startTime, p_currentTime)
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isTimeWithoutReset(this, p_currentTime) when is_integer(p_currentTime) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.int64(p_currentTime - JR.get(this, :startTime)) > JR.get(this, :delay)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isTimeSince(this, p_delay, p_currentTime) when is_integer(p_delay) and is_integer(p_currentTime) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.int64(p_currentTime - JR.get(this, :startTime)) > JR.get(this, :delay)) do
            JR.put(this, :startTime, p_currentTime)
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_getElapsedTNT(this) do
    _ = this
    JR.int64(:os.system_time(:millisecond) - JR.get(this, :startTime))
  end


  def jm_getElapsed(this, p_currentTime) when is_integer(p_currentTime) do
    _ = this
    JR.int64(p_currentTime - JR.get(this, :startTime))
  end


  def jm_isElapsed(this, p_currentTime, p_time) when is_integer(p_currentTime) and is_integer(p_time) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(this, :jm_getElapsed, [p_currentTime]) > p_time) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_isElapsedTNT(this, p_time) when is_integer(p_time) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(this, :jm_getElapsedTNT, []) > p_time) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_setStartTime(this, p_startTime) when is_integer(p_startTime) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :startTime, p_startTime)
    end)
  end


  def jm_getStartTime(this) do
    _ = this
    JR.get(this, :startTime)
  end


  def jm_setStartTimeTNT(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :startTime, :os.system_time(:millisecond))
    end)
  end


  def jm_pause(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :elapsedTimeAtPause, JR.call(this, :jm_getElapsedTNT, []))
        JR.put(this, :startTime, J.Long.jstatic_MAX_VALUE())
    end)
  end


  def jm_resume(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :elapsedTimeAtPause) != J.Long.jstatic_MIN_VALUE()) do
            JR.put(this, :startTime, JR.int64(:os.system_time(:millisecond) + JR.get(this, :elapsedTimeAtPause)))
            JR.put(this, :elapsedTimeAtPause, J.Long.jstatic_MIN_VALUE())
            JR.call(this, :jm_setStartTimeTNT, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_toStringAt(this, p_currentTime) when is_integer(p_currentTime) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_elapsed = JR.call(this, :jm_getElapsed, [p_currentTime])
        if (l_elapsed > 0) do
            l_commonLabels = CommonLabels.jm_getInstance()
            l_elapsedAsString = JR.str(l_elapsed)
            throw({:jreturn, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(l_commonLabels, :START)]), :jm_appendlong, [JR.get(this, :startTime)]), :jm_append, [JR.get(l_commonLabels, :CURRENT)]), :jm_appendlong, [p_currentTime]), :jm_append, [JR.get(l_commonLabels, :ELAPSED)]), :jm_append, [l_elapsedAsString]), :jm_toString, [])})
        else
            throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
        end
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_currentTime = :os.system_time(:millisecond)
        l_elapsed = JR.call(this, :jm_getElapsed, [l_currentTime])
        if (l_elapsed > 0) do
            l_commonLabels = CommonLabels.jm_getInstance()
            l_elapsedAsString = JR.str(l_elapsed)
            throw({:jreturn, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(l_commonLabels, :START)]), :jm_appendlong, [JR.get(this, :startTime)]), :jm_append, [JR.get(l_commonLabels, :CURRENT)]), :jm_appendlong, [l_currentTime]), :jm_append, [JR.get(l_commonLabels, :ELAPSED)]), :jm_append, [l_elapsedAsString]), :jm_toString, [])})
        else
            throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
        end
    end)
  end
end


