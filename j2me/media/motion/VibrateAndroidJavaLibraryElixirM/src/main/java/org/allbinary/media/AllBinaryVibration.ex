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
# package org.allbinary.media

defmodule AllBinaryVibration do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryVibrationME
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_init, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_VIBRATION(), do: JR.static_get(__MODULE__, :VIBRATION, fn -> nil end)
  def jstatic_set_VIBRATION(value), do: JR.static_put(__MODULE__, :VIBRATION, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :VIBRATION, fn -> jstatic_set_VIBRATION(AllBinaryNoVibration.jstatic_NO_VIBRATION()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :vibrator, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :vibrator, JR.call(JR.call(ResourceUtil.jm_getInstance(), :jm_getContext, []), :jm_getSystemService, [Context.jstatic_VIBRATOR_SERVICE()]))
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
      AllBinaryVibrationME.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AllBinaryVibration.jstatic_VIBRATION()
  end


  def jm_init() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (JR.call(JR.call(JR.get(GameConfigurationCentral.jm_getInstance(), :VIBRATION), :jm_getValue, []), :jm_intValue, []) == 0) do
            AllBinaryVibration.jstatic_set_VIBRATION(AllBinaryNoVibration.jstatic_NO_VIBRATION())
        else
            AllBinaryVibration.jstatic_set_VIBRATION(AllBinaryVibration.jnew())
        end
    end)
  end


  def jm_vibrate(this, p_duration, p_type, p_volume) when is_integer(p_duration) and is_integer(p_type) and is_integer(p_volume) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :vibrator), :jm_vibrate, [p_duration])
    end)
  end

  def jm_vibrate(this, a1, a2, a3), do: JR.scall(AllBinaryVibrationME, :jm_vibrate, [this, a1, a2, a3])
end


