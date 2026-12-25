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
# package org.allbinary.media.audio

#BasicPlayerMIDP2
defmodule PlayerComposite do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [Controllable, Player]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addPlayerListener), do: PlayerListener
  def jparam_type(:jm_removePlayerListener), do: PlayerListener
  def jparam_type(:jm_setTimeBase), do: TimeBase
  def jparam_type(:jm_getControl), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :player, nil)
    JR.put(this, :timeElapsedHelper, nil)
    JR.put(this, :gameTickTimeDelayHelper, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        JR.rput(this, :timeElapsedHelper, TimeDelayHelper.jnew(0))
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
    nil
  end


  def jnew(p_player, p_repeatTime) when is_integer(p_repeatTime) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_player, p_repeatTime)
    this
  end

  def jinit(this, p_player, p_repeatTime) when is_integer(p_repeatTime) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :player, p_player)
        JR.put(JR.get(this, :timeElapsedHelper), :delay, p_repeatTime)
    end)
  end


  def jm_addPlayerListener(this, p_playerListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :player), :jm_addPlayerListener, [p_playerListener])
    end)
  end


  def jm_removePlayerListener(this, p_playerListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :player), :jm_removePlayerListener, [p_playerListener])
    end)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :player), :jm_close, [])
    end)
  end


  def jm_deallocate(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :player), :jm_deallocate, [])
    end)
  end


  def jm_getContentType(this) do
    _ = this
    JR.call(JR.get(this, :player), :jm_getContentType, [])
  end


  def jm_getDuration(this) do
    _ = this
    JR.call(JR.get(this, :player), :jm_getDuration, [])
  end


  def jm_getMediaTime(this) do
    _ = this
    JR.call(JR.get(this, :player), :jm_getMediaTime, [])
  end


  def jm_getTimeBase(this) do
    _ = this
    JR.call((JR.get(this, :player)), :jm_getTimeBase, [])
  end


  def jm_setTimeBase(this, p_timeBase) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call((JR.get(this, :player)), :jm_setTimeBase, [p_timeBase])
    end)
  end


  def jm_prefetch(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :player), :jm_prefetch, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "prefetch", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_realize(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :player), :jm_realize, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "realize", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getState(this) do
    _ = this
    JR.call(JR.get(this, :player), :jm_getState, [])
  end


  def jm_setLoopCount(this, p_count) when is_integer(p_count) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :player), :jm_setLoopCount, [p_count])
    end)
  end


  def jm_setMediaTime(this, p_now) when is_integer(p_now) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, JR.call(JR.get(this, :player), :jm_setMediaTime, [p_now])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "setMediaTime", JR.lget(f, :e)])
            throw({:jreturn, -1})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_start(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(JR.get(this, :timeElapsedHelper), :jm_isTime, [JR.get(JR.get(this, :gameTickTimeDelayHelper), :startTime)]) do
                JR.call(JR.get(this, :player), :jm_start, [])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :START_METHOD_NAME), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_stop(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :player), :jm_stop, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "stop", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getControl(this, p_controlType) when (is_binary(p_controlType) or is_nil(p_controlType)) do
    _ = this
    JR.call(JR.get(this, :player), :jm_getControl, [p_controlType])
  end


  def jm_getControls(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_setVolume(this, p_leftVolume, p_rightVolume) when is_integer(p_leftVolume) and is_integer(p_rightVolume) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_controllable2 = (JR.get(this, :player))
        JR.call(l_controllable2, :jm_setVolume, [p_leftVolume, p_rightVolume])
    end)
  end


  def jm_getPlayerP(this) do
    _ = this
    JR.get(this, :player)
  end
end


