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
# package org.allbinary.game.ai.path

defmodule BasicAIProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_goTowardNextChosenOnPathPosition), do: GeographicMapCellPosition
  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setGeographicMapCellPathHistoryInfo), do: GeographicMapCellPathHistoryInfo
  def jparam_type(:jm_setGeographicMapCellHistory), do: GeographicMapCellHistory
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :geographicMapCellHistory, nil)
    JR.put(this, :geographicMapCellPositionBasicArrayList, nil)
    JR.put(this, :geographicMapCellPathHistoryInfo, nil)
    JR.put(this, :basicAI, nil)
    JR.put(this, :geographicMapDirectionUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        JR.rput(this, :geographicMapDirectionUtil, GeographicMapDirectionUtil.jm_getInstance())
    nil
  end


  def jnew(p_name, p_geographicMapCellHistory, p_geographicMapCellPathHistoryInfo, p_chosenPathList, p_angleInfo, p_seed) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_seed) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_geographicMapCellHistory, p_geographicMapCellPathHistoryInfo, p_chosenPathList, p_angleInfo, p_seed)
    this
  end

  def jinit(this, p_name, p_geographicMapCellHistory, p_geographicMapCellPathHistoryInfo, p_chosenPathList, p_angleInfo, p_seed) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_seed) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.rput(this, :geographicMapCellHistory, p_geographicMapCellHistory)
        JR.rput(this, :geographicMapCellPositionBasicArrayList, p_chosenPathList)
        JR.rput(this, :geographicMapCellPathHistoryInfo, p_geographicMapCellPathHistoryInfo)
        JR.call(this, :jm_setName, [p_name])
        __MODULE__.jm_setNewPath(this, p_geographicMapCellHistory, p_chosenPathList)
        JR.rput(this, :basicAI, BasicDirectionAIHelper.jnew(JR.call(this, :jm_getName, []), p_angleInfo))
    end)
  end


  def jm_setNewPath(this, p_geographicMapCellHistory, p_chosenPathList) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setGeographicMapCellHistory, [p_geographicMapCellHistory])
        JR.rput(this, :geographicMapCellPositionBasicArrayList, p_chosenPathList)
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :geographicMapCellPathHistoryInfo, GeographicMapCellPathHistoryInfo.jnew())
        JR.call(JR.get(this, :geographicMapCellPathHistoryInfo), :jm_setPreviousOnPathGeographicMapCellPosition, [JR.call(JR.get(this, :geographicMapCellPositionBasicArrayList), :jm_get, [JR.int32(JR.call(JR.get(this, :geographicMapCellPositionBasicArrayList), :jm_size, []) - 1)])])
        JR.call(JR.get(this, :geographicMapCellPathHistoryInfo), :jm_setNextOnPathGeographicMapCellPosition, [JR.call(JR.get(this, :geographicMapCellPositionBasicArrayList), :jm_get, [JR.int32(JR.call(JR.get(this, :geographicMapCellPositionBasicArrayList), :jm_size, []) - 1)])])
        __MODULE__.jm_update(this)
    end)
  end


  def jm_goTowardNextChosenOnPathPosition(this, p_currentGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :keyDirection, -1)
        l_goToGeographicMapCellPosition = JR.call(JR.get(this, :geographicMapCellPathHistoryInfo), :jm_getNextChosenOnPathGeographicMapCellPosition, [])
        JR.lset(f, :geographicMapDirectionData, JR.call(JR.get(this, :geographicMapDirectionUtil), :jm_getDirectionFromCellPositionToAdjacentCellPosition, [p_currentGeographicMapCellPosition, l_goToGeographicMapCellPosition]))
        if (JR.lget(f, :geographicMapDirectionData) == JR.get(DirectionFactory.jm_getInstance(), :NOT_BORDERED_WITH)) do
            JR.lset(f, :geographicMapDirectionData, JR.call(JR.get(this, :geographicMapDirectionUtil), :jm_getDirectionFromCellPositionToCellPosition, [p_currentGeographicMapCellPosition, l_goToGeographicMapCellPosition]))
        end
        JR.lset(f, :keyDirection, JR.call(JR.get(this, :basicAI), :jm_getAIKeyPressedFromDirection, [JR.lget(f, :geographicMapDirectionData)]))
        throw({:jreturn, JR.lget(f, :keyDirection)})
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :geographicMapCellPathHistoryInfo), :jm_setNextUnvisitedOnPathGeographicMapCellPosition, [JR.call(JR.call(this, :jm_getGeographicMapCellHistory, []), :jm_getFirstUnvisited, [])])
        JR.call(JR.get(this, :geographicMapCellPathHistoryInfo), :jm_setNextChosenOnPathGeographicMapCellPosition, [JR.call(JR.get(this, :geographicMapCellPathHistoryInfo), :jm_getNextUnvisitedOnPathGeographicMapCellPosition, [])])
    end)
  end


  def jm_processAI(this, p_myManager, p_currentGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :keyDirection, -1)
        if JR.call(JR.get(this, :geographicMapCellPositionBasicArrayList), :jm_contains, [p_currentGeographicMapCellPosition]) do
            __MODULE__.jm_update(this)
            JR.lset(f, :keyDirection, __MODULE__.jm_goTowardNextChosenOnPathPosition(this, p_currentGeographicMapCellPosition))
            JR.call(JR.get(this, :geographicMapCellPathHistoryInfo), :jm_setPreviousOnPathGeographicMapCellPosition, [p_currentGeographicMapCellPosition])
        else
            JR.lset(f, :keyDirection, __MODULE__.jm_goTowardNextChosenOnPathPosition(this, p_currentGeographicMapCellPosition))
        end
        throw({:jreturn, JR.lget(f, :keyDirection)})
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_name)
    end)
  end


  def jm_getGeographicMapCellPathHistoryInfo(this) do
    _ = this
    JR.get(this, :geographicMapCellPathHistoryInfo)
  end


  def jm_setGeographicMapCellPathHistoryInfo(this, p_geographicMapCellPathHistoryInfo) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :geographicMapCellPathHistoryInfo, p_geographicMapCellPathHistoryInfo)
    end)
  end


  def jm_getGeographicMapCellHistory(this) do
    _ = this
    JR.get(this, :geographicMapCellHistory)
  end


  def jm_setGeographicMapCellHistory(this, p_geographicMapCellHistory) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :geographicMapCellHistory, p_geographicMapCellHistory)
    end)
  end
end


