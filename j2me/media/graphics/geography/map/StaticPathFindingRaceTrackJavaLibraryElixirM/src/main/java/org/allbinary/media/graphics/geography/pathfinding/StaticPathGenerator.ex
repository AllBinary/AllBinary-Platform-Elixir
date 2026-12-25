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

  def jrc(), do: 1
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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :basicArrayListUtil, BasicArrayListUtil.jm_getInstance())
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
      _ = nil
        nil
    end)
  end


  def jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(this, p_geographicMapCellPositionFactory, p_pathList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_list = BasicArrayListD.jnew()
        l_size = JR.call(p_pathList, :jm_size, [])
        JR.lset(f, :basicGeographicMapCellPosition, nil)
        JR.lset(f, :geographicMapCellPosition, nil)
        (jloop_n71643 = fn jloop_n71643, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :basicGeographicMapCellPosition, JR.call(p_pathList, :jm_get, [l_index]))
            JR.lset(f, :geographicMapCellPosition, JR.call(p_geographicMapCellPositionFactory, :jm_getAt, [JR.call(JR.lget(f, :basicGeographicMapCellPosition), :jm_getColumn, []), JR.call(JR.lget(f, :basicGeographicMapCellPosition), :jm_getRow, [])]))
            JR.call(l_list, :jm_add, [JR.lget(f, :geographicMapCellPosition)])
            jloop_n71643.(jloop_n71643, JR.int32(l_index + 1))
          end
        end
        jloop_n71643.(jloop_n71643, 0))
        throw({:jreturn, l_list})
    end)
  end


  def jm_createList(this, p_geographicMapInterface, p_geographicMapCellHistory, p_pathFindingInfo, p_totalPaths) when is_integer(p_totalPaths) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_commonStrings = CommonStrings.jm_getInstance()
        try do
            l_pathCacheFactory = PathCacheFactory.jm_getInstance()
            l_mapIdInteger = JR.call(JR.call(p_geographicMapInterface, :jm_getAllBinaryTiledLayer, []), :jm_getDataId, [])
            JR.lset(f, :list, JR.call(l_pathCacheFactory, :jm_getOrCreate, [l_mapIdInteger]))
            if (JR.lget(f, :list) == JR.call(JR.get(this, :basicArrayListUtil), :jm_getImmutableInstance, [])) do
                JR.lset(f, :list, BasicArrayListD.jnew())
                l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
                l_geographicMapCellPositionFactory = JR.call(p_geographicMapInterface, :jm_getGeographicMapCellPositionFactory, [])
                l_id = JR.add(JR.get(GeographicMapPathData.jm_getInstance(), :OFFSET), JR.call(l_mapIdInteger, :jm_intValue, []))
                l_basicList = JR.call(l_pathCacheFactory, :jm_getOrCreate, [JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [l_id])])
                l_size = JR.call(l_basicList, :jm_size, [])
                JR.lset(f, :pathList, nil)
                (jloop_n72598 = fn jloop_n72598, l_index ->
                  if (l_index < l_size) do
                    JR.lset(f, :pathList, __MODULE__.jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(this, l_geographicMapCellPositionFactory, JR.call(l_basicList, :jm_get, [l_index])))
                    JR.call(JR.lget(f, :list), :jm_add, [JR.lget(f, :pathList)])
                    jloop_n72598.(jloop_n72598, JR.int32(l_index + 1))
                  end
                end
                jloop_n72598.(jloop_n72598, 0))
                JR.call(l_pathCacheFactory, :jm_add, [l_mapIdInteger, JR.lget(f, :list)])
                JR.call(l_pathCacheFactory, :jm_remove, [JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [l_id])])
            end
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Using Cached Path(s): "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.lget(f, :list)])]), :jm_toString, []), this, JR.get(l_commonStrings, :GET_INSTANCE)])
            throw({:jreturn, JR.lget(f, :list)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :GET_INSTANCE), JR.lget(f, :e)])
            throw({:jreturn, BasicArrayListD.jnew()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


