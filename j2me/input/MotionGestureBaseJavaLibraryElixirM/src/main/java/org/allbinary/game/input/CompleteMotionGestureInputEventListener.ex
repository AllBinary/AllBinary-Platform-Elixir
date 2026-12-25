# Generated Code Do Not Modify
# package org.allbinary.game.input

defmodule CompleteMotionGestureInputEventListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [CompleteMotionGestureInputEventListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onCompleteMotionGestureInputEvent), do: CompleteMotionGestureInputEvent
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
        nil
    end)
  end


  def jm_onCompleteMotionGestureInputEvent(this, p_completeMotionGestureInputEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


