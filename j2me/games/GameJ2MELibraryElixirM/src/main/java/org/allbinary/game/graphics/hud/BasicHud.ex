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
# package org.allbinary.game.graphics.hud

defmodule BasicHud do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onDisplayChangeEvent), do: DisplayChangeEvent
  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :canvasStrings, nil)
    JR.put(this, :basicSetColorUtil, nil)
    JR.put(this, :displayInfo, nil)
    JR.put(this, :updateMyFontProcessor, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :location, 0)
    JR.put(this, :direction, 0)
    JR.put(this, :bufferZone, 0)
    JR.put(this, :bufferZoneY, 0)
    JR.put(this, :hudGraphicsPosition, nil)
    JR.put(this, :x, 0)
    JR.put(this, :y, 0)
    JR.put(this, :basicColor, nil)
    JR.put(this, :color, 0)
    JR.put(this, :updateMaxWidth, 0)
    JR.put(this, :updateMaxHeight, 0)
    JR.put(this, :offsetY, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :canvasStrings, CanvasStrings.jm_getInstance())
        JR.rput(this, :basicSetColorUtil, BasicColorSetUtil.jm_getInstance())
        JR.rput(this, :displayInfo, DisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :updateMyFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
        
        
        
        
        JR.rput(this, :hudGraphicsPosition, HudGraphicsPosition.jstatic_NULL_HUD_GRAPHICS_POSITION())
        
        
        JR.rput(this, :basicColor, JR.get(BasicColorFactory.jm_getInstance(), :BLACK))
        
        
        
        
    nil
  end


  def jnew(p_location, p_direction, p_bufferZone, p_basicColor) when is_integer(p_location) and is_integer(p_direction) and is_integer(p_bufferZone) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_location, p_direction, p_bufferZone, p_basicColor)
    this
  end

  def jinit(this, p_location, p_direction, p_bufferZone, p_basicColor) when is_integer(p_location) and is_integer(p_direction) and is_integer(p_bufferZone) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setLocation, [p_location])
        JR.call(this, :jm_setDirection, [p_direction])
        JR.call(this, :jm_setBufferZone, [p_bufferZone])
        JR.call(this, :jm_onDisplayChangeEvent, [JR.get(DisplayInfoSingleton.jm_getInstance(), :displayChangeEvent)])
        JR.call(this, :jm_setBasicColorP, [p_basicColor])
        JR.put(this, :color, JR.call(p_basicColor, :jm_intValue, []))
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.rput(this, :hudGraphicsPosition, JR.call(this, :jm_getHudGraphicsPositionWH, [JR.call(JR.get(this, :displayInfo), :jm_getLastWidth, []), JR.call(JR.get(this, :displayInfo), :jm_getLastHeight, []), JR.get(this, :updateMaxWidth), JR.get(this, :updateMaxHeight)]))
            JR.put(this, :x, JR.call(JR.call(JR.get(this, :hudGraphicsPosition), :jm_getPoint, []), :jm_getX, []))
            JR.call(this, :jm_setY, [JR.call(JR.call(JR.get(this, :hudGraphicsPosition), :jm_getPoint, []), :jm_getY, [])])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(JR.get(this, :canvasStrings), :ON_DISPLAY_CHANGE_EVENT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_getLocation(this) do
    _ = this
    JR.get(this, :location)
  end


  def jm_getDirection(this) do
    _ = this
    JR.get(this, :direction)
  end


  def jm_getHudGraphicsPositionWH(this, p_width, p_height, p_maxWidth, p_maxHeight) when is_integer(p_width) and is_integer(p_height) and is_integer(p_maxWidth) and is_integer(p_maxHeight) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :x, 0)
        JR.lset(f, :y, 0)
        JR.lset(f, :anchor, 0)
        l_basicHudFactory = BasicHudFactory.jm_getInstance()
        if (JR.get(l_basicHudFactory, :BOTTOMLEFT) == JR.call(this, :jm_getLocation, [])) do
            JR.lset(f, :x, JR.int32(JR.get(this, :bufferZone) + 2))
            JR.lset(f, :y, JR.int32(JR.int32(p_height - p_maxHeight) - JR.get(this, :bufferZone)))
            JR.lset(f, :anchor, JR.bit_and(Graphics.jstatic_BOTTOM(), Graphics.jstatic_LEFT()))
        else
            if (JR.get(l_basicHudFactory, :BOTTOMRIGHT) == JR.call(this, :jm_getLocation, [])) do
            JR.lset(f, :x, JR.int32(p_width - p_maxWidth))
            JR.lset(f, :y, JR.int32(JR.int32(p_height - p_maxHeight) - JR.get(this, :bufferZone)))
            JR.lset(f, :anchor, JR.bit_and(Graphics.jstatic_BOTTOM(), Graphics.jstatic_RIGHT()))
        else
            if (JR.get(l_basicHudFactory, :TOPLEFT) == JR.call(this, :jm_getLocation, [])) do
            JR.lset(f, :x, JR.int32(JR.get(this, :bufferZone) + 2))
            JR.lset(f, :y, JR.get(this, :bufferZoneY))
            JR.lset(f, :anchor, Anchor.jstatic_TOP_LEFT())
        else
            if (JR.get(l_basicHudFactory, :TOPRIGHT) == JR.call(this, :jm_getLocation, [])) do
            JR.lset(f, :x, JR.int32(p_width - p_maxWidth))
            JR.lset(f, :y, JR.get(this, :bufferZoneY))
            JR.lset(f, :anchor, JR.bit_and(Graphics.jstatic_TOP(), Graphics.jstatic_RIGHT()))
        else
            if (JR.get(l_basicHudFactory, :TOPCENTER) == JR.call(this, :jm_getLocation, [])) do
            JR.lset(f, :x, (div((JR.int32(p_width - p_maxWidth)), 2)))
            JR.lset(f, :y, JR.get(this, :bufferZoneY))
            JR.lset(f, :anchor, Bitwise.band(Graphics.jstatic_TOP(), Graphics.jstatic_HCENTER()))
        else
            if (JR.get(l_basicHudFactory, :BOTTOMCENTER) == JR.call(this, :jm_getLocation, [])) do
            JR.lset(f, :x, (div((JR.int32(p_width - p_maxWidth)), 2)))
            JR.lset(f, :y, JR.int32(JR.int32(p_height - p_maxHeight) - JR.get(this, :bufferZone)))
            JR.lset(f, :anchor, Bitwise.band(Graphics.jstatic_BOTTOM(), Graphics.jstatic_HCENTER()))
        else
            if (JR.get(l_basicHudFactory, :ABSOLUTE) == JR.call(this, :jm_getLocation, [])) do
            JR.lset(f, :x, p_maxHeight)
            JR.lset(f, :y, p_maxWidth)
            JR.lset(f, :anchor, 0)
        end
        end
        end
        end
        end
        end
        end
        throw({:jreturn, HudGraphicsPosition.jnew(JR.call(this, :jm_getPoint, [JR.lget(f, :x), JR.lget(f, :y)]), JR.lget(f, :anchor))})
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_onDisplayChangeEvent(this, p_displayChangeEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
    end)
  end


  def jm_getPoint(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    _ = this
    JR.call(PointFactory.jm_getInstance(), :jm_createXY, [p_x, p_y])
  end


  def jm_getBufferZone(this) do
    _ = this
    JR.get(this, :bufferZone)
  end


  def jm_setBufferZone(this, p_bufferZone) when is_integer(p_bufferZone) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :bufferZone, p_bufferZone)
        if J2MEUtil.jm_isHTML() do
            JR.put(this, :bufferZoneY, JR.get(this, :bufferZone))
        else
            JR.put(this, :bufferZoneY, JR.int32(JR.get(this, :bufferZone) + 5))
        end
    end)
  end


  def jm_setLocation(this, p_location) when is_integer(p_location) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :location, p_location)
    end)
  end


  def jm_setDirection(this, p_direction) when is_integer(p_direction) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :direction, p_direction)
    end)
  end


  def jm_getHudGraphicsPosition(this) do
    _ = this
    JR.get(this, :hudGraphicsPosition)
  end


  def jm_getColor(this) do
    _ = this
    JR.get(this, :color)
  end


  def jm_getX(this) do
    _ = this
    JR.get(this, :x)
  end


  def jm_setX(this, p_x) when is_integer(p_x) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :x, p_x)
    end)
  end


  def jm_setBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :basicColor, p_basicColor)
    end)
  end


  def jm_getBasicColorP(this) do
    _ = this
    JR.get(this, :basicColor)
  end


  def jm_setY(this, p_y) when is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :y, p_y)
    end)
  end


  def jm_getY(this) do
    _ = this
    JR.get(this, :y)
  end


  def jm_paintSSO(this, p_graphics, p_string, p_string2, p_offset) when (is_binary(p_string) or is_nil(p_string)) and (is_binary(p_string2) or is_nil(p_string2)) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP, [p_graphics, JR.call(this, :jm_getBasicColorP, [])])
        JR.call(p_graphics, :jm_drawString, [p_string, JR.get(this, :x), JR.call(this, :jm_getY, []), JR.call(JR.get(this, :hudGraphicsPosition), :jm_getAnchor, [])])
        JR.call(p_graphics, :jm_drawString, [p_string2, JR.int32(JR.get(this, :x) + p_offset), JR.call(this, :jm_getY, []), JR.call(JR.get(this, :hudGraphicsPosition), :jm_getAnchor, [])])
    end)
  end


  def jm_paintSSOO(this, p_graphics, p_string, p_string2, p_offset, p_offset2) when (is_binary(p_string) or is_nil(p_string)) and (is_binary(p_string2) or is_nil(p_string2)) and is_integer(p_offset) and is_integer(p_offset2) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        JR.call(p_graphics, :jm_setColor, [JR.call(this, :jm_getColor, [])])
        JR.call(p_graphics, :jm_drawString, [p_string, JR.int32(JR.get(this, :x) + p_offset), JR.call(this, :jm_getY, []), JR.call(JR.get(this, :hudGraphicsPosition), :jm_getAnchor, [])])
        JR.call(p_graphics, :jm_drawString, [p_string2, JR.int32(JR.get(this, :x) + p_offset2), JR.call(this, :jm_getY, []), JR.call(JR.get(this, :hudGraphicsPosition), :jm_getAnchor, [])])
    end)
  end


  def jm_paintDXY(this, p_graphics, p_charArray, p_offset, p_len, p_charArray2, p_offset2, p_len2, p_xOffset, p_xOffset2) when is_integer(p_offset) and is_integer(p_len) and is_integer(p_offset2) and is_integer(p_len2) and is_integer(p_xOffset) and is_integer(p_xOffset2) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP, [p_graphics, JR.call(this, :jm_getBasicColorP, [])])
        l_y = JR.call(this, :jm_getY, [])
        JR.call(p_graphics, :jm_drawChars, [p_charArray, p_offset, p_len, JR.int32(JR.get(this, :x) + p_xOffset), l_y, JR.call(JR.get(this, :hudGraphicsPosition), :jm_getAnchor, [])])
        JR.call(p_graphics, :jm_drawChars, [p_charArray2, p_offset2, p_len2, JR.int32(JR.get(this, :x) + p_xOffset2), l_y, JR.call(JR.get(this, :hudGraphicsPosition), :jm_getAnchor, [])])
    end)
  end


  def jm_paintDX(this, p_graphics, p_charArray, p_offset, p_len, p_charArray2, p_offset2, p_len2, p_xOffset) when is_integer(p_offset) and is_integer(p_len) and is_integer(p_offset2) and is_integer(p_len2) and is_integer(p_xOffset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP, [p_graphics, JR.call(this, :jm_getBasicColorP, [])])
        l_y = JR.call(this, :jm_getY, [])
        JR.call(p_graphics, :jm_drawChars, [p_charArray, p_offset, p_len, JR.get(this, :x), l_y, JR.call(JR.get(this, :hudGraphicsPosition), :jm_getAnchor, [])])
        JR.call(p_graphics, :jm_drawChars, [p_charArray2, p_offset2, p_len2, JR.int32(JR.get(this, :x) + p_xOffset), l_y, JR.call(JR.get(this, :hudGraphicsPosition), :jm_getAnchor, [])])
    end)
  end


  def jm_paintOffsetAndLength(this, p_graphics, p_charArray, p_offset, p_len) when is_integer(p_offset) and is_integer(p_len) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP, [p_graphics, JR.call(this, :jm_getBasicColorP, [])])
        l_y = JR.call(this, :jm_getY, [])
        JR.call(p_graphics, :jm_drawChars, [p_charArray, p_offset, p_len, JR.get(this, :x), l_y, JR.call(JR.get(this, :hudGraphicsPosition), :jm_getAnchor, [])])
    end)
  end


  def jm_paintString(this, p_graphics, p_string) when (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP, [p_graphics, JR.call(this, :jm_getBasicColorP, [])])
        l_y = JR.int32(JR.call(this, :jm_getY, []) + JR.get(this, :offsetY))
        JR.call(p_graphics, :jm_drawString, [p_string, JR.get(this, :x), l_y, JR.call(JR.get(this, :hudGraphicsPosition), :jm_getAnchor, [])])
    end)
  end
end


