# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.android.activity

defmodule MidletActivityBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Activity
  def jinterfaces(), do: [GameFeatureListenerInterface, GameInitializedListenerInterface, SimpleProgressActivityInterface, KeyInputViewCompositeInterface, GenericMotionEventVerifyInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onGameFeatureChange), do: GameFeatureEvent
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onGameInitialized), do: GameInitializedEvent
  def jparam_type(:jm_setKeyInputView), do: View
  def jparam_type(:jm_onGenericMotionEvent), do: MotionEvent
  def jparam_type(_), do: nil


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

  def jinit(this) do
    Activity.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_onGameFeatureChange(this, p_gameFeatureEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onGameInitialized(this, p_gameInitializedEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onSetProgress(this, p_value, p_text) when is_integer(p_value) and (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_onSetProgress(this, a1, a2), do: JR.scall(Activity, :jm_onSetProgress, [this, a1, a2])


  def jm_onDismissProgress(this, p_animationSequence) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onShowProgress(this, p_indeterminate, p_animationSequence) when is_boolean(p_indeterminate) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_onShowProgress(this, a1, a2), do: JR.scall(Activity, :jm_onShowProgress, [this, a1, a2])


  def jm_getRootView(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getView(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_setKeyInputView(this, p_keyInputView) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onGenericMotionEvent(this, p_event) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end
end


