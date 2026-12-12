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
# package org.allbinary.audio

defmodule AudioContentTypeDataFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> AudioContentTypeDataFactory.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :MIME_AUDIO_TONE, nil)
    JR.put(this, :MIME_AUDIO_AMR, nil)
    JR.put(this, :MIME_AUDIO_AMR_WB, nil)
    JR.put(this, :MIME_AUDIO_WAV, nil)
    JR.put(this, :MIME_AUDIO_MIDI, nil)
    JR.put(this, :MIME_AUDIO_SP_MIDI, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :MIME_AUDIO_TONE, AudioContentTypeData.jnew("audio/x-tone-seq"))
        JR.put(this, :MIME_AUDIO_AMR, AudioContentTypeData.jnew("audio/amr"))
        JR.put(this, :MIME_AUDIO_AMR_WB, AudioContentTypeData.jnew("audio/amr-wb"))
        JR.put(this, :MIME_AUDIO_WAV, AudioContentTypeData.jnew("audio/x-wav"))
        JR.put(this, :MIME_AUDIO_MIDI, AudioContentTypeData.jnew("audio/midi"))
        JR.put(this, :MIME_AUDIO_SP_MIDI, AudioContentTypeData.jnew("audio/sp-midi"))
    nil
  end


  def jm_getInstance() do
    AudioContentTypeDataFactory.jstatic_instance()
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end
end


