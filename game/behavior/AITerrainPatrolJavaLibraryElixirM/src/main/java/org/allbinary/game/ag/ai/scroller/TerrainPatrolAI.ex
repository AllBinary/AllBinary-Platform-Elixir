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
# package org.allbinary.game.ag.ai.scroller

defmodule TerrainPatrolAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PacePatrolAI
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :terrainEventListener, nil)
    JR.put(this, :DOWN, nil)
    JR.put(this, :CLIFF, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :terrainEventListener, TerrainEventListener.jnew())
        JR.rput(this, :DOWN, JR.get(AngleFactory.jm_getInstance(), :DOWN))
        JR.rput(this, :CLIFF, BasicTerrainInfo.jnew(JR.get(this, :DOWN)))
    nil
  end


  def jnew(p_hashtable, p_ownerLayerInterface, p_gameInput) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashtable, p_ownerLayerInterface, p_gameInput)
    this
  end

  def jinit(this, p_hashtable, p_ownerLayerInterface, p_gameInput) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        PacePatrolAI.jinit(this, p_hashtable, p_ownerLayerInterface, p_gameInput)
        TerrainPatrolAI.jinitfields(this)
        JR.call(TerrainEventHandler.jm_getInstance(p_ownerLayerInterface), :jm_addListener, [JR.get(this, :terrainEventListener)])
        JR.call(JR.get(this, :terrainEventListener), :jm_onTerrainEvent, [JR.call(TerrainEventCircularStaticPool.jm_getInstance(), :jm_getNext, [JR.get(this, :CLIFF)])])
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(PacePatrolAI, :jm_update, [this])
        __MODULE__.jm_changeDirectionIfCliffReached(this)
    end)
  end


  def jm_changeDirectionIfCliffReached(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_list = JR.call(JR.get(this, :terrainEventListener), :jm_getList, [])
        l_size = JR.call(l_list, :jm_size, [])
        (jloop_n71722 = fn jloop_n71722, l_index ->
          if (l_index < l_size) do
            l_terrainEvent = JR.call(l_list, :jm_removeAt, [l_index])
            l_basicTerrainInfo = JR.call(l_terrainEvent, :jm_getBasicTerrainInfo, [])
            l_angle = JR.call(l_basicTerrainInfo, :jm_getAngle, [])
            if (l_angle == JR.get(this, :DOWN)) do
                JR.call(this, :jm_nextDirection, [])
                if !JR.get(this, :isFollowLimitedByTerrain) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Following Limited", this, "onTerrainEvent"])
                    JR.rput(this, :isFollowLimitedByTerrain, true)
                end
            end
            jloop_n71722.(jloop_n71722, JR.int32(l_index + 1))
          end
        end
        jloop_n71722.(jloop_n71722, 0))
    end)
  end
end


