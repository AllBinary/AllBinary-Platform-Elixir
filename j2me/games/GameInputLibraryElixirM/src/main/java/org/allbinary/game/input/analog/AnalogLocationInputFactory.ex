# Generated Code Do Not Modify
# package org.allbinary.game.input.analog

defmodule AnalogLocationInputFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AnalogLocationInputFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :list, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :list, BasicArrayListD.jnew())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AnalogLocationInputFactory.jstatic_instance()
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


  def jm_addPlayer(this, p_playerInputId) when is_integer(p_playerInputId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :analogLocationInput, AnalogLocationInput.jstatic_NULL_ANALOG_LOCATION_INPUT())
        if (p_playerInputId < JR.call(JR.get(this, :list), :jm_size, [])) do
            JR.lset(f, :analogLocationInput, JR.call(JR.get(this, :list), :jm_get, [p_playerInputId]))
        end
        if (JR.lget(f, :analogLocationInput) == AnalogLocationInput.jstatic_NULL_ANALOG_LOCATION_INPUT()) do
            JR.lset(f, :analogLocationInput, AnalogLocationInput.jnew(p_playerInputId))
            JR.call(JR.get(this, :list), :jm_add, [JR.lget(f, :analogLocationInput)])
        end
    end)
  end


  def jm_getInstanceForPlayer(this, p_playerInputId) when is_integer(p_playerInputId) do
    _ = this
    JR.call(JR.get(this, :list), :jm_get, [p_playerInputId])
  end


  def jm_getList(this) do
    _ = this
    JR.get(this, :list)
  end
end


