# Generated Code Do Not Modify
# package org.allbinary.game.input.analog

defmodule AnalogLocationInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_ANALOG_LOCATION_INPUT(), do: JR.static_get(__MODULE__, :NULL_ANALOG_LOCATION_INPUT, fn -> nil end)
  def jstatic_set_NULL_ANALOG_LOCATION_INPUT(value), do: JR.static_put(__MODULE__, :NULL_ANALOG_LOCATION_INPUT, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_ANALOG_LOCATION_INPUT, fn -> jstatic_set_NULL_ANALOG_LOCATION_INPUT(AnalogLocationInput.jnew(-1)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :playerId, 0)
    JR.put(this, :customGPoint, nil)
    JR.put(this, :rz, 0)
    JR.put(this, :rightTrigger, 0)
    JR.put(this, :leftTrigger, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_playerId) when is_integer(p_playerId) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_playerId)
    this
  end

  def jinit(this, p_playerId) when is_integer(p_playerId) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :playerId, p_playerId)
        JR.rput(this, :customGPoint, CustomGPoint.jnew(0, 0, 0))
    end)
  end


  def jm_getPlayerId(this) do
    _ = this
    JR.get(this, :playerId)
  end


  def jm_getCustomGPoint(this) do
    _ = this
    JR.get(this, :customGPoint)
  end


  def jm_getRz(this) do
    _ = this
    JR.get(this, :rz)
  end


  def jm_setRz(this, p_rz) when is_integer(p_rz) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :rz, p_rz)
    end)
  end


  def jm_getRightTrigger(this) do
    _ = this
    JR.get(this, :rightTrigger)
  end


  def jm_setRightTrigger(this, p_rightTrigger) when is_integer(p_rightTrigger) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :rightTrigger, p_rightTrigger)
    end)
  end


  def jm_getLeftTrigger(this) do
    _ = this
    JR.get(this, :leftTrigger)
  end


  def jm_setLeftTrigger(this, p_leftTrigger) when is_integer(p_leftTrigger) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :leftTrigger, p_leftTrigger)
    end)
  end
end


