# Generated Code Do Not Modify
# package org.allbinary.media.audio.AndroidMediaPlayerWrapperListener

defmodule AndroidMediaPlayerOnBufferingUpdateListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MediaPlayerOnBufferingUpdateListener
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :ON_BUFFERING_UPDATE, nil)
    JR.put(this, :androidMediaPlayerWrapperListener, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :ON_BUFFERING_UPDATE, "onBufferingUpdate()")
        
    nil
  end


  def jnew(p_jouter, p_androidMediaPlayerWrapperListener) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_androidMediaPlayerWrapperListener)
    this
  end

  def jinit(this, p_jouter, p_androidMediaPlayerWrapperListener) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        MediaPlayerOnBufferingUpdateListener.jinit(this, p_jouter)
        AndroidMediaPlayerOnBufferingUpdateListener.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
        JR.rput(this, :androidMediaPlayerWrapperListener, p_androidMediaPlayerWrapperListener)
    end)
  end


  def jm_onBufferingUpdate(this, p_mediaPlayer, p_i) when is_integer(p_i) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_logUtil = LogUtil.jm_getInstance()
        JR.call(l_logUtil, :jm_putF, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Update buffer: "]), :jm_appendint, [p_i]), :jm_append, ["%"]), :jm_toString, []), this, JR.get(this, :ON_BUFFERING_UPDATE)])
        JR.call(JR.get(JR.get(this, :androidMediaPlayerWrapperListener), :androidMediaPlayerWrapper), :jm_update, [PlayerListener.jstatic_DEVICE_UNAVAILABLE()])
    end)
  end

  def jm_onBufferingUpdate(this, a1, a2), do: JR.scall(MediaPlayerOnBufferingUpdateListener, :jm_onBufferingUpdate, [this, a1, a2])
end


