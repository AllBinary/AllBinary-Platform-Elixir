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

  def jrc(), do: 1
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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :randomFactory, MyRandomFactory.jm_getInstance())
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
        l_layerIndex = 0
        l_tileLayer = (JR.call(p_lastMap, :jm_getLayer, [l_layerIndex]))
        l_mapArray = JR.call(l_tileLayer, :jm_getMapArray, [])
        l_size = JR.alength(p_mapData)
        l_size2 = JR.alength(JR.aget(p_mapData, 0))
        (jloop_n70443 = fn jloop_n70443, l_index ->
          if (l_index < l_size) do
            (jloop_n70451 = fn jloop_n70451, l_index2 ->
              if (l_index2 < l_size2) do
                if (JR.aget(JR.aget(l_mapArray, l_index), l_index2) == 14) do
                    nil
                else
                    JR.call(this, :jm_visit2, [l_mapArray, p_mapData, l_index, l_index2])
                end
                if (rem(l_index, 7) == 0) do
                    if (JR.aget(JR.aget(l_mapArray, l_index), l_index2) == 19) do
                        JR.lset(f, :randomInt, JR.call(JR.get(this, :randomFactory), :jm_getAbsoluteNextIntAllowZero, [3]))
                        if (JR.lget(f, :randomInt) == 0) do
                            JR.aset(JR.aget(p_mapData, l_index), l_index2, 1)
                        else
                            if (JR.lget(f, :randomInt) == 1) do
                            JR.aset(JR.aget(p_mapData, l_index), l_index2, 81)
                        else
                            if (JR.lget(f, :randomInt) == 2) do
                            JR.aset(JR.aget(p_mapData, l_index), l_index2, 97)
                        end
                        end
                        end
                    else
                        if (JR.aget(JR.aget(l_mapArray, l_index), l_index2) == 17) do
                        JR.lset(f, :randomInt, JR.call(JR.get(this, :randomFactory), :jm_getAbsoluteNextIntAllowZero, [3]))
                        if (JR.lget(f, :randomInt) == 0) do
                            JR.aset(JR.aget(p_mapData, l_index), l_index2, 17)
                        else
                            if (JR.lget(f, :randomInt) == 1) do
                            JR.aset(JR.aget(p_mapData, l_index), l_index2, 81)
                        else
                            if (JR.lget(f, :randomInt) == 2) do
                            JR.aset(JR.aget(p_mapData, l_index), l_index2, 97)
                        end
                        end
                        end
                    end
                    end
                end
                if (rem(l_index2, 7) == 0) do
                    if (JR.aget(JR.aget(l_mapArray, l_index), l_index2) == 34) do
                        JR.lset(f, :randomInt, JR.call(JR.get(this, :randomFactory), :jm_getAbsoluteNextIntAllowZero, [4]))
                        if (JR.lget(f, :randomInt) == 0) do
                            JR.aset(JR.aget(p_mapData, l_index), l_index2, 33)
                        else
                            if (JR.lget(f, :randomInt) == 1) do
                            JR.aset(JR.aget(p_mapData, l_index), l_index2, 65)
                        else
                            if (JR.lget(f, :randomInt) == 2) do
                            JR.aset(JR.aget(p_mapData, l_index), l_index2, 81)
                        else
                            if (JR.lget(f, :randomInt) == 3) do
                            JR.aset(JR.aget(p_mapData, l_index), l_index2, 97)
                        end
                        end
                        end
                        end
                    end
                end
                jloop_n70451.(jloop_n70451, JR.int32(l_index2 + 1))
              end
            end
            jloop_n70451.(jloop_n70451, 0))
            jloop_n70443.(jloop_n70443, JR.int32(l_index + 1))
          end
        end
        jloop_n70443.(jloop_n70443, 0))
    end)
  end


  def jm_visit2(this, p_mapArray, p_mapData, p_index, p_index2) when is_integer(p_index) and is_integer(p_index2) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.lset(f, :countX, 0)
        JR.lset(f, :countY, 0)
        JR.lset(f, :index3, JR.int32(p_index - 1))
        (jloop_n72065 = fn jloop_n72065, l_index4 ->
          if (l_index4 > 0) do
            JR.lpostinc(f, :index3, -1, :int32)
            if ((JR.lget(f, :index3) < 0) || (l_index4 < 0)) do
                throw({:jreturn, nil})
            end
            if ((JR.aget(JR.aget(p_mapArray, JR.lget(f, :index3)), l_index4) != 14) || (JR.aget(JR.aget(p_mapData, JR.lget(f, :index3)), l_index4) != 0)) do
                if ((JR.lget(f, :countX) > 10) && (JR.lget(f, :countY) > 10)) do
                    (jloop_n72285 = fn jloop_n72285, l_index5 ->
                      if (l_index5 < JR.int32(p_index - 1)) do
                        (jloop_n72293 = fn jloop_n72293, l_index6 ->
                          if (l_index6 < JR.int32(p_index2 - 1)) do
                            if ((JR.aget(JR.aget(p_mapArray, l_index5), l_index6) != 14) || (JR.aget(JR.aget(p_mapData, l_index5), l_index6) != 0)) do
                                throw({:jreturn, nil})
                            end
                            jloop_n72293.(jloop_n72293, JR.int32(l_index6 + 1))
                          end
                        end
                        jloop_n72293.(jloop_n72293, JR.int32(l_index4 + 1)))
                        jloop_n72285.(jloop_n72285, JR.int32(l_index5 + 1))
                      end
                    end
                    jloop_n72285.(jloop_n72285, JR.int32(JR.lget(f, :index3) + 1)))
                    l_x = JR.int32(p_index - (div(JR.lget(f, :countX), 2)))
                    l_y = JR.int32(p_index2 - (div(JR.lget(f, :countY), 2)))
                    if ((((l_x >= 0) && (l_y >= 0)) && (l_x < JR.alength(p_mapData))) && (l_y < JR.alength(JR.aget(p_mapData, 0)))) do
                        nil
                    end
                end
                throw({:jreturn, nil})
            end
            JR.lpostinc(f, :countY, 1, :int32)
            JR.lpostinc(f, :countX, 1, :int32)
            jloop_n72065.(jloop_n72065, JR.int32(l_index4 - 1))
          end
        end
        jloop_n72065.(jloop_n72065, JR.int32(p_index2 - 1)))
    end)
  end

  def jm_visit2(this, a1, a2, a3, a4), do: JR.scall(TileMapPlacementVisitor, :jm_visit2, [this, a1, a2, a3, a4])
end


