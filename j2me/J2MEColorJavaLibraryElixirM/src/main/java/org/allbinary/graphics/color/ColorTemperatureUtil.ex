#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.graphics.color

defmodule ColorTemperatureUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> ColorTemperatureUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :basicColorFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :basicColorFactory, BasicColorFactory.jm_getInstance())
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
    ColorTemperatureUtil.jstatic_instance()
  end


  def jm_getBasicColor(this, p_thirdTemp) when is_integer(p_thirdTemp) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :basicColor, JR.get(JR.get(this, :basicColorFactory), :RED))
        if (p_thirdTemp > 3700) do
            JR.lset(f, :basicColor, JR.get(JR.get(this, :basicColorFactory), :PURPLE))
        else
            if (p_thirdTemp > 3200) do
            JR.lset(f, :basicColor, JR.get(JR.get(this, :basicColorFactory), :BLUE))
        else
            if (p_thirdTemp > 2700) do
            JR.lset(f, :basicColor, JR.get(JR.get(this, :basicColorFactory), :PUCE))
        else
            if (p_thirdTemp > 2200) do
            JR.lset(f, :basicColor, JR.get(JR.get(this, :basicColorFactory), :WHITE))
        else
            if (p_thirdTemp > 1700) do
            JR.lset(f, :basicColor, JR.get(JR.get(this, :basicColorFactory), :GREEN))
        else
            if (p_thirdTemp > 1200) do
            JR.lset(f, :basicColor, JR.get(JR.get(this, :basicColorFactory), :YELLOW))
        else
            if (p_thirdTemp > 700) do
            JR.lset(f, :basicColor, JR.get(JR.get(this, :basicColorFactory), :ORANGE))
        end
        end
        end
        end
        end
        end
        end
        throw({:jreturn, JR.lget(f, :basicColor)})
    end)
  end
end


