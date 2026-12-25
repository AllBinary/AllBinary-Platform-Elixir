# Generated Code Do Not Modify
# package org.allbinary.media.audio.music

defmodule MusicManager do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    JR.put(this, :commonSeps, nil)
    JR.put(this, :basicArrayListUtil, nil)
    JR.put(this, :gameTickTimeDelayHelper, nil)
    JR.put(this, :playerStateUtil, nil)
    JR.put(this, :timeDelayHelper, nil)
    JR.put(this, :playerListener, nil)
    JR.put(this, :PLAY, nil)
    JR.put(this, :SONG, nil)
    JR.put(this, :NEXT_SONG, nil)
    JR.put(this, :STOPPING, nil)
    JR.put(this, :ENDING, nil)
    JR.put(this, :WAITING_FOR_MEDIA_TO_END, nil)
    JR.put(this, :ALREADY_PLAYING, nil)
    JR.put(this, :ALREADY_ENDED, nil)
    JR.put(this, :songList, nil)
    JR.put(this, :currentSongSound, nil)
    JR.put(this, :nextSongSound, nil)
    JR.put(this, :reset, false)
    JR.put(this, :noDuration, false)
    JR.put(this, :stopped, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :basicArrayListUtil, BasicArrayListUtil.jm_getInstance())
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
        JR.rput(this, :playerStateUtil, PlayerStateUtil.jm_getInstance())
        JR.rput(this, :timeDelayHelper, TimeDelayHelper.jnew(0))
        JR.rput(this, :playerListener, MusicManagerPlayerListener.jnew(this, this))
        JR.rput(this, :PLAY, "Play ")
        JR.rput(this, :SONG, " for: ")
        JR.rput(this, :NEXT_SONG, JR.str(JR.get(CommonLabels.jm_getInstance(), :NEXT)) <> " Song: ")
        JR.rput(this, :STOPPING, "Stopping Current Song: ")
        JR.rput(this, :ENDING, "Ending Current Song: ")
        JR.rput(this, :WAITING_FOR_MEDIA_TO_END, "Waiting for media to end")
        JR.rput(this, :ALREADY_PLAYING, "Already Playing: ")
        JR.rput(this, :ALREADY_ENDED, "Last Song already ended: ")
        
        JR.rput(this, :currentSongSound, NoSound.jm_getInstance())
        JR.rput(this, :nextSongSound, NoSound.jm_getInstance())
        
        
        JR.put(this, :stopped, true)
    nil
  end


  def jnew(p_musicServiceClass, p_songList) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_musicServiceClass, p_songList)
    this
  end

  def jinit(this, p_musicServiceClass, p_songList) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :songList, p_songList)
    end)
  end


  def jm_startNewSong(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :nextSongSound) == NoSound.jm_getInstance()) do
            l_randomSongSound = JR.call(JR.get(this, :basicArrayListUtil), :jm_getRandom, [JR.get(this, :songList)])
            JR.call(this, :jm_nextSong, [l_randomSongSound, 0, 0])
        end
        JR.call(this, :jm_process, [])
    end)
  end


  def jm_nextSong(this, p_nextSongSound, p_leftVolume, p_rightVolume) when is_integer(p_leftVolume) and is_integer(p_rightVolume) do
    JR.method(fn ->
      _ = this
      _ = nil
        PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :NEXT_SONG)]), :jm_append, [JR.call(p_nextSongSound, :jm_getResource, [])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :PROCESS))
        JR.rput(this, :nextSongSound, p_nextSongSound)
        JR.call(this, :jm_reset, [])
        JR.put(this, :stopped, false)
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :reset, true)
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.get(this, :stopped) do
                throw({:jreturn, nil})
            end
            if (JR.call(JR.get(this, :songList), :jm_size, []) == 0) do
                throw({:jreturn, nil})
            end
            if (((JR.call(JR.get(this, :timeDelayHelper), :jm_isTime, [JR.get(JR.get(this, :gameTickTimeDelayHelper), :startTime)]) && !JR.get(this, :noDuration))) || JR.get(this, :reset)) do
                JR.put(this, :reset, false)
                JR.put(this, :noDuration, false)
                l_endingCurrentSongSound = JR.get(this, :currentSongSound)
                l_nextSongSound = JR.get(this, :nextSongSound)
                JR.rput(this, :nextSongSound, NoSound.jm_getInstance())
                if (l_nextSongSound == NoSound.jm_getInstance()) do
                    JR.rput(this, :currentSongSound, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getRandom, [JR.get(this, :songList)]))
                else
                    JR.rput(this, :currentSongSound, l_nextSongSound)
                end
                l_startingCurrentSongSound = JR.get(this, :currentSongSound)
                l_duration = JR.call(JR.get(this, :currentSongSound), :jm_getDuration, [])
                JR.put(JR.get(this, :timeDelayHelper), :delay, JR.int32(l_duration))
                if (l_duration <= 0) do
                    l_NO_DURATION_FOR = "No Duration for: "
                    PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [l_NO_DURATION_FOR]), :jm_append, [JR.call(JR.get(this, :currentSongSound), :jm_getResource, [])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :PROCESS))
                    JR.call(JR.call(JR.get(this, :currentSongSound), :jm_getPlayerP, []), :jm_addPlayerListener, [JR.get(this, :playerListener)])
                    JR.put(this, :noDuration, true)
                end
                if (l_endingCurrentSongSound != NoSound.jm_getInstance()) do
                    if ((l_endingCurrentSongSound == l_startingCurrentSongSound) && (JR.call(JR.call(l_endingCurrentSongSound, :jm_getPlayerP, []), :jm_getState, []) == Player.jstatic_STARTED())) do
                        PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :ALREADY_PLAYING)]), :jm_append, [JR.call(l_endingCurrentSongSound, :jm_getResource, [])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :PROCESS))
                        PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :STOPPING)]), :jm_append, [JR.call(l_endingCurrentSongSound, :jm_getResource, [])]), :jm_append, [JR.get(this, :SONG)]), :jm_appendlong, [l_duration]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :PROCESS))
                        JR.call(JR.call(l_endingCurrentSongSound, :jm_getPlayerP, []), :jm_stop, [])
                        __MODULE__.jm_waitForStateChange(this, l_endingCurrentSongSound, l_startingCurrentSongSound)
                    else
                        if (JR.call(JR.call(l_endingCurrentSongSound, :jm_getPlayerP, []), :jm_getState, []) == Player.jstatic_STARTED()) do
                            PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :STOPPING)]), :jm_append, [JR.call(l_endingCurrentSongSound, :jm_getResource, [])]), :jm_append, [JR.get(this, :SONG)]), :jm_appendlong, [l_duration]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :PROCESS))
                            JR.call(JR.call(l_endingCurrentSongSound, :jm_getPlayerP, []), :jm_stop, [])
                            __MODULE__.jm_waitForStateChange(this, l_endingCurrentSongSound, l_startingCurrentSongSound)
                        else
                            PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :ALREADY_ENDED)]), :jm_append, [JR.get(this, :PLAY)]), :jm_append, [JR.call(l_startingCurrentSongSound, :jm_getResource, [])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :PROCESS))
                            if AvianUtil.jm_isAvian() do
                                JR.call(JR.call(l_endingCurrentSongSound, :jm_getPlayerP, []), :jm_stop, [])
                                JR.call(JR.call(l_startingCurrentSongSound, :jm_getPlayerP, []), :jm_stop, [])
                            end
                            JR.call(JR.call(l_startingCurrentSongSound, :jm_getPlayerP, []), :jm_start, [])
                        end
                    end
                else
                    PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :PLAY)]), :jm_append, [JR.call(JR.get(this, :currentSongSound), :jm_getResource, [])]), :jm_append, [JR.get(this, :SONG)]), :jm_appendlong, [l_duration]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :PROCESS))
                    JR.call(JR.call(JR.get(this, :currentSongSound), :jm_getPlayerP, []), :jm_start, [])
                end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :resource, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            if (JR.get(this, :currentSongSound) != NoSound.jm_getInstance()) do
                JR.lset(f, :resource, JR.call(JR.get(this, :currentSongSound), :jm_getResource, []))
            end
            PreLogUtil.jm_putOE(JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) <> JR.str(JR.lget(f, :resource)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e))
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_waitForStateChange(this, p_endingCurrentSongSound, p_startingCurrentSongSound) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.jwhile(fn -> (JR.call(JR.call(p_endingCurrentSongSound, :jm_getPlayerP, []), :jm_getState, []) == Player.jstatic_STARTED()) end, fn ->
            PreLogUtil.jm_put(JR.get(this, :WAITING_FOR_MEDIA_TO_END), this, JR.get(JR.get(this, :commonStrings), :PROCESS))
            J.Thread.jm_sleep(100)
        end)
        PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.get(this, :playerStateUtil), :jm_convert, [JR.call(JR.call(p_endingCurrentSongSound, :jm_getPlayerP, []), :jm_getState, [])])]), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)]), :jm_append, [JR.get(this, :PLAY)]), :jm_append, [JR.call(p_startingCurrentSongSound, :jm_getResource, [])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :PROCESS))
        JR.call(JR.call(p_startingCurrentSongSound, :jm_getPlayerP, []), :jm_start, [])
    end)
  end


  def jm_stop(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_currentSongSound = JR.get(this, :currentSongSound)
            if (l_currentSongSound != NoSound.jm_getInstance()) do
                JR.put(this, :stopped, true)
                PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :ENDING)]), :jm_append, [JR.call(l_currentSongSound, :jm_getResource, [])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :PROCESS))
                JR.call(JR.call(l_currentSongSound, :jm_getPlayerP, []), :jm_stop, [])
            end
            JR.call(JR.get(this, :timeDelayHelper), :jm_setStartTime, [0])
            PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :commonStrings), :END)]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [l_currentSongSound])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :END))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :resource, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            if (JR.get(this, :currentSongSound) != NoSound.jm_getInstance()) do
                JR.lset(f, :resource, JR.call(JR.get(this, :currentSongSound), :jm_getResource, []))
            end
            PreLogUtil.jm_putOE(JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) <> JR.str(JR.lget(f, :resource)), this, JR.get(JR.get(this, :commonStrings), :END), JR.lget(f, :e))
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


