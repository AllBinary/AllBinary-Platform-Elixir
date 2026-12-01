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
# package org.allbinary.media.graphics.geography.map.drop

defmodule DropCellPositionHistory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_remove), do: CellPosition
  def jparam_type(:jm_removeAll), do: AllBinaryLayer
  def jparam_type(:jm_isCellPositionWithDrop), do: CellPosition
  def jparam_type(:jm_anyCellPositionWithDrop), do: BasicArrayList
  def jparam_type(:jm_getCellPositionWithDrop), do: BasicArrayList
  def jparam_type(:jm_getLayerInterface), do: CellPosition
  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> DropCellPositionHistory.jnew() end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :cellPositionFactory, nil)
    JR.put(this, :positionList, nil)
    JR.put(this, :layerList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :cellPositionFactory, CellPositionFactory.jm_getInstance())
        JR.put(this, :positionList, BasicArrayListD.jnew())
        JR.put(this, :layerList, BasicArrayListD.jnew())
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, DropCellPositionHistory.jstatic_SINGLETON()})
    end)
  end


  def jm_add(this, p_cellPosition, p_layerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellPosition, p_cellPosition)
      JR.lset(f, :layerInterface, p_layerInterface)
        JR.call(JR.get(this, :positionList), :jm_add, [JR.lget(f, :cellPosition)])
        JR.call(JR.get(this, :layerList), :jm_add, [JR.lget(f, :layerInterface)])
    end)
  end


  def jm_addAll(this, p_list, p_layerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :list, p_list)
      JR.lset(f, :layerInterface, p_layerInterface)
        JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :list), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.call(this, :jm_add, [JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]), JR.lget(f, :layerInterface)])
        end)
    end)
  end


  def jm_remove(this, p_cellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellPosition, p_cellPosition)
        JR.lset(f, :index, JR.call(JR.get(this, :positionList), :jm_indexOf, [JR.lget(f, :cellPosition)]))
        if (JR.lget(f, :index) >= 0) do
            JR.call(JR.get(this, :positionList), :jm_removeAt, [JR.lget(f, :index)])
            JR.call(JR.get(this, :layerList), :jm_removeAt, [JR.lget(f, :index)])
        end
    end)
  end


  def jm_removeAll(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerInterface, p_layerInterface)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -> (JR.lget(f, :index) != -1) end, fn ->
            JR.lset(f, :index, JR.call(JR.get(this, :layerList), :jm_indexOf, [JR.lget(f, :layerInterface)]))
            if (JR.lget(f, :index) >= 0) do
                JR.call(JR.get(this, :positionList), :jm_removeAt, [JR.lget(f, :index)])
                JR.call(JR.get(this, :layerList), :jm_removeAt, [JR.lget(f, :index)])
            end
        end)
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :positionList), :jm_clear, [])
        JR.call(JR.get(this, :layerList), :jm_clear, [])
    end)
  end


  def jm_isCellPositionWithDrop(this, p_cellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellPosition, p_cellPosition)
        throw({:jreturn, JR.call(JR.get(this, :positionList), :jm_contains, [JR.lget(f, :cellPosition)])})
    end)
  end


  def jm_anyCellPositionWithDrop(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :list, p_list)
        JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :list), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            if JR.call(this, :jm_isCellPositionWithDrop, [JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)])]) do
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_getCellPositionWithDrop(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :list, p_list)
        JR.lset(f, :cellPosition, nil)
        JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :list), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :cellPosition, JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]))
            if JR.call(this, :jm_isCellPositionWithDrop, [JR.lget(f, :cellPosition)]) do
                throw({:jreturn, JR.lget(f, :cellPosition)})
            end
        end)
        throw({:jreturn, JR.get(JR.get(this, :cellPositionFactory), :NONE)})
    end)
  end


  def jm_getLayerInterface(this, p_cellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cellPosition, p_cellPosition)
        JR.lset(f, :index, JR.call(JR.get(this, :positionList), :jm_indexOf, [JR.lget(f, :cellPosition)]))
        if (JR.lget(f, :index) >= 0) do
            throw({:jreturn, JR.call(JR.get(this, :layerList), :jm_get, [JR.lget(f, :index)])})
        else
            throw({:jreturn, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()})
        end
    end)
  end
end


