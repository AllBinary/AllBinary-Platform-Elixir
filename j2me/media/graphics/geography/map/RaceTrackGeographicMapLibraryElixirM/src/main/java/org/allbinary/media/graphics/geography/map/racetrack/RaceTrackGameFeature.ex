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
# package org.allbinary.media.graphics.geography.map.racetrack

defmodule RaceTrackGameFeature do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GameFeature
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_MINI_MAP(), do: JR.static_get(__MODULE__, :MINI_MAP, fn -> nil end)
  def jstatic_set_MINI_MAP(value), do: JR.static_put(__MODULE__, :MINI_MAP, value)
def jstatic_AUTO_FINISH_AI(), do: JR.static_get(__MODULE__, :AUTO_FINISH_AI, fn -> nil end)
  def jstatic_set_AUTO_FINISH_AI(value), do: JR.static_put(__MODULE__, :AUTO_FINISH_AI, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :MINI_MAP, fn -> jstatic_set_MINI_MAP(RaceTrackGameFeature.jnew("Mini Map")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :AUTO_FINISH_AI, fn -> jstatic_set_AUTO_FINISH_AI(RaceTrackGameFeature.jnew("Auto Finish AI")) end)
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


  def jnew(p_name) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name)
    this
  end

  def jinit(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GameFeature.jinit(this, p_name)
        RaceTrackGameFeature.jinitfields(this)
    end)
  end
end


