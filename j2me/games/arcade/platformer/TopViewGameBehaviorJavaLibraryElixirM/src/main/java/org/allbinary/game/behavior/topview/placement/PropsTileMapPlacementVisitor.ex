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

defmodule PropsTileMapPlacementVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: TileMapPlacementVisitor
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :randomFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :randomFactory, MyRandomFactory.jm_getInstance())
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
        JR.lset(f, :layerIndex, 0)
        JR.lset(f, :tileLayer, (JR.call(JR.lget(f, :lastMap), :jm_getLayer, [JR.lget(f, :layerIndex)])))
        JR.lset(f, :mapArray, JR.call(JR.lget(f, :tileLayer), :jm_getMapArray, []))
        JR.lset(f, :size, JR.alength(JR.lget(f, :mapData)))
        JR.lset(f, :size2, JR.alength(JR.aget(JR.lget(f, :mapData), 0)))
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :index2, 0)
            JR.jfor(fn -> (JR.lget(f, :index2) < JR.lget(f, :size2)) end, fn -> JR.lpostinc(f, :index2, 1) end, fn ->
                if (JR.aget(JR.aget(JR.lget(f, :mapArray), JR.lget(f, :index)), JR.lget(f, :index2)) == 14) do
                    nil
                else
                    JR.call(this, :jm_visit2, [JR.lget(f, :mapArray), JR.lget(f, :mapData), JR.lget(f, :index), JR.lget(f, :index2)])
                end
                if (rem(JR.lget(f, :index), 7) == 0) do
                    if (JR.aget(JR.aget(JR.lget(f, :mapArray), JR.lget(f, :index)), JR.lget(f, :index2)) == 19) do
                        JR.lset(f, :randomInt, JR.call(JR.get(this, :randomFactory), :jm_getAbsoluteNextIntAllowZero, [3]))
                        if (JR.lget(f, :randomInt) == 0) do
                            JR.aset(JR.aget(JR.lget(f, :mapData), JR.lget(f, :index)), JR.lget(f, :index2), 1)
                        else
                            if (JR.lget(f, :randomInt) == 1) do
                            JR.aset(JR.aget(JR.lget(f, :mapData), JR.lget(f, :index)), JR.lget(f, :index2), 81)
                        else
                            if (JR.lget(f, :randomInt) == 2) do
                            JR.aset(JR.aget(JR.lget(f, :mapData), JR.lget(f, :index)), JR.lget(f, :index2), 97)
                        end
                        end
                        end
                    else
                        if (JR.aget(JR.aget(JR.lget(f, :mapArray), JR.lget(f, :index)), JR.lget(f, :index2)) == 17) do
                        JR.lset(f, :randomInt, JR.call(JR.get(this, :randomFactory), :jm_getAbsoluteNextIntAllowZero, [3]))
                        if (JR.lget(f, :randomInt) == 0) do
                            JR.aset(JR.aget(JR.lget(f, :mapData), JR.lget(f, :index)), JR.lget(f, :index2), 17)
                        else
                            if (JR.lget(f, :randomInt) == 1) do
                            JR.aset(JR.aget(JR.lget(f, :mapData), JR.lget(f, :index)), JR.lget(f, :index2), 81)
                        else
                            if (JR.lget(f, :randomInt) == 2) do
                            JR.aset(JR.aget(JR.lget(f, :mapData), JR.lget(f, :index)), JR.lget(f, :index2), 97)
                        end
                        end
                        end
                    end
                    end
                end
                if (rem(JR.lget(f, :index2), 7) == 0) do
                    if (JR.aget(JR.aget(JR.lget(f, :mapArray), JR.lget(f, :index)), JR.lget(f, :index2)) == 34) do
                        JR.lset(f, :randomInt, JR.call(JR.get(this, :randomFactory), :jm_getAbsoluteNextIntAllowZero, [4]))
                        if (JR.lget(f, :randomInt) == 0) do
                            JR.aset(JR.aget(JR.lget(f, :mapData), JR.lget(f, :index)), JR.lget(f, :index2), 33)
                        else
                            if (JR.lget(f, :randomInt) == 1) do
                            JR.aset(JR.aget(JR.lget(f, :mapData), JR.lget(f, :index)), JR.lget(f, :index2), 65)
                        else
                            if (JR.lget(f, :randomInt) == 2) do
                            JR.aset(JR.aget(JR.lget(f, :mapData), JR.lget(f, :index)), JR.lget(f, :index2), 81)
                        else
                            if (JR.lget(f, :randomInt) == 3) do
                            JR.aset(JR.aget(JR.lget(f, :mapData), JR.lget(f, :index)), JR.lget(f, :index2), 97)
                        end
                        end
                        end
                        end
                    end
                end
            end)
        end)
    end)
  end


  def jm_visit2(this, p_mapArray, p_mapData, p_index, p_index2) when is_integer(p_index) and is_integer(p_index2) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :mapArray, p_mapArray)
      JR.lset(f, :mapData, p_mapData)
      JR.lset(f, :index, p_index)
      JR.lset(f, :index2, p_index2)
        JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
        JR.lset(f, :countX, 0)
        JR.lset(f, :countY, 0)
        JR.lset(f, :index3, JR.int32(JR.lget(f, :index) - 1))
        JR.lset(f, :index4, JR.int32(JR.lget(f, :index2) - 1))
        JR.jfor(fn -> (JR.lget(f, :index4) > 0) end, fn -> JR.lpostinc(f, :index4, -1) end, fn ->
            JR.lpostinc(f, :index3, -1)
            if ((JR.lget(f, :index3) < 0) || (JR.lget(f, :index4) < 0)) do
                throw({:jreturn, nil})
            end
            if ((JR.aget(JR.aget(JR.lget(f, :mapArray), JR.lget(f, :index3)), JR.lget(f, :index4)) != 14) || (JR.aget(JR.aget(JR.lget(f, :mapData), JR.lget(f, :index3)), JR.lget(f, :index4)) != 0)) do
                if ((JR.lget(f, :countX) > 10) && (JR.lget(f, :countY) > 10)) do
                    JR.lset(f, :index5, JR.int32(JR.lget(f, :index3) + 1))
                    JR.jfor(fn -> (JR.lget(f, :index5) < JR.int32(JR.lget(f, :index) - 1)) end, fn -> JR.lpostinc(f, :index5, 1) end, fn ->
                        JR.lset(f, :index6, JR.int32(JR.lget(f, :index4) + 1))
                        JR.jfor(fn -> (JR.lget(f, :index6) < JR.int32(JR.lget(f, :index2) - 1)) end, fn -> JR.lpostinc(f, :index6, 1) end, fn ->
                            if ((JR.aget(JR.aget(JR.lget(f, :mapArray), JR.lget(f, :index5)), JR.lget(f, :index6)) != 14) || (JR.aget(JR.aget(JR.lget(f, :mapData), JR.lget(f, :index5)), JR.lget(f, :index6)) != 0)) do
                                throw({:jreturn, nil})
                            end
                        end)
                    end)
                    JR.lset(f, :x, JR.int32(JR.lget(f, :index) - (div(JR.lget(f, :countX), 2))))
                    JR.lset(f, :y, JR.int32(JR.lget(f, :index2) - (div(JR.lget(f, :countY), 2))))
                    if ((((JR.lget(f, :x) >= 0) && (JR.lget(f, :y) >= 0)) && (JR.lget(f, :x) < JR.alength(JR.lget(f, :mapData)))) && (JR.lget(f, :y) < JR.alength(JR.aget(JR.lget(f, :mapData), 0)))) do
                        nil
                    end
                end
                throw({:jreturn, nil})
            end
            JR.lpostinc(f, :countY, 1)
            JR.lpostinc(f, :countX, 1)
        end)
    end)
  end

  def jm_visit2(this, a1, a2, a3, a4), do: JR.scall(TileMapPlacementVisitor, :jm_visit2, [this, a1, a2, a3, a4])
end


