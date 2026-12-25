# Generated Code Do Not Modify
# package org.allbinary.game.input

defmodule ActivityFractureControllerUtilFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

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


  def jm_getInstance() do
    JR.method(fn ->
      _ = nil
        l_SDK_VERSION = JR.call(AndroidInfoFactory.jm_getInstance(), :jm_getVersion, [])
        if (l_SDK_VERSION <= 8) do
            throw({:jreturn, AndroidAPI1KeyFactory.jm_getInstance()})
        else
            if (l_SDK_VERSION <= 11) do
            throw({:jreturn, AndroidAPI9KeyFactory.jm_getInstance()})
        else
            throw({:jreturn, AndroidAPI12KeyFactory.jm_getAPI12Instance()})
        end
        end
    end)
  end
end


