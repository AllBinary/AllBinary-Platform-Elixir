# Generated Code Do Not Modify
# package org.allbinary.media.audio.AndroidMediaPlayerWrapperListener

defmodule AndroidMediaPlayerOnPreparedListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MediaPlayerOnPreparedListener
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onPrepared), do: MediaPlayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :ON_PREPARE, nil)
    JR.put(this, :androidMediaPlayerWrapperListener, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :ON_PREPARE, "onPrepare()")
        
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
        MediaPlayerOnPreparedListener.jinit(this, p_jouter)
        AndroidMediaPlayerOnPreparedListener.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
        JR.rput(this, :androidMediaPlayerWrapperListener, p_androidMediaPlayerWrapperListener)
    end)
  end


  def jm_onPrepared(this, p_mp) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_logUtil = LogUtil.jm_getInstance()
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(l_logUtil, :jm_putF, [JR.get(l_commonStrings, :START), this, JR.get(this, :ON_PREPARE)])
        JR.call(JR.get(JR.get(this, :androidMediaPlayerWrapperListener), :androidMediaPlayerWrapper), :jm_update, [PlayerListener.jstatic_DEVICE_AVAILABLE()])
    end)
  end
end


