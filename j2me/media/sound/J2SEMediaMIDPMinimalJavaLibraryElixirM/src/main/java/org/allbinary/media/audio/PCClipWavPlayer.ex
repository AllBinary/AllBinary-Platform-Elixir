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

  def jrc(), do: 1
  def jsuper(), do: BasicPlayer
  def jinterfaces(), do: [LineListener, RateControl]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getControl), do: String
  def jparam_type(:jm_update), do: LineEvent
  def jparam_type(_), do: nil

def jstatic_NORMAL_RATE(), do: 100000
  def jstatic_set_NORMAL_RATE(value), do: JR.static_put(__MODULE__, :NORMAL_RATE, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :clip, nil)
    JR.put(this, :sourceFormat, nil)
    JR.put(this, :samples, nil)
    JR.put(this, :rate, 0)
    JR.put(this, :nextStartMicros, 0)
    JR.put(this, :request, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :clip, NullClip.jnew())
        JR.rput(this, :sourceFormat, NullAudioFormat.jstatic_NULL_AUDIO_FORMAT())
        JR.rput(this, :samples, JR.get(NullUtil.jm_getInstance(), :NULL_BYTE_ARRAY))
        JR.put(this, :rate, PCClipWavPlayer.jstatic_NORMAL_RATE())
        
        
    nil
  end


  def jm_getMediaTime(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            l_position = JR.call(JR.get(this, :clip), :jm_getMicrosecondPosition, [])
            l_duration = JR.call(JR.get(this, :clip), :jm_getMicrosecondLength, [])
            l_offset = (if ((JR.call(this, :jm_getLoopCount, []) < 0) && (l_duration > 0)), do: rem(l_position, l_duration), else: l_position)
            throw({:jreturn, JR.jround(JR.fdiv(((l_offset * 1.0) * (JR.get(this, :rate) * 1.0)), (PCClipWavPlayer.jstatic_NORMAL_RATE() * 1.0)))})
        end)
    end)
  end


  def jm_setMediaTime(this, p_micros) when is_integer(p_micros) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            l_position = max(0, min(JR.jround(JR.fdiv(((p_micros * 1.0) * (PCClipWavPlayer.jstatic_NORMAL_RATE() * 1.0)), (JR.get(this, :rate) * 1.0))), JR.call(JR.get(this, :clip), :jm_getMicrosecondLength, [])))
            JR.call(JR.get(this, :clip), :jm_setMicrosecondPosition, [l_position])
            if !JR.call(JR.get(this, :clip), :jm_isRunning, []) do
                JR.put(this, :nextStartMicros, l_position)
            end
            throw({:jreturn, JR.call(this, :jm_getMediaTime, [])})
        end)
    end)
  end

  def jm_setMediaTime(this, a1), do: JR.scall(BasicPlayer, :jm_setMediaTime, [this, a1])


  def jnew(p_inputStream) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_inputStream)
    this
  end

  def jinit(this, p_inputStream) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      BasicPlayer.jinit(this)
      jinitfields(this)
        try do
JR.lset(f, :audio, nil)
try do
JR.lset(f, :audio, AudioSystem.jm_getAudioInputStream(p_inputStream))
            JR.rput(this, :sourceFormat, JR.call(JR.lget(f, :audio), :jm_getFormat, []))
            l_bytes = J.ByteArrayOutputStream.jnew()
            l_buffer = JR.anew(8192, 0, "B")
            JR.lset(f, :count, 0)
            JR.jwhile(fn -> ((JR.lset(f, :count, JR.call(JR.lget(f, :audio), :jm_read, [l_buffer]))) != -1) end, fn ->
                JR.call(l_bytes, :jm_write, [l_buffer, 0, JR.lget(f, :count)])
            end)
            JR.rput(this, :samples, JR.call(l_bytes, :jm_toByteArray, []))
            JR.rput(this, :clip, __MODULE__.jm_open(this, PCClipWavPlayer.jstatic_NORMAL_RATE()))
