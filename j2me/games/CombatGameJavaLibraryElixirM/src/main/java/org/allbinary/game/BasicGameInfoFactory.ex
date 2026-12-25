# Generated Code Do Not Modify
# package org.allbinary.game

defmodule BasicGameInfoFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(BasicGameInfoFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :currentReleaseIndex, 0)
    JR.put(this, :currentDestroyIndex, 0)
    JR.put(this, :total, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    BasicGameInfoFactory.jstatic_SINGLETON()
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


  def jm_init(this, p_total) when is_integer(p_total) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :currentReleaseIndex, 0)
        JR.put(this, :currentDestroyIndex, 0)
        JR.put(this, :total, p_total)
    end)
  end


  def jm_isPeaked(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :currentDestroyIndex) >= JR.get(this, :total)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_howManyLeft(this) do
    _ = this
    JR.int32(JR.get(this, :total) - JR.get(this, :currentDestroyIndex))
  end
end


