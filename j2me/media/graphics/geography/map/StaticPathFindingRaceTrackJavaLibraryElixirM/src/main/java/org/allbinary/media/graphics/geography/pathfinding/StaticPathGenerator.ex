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
# package org.allbinary.media.graphics.geography.pathfinding

defmodule StaticPathGenerator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [PathGeneratorInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :basicArrayListUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :basicArrayListUtil, BasicArrayListUtil.jm_getInstance())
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
        PreLogUtil.jm_put("Using Static Path Finding", this, JR.get(CommonStrings.jm_getInstance(), :CONSTRUCTOR))
    end)
  end


  def jm_init(this, p_geographicMapInterface, p_totalPaths) when is_integer(p_totalPaths) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :totalPaths, p_totalPaths)
        nil
    end)
  end


  def jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(this, p_geographicMapCellPositionFactory, p_pathList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPositionFactory, p_geographicMapCellPositionFactory)
      JR.lset(f, :pathList, p_pathList)
        JR.lset(f, :list, BasicArrayListD.jnew())
        JR.lset(f, :size, JR.call(JR.lget(f, :pathList), :jm_size, []))
        JR.lset(f, :basicGeographicMapCellPosition, nil)
        JR.lset(f, :geographicMapCellPosition, nil)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :basicGeographicMapCellPosition, JR.call(JR.lget(f, :pathList), :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [JR.call(JR.lget(f, :basicGeographicMapCellPosition), :jm_getColumn, []), JR.call(JR.lget(f, :basicGeographicMapCellPosition), :jm_getRow, [])]))
            JR.call(JR.lget(f, :list), :jm_add, [JR.lget(f, :geographicMapCellPosition)])
        end)
        throw({:jreturn, JR.lget(f, :list)})
    end)
  end


  def jm_createList(this, p_geographicMapInterface, p_geographicMapCellHistory, p_pathFindingInfo, p_totalPaths) when is_integer(p_totalPaths) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :geographicMapCellHistory, p_geographicMapCellHistory)
      JR.lset(f, :pathFindingInfo, p_pathFindingInfo)
      JR.lset(f, :totalPaths, p_totalPaths)
        JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
        try do
            JR.lset(f, :pathCacheFactory, PathCacheFactory.jm_getInstance())
            JR.lset(f, :mapIdInteger, JR.call(JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getDataId, []))
            JR.lset(f, :list, JR.call(JR.lget(f, :pathCacheFactory), :jm_getOrCreate, [JR.lget(f, :mapIdInteger)]))
            if (JR.lget(f, :list) == JR.call(JR.get(this, :basicArrayListUtil), :jm_getImmutableInstance, [])) do
                JR.lset(f, :list, BasicArrayListD.jnew())
                JR.lset(f, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
                JR.lset(f, :geographicMapCellPositionFactory, JR.call(JR.lget(f, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, []))
                JR.lset(f, :id, JR.add(JR.get(PathData.jm_getInstance(), :OFFSET), JR.call(JR.lget(f, :mapIdInteger), :jm_intValue, [])))
                JR.lset(f, :basicList, JR.call(JR.lget(f, :pathCacheFactory), :jm_getOrCreate, [JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [JR.lget(f, :id)])]))
                JR.lset(f, :size, JR.call(JR.lget(f, :basicList), :jm_size, []))
                JR.lset(f, :pathList, nil)
                JR.lset(f, :index, 0)
                JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
                    JR.lset(f, :pathList, JR.call(this, :jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList, [JR.lget(f, :geographicMapCellPositionFactory), JR.call(JR.lget(f, :basicList), :jm_get, [JR.lget(f, :index)])]))
                    JR.call(JR.lget(f, :list), :jm_add, [JR.lget(f, :pathList)])
                end)
                JR.call(JR.lget(f, :pathCacheFactory), :jm_add, [JR.lget(f, :mapIdInteger), JR.lget(f, :list)])
                JR.call(JR.lget(f, :pathCacheFactory), :jm_remove, [JR.call(JR.lget(f, :smallIntegerSingletonFactory), :jm_getAt, [JR.lget(f, :id)])])
            end
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Using Cached Path(s): "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.lget(f, :list)])]), :jm_toString, []), this, JR.get(JR.lget(f, :commonStrings), :GET_INSTANCE)])
            throw({:jreturn, JR.lget(f, :list)})
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, JR.get(JR.lget(f, :commonStrings), :GET_INSTANCE), JR.lget(f, :e)])
            throw({:jreturn, BasicArrayListD.jnew()})
        end
    end)
  end
end


