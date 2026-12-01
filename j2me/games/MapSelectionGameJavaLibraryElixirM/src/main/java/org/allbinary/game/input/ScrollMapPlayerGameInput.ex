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
        JR.put(this, :inputProcessorArray, JR.anew(JR.get(InputFactory.jm_getInstance(), :MAX), nil))
        JR.put(this, :border, 150)
        
        JR.put(this, :isSingleKeyProcessing, (JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(InputFeatureFactory.jm_getInstance(), :SINGLE_KEY_REPEAT_PRESS)]) || JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(InputFeatureFactory.jm_getInstance(), :SINGLE_KEY_PRESS)])))
        
        
        
        JR.put(this, :scrollMapEvent, ScrollMapEvent.jnew(this))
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
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :list, p_list)
      JR.lset(f, :playerInputId, p_playerInputId)
        PlayerGameInput.jinit(this, JR.lget(f, :list), BasicArrayListD.jnew(), JR.lget(f, :playerInputId))
        ScrollMapPlayerGameInput.jinitfields(this)
        JR.call(this, :jm_initInputProcessors, [])
        JR.put(this, :geographicMapInterface, JR.lget(f, :geographicMapInterface))
        JR.put(this, :inputList, JR.lget(f, :list))
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_move(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
        JR.lset(f, :terrainTiledLayer, JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.call(JR.lget(f, :terrainTiledLayer), :jm_moveDXY, [-JR.lget(f, :dx), -JR.lget(f, :dy)])
        JR.call(JR.get(this, :scrollMapEvent), :jm_setDxDy, [-JR.lget(f, :dx), -JR.lget(f, :dy)])
        JR.call(ScrollMapEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :scrollMapEvent)])
    end)
  end

  def jm_move(this, a1, a2), do: JR.scall(PlayerGameInput, :jm_move, [this, a1, a2])


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.put(this, :maxBottom, JR.call(this, :jm_getSpecialHeight, []))
        JR.put(this, :maxRight, JR.call(this, :jm_getSpecialWidth, []))
    end)
  end


  def jm_scrollMiddleX(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :terrainTiledLayer, JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :displayInfo, DisplayInfoSingleton.jm_getInstance())
        JR.call(this, :jm_move, [-JR.call(JR.lget(f, :terrainTiledLayer), :jm_getXP, []), 0])
        if (JR.call(JR.lget(f, :terrainTiledLayer), :jm_getWidth, []) < JR.call(JR.lget(f, :displayInfo), :jm_getLastWidth, [])) do
            JR.lset(f, :diffX, (Bitwise.bsr(((JR.call(JR.lget(f, :displayInfo), :jm_getLastWidth, []) - JR.call(JR.lget(f, :terrainTiledLayer), :jm_getWidth, []))), 1)))
            JR.call(this, :jm_move, [-JR.lget(f, :diffX), 0])
        else
            JR.lset(f, :diffX, (Bitwise.bsr(((JR.call(JR.lget(f, :terrainTiledLayer), :jm_getWidth, []) - JR.call(JR.lget(f, :displayInfo), :jm_getLastWidth, []))), 1)))
            JR.call(this, :jm_move, [JR.lget(f, :diffX), 0])
        end
    end)
  end


  def jm_scrollY(this, p_anchor) when is_integer(p_anchor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :anchor, p_anchor)
        JR.lset(f, :terrainTiledLayer, JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :displayInfo, DisplayInfoSingleton.jm_getInstance())
        if (JR.lget(f, :anchor) == Graphics.jstatic_TOP()) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Top", this, "scrollY"])
        else
            if (JR.lget(f, :anchor) == Graphics.jstatic_BOTTOM()) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Bottom", this, "scrollY"])
            JR.lset(f, :diffY, ((JR.call(JR.lget(f, :terrainTiledLayer), :jm_getHeight, []) - JR.call(JR.lget(f, :displayInfo), :jm_getLastHeight, []))))
            JR.call(this, :jm_move, [0, JR.lget(f, :diffY)])
        else
            if (JR.lget(f, :anchor) == Graphics.jstatic_VCENTER()) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Center", this, "scrollY"])
            JR.lset(f, :diffY, JR.divide(((JR.call(JR.lget(f, :terrainTiledLayer), :jm_getHeight, []) - JR.call(JR.lget(f, :displayInfo), :jm_getLastHeight, []))), 2))
            JR.call(this, :jm_move, [0, JR.lget(f, :diffY)])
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
      f = JR.frame()
      _ = f
        JR.lset(f, :y, (JR.call(JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getYP, []) - 10))
        if JR.call(this, :jm_keepOnMapMinY, [JR.lget(f, :y)]) do
            JR.call(this, :jm_move, [0, -10])
        end
    end)
  end


  def jm_down(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :y, JR.add(-JR.call(JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getYP, []), 10))
        if JR.call(this, :jm_keepOnMapMaxY, [JR.lget(f, :y)]) do
            JR.call(this, :jm_move, [0, 10])
        end
    end)
  end


  def jm_right(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :x, JR.add(JR.call(JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getYP, []), 10))
        if JR.call(this, :jm_keepOnMapMinX, [JR.lget(f, :x)]) do
            JR.call(this, :jm_move, [10, 0])
        end
    end)
  end


  def jm_left(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :x, (-JR.call(JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getYP, []) - 10))
        if JR.call(this, :jm_keepOnMapMaxX, [JR.lget(f, :x)]) do
            JR.call(this, :jm_move, [-10, 0])
        end
    end)
  end


  def jm_initInputProcessors(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.aset(JR.get(this, :inputProcessorArray), Canvas.jstatic_UP(), ScrollMapUpGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), Canvas.jstatic_DOWN(), ScrollMapDownGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), Canvas.jstatic_KEY_NUM9(), ScrollMapRightGameInputProcessor.jnew(this))
        JR.aset(JR.get(this, :inputProcessorArray), Canvas.jstatic_KEY_NUM7(), ScrollMapLeftGameInputProcessor.jnew(this))
        GameInputProcessorUtil.jm_init(JR.get(this, :inputProcessorArray))
    end)
  end


  def jm_processInputKey(this, p_key) when is_integer(p_key) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :key, p_key)
        JR.call(JR.aget(JR.get(this, :inputProcessorArray), JR.lget(f, :key)), :jm_processEvent, [AllBinaryGameLayerManager.jm_getNullInstance(), GameKeyEvent.jstatic_NONE()])
    end)
  end

  def jm_processInputKey(this, a1), do: JR.scall(PlayerGameInput, :jm_processInputKey, [this, a1])


  def jm_processInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerManager, p_layerManager)
        try do
            JR.lset(f, :size, JR.call(JR.get(this, :inputList), :jm_size, []))
            JR.lset(f, :key, 0)
            JR.lset(f, :index, 0)
            JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
                JR.lset(f, :gameKeyEvent, JR.call(JR.get(this, :inputList), :jm_get, [JR.lget(f, :index)]))
                JR.lset(f, :key, JR.call(JR.lget(f, :gameKeyEvent), :jm_getKey, []))
                JR.call(this, :jm_processInputKey, [JR.lget(f, :key)])
            end)
            if JR.get(this, :isSingleKeyProcessing) do
                JR.call(this, :jm_clear, [])
            else
                JR.call(this, :jm_update, [])
            end
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :gameInputStrings), :PROCESS_INPUT), JR.lget(f, :e)])
        end
    end)
  end


  def jm_getSpecialHeight(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :terrainTiledLayer, JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :displayInfo, DisplayInfoSingleton.jm_getInstance())
        if (JR.call(JR.lget(f, :terrainTiledLayer), :jm_getHeight, []) > JR.call(JR.lget(f, :displayInfo), :jm_getLastHeight, [])) do
            throw({:jreturn, (JR.call(JR.lget(f, :terrainTiledLayer), :jm_getHeight, []) - JR.call(JR.lget(f, :displayInfo), :jm_getLastHeight, []))})
        else
            throw({:jreturn, JR.add((JR.call(JR.lget(f, :displayInfo), :jm_getLastHeight, []) - JR.call(JR.lget(f, :terrainTiledLayer), :jm_getHeight, [])), JR.call(JR.lget(f, :terrainTiledLayer), :jm_getCellHeight, []))})
        end
    end)
  end


  def jm_getSpecialWidth(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :terrainTiledLayer, JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :displayInfo, DisplayInfoSingleton.jm_getInstance())
        if (JR.call(JR.lget(f, :terrainTiledLayer), :jm_getWidth, []) > JR.call(JR.lget(f, :displayInfo), :jm_getLastWidth, [])) do
            throw({:jreturn, (JR.call(JR.lget(f, :terrainTiledLayer), :jm_getWidth, []) - JR.call(JR.lget(f, :displayInfo), :jm_getLastWidth, []))})
        else
            throw({:jreturn, JR.add((JR.call(JR.lget(f, :displayInfo), :jm_getLastWidth, []) - JR.call(JR.lget(f, :terrainTiledLayer), :jm_getWidth, [])), JR.call(JR.lget(f, :terrainTiledLayer), :jm_getCellWidth, []))})
        end
    end)
  end


  def jm_keepOnMapMaxY(this, p_newY) when is_integer(p_newY) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :newY, p_newY)
        JR.lset(f, :y, JR.call(JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getYP, []))
        if (JR.lget(f, :y) > JR.int32(JR.get(this, :maxBottom) + JR.get(this, :border))) do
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
      f = JR.frame()
      _ = f
      JR.lset(f, :newY, p_newY)
        JR.lset(f, :y, JR.call(JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getYP, []))
        if (JR.lget(f, :y) < -JR.get(this, :border)) do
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
      f = JR.frame()
      _ = f
      JR.lset(f, :newX, p_newX)
        JR.lset(f, :x, JR.call(JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getXP, []))
        if (JR.lget(f, :x) < JR.int32(-JR.get(this, :maxRight) - JR.get(this, :border))) do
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
      f = JR.frame()
      _ = f
      JR.lset(f, :newX, p_newX)
        JR.lset(f, :x, JR.call(JR.call(JR.get(this, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getXP, []))
        if (JR.lget(f, :x) > JR.get(this, :border)) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end

  def jm_keepOnMapMinX(this, a1), do: JR.scall(PlayerGameInput, :jm_keepOnMapMinX, [this, a1])
end


