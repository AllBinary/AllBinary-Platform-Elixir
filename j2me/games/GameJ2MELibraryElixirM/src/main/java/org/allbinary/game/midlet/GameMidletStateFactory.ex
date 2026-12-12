# Generated Code Do Not Modify
# package org.allbinary.game.midlet

defmodule GameMidletStateFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setCurrentGameState), do: GameState
  def jparam_type(_), do: nil

def jstatic_INSTANCE(), do: JR.static_get(__MODULE__, :INSTANCE, fn -> GameMidletStateFactory.jnew() end)
  def jstatic_set_INSTANCE(value), do: JR.static_put(__MODULE__, :INSTANCE, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :currentGameState, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :currentGameState, JR.get(GameStateFactory.jm_getInstance(), :NO_GAME_STATE))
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


  def jm_getInstance() do
    GameMidletStateFactory.jstatic_INSTANCE()
  end


  def jm_getCurrentGameState(this) do
    _ = this
    JR.get(this, :currentGameState)
  end


  def jm_setCurrentGameState(this, p_currentGameState) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :CURRENT)]), :jm_append, [" GameState: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_currentGameState])]), :jm_toString, []), this, "setCurrentGameState"])
        JR.put(this, :currentGameState, p_currentGameState)
    end)
  end
end


