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
# package org.allbinary.game.configuration.event

defmodule BaseChangedGameFeatureListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [GameFeatureListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onGameFeatureChange), do: GameFeatureEvent
  def jparam_type(:jm_add), do: Feature
  def jparam_type(:jm_remove), do: Feature
  def jparam_type(:jm_isChangedFeature), do: Feature
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :gameFeatureUtil, nil)
    JR.put(this, :list, nil)
    JR.put(this, :changed, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :gameFeatureUtil, GameFeatureUtil.jm_getInstance())
        JR.rput(this, :list, BasicArrayListD.jnew())
        JR.put(this, :changed, true)
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(CommonStrings.jm_getInstance(), :NOT_IMPLEMENTED), this)
    end)
  end


  def jm_onGameFeatureChange(this, p_gameFeatureEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :gameFeatureUtil), :GAME_FEATURE_CHANGED)]), :jm_append, [JR.call(p_gameFeatureEvent, :jm_getWhatChanged, [])]), :jm_toString, []), this, JR.get(JR.get(this, :gameFeatureUtil), :ON_GAME_FEATURE_CHANGE)])
        JR.call(JR.get(this, :list), :jm_add, [JR.call(p_gameFeatureEvent, :jm_getGameOption, [])])
        JR.call(this, :jm_setChanged, [true])
    end)
  end


  def jm_add(this, p_gameFeature) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_add, [p_gameFeature])
    end)
  end


  def jm_remove(this, p_gameFeature) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_remove, [p_gameFeature])
    end)
  end


  def jm_setChanged(this, p_initialized) when is_boolean(p_initialized) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :changed, p_initialized)
        if !JR.call(this, :jm_isChanged, []) do
            JR.call(JR.get(this, :list), :jm_clear, [])
        end
    end)
  end


  def jm_isChangedFeature(this, p_gameFeature) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_isChanged = JR.call(JR.get(this, :list), :jm_contains, [p_gameFeature])
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["GameFeature: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_gameFeature])])
        JR.call(l_stringBuffer, :jm_append, [" isFeature: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(Features.jm_getInstance(), :jm_isFeature, [p_gameFeature])])
        JR.call(l_stringBuffer, :jm_append, [" isChanged: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [l_isChanged])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "isChanged"])
        throw({:jreturn, l_isChanged})
    end)
  end


  def jm_isChanged(this) do
    _ = this
    JR.get(this, :changed)
  end
end


