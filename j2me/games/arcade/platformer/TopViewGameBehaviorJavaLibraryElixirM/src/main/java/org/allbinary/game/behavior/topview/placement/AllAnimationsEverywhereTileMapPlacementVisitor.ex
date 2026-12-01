# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.behavior.topview.placement

defmodule AllAnimationsEverywhereTileMapPlacementVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: TileMapPlacementVisitor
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
    TileMapPlacementVisitor.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_visit(this, p_lastMap, p_mapData) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :lastMap, p_lastMap)
      JR.lset(f, :mapData, p_mapData)
        JR.lset(f, :size, JR.alength(JR.lget(f, :mapData)))
        JR.lset(f, :size2, JR.int32(JR.alength(JR.aget(JR.lget(f, :mapData), 0)) - 7))
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :index2, 0)
            JR.jfor(fn -> (JR.lget(f, :index2) < JR.lget(f, :size2)) end, fn -> JR.lset(f, :index2, JR.int32(JR.lget(f, :index2) + 7)) end, fn ->
                JR.aset(JR.aget(JR.lget(f, :mapData), JR.lget(f, :index)), JR.lget(f, :index2), 1)
                JR.aset(JR.aget(JR.lget(f, :mapData), JR.lget(f, :index)), JR.int32(JR.lget(f, :index2) + 1), 17)
                JR.aset(JR.aget(JR.lget(f, :mapData), JR.lget(f, :index)), JR.int32(JR.lget(f, :index2) + 2), 33)
                JR.aset(JR.aget(JR.lget(f, :mapData), JR.lget(f, :index)), JR.int32(JR.lget(f, :index2) + 3), 49)
                JR.aset(JR.aget(JR.lget(f, :mapData), JR.lget(f, :index)), JR.int32(JR.lget(f, :index2) + 4), 65)
                JR.aset(JR.aget(JR.lget(f, :mapData), JR.lget(f, :index)), JR.int32(JR.lget(f, :index2) + 5), 81)
                JR.aset(JR.aget(JR.lget(f, :mapData), JR.lget(f, :index)), JR.int32(JR.lget(f, :index2) + 6), 97)
            end)
        end)
    end)
  end
end


