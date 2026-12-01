# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

defmodule SelectAdvancedRTSLayerVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: Visitor
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_visit), do: JObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :selectedRTSLayersPlayerGameInput, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_selectedRTSLayersPlayerGameInput) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_selectedRTSLayersPlayerGameInput)
    this
  end

  def jinit(this, p_selectedRTSLayersPlayerGameInput) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :selectedRTSLayersPlayerGameInput, p_selectedRTSLayersPlayerGameInput)
      Visitor.jinit(this)
      jinitfields(this)
        JR.put(this, :selectedRTSLayersPlayerGameInput, JR.lget(f, :selectedRTSLayersPlayerGameInput))
    end)
  end


  def jm_visit(this, p_anyType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :anyType, p_anyType)
        JR.lset(f, :selectedLayer, JR.lget(f, :anyType))
        if ((JR.lget(f, :selectedLayer) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) && (JR.call(JR.lget(f, :selectedLayer), :jm_getType, []) == BuildingLayer.jm_getStaticType())) do
            JR.lset(f, :rtsGameLayer, JR.lget(f, :selectedLayer))
            JR.lset(f, :assignWaypointsUtil, AssignWaypointsUtil.jm_getInstance())
            JR.lset(f, :list, JR.call(JR.get(this, :selectedRTSLayersPlayerGameInput), :jm_getSelectedBasicArrayList, []))
            JR.lset(f, :currentRTSLayer, nil)
            JR.lset(f, :unitLayer, nil)
            JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :list), :jm_size, []) - 1))
            JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
                JR.lset(f, :currentRTSLayer, JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]))
                if (JR.call(JR.lget(f, :currentRTSLayer), :jm_getType, []) == UnitLayer.jm_getStaticType()) do
                    JR.lset(f, :unitLayer, JR.lget(f, :currentRTSLayer))
                    JR.call(JR.lget(f, :unitLayer), :jm_setParentLayer, [JR.lget(f, :rtsGameLayer)])
                    JR.call(JR.lget(f, :assignWaypointsUtil), :jm_set, [JR.lget(f, :unitLayer), JR.lget(f, :rtsGameLayer)])
                end
            end)
        end
        throw({:jreturn, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)})
    end)
  end
end


