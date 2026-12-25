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
# package org.allbinary.game.input

defmodule ScrollMapPlayerGameInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PlayerGameInput
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processInput), do: AllBinaryLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :inputProcessorArray, nil)
    JR.put(this, :border, 0)
    JR.put(this, :inputList, nil)
    JR.put(this, :isSingleKeyProcessing, false)
    JR.put(this, :geographicMapInterface, nil)
    JR.put(this, :maxBottom, 0)
    JR.put(this, :maxRight, 0)
    JR.put(this, :scrollMapEvent, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :inputProcessorArray, JR.anew(JR.get(InputFactory.jm_getInstance(), :MAX), nil))
        JR.put(this, :border, 150)
        
        JR.put(this, :isSingleKeyProcessing, (JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(InputFeatureFactory.jm_getInstance(), :SINGLE_KEY_REPEAT_PRESS)]) || JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(InputFeatureFactory.jm_getInstance(), :SINGLE_KEY_PRESS)])))
        
        
        
        JR.rput(this, :scrollMapEvent, ScrollMapEvent.jnew(this))
    nil
  end


  def jnew(p_geographicMapInterface, p_list, p_playerInputId) when is_integer(p_playerInputId) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_geographicMapInterface, p_list, p_playerInputId)
    this
  end

  def jinit(this, p_geographicMapInterface, p_list, p_playerInputId) when is_integer(p_playerInputId) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        PlayerGameInput.jinit(this, p_list, BasicArrayListD.jnew(), p_playerInputId)
        ScrollMapPlayerGameInput.jinitfields(this)
        JR.call(this, :jm_initInputProcessors, [])
        JR.rput(this, :geographicMapInterface, p_geographicMapInterface)
        JR.rput(this, :inputList, p_list)
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_move(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_terrainTiledLayer = JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, [])
        JR.call(l_terrainTiledLayer, :jm_moveDXY, [JR.int32(-p_dx), JR.int32(-p_dy)])
        JR.call(JR.get(this, :scrollMapEvent), :jm_setDxDy, [JR.int32(-p_dx), JR.int32(-p_dy)])
        JR.call(ScrollMapEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :scrollMapEvent)])
    end)
  end

  def jm_move(this, a1, a2), do: JR.scall(PlayerGameInput, :jm_move, [this, a1, a2])


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :maxBottom, __MODULE__.jm_getSpecialHeight(this))
        JR.put(this, :maxRight, __MODULE__.jm_getSpecialWidth(this))
    end)
  end


  def jm_scrollMiddleX(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_terrainTiledLayer = JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, [])
        l_displayInfo = DisplayInfoSingleton.jm_getInstance()
        __MODULE__.jm_move(this, JR.int32(-JR.call(l_terrainTiledLayer, :jm_getXP, [])), 0)
        if (JR.call(l_terrainTiledLayer, :jm_getWidth, []) < JR.call(l_displayInfo, :jm_getLastWidth, [])) do
            JR.lset(f, :diffX, (Bitwise.bsr((JR.int32(JR.call(l_displayInfo, :jm_getLastWidth, []) - JR.call(l_terrainTiledLayer, :jm_getWidth, []))), 1)))
            __MODULE__.jm_move(this, JR.int32(-JR.lget(f, :diffX)), 0)
        else
            JR.lset(f, :diffX, (Bitwise.bsr((JR.int32(JR.call(l_terrainTiledLayer, :jm_getWidth, []) - JR.call(l_displayInfo, :jm_getLastWidth, []))), 1)))
            __MODULE__.jm_move(this, JR.lget(f, :diffX), 0)
        end
    end)
  end


  def jm_scrollY(this, p_anchor) when is_integer(p_anchor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_terrainTiledLayer = JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, [])
        l_displayInfo = DisplayInfoSingleton.jm_getInstance()
        if (p_anchor == Graphics.jstatic_TOP()) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Top", this, "scrollY"])
        else
            if (p_anchor == Graphics.jstatic_BOTTOM()) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Bottom", this, "scrollY"])
            JR.lset(f, :diffY, (JR.int32(JR.call(l_terrainTiledLayer, :jm_getHeight, []) - JR.call(l_displayInfo, :jm_getLastHeight, []))))
            __MODULE__.jm_move(this, 0, JR.lget(f, :diffY))
        else
            if (p_anchor == Graphics.jstatic_VCENTER()) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Center", this, "scrollY"])
            JR.lset(f, :diffY, div((JR.int32(JR.call(l_terrainTiledLayer, :jm_getHeight, []) - JR.call(l_displayInfo, :jm_getLastHeight, []))), 2))
            __MODULE__.jm_move(this, 0, JR.lget(f, :diffY))
        else
            throw({:jexception, JR.exception("Exception", "No Such Anchor Supported")})
        end
        end
        end
    end)
  end

  def jm_scrollY(this, a1), do: JR.scall(PlayerGameInput, :jm_scrollY, [this, a1])


  def jm_up(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_y = JR.int32(JR.call(JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getYP, []) - 10)
        if JR.call(this, :jm_keepOnMapMinY, [l_y]) do
            __MODULE__.jm_move(this, 0, -10)
        end
    end)
  end


  def jm_down(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_y = JR.int32(JR.int32(-JR.call(JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getYP, [])) + 10)
        if JR.call(this, :jm_keepOnMapMaxY, [l_y]) do
            __MODULE__.jm_move(this, 0, 10)
        end
    end)
  end


  def jm_right(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_x = JR.int32(JR.call(JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getYP, []) + 10)
        if JR.call(this, :jm_keepOnMapMinX, [l_x]) do
            __MODULE__.jm_move(this, 10, 0)
        end
    end)
  end


  def jm_left(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_x = JR.int32(JR.int32(-JR.call(JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getYP, [])) - 10)
        if JR.call(this, :jm_keepOnMapMaxX, [l_x]) do
            __MODULE__.jm_move(this, -10, 0)
        end
    end)
  end


  def jm_initInputProcessors(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_UP(), ScrollMapUpGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_DOWN(), ScrollMapDownGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_KEY_NUM9(), ScrollMapRightGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_KEY_NUM7(), ScrollMapLeftGameInputProcessor.jnew(this))
        GameInputProcessorUtil.jm_init(JR.get(this, :inputProcessorArray))
    end)
  end


  def jm_processInputKey(this, p_key) when is_integer(p_key) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(this, :inputProcessorArray), p_key), :jm_processEvent, [AllBinaryGameLayerManager.jm_getNullInstance(), GameKeyEvent.jstatic_NONE()])
    end)
  end

  def jm_processInputKey(this, a1), do: JR.scall(PlayerGameInput, :jm_processInputKey, [this, a1])


  def jm_processInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_size = JR.call(JR.get(this, :inputList), :jm_size, [])
            JR.lset(f, :key, 0)
            (jloop_n76325 = fn jloop_n76325, l_index ->
              if (l_index < l_size) do
                l_gameKeyEvent = JR.call(JR.get(this, :inputList), :jm_get, [l_index])
                JR.lset(f, :key, JR.call(l_gameKeyEvent, :jm_getKey, []))
                JR.call(this, :jm_processInputKey, [JR.lget(f, :key)])
                jloop_n76325.(jloop_n76325, JR.int32(l_index + 1))
              end
            end
            jloop_n76325.(jloop_n76325, 0))
            if JR.get(this, :isSingleKeyProcessing) do
                JR.call(this, :jm_clear, [])
            else
                JR.call(this, :jm_update, [])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :gameInputStrings), :PROCESS_INPUT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getSpecialHeight(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_terrainTiledLayer = JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, [])
        l_displayInfo = DisplayInfoSingleton.jm_getInstance()
        if (JR.call(l_terrainTiledLayer, :jm_getHeight, []) > JR.call(l_displayInfo, :jm_getLastHeight, [])) do
            throw({:jreturn, JR.int32(JR.call(l_terrainTiledLayer, :jm_getHeight, []) - JR.call(l_displayInfo, :jm_getLastHeight, []))})
        else
            throw({:jreturn, JR.int32(JR.int32(JR.call(l_displayInfo, :jm_getLastHeight, []) - JR.call(l_terrainTiledLayer, :jm_getHeight, [])) + JR.call(l_terrainTiledLayer, :jm_getCellHeight, []))})
        end
    end)
  end


  def jm_getSpecialWidth(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_terrainTiledLayer = JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, [])
        l_displayInfo = DisplayInfoSingleton.jm_getInstance()
        if (JR.call(l_terrainTiledLayer, :jm_getWidth, []) > JR.call(l_displayInfo, :jm_getLastWidth, [])) do
            throw({:jreturn, JR.int32(JR.call(l_terrainTiledLayer, :jm_getWidth, []) - JR.call(l_displayInfo, :jm_getLastWidth, []))})
        else
            throw({:jreturn, JR.int32(JR.int32(JR.call(l_displayInfo, :jm_getLastWidth, []) - JR.call(l_terrainTiledLayer, :jm_getWidth, [])) + JR.call(l_terrainTiledLayer, :jm_getCellWidth, []))})
        end
    end)
  end


  def jm_keepOnMapMaxY(this, p_newY) when is_integer(p_newY) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_y = JR.call(JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getYP, [])
        if (l_y > JR.int32(JR.get(this, :maxBottom) + JR.get(this, :border))) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end

  def jm_keepOnMapMaxY(this, a1), do: JR.scall(PlayerGameInput, :jm_keepOnMapMaxY, [this, a1])


  def jm_keepOnMapMinY(this, p_newY) when is_integer(p_newY) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_y = JR.call(JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getYP, [])
        if (l_y < JR.int32(-JR.get(this, :border))) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end

  def jm_keepOnMapMinY(this, a1), do: JR.scall(PlayerGameInput, :jm_keepOnMapMinY, [this, a1])


  def jm_keepOnMapMaxX(this, p_newX) when is_integer(p_newX) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_x = JR.call(JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getXP, [])
        if (l_x < JR.int32(JR.int32(-JR.get(this, :maxRight)) - JR.get(this, :border))) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end

  def jm_keepOnMapMaxX(this, a1), do: JR.scall(PlayerGameInput, :jm_keepOnMapMaxX, [this, a1])


  def jm_keepOnMapMinX(this, p_newX) when is_integer(p_newX) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_x = JR.call(JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getXP, [])
        if (l_x > JR.get(this, :border)) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end

  def jm_keepOnMapMinX(this, a1), do: JR.scall(PlayerGameInput, :jm_keepOnMapMinX, [this, a1])
end


