# Generated Code Do Not Modify
# package org.allbinary.media.audio.music.BaseMusicService

#A member class instead of a local class using the method's player and intent since most of the converted languages do not have local classes.
defmodule MusicRunnable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ARunnable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :baseMusicService, nil)
    JR.put(this, :player, nil)
    JR.put(this, :intent, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_baseMusicService, p_player, p_intent) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_baseMusicService, p_player, p_intent)
    this
  end

  def jinit(this, p_baseMusicService, p_player, p_intent) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      ARunnable.jinit(this)
      jinitfields(this)
        JR.rput(this, :baseMusicService, p_baseMusicService)
        JR.rput(this, :player, p_player)
        JR.rput(this, :intent, p_intent)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        l_commonStrings = CommonStrings.jm_getInstance()
        l_commonStateStrings = CommonStateStrings.jm_getInstance()
        try do
            JR.jwhile(fn -> JR.call(JR.get(this, :player), :jm_isPlaying, []) end, fn ->
                JR.call(l_logUtil, :jm_putF, [JR.get(JR.get(this, :baseMusicService), :WAITING_FOR_MUSIC_TO_END), this, JR.get(l_commonStateStrings, :ON_START_COMMAND)])
                J.Thread.jm_sleep(1200)
            end)
            JR.call(JR.get(this, :baseMusicService), :jm_onStartCommandIntent, [JR.get(this, :intent)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(l_logUtil, :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStateStrings, :ON_START_COMMAND), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


