# Generated Code Do Not Modify
# package org.allbinary.media.audio.music

defmodule BaseMusicService do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Service
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onBind), do: Intent
  def jparam_type(:jm_onStartCommandIntent), do: Intent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :commonStateStrings, nil)
    JR.put(this, :ALREADY_PLAYING, nil)
    JR.put(this, :WAITING_FOR_MUSIC_TO_END, nil)
    JR.put(this, :player, nil)
    JR.put(this, :songId, 0)
    JR.put(this, :leftVolume, 0)
    JR.put(this, :rightVolume, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :commonStateStrings, CommonStateStrings.jm_getInstance())
        JR.rput(this, :ALREADY_PLAYING, "This is one song per music service")
        JR.rput(this, :WAITING_FOR_MUSIC_TO_END, "Waiting for music to end")
        JR.rput(this, :player, NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER())
        JR.put(this, :songId, -1)
        JR.put(this, :leftVolume, -1)
        JR.put(this, :rightVolume, -1)
    nil
  end

  def jinit(this) do
    Service.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_onBind(this, p_intent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStateStrings), :BIND)])
        throw({:jreturn, nil})
    end)
  end


  def jm_onCreate(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStateStrings), :CREATE)])
    end)
  end


  def jm_onDestroy(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStateStrings), :DESTROY)])
        if (JR.get(this, :player) != NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER()) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStateStrings), :PAUSE)])
            JR.call(JR.get(this, :player), :jm_stop, [])
            JR.call(JR.get(this, :player), :jm_reset, [])
            JR.call(JR.get(this, :player), :jm_release, [])
        end
    end)
  end


  def jm_pause(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :player) != NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER()) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStateStrings), :PAUSE)])
            JR.call(JR.get(this, :player), :jm_pause, [])
        end
    end)
  end


  def jm_resume(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.get(this, :player) != NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER()) && !JR.call(JR.get(this, :player), :jm_isPlaying, [])) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStateStrings), :RESUME)])
            JR.call(JR.get(this, :player), :jm_start, [])
        end
    end)
  end


  def jm_start(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :player, MediaPlayer.jm_create(this, JR.get(this, :songId)))
        JR.call(JR.get(this, :player), :jm_setVolume, [((JR.i2f(JR.get(this, :leftVolume))) / 100.0), ((JR.i2f(JR.get(this, :rightVolume))) / 100.0)])
        JR.call(JR.get(this, :player), :jm_setLooping, [false])
        JR.call(JR.get(this, :player), :jm_start, [])
    end)
  end


  def jm_onStart(this, p_intent, p_startid) when is_integer(p_startid) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onStartCommandIntent, [p_intent])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStateStrings), :START)])
    end)
  end

  def jm_onStart(this, a1, a2), do: JR.scall(Service, :jm_onStart, [this, a1, a2])


  def jm_onStartCommand(this, p_intent, p_flags, p_startId) when is_integer(p_flags) and is_integer(p_startId) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onStartCommandIntent, [p_intent])
        throw({:jreturn, Service.jstatic_START_STICKY()})
    end)
  end

  def jm_onStartCommand(this, a1, a2, a3), do: JR.scall(Service, :jm_onStartCommand, [this, a1, a2, a3])


  def jm_onStartCommandIntent(this, p_intent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStateStrings), :ON_START_COMMAND)])
        l_musicStrings = MusicStrings.jm_getInstance()
        if (p_intent != nil) do
            l_command = JR.call(p_intent, :jm_getIntExtra, [JR.get(JR.get(this, :commonStateStrings), :ON_START_COMMAND), -1])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(CommonLabels.jm_getInstance(), :COMMAND_LABEL)) <> JR.str(l_command), this, JR.get(JR.get(this, :commonStateStrings), :ON_START_COMMAND)])
            if (l_command == 1) do
                JR.call(this, :jm_pause, [])
                throw({:jreturn, nil})
            else
                if (l_command == 2) do
                JR.call(this, :jm_resume, [])
                throw({:jreturn, nil})
            else
                JR.put(this, :songId, JR.call(p_intent, :jm_getIntExtra, [JR.get(l_musicStrings, :SONG_EXTRA), -1]))
                JR.put(this, :leftVolume, JR.call(p_intent, :jm_getIntExtra, [JR.get(l_musicStrings, :LEFT_VOLUME), -1]))
                JR.put(this, :rightVolume, JR.call(p_intent, :jm_getIntExtra, [JR.get(l_musicStrings, :RIGHT_VOLUME), -1]))
            end
            end
        else
            throw({:jexception, JR.exception("RuntimeException", "Started service without intent")})
        end
        if (JR.get(this, :songId) != -1) do
            J.System.jm_gc()
            if ((JR.get(this, :player) != NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER()) && JR.call(JR.get(this, :player), :jm_isPlaying, [])) do
                l_player = JR.get(this, :player)
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :ALREADY_PLAYING), this, JR.get(JR.get(this, :commonStateStrings), :ON_START_COMMAND)])
                l_runnable = MusicRunnable.jnew(this, l_player, p_intent)
                l_thread = J.Thread.jnew(l_runnable)
                JR.call(l_thread, :jm_start, [])
                throw({:jreturn, nil})
            end
            JR.call(this, :jm_start, [])
        end
    end)
  end
end


