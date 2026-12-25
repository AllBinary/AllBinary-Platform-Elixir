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

defmodule FlockingAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicAI
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processAI), do: AllBinaryLayerManager
  def jparam_type(:jm_getXYDistance), do: AllBinaryLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :allowedDistance, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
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
        BasicAI.jinit(this, p_ownerLayerInterface, p_gameInput)
        FlockingAI.jinitfields(this)
        l_allowedDistance = JR.call(p_hashtable, :jm_get, [BasePatrolAI.jstatic_MAX_DISTANCE()])
        JR.put(this, :allowedDistance, JR.call(l_allowedDistance, :jm_intValue, []))
    end)
  end


  def jm_processAI(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :maxDistance, 0)
        JR.lset(f, :farAllbinaryLayer, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER())
        l_groupLayerManagerListener = GroupLayerManagerListener.jm_getInstance()
        l_list = JR.call(l_groupLayerManagerListener, :jm_getList, [JR.get(BasicGroupFactory.jm_getInstance(), :ENEMY)])
        l_size = JR.call(l_list, :jm_size, [])
        JR.lset(f, :allBinaryLayer, nil)
        JR.lset(f, :ownerLayerInterface, nil)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
            JR.lset(f, :allBinaryLayer, JR.call(l_list, :jm_get, [JR.lget(f, :index)]))
            if (JR.call(JR.lget(f, :allBinaryLayer), :jm_getType, []) != WeaponLayer.jm_getStaticType()) do
                l_distance = __MODULE__.jm_getXYDistance(this, JR.lget(f, :allBinaryLayer))
                if (l_distance > JR.lget(f, :maxDistance)) do
                    JR.lset(f, :maxDistance, l_distance)
                    JR.lset(f, :farAllbinaryLayer, JR.lget(f, :allBinaryLayer))
                    if (l_distance > JR.get(this, :allowedDistance)) do
                        throw(:jbreak)
                    end
                end
            end
        end)
        if (JR.lget(f, :maxDistance) > JR.get(this, :allowedDistance)) do
            if (JR.lget(f, :farAllbinaryLayer) != AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()) do
                JR.lset(f, :ownerLayerInterface, JR.call(this, :jm_getOwnerLayerInterface, []))
                if (JR.call(JR.lget(f, :farAllbinaryLayer), :jm_getXP, []) < JR.call(JR.lget(f, :ownerLayerInterface), :jm_getXP, [])) do
                    JR.call(this, :jm_processKeyAI, [MidpCanvas.jstatic_LEFT()])
                else
                    if (JR.call(JR.lget(f, :farAllbinaryLayer), :jm_getXP, []) > JR.call(JR.lget(f, :ownerLayerInterface), :jm_getXP, [])) do
                    JR.call(this, :jm_processKeyAI, [MidpCanvas.jstatic_RIGHT()])
                else
                    if (JR.call(JR.lget(f, :farAllbinaryLayer), :jm_getYP, []) > JR.call(JR.lget(f, :ownerLayerInterface), :jm_getYP, [])) do
                    JR.call(this, :jm_processKeyAI, [MidpCanvas.jstatic_UP()])
                else
                    if (JR.call(JR.lget(f, :farAllbinaryLayer), :jm_getYP, []) < JR.call(JR.lget(f, :ownerLayerInterface), :jm_getYP, [])) do
                    JR.call(this, :jm_processKeyAI, [MidpCanvas.jstatic_DOWN()])
                end
                end
                end
                end
            end
        end
    end)
  end


  def jm_getXYDistance(this, p_allBinaryLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_ownerLayerInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        l_xTotalDistance = JR.int32((JR.int32(JR.call(p_allBinaryLayer, :jm_getXP, []) + JR.call(p_allBinaryLayer, :jm_getHalfWidth, []))) - (JR.int32(JR.call(l_ownerLayerInterface, :jm_getXP, []) + JR.call(l_ownerLayerInterface, :jm_getHalfWidth, []))))
        l_yTotalDistance = JR.int32((JR.int32(JR.call(p_allBinaryLayer, :jm_getYP, []) + JR.call(p_allBinaryLayer, :jm_getHalfHeight, []))) - (JR.int32(JR.call(l_ownerLayerInterface, :jm_getYP, []) + JR.call(l_ownerLayerInterface, :jm_getHalfHeight, []))))
        l_mathUtil = MathUtil.jm_getInstance()
        l_totalDistance = JR.int32(JR.call(l_mathUtil, :jm_abs, [l_xTotalDistance]) + JR.call(l_mathUtil, :jm_abs, [l_yTotalDistance]))
        throw({:jreturn, l_totalDistance})
    end)
  end
end