after
JR.close_resource(JR.lget(f, :audio))
end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :failure, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :failure)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_open(this, p_newRate) when is_integer(p_newRate) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_frequency = JR.f32(JR.divide((JR.call(JR.get(this, :sourceFormat), :jm_getSampleRate, []) * p_newRate), PCClipWavPlayer.jstatic_NORMAL_RATE()))
        l_playback = AudioFormat.jnew(JR.call(JR.get(this, :sourceFormat), :jm_getEncoding, []), l_frequency, JR.call(JR.get(this, :sourceFormat), :jm_getSampleSizeInBits, []), JR.call(JR.get(this, :sourceFormat), :jm_getChannels, []), JR.call(JR.get(this, :sourceFormat), :jm_getFrameSize, []), l_frequency, JR.call(JR.get(this, :sourceFormat), :jm_isBigEndian, []))
        l_raw = AudioInputStream.jnew(ByteArrayInputStream.jnew(JR.get(this, :samples)), l_playback, JR.divide(JR.alength(JR.get(this, :samples)), JR.call(l_playback, :jm_getFrameSize, [])))
        l_output = (if ((JR.call(JR.get(this, :sourceFormat), :jm_getChannels, []) == 1) && (JR.call(JR.get(this, :sourceFormat), :jm_getSampleSizeInBits, []) == 16)), do: AudioFormat.jnew(JR.call(JR.get(this, :sourceFormat), :jm_getEncoding, []), JR.call(JR.get(this, :sourceFormat), :jm_getSampleRate, []), 16, 2, 4, JR.call(JR.get(this, :sourceFormat), :jm_getFrameRate, []), JR.call(JR.get(this, :sourceFormat), :jm_isBigEndian, [])), else: JR.get(this, :sourceFormat))
        l_opened = AudioSystem.jm_getClip()
        try do
JR.lset(f, :stream, nil)
try do
JR.lset(f, :stream, (if ((p_newRate == PCClipWavPlayer.jstatic_NORMAL_RATE()) && (l_output == JR.get(this, :sourceFormat))), do: l_raw, else: AudioSystem.jm_getAudioInputStream(l_output, l_raw)))
            JR.call(l_opened, :jm_open, [JR.lget(f, :stream)])
            if J.Boolean.jm_getBoolean("allbinary.test.mute") do
                if !JR.call(l_opened, :jm_isControlSupported, [JR.get(BooleanControl.jstatic_Type(), :MUTE)]) do
                    throw({:jexception, JR.exception("IllegalStateException", "The test requires a mute-capable mixer")})
                end
                JR.call((JR.call(l_opened, :jm_getControl, [JR.get(BooleanControl.jstatic_Type(), :MUTE)])), :jm_setValue, [true])
            end
            JR.call(l_opened, :jm_addLineListener, [this])
            throw({:jreturn, l_opened})
