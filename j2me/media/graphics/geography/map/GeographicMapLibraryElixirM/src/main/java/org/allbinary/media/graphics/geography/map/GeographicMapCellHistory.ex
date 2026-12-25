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

  def jrc(), do: 1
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

def jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY(), do: JR.static_get(__MODULE__, :NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY, fn -> nil end)
  def jstatic_set_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY(value), do: JR.static_put(__MODULE__, :NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY, fn -> jstatic_set_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY(JR.anew(0, nil)) end)
    end)
    nil
  end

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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :booleanFactory, BooleanFactory.jm_getInstance())
        
        
        JR.rput(this, :MISSED_INFO, "Missed")
        JR.rput(this, :animation, TextAnimation.jnew(JR.get(this, :MISSED_INFO), AnimationBehavior.jm_getInstance()))
        JR.rput(this, :myFontProcessor, UpdateMyFontProcessor.jnew(this))
        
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
        JR.rput(this, :list, BasicArrayListD.jnew())
        JR.rput(this, :visitedList, BasicArrayListD.jnew())
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :fontHeight, JR.call(l_font, :jm_getHeight, []))
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_getTotalVisited(this) do
    _ = this
    JR.get(this, :totalVisited)
  end


  def jm_getTotalNotVisited(this) do
    _ = this
    JR.int32(JR.call(this, :jm_getSize, []) - JR.get(this, :totalVisited))
  end


  def jm_getSize(this) do
    _ = this
    JR.call(JR.get(this, :list), :jm_size, [])
  end


  def jm_trackAll(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.call(p_list, :jm_size, [])
        JR.call(JR.get(this, :list), :jm_ensureCapacity, [l_size])
        JR.call(JR.get(this, :visitedList), :jm_ensureCapacity, [l_size])
        JR.lset(f, :geographicMapCellPosition, nil)
        (jloop_n73326 = fn jloop_n73326, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :geographicMapCellPosition, JR.call(p_list, :jm_get, [l_index]))
            JR.call(this, :jm_track, [JR.lget(f, :geographicMapCellPosition)])
            jloop_n73326.(jloop_n73326, JR.int32(l_index + 1))
          end
        end
        jloop_n73326.(jloop_n73326, 0))
    end)
  end


  def jm_track(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :list), :jm_contains, [p_geographicMapCellPosition]) do
            JR.call(JR.get(this, :list), :jm_add, [p_geographicMapCellPosition])
            JR.call(JR.get(this, :visitedList), :jm_add, [JR.get(JR.get(this, :booleanFactory), :FALSE)])
        end
    end)
  end


  def jm_getTracked(this) do
    _ = this
    JR.get(this, :list)
  end


  def jm_getVisited(this) do
    _ = this
    JR.get(this, :visitedList)
  end


  def jm_getAfterIfNotLast(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_localList = JR.get(this, :list)
        l_index = JR.call(l_localList, :jm_indexOf, [p_geographicMapCellPosition])
        if (JR.call(l_localList, :jm_size, []) > JR.int32(l_index + 1)) do
            throw({:jreturn, JR.call(l_localList, :jm_get, [JR.int32(l_index + 1)])})
        end
        throw({:jreturn, p_geographicMapCellPosition})
    end)
  end


  def jm_getFirstUnvisited(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_localList = JR.get(this, :list)
        l_localVisitedList = JR.get(this, :visitedList)
        l_size = JR.call(l_localVisitedList, :jm_size, [])
        JR.lset(f, :value, nil)
        (jloop_n74237 = fn jloop_n74237, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :value, JR.call(JR.get(this, :visitedList), :jm_get, [l_index]))
            if (JR.lget(f, :value) == JR.get(JR.get(this, :booleanFactory), :FALSE)) do
                throw({:jreturn, JR.call(l_localList, :jm_get, [l_index])})
            end
            jloop_n74237.(jloop_n74237, JR.int32(l_index + 1))
          end
        end
        jloop_n74237.(jloop_n74237, 0))
        throw({:jreturn, JR.call(l_localList, :jm_get, [0])})
    end)
  end


  def jm_getFirstUnvisitedIndex(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_localVisitedList = JR.get(this, :visitedList)
        l_size = JR.call(l_localVisitedList, :jm_size, [])
        JR.lset(f, :value, nil)
        (jloop_n74629 = fn jloop_n74629, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :value, JR.call(JR.get(this, :visitedList), :jm_get, [l_index]))
            if (JR.lget(f, :value) == JR.get(JR.get(this, :booleanFactory), :FALSE)) do
                throw({:jreturn, l_index})
            end
            jloop_n74629.(jloop_n74629, JR.int32(l_index + 1))
          end
        end
        jloop_n74629.(jloop_n74629, 0))
        throw({:jreturn, 0})
    end)
  end


  def jm_getInPathButNotTracked(this, p_pathList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_inPathButNotTrackedList = BasicArrayListD.jnew()
        l_localList = JR.get(this, :list)
        l_size = JR.call(p_pathList, :jm_size, [])
        JR.lset(f, :geographicMapCellPosition, nil)
        (jloop_n75015 = fn jloop_n75015, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :geographicMapCellPosition, JR.call(p_pathList, :jm_get, [l_index]))
            if !JR.call(l_localList, :jm_contains, [JR.lget(f, :geographicMapCellPosition)]) do
                JR.call(l_inPathButNotTrackedList, :jm_add, [JR.lget(f, :geographicMapCellPosition)])
            end
            jloop_n75015.(jloop_n75015, JR.int32(l_index + 1))
          end
        end
        jloop_n75015.(jloop_n75015, 0))
        throw({:jreturn, l_inPathButNotTrackedList})
    end)
  end


  def jm_isVisited(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_index = JR.call(JR.get(this, :list), :jm_indexOf, [p_geographicMapCellPosition])
        if (l_index != -1) do
            l_value = JR.call(JR.get(this, :visitedList), :jm_get, [l_index])
            if (l_value == JR.get(JR.get(this, :booleanFactory), :TRUE)) do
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
        l_index = JR.call(JR.get(this, :list), :jm_indexOf, [p_geographicMapCellPosition])
        JR.lset(f, :value, nil)
        if (l_index != -1) do
            JR.lset(f, :value, JR.call(JR.get(this, :visitedList), :jm_get, [l_index]))
            l_TRUE = JR.get(JR.get(this, :booleanFactory), :TRUE)
            if (JR.lget(f, :value) != l_TRUE) do
                JR.call(JR.get(this, :visitedList), :jm_set, [l_index, l_TRUE])
                JR.postinc(this, :totalVisited, 1, :int32)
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
      _ = nil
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
      _ = nil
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
      _ = nil
        l_size = JR.call(this, :jm_getSize, [])
        l_numberRequired = JR.idiv((JR.int32(Bitwise.bsl(l_size, Bitwise.band(JR.call(p_basicDecimal, :jm_getScaledFactor, []), 31)))), JR.int32(JR.call(p_basicDecimal, :jm_getUnscaled, [])))
        l_numberNotVisited = JR.int32(JR.int32(JR.call(this, :jm_getSize, []) - 1) - JR.get(this, :totalVisited))
        if (JR.int32(l_size - l_numberNotVisited) > l_numberRequired) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_localVisitedList = JR.get(this, :visitedList)
        l_localFalseBoolean = JR.get(JR.get(this, :booleanFactory), :FALSE)
        l_size = JR.call(l_localVisitedList, :jm_size, [])
        (jloop_n76627 = fn jloop_n76627, l_index ->
          if (l_index >= 0) do
            JR.call(l_localVisitedList, :jm_set, [l_index, l_localFalseBoolean])
            jloop_n76627.(jloop_n76627, JR.int32(l_index - 1))
          end
        end
        jloop_n76627.(jloop_n76627, JR.int32(l_size - 1)))
        JR.put(this, :totalVisited, 0)
    end)
  end


  def jm_paintNotVisitedRelativeToPoint(this, p_graphics, p_tiledLayer, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_x = JR.int32(JR.call(p_point, :jm_getX, []) - JR.call(p_tiledLayer, :jm_getXP, []))
        l_y = JR.int32(JR.call(p_point, :jm_getY, []) - JR.call(p_tiledLayer, :jm_getYP, []))
        if (JR.get(this, :halfWidth) == 0) do
            JR.put(this, :halfWidth, (Bitwise.bsr(JR.call(JR.call(p_graphics, :jm_getFont, []), :jm_stringWidth, [JR.get(this, :MISSED_INFO)]), 1)))
        end
        l_height = JR.int32(2 * JR.get(this, :fontHeight))
        JR.call(JR.get(this, :animation), :jm_paintXY, [p_graphics, JR.int32(l_x + JR.get(this, :halfWidth)), JR.int32(l_y + (l_height))])
    end)
  end


  def jm_paintNotVisited(this, p_graphics, p_geographicMapInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
            JR.call(p_graphics, :jm_setColor, [JR.get(this, :RED)])
            l_localVisitedList = JR.get(this, :visitedList)
            l_size = JR.call(l_localVisitedList, :jm_size, [])
            JR.lset(f, :geographicMapCellPosition, nil)
            JR.lset(f, :isCellVisitedBoolean, nil)
            JR.lset(f, :index, l_size)
            JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
                JR.lset(f, :geographicMapCellPosition, JR.call(JR.get(this, :list), :jm_get, [JR.lget(f, :index)]))
                JR.lset(f, :isCellVisitedBoolean, JR.call(l_localVisitedList, :jm_get, [JR.lget(f, :index)]))
                if !JR.call(JR.lget(f, :isCellVisitedBoolean), :jm_booleanValue, []) do
                    __MODULE__.jm_paintNotVisitedRelativeToPoint(this, p_graphics, JR.call(p_geographicMapInterface, :jm_getAllBinaryTiledLayer, []), JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getPoint, []))
                end
            end)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "paintNotVisited", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_clear, [])
        JR.call(JR.get(this, :visitedList), :jm_clear, [])
        JR.put(this, :totalVisited, 0)
    end)
  end
end


