# Generated Code Do Not Modify
# package org.allbinary.media.audio.music.MusicManager

#Handle Media ending for Avian
defmodule MusicManagerPlayerListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [PlayerListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :musicManager, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_jouter, p_musicManager) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_musicManager)
    this
  end

  def jinit(this, p_jouter, p_musicManager) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
        JR.rput(this, :musicManager, p_musicManager)
    end)
  end


  def jm_playerUpdate(this, p_player, p_event, p_eventData) when (is_binary(p_event) or is_nil(p_event)) do
    JR.method(fn ->
      _ = this
      _ = nil
        PreLogUtil.jm_put(p_event, this, JR.get(JR.get(JR.get(this, :musicManager), :commonStrings), :PROCESS))
        if (((p_event == PlayerListener.jstatic_END_OF_MEDIA()) || (p_event == PlayerListener.jstatic_STOPPED())) || (p_event == PlayerListener.jstatic_CLOSED())) do
            JR.call(JR.get(this, :musicManager), :jm_reset, [])
        end
    end)
  end
end


