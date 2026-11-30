# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

defmodule AllBinaryTiledLayerFactoryInterface do
  def jsuper(), do: JObject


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


