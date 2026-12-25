# Generated Code Do Not Modify
# package org.allbinary.time

defmodule TimeTypeUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TimeTypeUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NIGHT, nil)
    JR.put(this, :DAY, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NIGHT, "Night")
        JR.rput(this, :DAY, "Day")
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
    JR.class_init(__MODULE__)
    TimeTypeUtil.jstatic_instance()
  end


  def jm_isNight(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hoursOfDay = JR.call(this, :jm_getHourOfDay, [])
        throw({:jreturn, ((l_hoursOfDay < 6) || (l_hoursOfDay > 18))})
    end)
  end


  def jm_getHourOfDay(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_calendar = J.Calendar.jm_getInstance()
        throw({:jreturn, JR.call(l_calendar, :jm_get, [J.Calendar.jstatic_HOUR_OF_DAY()])})
    end)
  end


  def jm_getNightOrDay(this) do
    _ = this
    (if JR.call(this, :jm_isNight, []), do: JR.get(this, :NIGHT), else: JR.get(this, :DAY))
  end


  def jm_getHourOfDay(this, p_timeInMillis) when is_integer(p_timeInMillis) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_calendar = J.Calendar.jm_getInstance()
        JR.call(l_calendar, :jm_setTimeInMillis, [p_timeInMillis])
        throw({:jreturn, JR.call(l_calendar, :jm_get, [J.Calendar.jstatic_HOUR_OF_DAY()])})
    end)
  end


  def jm_isNight(this, p_timeInMillis) when is_integer(p_timeInMillis) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hoursOfDay = JR.call(this, :jm_getHourOfDay, [p_timeInMillis])
        throw({:jreturn, ((l_hoursOfDay < 6) || (l_hoursOfDay > 18))})
    end)
  end


  def jm_getNightOrDay(this, p_timeInMillis) when is_integer(p_timeInMillis) do
    _ = this
    (if JR.call(this, :jm_isNight, [p_timeInMillis]), do: JR.get(this, :NIGHT), else: JR.get(this, :DAY))
  end
end


