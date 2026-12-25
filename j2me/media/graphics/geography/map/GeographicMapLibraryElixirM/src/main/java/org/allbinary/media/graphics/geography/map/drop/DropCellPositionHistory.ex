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

  def jrc(), do: 1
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

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(DropCellPositionHistory.jnew()) end)
    end)
    nil
  end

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
        JR.rput(this, :cellPositionFactory, CellPositionFactory.jm_getInstance())
        JR.rput(this, :positionList, BasicArrayListD.jnew())
        JR.rput(this, :layerList, BasicArrayListD.jnew())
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
    JR.class_init(__MODULE__)
    DropCellPositionHistory.jstatic_SINGLETON()
  end


  def jm_add(this, p_cellPosition, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :positionList), :jm_add, [p_cellPosition])
        JR.call(JR.get(this, :layerList), :jm_add, [p_layerInterface])
    end)
  end


  def jm_addAll(this, p_list, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n69200 = fn jloop_n69200, l_index ->
          if (l_index >= 0) do
            JR.call(this, :jm_add, [JR.call(p_list, :jm_get, [l_index]), p_layerInterface])
            jloop_n69200.(jloop_n69200, JR.int32(l_index - 1))
          end
        end
        jloop_n69200.(jloop_n69200, JR.int32(JR.call(p_list, :jm_size, []) - 1)))
    end)
  end


  def jm_remove(this, p_cellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_index = JR.call(JR.get(this, :positionList), :jm_indexOf, [p_cellPosition])
        if (l_index >= 0) do
            JR.call(JR.get(this, :positionList), :jm_removeAt, [l_index])
            JR.call(JR.get(this, :layerList), :jm_removeAt, [l_index])
        end
    end)
  end


  def jm_removeAll(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, 0)
        JR.jwhile(fn -> (JR.lget(f, :index) != -1) end, fn ->
            JR.lset(f, :index, JR.call(JR.get(this, :layerList), :jm_indexOf, [p_layerInterface]))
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
      _ = nil
        JR.call(JR.get(this, :positionList), :jm_clear, [])
        JR.call(JR.get(this, :layerList), :jm_clear, [])
    end)
  end


  def jm_isCellPositionWithDrop(this, p_cellPosition) do
    _ = this
    JR.call(JR.get(this, :positionList), :jm_contains, [p_cellPosition])
  end


  def jm_anyCellPositionWithDrop(this, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n70046 = fn jloop_n70046, l_index ->
          if (l_index >= 0) do
            if JR.call(this, :jm_isCellPositionWithDrop, [JR.call(p_list, :jm_get, [l_index])]) do
                throw({:jreturn, true})
            end
            jloop_n70046.(jloop_n70046, JR.int32(l_index - 1))
          end
        end
        jloop_n70046.(jloop_n70046, JR.int32(JR.call(p_list, :jm_size, []) - 1)))
        throw({:jreturn, false})
    end)
  end


  def jm_getCellPositionWithDrop(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :cellPosition, nil)
        (jloop_n70297 = fn jloop_n70297, l_index ->
          if (l_index >= 0) do
            JR.lset(f, :cellPosition, JR.call(p_list, :jm_get, [l_index]))
            if JR.call(this, :jm_isCellPositionWithDrop, [JR.lget(f, :cellPosition)]) do
                throw({:jreturn, JR.lget(f, :cellPosition)})
            end
            jloop_n70297.(jloop_n70297, JR.int32(l_index - 1))
          end
        end
        jloop_n70297.(jloop_n70297, JR.int32(JR.call(p_list, :jm_size, []) - 1)))
        throw({:jreturn, JR.get(JR.get(this, :cellPositionFactory), :NONE)})
    end)
  end


  def jm_getLayerInterface(this, p_cellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_index = JR.call(JR.get(this, :positionList), :jm_indexOf, [p_cellPosition])
        if (l_index >= 0) do
            throw({:jreturn, JR.call(JR.get(this, :layerList), :jm_get, [l_index])})
        else
            throw({:jreturn, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()})
        end
    end)
  end
end


