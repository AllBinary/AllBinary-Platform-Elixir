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

defmodule AndroidMediaPlayerWrapper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicPlayer
  def jstatic_method?(:jm_createPlayerWrapper, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addPlayerListener), do: PlayerListener
  def jparam_type(:jm_removePlayerListener), do: PlayerListener
  def jparam_type(:jm_update), do: String
  def jparam_type(:jm_setMediaPlayer), do: MediaPlayer
  def jparam_type(_), do: nil

def jstatic_NULL_ANDROID_MEDIA_PLAYER_WRAPPER(), do: JR.static_get(__MODULE__, :NULL_ANDROID_MEDIA_PLAYER_WRAPPER, fn -> nil end)
  def jstatic_set_NULL_ANDROID_MEDIA_PLAYER_WRAPPER(value), do: JR.static_put(__MODULE__, :NULL_ANDROID_MEDIA_PLAYER_WRAPPER, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_ANDROID_MEDIA_PLAYER_WRAPPER, fn -> jstatic_set_NULL_ANDROID_MEDIA_PLAYER_WRAPPER(AndroidMediaPlayerWrapper.jm_createPlayerWrapper()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :mediaPlayer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :mediaPlayer, NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER())
    nil
  end


  def jm_createPlayerWrapper() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, AndroidMediaPlayerWrapper.jnew(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.exception("RuntimeException", "")})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jnew(p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_resource)
    this
  end

  def jinit(this, p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      BasicPlayer.jinit(this)
      jinitfields(this)
        try do
            if (p_resource == JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)) do
                nil
            else
                l_resourceUtil = ResourceUtil.jm_getInstance()
                l_mediaPlayer = MediaPlayer.jm_create(JR.call(l_resourceUtil, :jm_getContext, []), JR.call(JR.call(l_resourceUtil, :jm_getResourceId, [p_resource]), :jm_intValue, []))
                if (l_mediaPlayer == nil) do
                    throw({:jexception, JR.exception("Exception", JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Failed to create media player for: "]), :jm_append, [p_resource]), :jm_append, [" with id: "]), :jm_append, [JR.call(JR.call(l_resourceUtil, :jm_getResourceId, [p_resource]), :jm_toString, [])]), :jm_toString, []))})
                end
                JR.call(this, :jm_setMediaPlayer, [l_mediaPlayer])
                JR.call(JR.get(this, :mediaPlayer), :jm_setLooping, [false])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) <> JR.str(p_resource), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_setLoopCount(this, p_count) when is_integer(p_count) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicPlayer, :jm_setLoopCount, [this, p_count])
        if ((JR.get(this, :mediaPlayer) != NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER()) && (JR.get(this, :mediaPlayer) != nil)) do
            if (p_count == 0) do
                JR.call(JR.get(this, :mediaPlayer), :jm_setLooping, [false])
            else
                nil
            end
        end
    end)
  end

  def jm_setLoopCount(this, a1), do: JR.scall(BasicPlayer, :jm_setLoopCount, [this, a1])


  def jm_addPlayerListener(this, p_playerListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicPlayer, :jm_addPlayerListener, [this, p_playerListener])
    end)
  end


  def jm_removePlayerListener(this, p_playerListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicPlayer, :jm_removePlayerListener, [this, p_playerListener])
    end)
  end


  def jm_getState(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :mediaPlayer), :jm_isPlaying, []) do
            throw({:jreturn, Player.jstatic_STARTED()})
        else
            throw({:jreturn, Player.jstatic_PREFETCHED()})
        end
    end)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :mediaPlayer), :jm_release, [])
            JR.rput(this, :mediaPlayer, NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER())
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CLOSE), JR.lget(f, :e)])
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
            if JR.call(JR.get(this, :mediaPlayer), :jm_isPlaying, []) do
                JR.call(JR.get(this, :mediaPlayer), :jm_pause, [])
                JR.call(JR.get(this, :mediaPlayer), :jm_seekTo, [0])
            end
            JR.call(JR.get(this, :mediaPlayer), :jm_start, [])
            JR.scall(BasicPlayer, :jm_start, [this])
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
            JR.call(JR.get(this, :mediaPlayer), :jm_stop, [])
            JR.call(JR.get(this, :mediaPlayer), :jm_prepare, [])
            JR.scall(BasicPlayer, :jm_stop, [this])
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


  def jm_update(this, p_event) when (is_binary(p_event) or is_nil(p_event)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["LineEvent: " <> JR.str(p_event), this, JR.get(JR.get(this, :commonStrings), :UPDATE)])
        l_size = JR.call(JR.get(this, :listenersList), :jm_size, [])
        (jloop_n75612 = fn jloop_n75612, l_index ->
          if (l_index < l_size) do
            l_listener = JR.aget(JR.get(JR.get(this, :listenersList), :objectArray), l_index)
            JR.call(l_listener, :jm_playerUpdate, [this, p_event, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)])
            jloop_n75612.(jloop_n75612, JR.int32(l_index + 1))
          end
        end
        jloop_n75612.(jloop_n75612, 0))
    end)
  end

  def jm_update(this, a1), do: JR.scall(BasicPlayer, :jm_update, [this, a1])


  def jm_setVolume(this, p_leftVolume, p_rightVolume) when is_integer(p_leftVolume) and is_integer(p_rightVolume) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :mediaPlayer), :jm_setVolume, [((JR.i2f(p_leftVolume)) / 100.0), ((JR.i2f(p_rightVolume)) / 100.0)])
    end)
  end

  def jm_setVolume(this, a1, a2), do: JR.scall(BasicPlayer, :jm_setVolume, [this, a1, a2])


  def jm_getDuration(this) do
    _ = this
    JR.call(JR.get(this, :mediaPlayer), :jm_getDuration, [])
  end


  def jm_setMediaPlayer(this, p_mediaPlayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :mediaPlayer, p_mediaPlayer)
    end)
  end


  def jm_getMediaPlayer(this) do
    _ = this
    JR.get(this, :mediaPlayer)
  end
end


