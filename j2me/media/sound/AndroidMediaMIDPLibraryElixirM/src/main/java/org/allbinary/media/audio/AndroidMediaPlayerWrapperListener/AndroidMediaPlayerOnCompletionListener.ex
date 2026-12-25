# Generated Code Do Not Modify
# package org.allbinary.media.audio.AndroidMediaPlayerWrapperListener

defmodule AndroidMediaPlayerOnCompletionListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MediaPlayerOnCompletionListener
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onCompletion), do: MediaPlayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :ON_COMPLETE, nil)
    JR.put(this, :androidMediaPlayerWrapperListener, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :ON_COMPLETE, "onComplete()")
        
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
        MediaPlayerOnCompletionListener.jinit(this, p_jouter)
        AndroidMediaPlayerOnCompletionListener.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
        JR.rput(this, :androidMediaPlayerWrapperListener, p_androidMediaPlayerWrapperListener)
    end)
  end


  def jm_onCompletion(this, p_mp) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_logUtil = LogUtil.jm_getInstance()
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(l_logUtil, :jm_putF, [JR.get(l_commonStrings, :START), this, JR.get(this, :ON_COMPLETE)])
        JR.call(JR.get(JR.get(this, :androidMediaPlayerWrapperListener), :androidMediaPlayerWrapper), :jm_update, [PlayerListener.jstatic_END_OF_MEDIA()])
    end)
  end
end


