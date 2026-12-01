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

defmodule PCClipWavPlayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: BasicPlayer
  def jinterfaces(), do: [LineListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_create), do: AudioInputStream
  def jparam_type(:jm_getControl), do: String
  def jparam_type(:jm_update), do: LineEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :audioInputStream, nil)
    JR.put(this, :clip, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        
        
    nil
  end


  def jnew(p_inputStream) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_inputStream)
    this
  end

  def jinit(this, p_inputStream) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :inputStream, p_inputStream)
      BasicPlayer.jinit(this)
      jinitfields(this)
        JR.lset(f, :audioInputStream, AudioInputStream.jnew(ByteArrayInputStream.jnew(JR.get(NullUtil.jm_getInstance(), :NULL_BYTE_ARRAY)), NullAudioFormat.jstatic_NULL_AUDIO_FORMAT(), 0))
        JR.lset(f, :clip, NullClip.jnew())
        try do
            JR.lset(f, :audioInputStream, AudioSystem.jm_getAudioInputStream(JR.lget(f, :inputStream)))
            JR.lset(f, :clip, JR.call(this, :jm_create, [JR.lget(f, :audioInputStream)]))
            if (JR.lget(f, :clip) == nil) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Clip was null", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.exception("Exception", "")])
                throw({:jexception, JR.exception("RuntimeException", "")})
            end
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
        end
        JR.put(this, :audioInputStream, JR.lget(f, :audioInputStream))
        JR.put(this, :clip, JR.lget(f, :clip))
    end)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(MusicThreadPool.jm_getInstance(), :jm_runTask, [PCClipWavPlayer_Anon_close_1.jnew(this)])
    end)
  end


  def jm_close2(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :clip), :jm_drain, [])
        JR.call(JR.get(this, :clip), :jm_flush, [])
        JR.call(JR.get(this, :clip), :jm_close, [])
    end)
  end


  def jm_getContentType(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
    end)
  end


  def jm_start(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(MusicThreadPool.jm_getInstance(), :jm_runTask, [PCClipWavPlayer_Anon_start_1.jnew(this)])
    end)
  end


  def jm_start2(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :clip), :jm_setFramePosition, [0])
        JR.call(JR.get(this, :clip), :jm_loop, [JR.call(this, :jm_getLoopCount, [])])
        JR.call(JR.get(this, :clip), :jm_start, [])
        JR.scall(BasicPlayer, :jm_start, [this])
    end)
  end


  def jm_create(this, p_audioInputStream) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :audioInputStream, p_audioInputStream)
        JR.lset(f, :clip, AudioSystem.jm_getClip())
        JR.call(JR.lget(f, :clip), :jm_addLineListener, [this])
        JR.call(JR.lget(f, :clip), :jm_open, [JR.lget(f, :audioInputStream)])
        throw({:jreturn, JR.lget(f, :clip)})
    end)
  end


  def jm_stop(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(MusicThreadPool.jm_getInstance(), :jm_runTask, [PCClipWavPlayer_Anon_stop_1.jnew(this)])
    end)
  end


  def jm_stop2(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :clip), :jm_stop, [])
        JR.scall(BasicPlayer, :jm_stop, [this])
    end)
  end


  def jm_getControl(this, p_controlType) when (is_binary(p_controlType) or is_nil(p_controlType)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :controlType, p_controlType)
        throw({:jreturn, NullControl.jnew()})
    end)
  end

  def jm_getControl(this, a1), do: JR.scall(BasicPlayer, :jm_getControl, [this, a1])


  def jm_getControls(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.anew(0, nil)})
    end)
  end


  def jm_setVolume(this, p_leftVolume, p_rightVolume) when is_integer(p_leftVolume) and is_integer(p_rightVolume) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :leftVolume, p_leftVolume)
      JR.lset(f, :rightVolume, p_rightVolume)
        JR.call(this, :jm_setVolumeF, [(((JR.lget(f, :leftVolume) * 1.0)) / 100.0)])
    end)
  end

  def jm_setVolume(this, a1, a2), do: JR.scall(BasicPlayer, :jm_setVolume, [this, a1, a2])


  def jm_getVolume(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :masterGainFloatControl, JR.call(JR.get(this, :clip), :jm_getControl, [JR.get(FloatControl.jstatic_Type(), :MASTER_GAIN)]))
        throw({:jreturn, (:math.pow(10.0, (JR.call(JR.lget(f, :masterGainFloatControl), :jm_getValue, []) / 20.0)) * 1.0)})
    end)
  end


  def jm_setVolumeF(this, p_volume) when is_number(p_volume) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :volume, p_volume)
        if ((JR.lget(f, :volume) < 0.0) || (JR.lget(f, :volume) > 1.0)) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Volume: " <> JR.str(JR.lget(f, :volume)))})
        end
        JR.lset(f, :masterGainFloatControl, JR.call(JR.get(this, :clip), :jm_getControl, [JR.get(FloatControl.jstatic_Type(), :MASTER_GAIN)]))
        JR.call(JR.lget(f, :masterGainFloatControl), :jm_setValue, [(20.0 * (:math.log10(JR.lget(f, :volume)) * 1.0))])
    end)
  end

  def jm_setVolumeF(this, a1), do: JR.scall(BasicPlayer, :jm_setVolumeF, [this, a1])


  def jm_getDuration(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.divide(JR.call(JR.get(this, :clip), :jm_getMicrosecondLength, []), 1000)})
    end)
  end


  def jm_update(this, p_event) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :event, p_event)
        if JR.call(JR.call(JR.lget(f, :event), :jm_getType, []), :jm_equals, [JR.get(LineEvent.jstatic_Type(), :STOP)]) do
            JR.lset(f, :size, JR.call(JR.get(this, :listenersList), :jm_size, []))
            JR.lset(f, :index, 0)
            JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
                JR.lset(f, :listener, JR.call(JR.get(this, :listenersList), :jm_get, [JR.lget(f, :size)]))
                JR.call(JR.lget(f, :listener), :jm_playerUpdate, [this, PlayerListener.jstatic_END_OF_MEDIA(), nil])
            end)
        end
    end)
  end
end


