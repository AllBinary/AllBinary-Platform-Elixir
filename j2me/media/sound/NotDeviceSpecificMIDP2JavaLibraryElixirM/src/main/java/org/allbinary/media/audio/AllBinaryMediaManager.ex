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
# package org.allbinary.media.audio

#NotDeviceSpecificMIDP2JavaLibrary
defmodule AllBinaryMediaManager do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_isMuted, 0), do: true
  def jstatic_method?(:jm_setMuted, 1), do: true
  def jstatic_method?(:jm_update, 0), do: true
  def jstatic_method?(:jm_init, 1), do: true
  def jstatic_method?(:jm_shutdown, 1), do: true
  def jstatic_method?(:jm_createPlayer, 1), do: true
  def jstatic_method?(:jm_playTone, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_THIS(), do: "AllBinaryMediaManagerNoMIPD2"
  def jstatic_set_THIS(value), do: JR.static_put(__MODULE__, :THIS, value)

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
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


  def jm_isMuted() do
    false
  end


  def jm_setMuted(p_aMuted) when is_boolean(p_aMuted) do
    JR.method(fn ->
      _ = nil
        nil
    end)
  end


  def jm_update() do
    true
  end


  def jm_init(p_soundsFactoryInterface) do
    JR.method(fn ->
      _ = nil
        l_logUtil = LogUtil.jm_getInstance()
        l_commonString = CommonStrings.jm_getInstance()
        JR.call(l_logUtil, :jm_putF, [JR.get(l_commonString, :START), AllBinaryMediaManager.jstatic_THIS(), JR.get(l_commonString, :INIT)])
        JR.call(ProgressCanvasFactory.jm_getInstance(), :jm_addNormalPortion, [50, "Media Manager"])
        JR.call(Sounds.jnew(p_soundsFactoryInterface), :jm_init, [])
    end)
  end


  def jm_shutdown(p_soundsFactoryInterface) do
    JR.method(fn ->
      _ = nil
        JR.call(Sounds.jnew(p_soundsFactoryInterface), :jm_stopAll, [])
        JR.call(Sounds.jnew(p_soundsFactoryInterface), :jm_closeAll, [])
        JR.call(TsUtil.jm_getInstance(), :jm_gc, [])
    end)
  end


  def jm_createPlayer(p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = nil
        if JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(GameFeatureFactory.jm_getInstance(), :SOUND)]) do
            if (JR.call(TsUtil.jm_getInstance(), :jm_compareTo, [p_resource, Manager.jstatic_TONE_DEVICE_LOCATOR()]) == 0) do
                throw({:jreturn, Manager.jm_createPlayer(p_resource)})
            else
                l_inputStream = JR.call(ResourceUtil.jm_getInstance(), :jm_getResourceAsStream, [p_resource])
                throw({:jreturn, JR.call(MIDPUtil.jm_getInstance(), :jm_createPlayerFromInputStream, [l_inputStream, JR.call(JR.get(AudioContentTypeDataFactory.jm_getInstance(), :MIME_AUDIO_WAV), :jm_getName, [])])})
            end
        else
            throw({:jreturn, NoPlayer.jstatic_NO_PLAYER()})
        end
    end)
  end


  def jm_playTone(p_frequency, p_time, p_volume) when is_integer(p_frequency) and is_integer(p_time) and is_integer(p_volume) do
    JR.method(fn ->
      _ = nil
        if JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(GameFeatureFactory.jm_getInstance(), :SOUND)]) do
            Manager.jm_playTone(p_frequency, p_time, p_volume)
        end
    end)
  end
end


