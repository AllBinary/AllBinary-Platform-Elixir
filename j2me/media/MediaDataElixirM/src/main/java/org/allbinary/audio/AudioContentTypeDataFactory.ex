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

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AudioContentTypeDataFactory.jnew()) end)
    end)
    nil
  end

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
        JR.rput(this, :MIME_AUDIO_TONE, AudioContentTypeData.jnew("audio/x-tone-seq"))
        JR.rput(this, :MIME_AUDIO_AMR, AudioContentTypeData.jnew("audio/amr"))
        JR.rput(this, :MIME_AUDIO_AMR_WB, AudioContentTypeData.jnew("audio/amr-wb"))
        JR.rput(this, :MIME_AUDIO_WAV, AudioContentTypeData.jnew("audio/x-wav"))
        JR.rput(this, :MIME_AUDIO_MIDI, AudioContentTypeData.jnew("audio/midi"))
        JR.rput(this, :MIME_AUDIO_SP_MIDI, AudioContentTypeData.jnew("audio/sp-midi"))
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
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


