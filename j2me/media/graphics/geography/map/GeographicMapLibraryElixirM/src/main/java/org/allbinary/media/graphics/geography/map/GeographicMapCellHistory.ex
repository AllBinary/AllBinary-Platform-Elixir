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
# package org.allbinary.media.graphics.geography.map

defmodule GeographicMapCellHistory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_trackAll), do: BasicArrayList
  def jparam_type(:jm_track), do: GeographicMapCellPosition
  def jparam_type(:jm_getAfterIfNotLast), do: GeographicMapCellPosition
  def jparam_type(:jm_getInPathButNotTracked), do: BasicArrayList
  def jparam_type(:jm_isVisited), do: GeographicMapCellPosition
  def jparam_type(:jm_visit), do: GeographicMapCellPosition
  def jparam_type(:jm_isPortionVisited), do: BasicDecimal
  def jparam_type(_), do: nil

def jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY(), do: JR.static_get(__MODULE__, :NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY, fn -> JR.anew(0, nil) end)
  def jstatic_set_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY(value), do: JR.static_put(__MODULE__, :NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :booleanFactory, nil)
    JR.put(this, :list, nil)
    JR.put(this, :visitedList, nil)
    JR.put(this, :MISSED_INFO, nil)
    JR.put(this, :animation, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :totalVisited, 0)
    JR.put(this, :halfWidth, 0)
    JR.put(this, :fontHeight, 0)
    JR.put(this, :RED, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :booleanFactory, BooleanFactory.jm_getInstance())
        
        
        JR.put(this, :MISSED_INFO, "Missed")
        JR.put(this, :animation, TextAnimation.jnew(JR.get(this, :MISSED_INFO), AnimationBehavior.jm_getInstance()))
        JR.put(this, :myFontProcessor, UpdateMyFontProcessor.jnew(this))
        
        JR.put(this, :halfWidth, 0)
        JR.put(this, :fontHeight, 0)
        JR.put(this, :RED, JR.call(JR.get(BasicColorFactory.jm_getInstance(), :RED), :jm_intValue, []))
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
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :list, BasicArrayListD.jnew())
        JR.put(this, :visitedList, BasicArrayListD.jnew())
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.lset(f, :font, JR.call(JR.lget(f, :graphics), :jm_getFont, []))
        JR.put(this, :fontHeight, JR.call(JR.lget(f, :font), :jm_getHeight, []))
        JR.put(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_getTotalVisited(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :totalVisited)})
    end)
  end


  def jm_getTotalNotVisited(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.int32(JR.call(this, :jm_getSize, []) - JR.get(this, :totalVisited))})
    end)
  end


  def jm_getSize(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :list), :jm_size, [])})
    end)
  end


  def jm_trackAll(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :list, p_list)
        JR.lset(f, :size, JR.call(JR.lget(f, :list), :jm_size, []))
        JR.call(JR.get(this, :list), :jm_ensureCapacity, [JR.lget(f, :size)])
        JR.call(JR.get(this, :visitedList), :jm_ensureCapacity, [JR.lget(f, :size)])
        JR.lset(f, :geographicMapCellPosition, nil)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]))
            JR.call(this, :jm_track, [JR.lget(f, :geographicMapCellPosition)])
        end)
    end)
  end


  def jm_track(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        if !JR.call(JR.get(this, :list), :jm_contains, [JR.lget(f, :geographicMapCellPosition)]) do
            JR.call(JR.get(this, :list), :jm_add, [JR.lget(f, :geographicMapCellPosition)])
            JR.call(JR.get(this, :visitedList), :jm_add, [JR.get(JR.get(this, :booleanFactory), :FALSE)])
        end
    end)
  end


  def jm_getTracked(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :list)})
    end)
  end


  def jm_getVisited(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :visitedList)})
    end)
  end


  def jm_getAfterIfNotLast(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        JR.lset(f, :localList, JR.get(this, :list))
        JR.lset(f, :index, JR.call(JR.lget(f, :localList), :jm_indexOf, [JR.lget(f, :geographicMapCellPosition)]))
        if (JR.call(JR.lget(f, :localList), :jm_size, []) > JR.int32(JR.lget(f, :index) + 1)) do
            throw({:jreturn, JR.call(JR.lget(f, :localList), :jm_get, [JR.int32(JR.lget(f, :index) + 1)])})
        end
        throw({:jreturn, JR.lget(f, :geographicMapCellPosition)})
    end)
  end


  def jm_getFirstUnvisited(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :localList, JR.get(this, :list))
        JR.lset(f, :localVisitedList, JR.get(this, :visitedList))
        JR.lset(f, :size, JR.call(JR.lget(f, :localVisitedList), :jm_size, []))
        JR.lset(f, :value, nil)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :value, JR.call(JR.get(this, :visitedList), :jm_get, [JR.lget(f, :index)]))
            if (JR.lget(f, :value) == JR.get(JR.get(this, :booleanFactory), :FALSE)) do
                throw({:jreturn, JR.call(JR.lget(f, :localList), :jm_get, [JR.lget(f, :index)])})
            end
        end)
        throw({:jreturn, JR.call(JR.lget(f, :localList), :jm_get, [0])})
    end)
  end


  def jm_getFirstUnvisitedIndex(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :localVisitedList, JR.get(this, :visitedList))
        JR.lset(f, :size, JR.call(JR.lget(f, :localVisitedList), :jm_size, []))
        JR.lset(f, :value, nil)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :value, JR.call(JR.get(this, :visitedList), :jm_get, [JR.lget(f, :index)]))
            if (JR.lget(f, :value) == JR.get(JR.get(this, :booleanFactory), :FALSE)) do
                throw({:jreturn, JR.lget(f, :index)})
            end
        end)
        throw({:jreturn, 0})
    end)
  end


  def jm_getInPathButNotTracked(this, p_pathList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathList, p_pathList)
        JR.lset(f, :inPathButNotTrackedList, BasicArrayListD.jnew())
        JR.lset(f, :localList, JR.get(this, :list))
        JR.lset(f, :size, JR.call(JR.lget(f, :pathList), :jm_size, []))
        JR.lset(f, :geographicMapCellPosition, nil)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :pathList), :jm_get, [JR.lget(f, :index)]))
            if !JR.call(JR.lget(f, :localList), :jm_contains, [JR.lget(f, :geographicMapCellPosition)]) do
                JR.call(JR.lget(f, :inPathButNotTrackedList), :jm_add, [JR.lget(f, :geographicMapCellPosition)])
            end
        end)
        throw({:jreturn, JR.lget(f, :inPathButNotTrackedList)})
    end)
  end


  def jm_isVisited(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        JR.lset(f, :index, JR.call(JR.get(this, :list), :jm_indexOf, [JR.lget(f, :geographicMapCellPosition)]))
        if (JR.lget(f, :index) != -1) do
            JR.lset(f, :value, JR.call(JR.get(this, :visitedList), :jm_get, [JR.lget(f, :index)]))
            if (JR.lget(f, :value) == JR.get(JR.get(this, :booleanFactory), :TRUE)) do
                throw({:jreturn, true})
            end
        else
            nil
        end
        throw({:jreturn, false})
    end)
  end


  def jm_visit(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        JR.lset(f, :index, JR.call(JR.get(this, :list), :jm_indexOf, [JR.lget(f, :geographicMapCellPosition)]))
        JR.lset(f, :value, nil)
        if (JR.lget(f, :index) != -1) do
            JR.lset(f, :value, JR.call(JR.get(this, :visitedList), :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :TRUE, JR.get(JR.get(this, :booleanFactory), :TRUE))
            if (JR.lget(f, :value) != JR.lget(f, :TRUE)) do
                JR.call(JR.get(this, :visitedList), :jm_set, [JR.lget(f, :index), JR.lget(f, :TRUE)])
                JR.postinc(this, :totalVisited, 1)
                throw({:jreturn, true})
            end
        else
            nil
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isAllVisited(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.get(this, :totalVisited) == JR.int32(JR.call(this, :jm_getSize, []) - 1)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_isAllVisited2(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.get(this, :totalVisited) == JR.call(this, :jm_getSize, [])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_isPortionVisited(this, p_basicDecimal) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :basicDecimal, p_basicDecimal)
        JR.lset(f, :size, JR.call(this, :jm_getSize, []))
        JR.lset(f, :numberRequired, div((JR.int32(Bitwise.bsl(JR.lget(f, :size), JR.call(JR.lget(f, :basicDecimal), :jm_getScaledFactor, [])))), JR.int32(JR.call(JR.lget(f, :basicDecimal), :jm_getUnscaled, []))))
        JR.lset(f, :numberNotVisited, JR.int32(JR.int32(JR.call(this, :jm_getSize, []) - 1) - JR.get(this, :totalVisited)))
        if (JR.int32(JR.lget(f, :size) - JR.lget(f, :numberNotVisited)) > JR.lget(f, :numberRequired)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :localVisitedList, JR.get(this, :visitedList))
        JR.lset(f, :localFalseBoolean, JR.get(JR.get(this, :booleanFactory), :FALSE))
        JR.lset(f, :size, JR.call(JR.lget(f, :localVisitedList), :jm_size, []))
        JR.lset(f, :index, JR.int32(JR.lget(f, :size) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.call(JR.lget(f, :localVisitedList), :jm_set, [JR.lget(f, :index), JR.lget(f, :localFalseBoolean)])
        end)
        JR.put(this, :totalVisited, 0)
    end)
  end


  def jm_paintNotVisitedRelativeToPoint(this, p_graphics, p_tiledLayer, p_point) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
      JR.lset(f, :tiledLayer, p_tiledLayer)
      JR.lset(f, :point, p_point)
        JR.lset(f, :x, (JR.call(JR.lget(f, :point), :jm_getX, []) - JR.call(JR.lget(f, :tiledLayer), :jm_getXP, [])))
        JR.lset(f, :y, (JR.call(JR.lget(f, :point), :jm_getY, []) - JR.call(JR.lget(f, :tiledLayer), :jm_getYP, [])))
        if (JR.get(this, :halfWidth) == 0) do
            JR.put(this, :halfWidth, (Bitwise.bsr(JR.call(JR.call(JR.lget(f, :graphics), :jm_getFont, []), :jm_stringWidth, [JR.get(this, :MISSED_INFO)]), 1)))
        end
        JR.lset(f, :height, JR.int32(2 * JR.get(this, :fontHeight)))
        JR.call(JR.get(this, :animation), :jm_paintXY, [JR.lget(f, :graphics), JR.int32(JR.lget(f, :x) + JR.get(this, :halfWidth)), JR.int32(JR.lget(f, :y) + (JR.lget(f, :height)))])
    end)
  end


  def jm_paintNotVisited(this, p_graphics, p_geographicMapInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
        try do
            JR.call(JR.get(this, :myFontProcessor), :jm_process, [JR.lget(f, :graphics)])
            JR.call(JR.lget(f, :graphics), :jm_setColor, [JR.get(this, :RED)])
            JR.lset(f, :localVisitedList, JR.get(this, :visitedList))
            JR.lset(f, :size, JR.call(JR.lget(f, :localVisitedList), :jm_size, []))
            JR.lset(f, :geographicMapCellPosition, nil)
            JR.lset(f, :isCellVisitedBoolean, nil)
            JR.lset(f, :index, JR.lget(f, :size))
            JR.jfor(fn -> (JR.lpreinc(f, :index, -1) >= 0) end, fn -> nil end, fn ->
                JR.lset(f, :geographicMapCellPosition, JR.call(JR.get(this, :list), :jm_get, [JR.lget(f, :index)]))
                JR.lset(f, :isCellVisitedBoolean, JR.call(JR.lget(f, :localVisitedList), :jm_get, [JR.lget(f, :index)]))
                if !JR.call(JR.lget(f, :isCellVisitedBoolean), :jm_booleanValue, []) do
                    JR.call(this, :jm_paintNotVisitedRelativeToPoint, [JR.lget(f, :graphics), JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getPoint, [])])
                end
            end)
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, "paintNotVisited", JR.lget(f, :e)])
        end
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :list), :jm_clear, [])
        JR.call(JR.get(this, :visitedList), :jm_clear, [])
        JR.put(this, :totalVisited, 0)
    end)
  end
end


