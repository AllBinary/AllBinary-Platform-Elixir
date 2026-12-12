# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature

defmodule MultiPlayerGameFeatureFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addCommands), do: JObject
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> MultiPlayerGameFeatureFactory.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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


  def jm_getInstance() do
    MultiPlayerGameFeatureFactory.jstatic_instance()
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


  def jm_addCommands(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gameCommandsFactory = GameCommandsFactory.jm_getInstance()
        l_canvas = p_anyType
        JR.call(l_canvas, :jm_addCommand, [JR.get(l_gameCommandsFactory, :QUIT_COMMAND)])
    end)
  end
end


