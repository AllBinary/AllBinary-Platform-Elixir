# Generated Code Do Not Modify
# package org.allbinary.media.audio.AndroidMediaPlayerWrapperListener

defmodule MediaPlayerOnCompletionListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [OnCompletionListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onCompletion), do: MediaPlayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_onCompletion(this, p_mp) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end


