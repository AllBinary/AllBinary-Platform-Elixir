# Generated Code Do Not Modify
# package org.allbinary.time.TimeTypeTest

defmodule TestableTimeTypeUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TimeTypeUtil
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :hour, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_hour) when is_integer(p_hour) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hour)
    this
  end

  def jinit(this, p_hour) when is_integer(p_hour) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      TimeTypeUtil.jinit(this)
      jinitfields(this)
        JR.put(this, :hour, p_hour)
    end)
  end


  def jm_getHourOfDay(this) do
    _ = this
    JR.get(this, :hour)
  end
end


