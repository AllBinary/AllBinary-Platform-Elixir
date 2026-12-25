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
# package org.allbinary.game.ag.layer.hud.basic.score

defmodule ScoreHudWidget do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: NumberStringHud
  def jstatic_method?(:jm_getInstance, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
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


  def jm_getInstance(p_maxscore, p_location, p_direction) when is_integer(p_maxscore) and is_integer(p_location) and is_integer(p_direction) do
    ScoreHudWidget.jnew(p_maxscore, p_location, p_direction, 2, JR.get(BasicColorFactory.jm_getInstance(), :GREY))
  end

  def jm_getInstance(a1, a2, a3), do: JR.scall(NumberStringHud, :jm_getInstance, [a1, a2, a3])


  def jnew(p_maxscore, p_location, p_direction, p_bufferZone, p_basicColor) when is_integer(p_maxscore) and is_integer(p_location) and is_integer(p_direction) and is_integer(p_bufferZone) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_maxscore, p_location, p_direction, p_bufferZone, p_basicColor)
    this
  end

  def jinit(this, p_maxscore, p_location, p_direction, p_bufferZone, p_basicColor) when is_integer(p_maxscore) and is_integer(p_location) and is_integer(p_direction) and is_integer(p_bufferZone) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        NumberStringHud.jinit(this, "Pts ", p_maxscore, p_location, p_direction, p_bufferZone, p_basicColor)
        ScoreHudWidget.jinitfields(this)
        JR.rput(this, :updateMaxHeight, 14)
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.rput(this, :updateMaxWidth, JR.int32(JR.call(l_font, :jm_getSize, []) * 5))
        JR.scall(NumberStringHud, :jm_updateMeasurement, [this, p_graphics])
    end)
  end
end