after
JR.close_resource(JR.lget(f, :stream))
end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :failure, jexception)
            JR.call(l_opened, :jm_close, [])
            throw({:jexception, JR.lget(f, :failure)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_open(this, a1), do: JR.scall(BasicPlayer, :jm_open, [this, a1])


  def jm_getRate(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            throw({:jreturn, JR.get(this, :rate)})
        end)
    end)
  end


  def jm_getMinRate(this) do
    _ = this
    div(PCClipWavPlayer.jstatic_NORMAL_RATE(), 2)
  end


  def jm_getMaxRate(this) do
    _ = this
    JR.int32(PCClipWavPlayer.jstatic_NORMAL_RATE() * 4)
  end


  def jm_setRate(this, p_requested) when is_integer(p_requested) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.synchronized(JR.get(this, :lockObject), fn ->
            l_next = min(JR.call(this, :jm_getMaxRate, []), max(JR.call(this, :jm_getMinRate, []), p_requested))
            if ((l_next == JR.get(this, :rate)) || !JR.call(JR.get(this, :clip), :jm_isOpen, [])) do
                throw({:jreturn, JR.get(this, :rate)})
            end
            try do
                l_replacement = __MODULE__.jm_open(this, l_next)
                l_previous = JR.get(this, :clip)
                l_volume = __MODULE__.jm_getVolume(this)
                l_active = JR.call(l_previous, :jm_isRunning, [])
                l_position = JR.call(this, :jm_getMediaTime, [])
                JR.call(l_previous, :jm_removeLineListener, [this])
                JR.call(l_previous, :jm_stop, [])
                JR.rput(this, :clip, l_replacement)
                JR.put(this, :rate, l_next)
                JR.call(l_previous, :jm_close, [])
                __MODULE__.jm_setVolumeF(this, min(1.0, l_volume))
                JR.call(this, :jm_setMediaTime, [l_position])
                if l_active do
                    JR.put(this, :nextStartMicros, 0)
                    JR.call(l_replacement, :jm_loop, [__MODULE__.jm_clipRepeatCount(this)])
                    JR.call(l_replacement, :jm_start, [])
                end
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :failure, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :failure)])
                        true -> throw({:jexception, jexception})
                    end
            end
            throw({:jreturn, JR.get(this, :rate)})
        end)
    end)
  end

  def jm_setRate(this, a1), do: JR.scall(BasicPlayer, :jm_setRate, [this, a1])


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.postinc(this, :request, 1, :int64)
            JR.call(JR.get(this, :clip), :jm_removeLineListener, [this])
            JR.call(JR.get(this, :clip), :jm_stop, [])
            JR.call(JR.get(this, :clip), :jm_close, [])
            JR.rput(this, :samples, JR.get(NullUtil.jm_getInstance(), :NULL_BYTE_ARRAY))
            JR.call(this, :jm_setState, [Player.jstatic_CLOSED()])
        end)
    end)
  end


  def jm_getContentType(this) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
  end


  def jm_start(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(this, :jm_setState, [Player.jstatic_STARTED()])
            l_token = JR.preinc(this, :request, 1, :int64)
            JR.call(MusicThreadPool.jm_getInstance(), :jm_runTask, [PCClipWavPlayer_Anon_start_1.jnew(l_token, this)])
        end)
    end)
  end


  def jm_clipRepeatCount(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_count = JR.call(this, :jm_getLoopCount, [])
        throw({:jreturn, (if (l_count < 0), do: Clip.jstatic_LOOP_CONTINUOUSLY(), else: max(0, JR.int32(l_count - 1)))})
    end)
  end


  def jm_start2(this, p_token) when is_integer(p_token) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            if ((p_token != JR.get(this, :request)) || (JR.call(this, :jm_getState, []) == Player.jstatic_CLOSED())) do
                throw({:jreturn, nil})
            end
            JR.call(JR.get(this, :clip), :jm_setMicrosecondPosition, [JR.get(this, :nextStartMicros)])
            JR.put(this, :nextStartMicros, 0)
            JR.call(JR.get(this, :clip), :jm_loop, [__MODULE__.jm_clipRepeatCount(this)])
            JR.call(JR.get(this, :clip), :jm_start, [])
            JR.scall(BasicPlayer, :jm_start, [this])
        end)
    end)
  end

  def jm_start2(this, a1), do: JR.scall(BasicPlayer, :jm_start2, [this, a1])


  def jm_stop(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.postinc(this, :request, 1, :int64)
            JR.call(JR.get(this, :clip), :jm_stop, [])
            JR.scall(BasicPlayer, :jm_stop, [this])
        end)
    end)
  end


  def jm_getControl(this, p_controlType) when (is_binary(p_controlType) or is_nil(p_controlType)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (("RateControl" == p_controlType) || ("javax.microedition.media.control.RateControl" == p_controlType)) do
            throw({:jreturn, this})
        end
        throw({:jreturn, NullControl.jnew()})
    end)
  end

  def jm_getControl(this, a1), do: JR.scall(BasicPlayer, :jm_getControl, [this, a1])


  def jm_getControls(this) do
    _ = this
    JR.afrom([this])
  end


  def jm_setVolume(this, p_leftVolume, p_rightVolume) when is_integer(p_leftVolume) and is_integer(p_rightVolume) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_louder = max(p_leftVolume, p_rightVolume)
        __MODULE__.jm_setVolumeF(this, (JR.i2f(l_louder) / 100.0))
        if JR.call(JR.get(this, :clip), :jm_isControlSupported, [JR.get(FloatControl.jstatic_Type(), :BALANCE)]) do
            l_balance = JR.call(JR.get(this, :clip), :jm_getControl, [JR.get(FloatControl.jstatic_Type(), :BALANCE)])
            JR.call(l_balance, :jm_setValue, [(if (l_louder == 0), do: (0 * 1.0), else: JR.fdiv(JR.i2f((JR.int32(p_rightVolume - p_leftVolume))), JR.i2f(l_louder)))])
        end
    end)
  end

  def jm_setVolume(this, a1, a2), do: JR.scall(BasicPlayer, :jm_setVolume, [this, a1, a2])


  def jm_getVolume(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_masterGainFloatControl = JR.call(JR.get(this, :clip), :jm_getControl, [JR.get(FloatControl.jstatic_Type(), :MASTER_GAIN)])
        throw({:jreturn, JR.f32(:math.pow(10.0, (JR.call(l_masterGainFloatControl, :jm_getValue, []) / 20.0)))})
    end)
  end


  def jm_setVolumeF(this, p_volume) when is_number(p_volume) do
    p_volume = JR.f32(p_volume)
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_volume < 0.0) || (p_volume > 1.0)) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Volume: " <> JR.fstr(p_volume))})
        end
        l_masterGainFloatControl = JR.call(JR.get(this, :clip), :jm_getControl, [JR.get(FloatControl.jstatic_Type(), :MASTER_GAIN)])
        l_gain = JR.f32((if (p_volume == 0.0), do: JR.call(l_masterGainFloatControl, :jm_getMinimum, []), else: (20.0 * JR.f32(:math.log10(p_volume)))))
        JR.call(l_masterGainFloatControl, :jm_setValue, [max(JR.call(l_masterGainFloatControl, :jm_getMinimum, []), min(l_gain, JR.call(l_masterGainFloatControl, :jm_getMaximum, [])))])
    end)
  end

  def jm_setVolumeF(this, a1), do: JR.scall(BasicPlayer, :jm_setVolumeF, [this, a1])


  def jm_getDuration(this) do
    _ = this
    div(JR.call(JR.get(this, :clip), :jm_getMicrosecondLength, []), 1000)
  end


  def jm_update(this, p_event) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            if ((JR.call(p_event, :jm_getLine, []) != JR.get(this, :clip)) || (JR.call(this, :jm_getState, []) == Player.jstatic_CLOSED())) do
                throw({:jreturn, nil})
            end
            if JR.call(JR.call(p_event, :jm_getType, []), :jm_equals, [JR.get(LineEvent.jstatic_Type(), :STOP)]) do
                if (JR.call(JR.get(this, :clip), :jm_isRunning, []) || (JR.call(JR.get(this, :clip), :jm_getFramePosition, []) < JR.call(JR.get(this, :clip), :jm_getFrameLength, []))) do
                    throw({:jreturn, nil})
                end
                JR.call(this, :jm_setState, [Player.jstatic_PREFETCHED()])
                l_size = JR.call(JR.get(this, :listenersList), :jm_size, [])
                (jloop_n92464 = fn jloop_n92464, l_index ->
                  if (l_index < l_size) do
                    l_listener = JR.call(JR.get(this, :listenersList), :jm_get, [l_index])
                    JR.call(l_listener, :jm_playerUpdate, [this, PlayerListener.jstatic_END_OF_MEDIA(), nil])
                    jloop_n92464.(jloop_n92464, JR.int32(l_index + 1))
                  end
                end
                jloop_n92464.(jloop_n92464, 0))
            end
        end)
    end)
  end
end


