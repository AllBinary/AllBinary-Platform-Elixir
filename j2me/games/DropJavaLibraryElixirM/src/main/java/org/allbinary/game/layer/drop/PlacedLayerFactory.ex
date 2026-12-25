# Generated Code Do Not Modify
# package org.allbinary.game.layer.drop

defmodule PlacedLayerFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: AllBinaryLayerFactoryInterface
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(PlacedLayerFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :list, nil)
    JR.put(this, :basicArrayListUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :list, BasicArrayListD.jnew())
        JR.rput(this, :basicArrayListUtil, BasicArrayListUtil.jm_getInstance())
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


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_clear, [])
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    PlacedLayerFactory.jstatic_instance()
  end


  def jm_getSize(this) do
    _ = this
    JR.call(JR.get(this, :list), :jm_size, [])
  end


  def jm_getRandomInstance(this) do
    _ = this
    JR.call(JR.get(this, :basicArrayListUtil), :jm_getRandom, [JR.get(this, :list)])
  end


  def jm_add(this, p_layerInterfaceFactoryInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_add, [p_layerInterfaceFactoryInterface])
    end)
  end
end


