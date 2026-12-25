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

#AndroidMediaMIDPLibrary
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
  def jstatic_method?(:jm_createPlayerFromInputStream, 2), do: true
  def jstatic_method?(:jm_playTone, 3), do: true
  def jstatic_method?(:jm_isInitialized, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_THIS(), do: "AllBinaryMediaManagerAndroid"
  def jstatic_set_THIS(value), do: JR.static_put(__MODULE__, :THIS, value)
def jstatic_mostUsedTotal(), do: JR.static_get(__MODULE__, :mostUsedTotal, fn -> 0 end)
  def jstatic_set_mostUsedTotal(value), do: JR.static_put(__MODULE__, :mostUsedTotal, value)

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
        AllBinaryMediaManager.jm_shutdown(p_soundsFactoryInterface)
        JR.call(ProgressCanvasFactory.jm_getInstance(), :jm_addNormalPortion, [50, "Media Manager"])
        JR.call(TsUtil.jm_getInstance(), :jm_gc, [])
        JR.call(Sounds.jnew(p_soundsFactoryInterface), :jm_init, [])
        JR.call(l_logUtil, :jm_putF, [JR.get(l_commonString, :END), AllBinaryMediaManager.jstatic_THIS(), JR.get(l_commonString, :INIT)])
    end)
  end


  def jm_shutdown(p_soundsFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        l_commonString = CommonStrings.jm_getInstance()
        JR.call(l_logUtil, :jm_putF, [JR.get(l_commonString, :START), AllBinaryMediaManager.jstatic_THIS(), "shutdown"])
        if JR.call(p_soundsFactoryInterface, :jm_isInitialized, []) do
            JR.call(Sounds.jnew(p_soundsFactoryInterface), :jm_stopAll, [])
            l_soundInterfaceArray = JR.call(p_soundsFactoryInterface, :jm_getSoundInterfaceArray, [])
            JR.lset(f, :player, nil)
            JR.lset(f, :player2, nil)
            JR.lset(f, :androidMediaPlayerWrapper, nil)
            (jloop_n76429 = fn jloop_n76429, l_i ->
              if (l_i < JR.alength(l_soundInterfaceArray)) do
                if (JR.aget(l_soundInterfaceArray, l_i) != nil) do
                    JR.lset(f, :player, JR.call(JR.aget(l_soundInterfaceArray, l_i), :jm_getPlayerP, []))
                    if (JR.lget(f, :player) != nil) do
                        JR.lset(f, :player2, JR.call((JR.lget(f, :player)), :jm_getPlayerP, []))
                        if JR.instance_of(JR.lget(f, :player2), AndroidMediaPlayerWrapper) do
                            JR.lset(f, :androidMediaPlayerWrapper, JR.lget(f, :player2))
                            JR.call(MediaPlayerUtil.jm_getInstance(), :jm_waitForMediaPlayer, [JR.call(JR.lget(f, :androidMediaPlayerWrapper), :jm_getMediaPlayer, [])])
                        else
                            throw({:jexception, JR.exception("Exception", "Unknown Property Player: " <> JR.str(JR.class_name(JR.lget(f, :player))))})
                        end
                    end
                end
                jloop_n76429.(jloop_n76429, JR.int32(l_i + 1))
              end
            end
            jloop_n76429.(jloop_n76429, 0))
            JR.call(Sounds.jnew(p_soundsFactoryInterface), :jm_closeAll, [])
            JR.call(TsUtil.jm_getInstance(), :jm_gc, [])
            JR.call(p_soundsFactoryInterface, :jm_setInitialized, [false])
            AllBinaryMediaManager.jstatic_set_mostUsedTotal(0)
        end
        JR.call(l_logUtil, :jm_putF, [JR.get(l_commonString, :START), AllBinaryMediaManager.jstatic_THIS(), "shutdown"])
    end)
  end


  def jm_createPlayer(p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.postinc(AllBinaryMediaManager, :mostUsedTotal, 1, :int32)
        l_logUtil = LogUtil.jm_getInstance()
        if JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(GameFeatureFactory.jm_getInstance(), :SOUND)]) do
            try do
                throw({:jreturn, AndroidMediaPlayerWrapper.jnew(p_resource)})
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                JR.call(l_logUtil, :jm_put, ["Could not create AndroidMediaPlayerWrapper using NoPlayer at " <> JR.str(JR.get(CommonLabels.jm_getInstance(), :TOTAL_LABEL)) <> JR.str(AllBinaryMediaManager.jstatic_mostUsedTotal()), AllBinaryMediaManager.jstatic_THIS(), "createPlayer", JR.lget(f, :e)])
                throw({:jreturn, NoPlayer.jstatic_NO_PLAYER()})
                        true -> throw({:jexception, jexception})
                    end
            end
        else
            throw({:jreturn, NoPlayer.jstatic_NO_PLAYER()})
        end
    end)
  end


  def jm_createPlayerFromInputStream(p_stream, p_type) when (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn ->
      _ = nil
        throw({:jexception, MediaException.jnew("No Input Stream Player")})
    end)
  end


  def jm_playTone(p_frequency, p_time, p_volume) when is_integer(p_frequency) and is_integer(p_time) and is_integer(p_volume) do
    JR.method(fn ->
      _ = nil
        throw({:jexception, MediaException.jnew("No Tone Player")})
    end)
  end


  def jm_isInitialized() do
    true
  end
end


