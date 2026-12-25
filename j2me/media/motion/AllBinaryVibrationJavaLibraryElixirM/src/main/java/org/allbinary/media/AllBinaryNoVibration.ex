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

defmodule AllBinaryNoVibration do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryVibrationME
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NO_VIBRATION(), do: JR.static_get(__MODULE__, :NO_VIBRATION, fn -> nil end)
  def jstatic_set_NO_VIBRATION(value), do: JR.static_put(__MODULE__, :NO_VIBRATION, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_VIBRATION, fn -> jstatic_set_NO_VIBRATION(AllBinaryNoVibration.jnew()) end)
    end)
    nil
  end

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
    AllBinaryVibrationME.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_vibrate(this, p_duration, p_type, p_volume) when is_integer(p_duration) and is_integer(p_type) and is_integer(p_volume) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_vibrate(this, a1, a2, a3), do: JR.scall(AllBinaryVibrationME, :jm_vibrate, [this, a1, a2, a3])
end


