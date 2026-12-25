# Generated Code Do Not Modify
# package org.allbinary.media.audio.music

defmodule MusicManager do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_pause, 2), do: true
  def jstatic_method?(:jm_resume, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :PLAY, nil)
    JR.put(this, :FOR, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :musicStrings, nil)
    JR.put(this, :commonStateStrings, nil)
    JR.put(this, :basicArrayListUtil, nil)
    JR.put(this, :resourceUtil, nil)
    JR.put(this, :androidServicesUtil, nil)
    JR.put(this, :gameTickTimeDelayHelper, nil)
    JR.put(this, :timeDelayHelper, nil)
    JR.put(this, :timeDelayHelper2, nil)
    JR.put(this, :songList, nil)
    JR.put(this, :currentSongSound, nil)
    JR.put(this, :nextSongSound, nil)
    JR.put(this, :leftVolume, 0)
    JR.put(this, :rightVolume, 0)
    JR.put(this, :musicServiceClass, nil)
    JR.put(this, :currentIntent, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :PLAY, "Play ")
        JR.rput(this, :FOR, " for: ")
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :musicStrings, MusicStrings.jm_getInstance())
        JR.rput(this, :commonStateStrings, CommonStateStrings.jm_getInstance())
        JR.rput(this, :basicArrayListUtil, BasicArrayListUtil.jm_getInstance())
        JR.rput(this, :resourceUtil, ResourceUtil.jm_getInstance())
        JR.rput(this, :androidServicesUtil, AndroidServicesUtil.jm_getInstance())
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
        JR.rput(this, :timeDelayHelper, TimeDelayHelper.jnew(0))
        JR.rput(this, :timeDelayHelper2, TimeDelayHelper.jnew(1200))
        
        JR.rput(this, :currentSongSound, NoSound.jm_getInstance())
        JR.rput(this, :nextSongSound, NoSound.jm_getInstance())
        JR.put(this, :leftVolume, 100)
        JR.put(this, :rightVolume, 100)
        
        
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
        PreLogUtil.jm_put(JR.str(JR.get(JR.get(this, :commonStateStrings), :CONTEXT)) <> JR.str(JR.call(JR.get(this, :resourceUtil), :jm_getContext, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR))
        JR.rput(this, :musicServiceClass, p_musicServiceClass)
        JR.rput(this, :currentIntent, Intent.jnew(JR.call(JR.get(this, :resourceUtil), :jm_getContext, []), p_musicServiceClass))
        JR.rput(this, :songList, p_songList)
    end)
  end


  def jm_nextSong(this, p_nextSongSound, p_leftVolume, p_rightVolume) when is_integer(p_leftVolume) and is_integer(p_rightVolume) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :nextSongSound, p_nextSongSound)
        if (JR.lget(f, :nextSongSound) == nil) do
            JR.lset(f, :nextSongSound, NoSound.jm_getInstance())
        end
        JR.rput(this, :nextSongSound, JR.lget(f, :nextSongSound))
        JR.put(this, :leftVolume, p_leftVolume)
        JR.put(this, :rightVolume, p_rightVolume)
        JR.call(this, :jm_reset, [])
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(JR.get(this, :timeDelayHelper), :delay, 0)
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :songList), :jm_size, []) == 0) do
            throw({:jreturn, nil})
        end
        if JR.call(JR.get(this, :timeDelayHelper), :jm_isTime, [JR.get(JR.get(this, :gameTickTimeDelayHelper), :startTime)]) do
            JR.call(this, :jm_startNewSong, [])
            throw({:jreturn, nil})
        end
        if JR.call(JR.get(this, :timeDelayHelper2), :jm_isTime, [JR.get(JR.get(this, :gameTickTimeDelayHelper), :startTime)]) do
            if JR.call(JR.get(this, :androidServicesUtil), :jm_isServiceRunning, [JR.call(JR.get(this, :musicServiceClass), :jm_getName, [])]) do
                nil
            else
                JR.call(this, :jm_startNewSong, [])
            end
        end
    end)
  end


  def jm_show(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, JR.call(JR.get(this, :songList), :jm_size, []))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            l_sound = JR.call(JR.get(this, :songList), :jm_get, [JR.lget(f, :index)])
            l_duration = JR.call(l_sound, :jm_getDuration, [])
            PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :PLAY)]), :jm_append, [JR.call(l_sound, :jm_getResource, [])]), :jm_append, [JR.get(this, :FOR)]), :jm_appendlong, [l_duration]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :PROCESS))
        end)
    end)
  end


  def jm_startNewSong(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.call(JR.get(this, :resourceUtil), :jm_getContext, []), :jm_stopService, [JR.get(this, :currentIntent)])
            if (JR.get(this, :nextSongSound) == NoSound.jm_getInstance()) do
                JR.rput(this, :currentSongSound, JR.call(JR.get(this, :basicArrayListUtil), :jm_getRandom, [JR.get(this, :songList)]))
            else
                JR.rput(this, :currentSongSound, JR.get(this, :nextSongSound))
                JR.rput(this, :nextSongSound, NoSound.jm_getInstance())
            end
            l_duration = JR.call(JR.get(this, :currentSongSound), :jm_getDuration, [])
            PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :PLAY)]), :jm_append, [JR.call(JR.get(this, :currentSongSound), :jm_getResource, [])]), :jm_append, [JR.get(this, :FOR)]), :jm_appendlong, [l_duration]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :PROCESS))
            JR.put(JR.get(this, :timeDelayHelper), :delay, JR.int32(l_duration))
            JR.call(JR.get(this, :currentIntent), :jm_putExtra, [JR.get(JR.get(this, :musicStrings), :SONG_EXTRA), JR.call(JR.call(JR.get(this, :resourceUtil), :jm_getResourceId, [JR.call(JR.get(this, :currentSongSound), :jm_getResource, [])]), :jm_intValue, [])])
            JR.call(JR.get(this, :currentIntent), :jm_putExtra, [JR.get(JR.get(this, :musicStrings), :LEFT_VOLUME), JR.get(this, :leftVolume)])
            JR.call(JR.get(this, :currentIntent), :jm_putExtra, [JR.get(JR.get(this, :musicStrings), :RIGHT_VOLUME), JR.get(this, :rightVolume)])
            JR.call(JR.call(JR.get(this, :resourceUtil), :jm_getContext, []), :jm_startService, [JR.get(this, :currentIntent)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :resource, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            if (JR.get(this, :currentSongSound) != nil) do
                JR.lset(f, :resource, JR.call(JR.get(this, :currentSongSound), :jm_getResource, []))
            end
            PreLogUtil.jm_putOE(JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) <> JR.str(JR.lget(f, :resource)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e))
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_stop(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :resourceUtil), :jm_getContext, []), :jm_stopService, [JR.get(this, :currentIntent)])
    end)
  end


  def jm_pause(p_activity, p_musicServiceClass) do
    JR.method(fn ->
      _ = nil
        l_commonStateStrings = CommonStateStrings.jm_getInstance()
        l_musicPauseIntent = Intent.jnew(p_activity, p_musicServiceClass)
        JR.call(l_musicPauseIntent, :jm_putExtra, [JR.get(l_commonStateStrings, :ON_START_COMMAND), 1])
        JR.call(p_activity, :jm_startService, [l_musicPauseIntent])
    end)
  end


  def jm_resume(p_activity, p_musicServiceClass) do
    JR.method(fn ->
      _ = nil
        if JR.call(AndroidServicesUtil.jm_getInstance(), :jm_isServiceRunning, [JR.call(p_musicServiceClass, :jm_getName, [])]) do
            l_commonStateStrings = CommonStateStrings.jm_getInstance()
            l_musicResumeIntent = Intent.jnew(p_activity, p_musicServiceClass)
            JR.call(l_musicResumeIntent, :jm_putExtra, [JR.get(l_commonStateStrings, :ON_START_COMMAND), 2])
            JR.call(p_activity, :jm_startService, [l_musicResumeIntent])
        end
    end)
  end
end


