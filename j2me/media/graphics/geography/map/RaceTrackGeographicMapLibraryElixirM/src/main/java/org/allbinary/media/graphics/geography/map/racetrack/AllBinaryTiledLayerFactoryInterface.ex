# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

defmodule AllBinaryTiledLayerFactoryInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getMiniInstance), do: RaceTrackData
  def jparam_type(_), do: nil



  def jm_getInstance(this, p_raceTrackInfo, p_raceTrackData) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :raceTrackInfo, p_raceTrackInfo)
      JR.lset(f, :raceTrackData, p_raceTrackData)
      throw({:jexception, JR.exception("AbstractMethodError", "getInstance")})
    end)
  end


  def jm_getMiniInstance(this, p_raceTrackData) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :raceTrackData, p_raceTrackData)
      throw({:jexception, JR.exception("AbstractMethodError", "getMiniInstance")})
    end)
  end
end


