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

  def jrc(), do: 1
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
      Visitor.jinit(this)
      jinitfields(this)
        JR.rput(this, :selectedRTSLayersPlayerGameInput, p_selectedRTSLayersPlayerGameInput)
    end)
  end


  def jm_visit(this, p_anyType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_selectedLayer = p_anyType
        if ((l_selectedLayer != CollidableDestroyableDamageableLayer.jm_getNullInstance()) && (JR.call(l_selectedLayer, :jm_getType, []) == BuildingLayer.jm_getStaticType())) do
            l_rtsGameLayer = l_selectedLayer
            l_assignWaypointsUtil = AssignWaypointsUtil.jm_getInstance()
            l_list = JR.call(JR.get(this, :selectedRTSLayersPlayerGameInput), :jm_getSelectedBasicArrayList, [])
            JR.lset(f, :currentRTSLayer, nil)
            JR.lset(f, :unitLayer, nil)
            (jloop_n79099 = fn jloop_n79099, l_index ->
              if (l_index >= 0) do
                JR.lset(f, :currentRTSLayer, JR.call(l_list, :jm_get, [l_index]))
                if (JR.call(JR.lget(f, :currentRTSLayer), :jm_getType, []) == UnitLayer.jm_getStaticType()) do
                    JR.lset(f, :unitLayer, JR.lget(f, :currentRTSLayer))
                    JR.call(JR.lget(f, :unitLayer), :jm_setParentLayer, [l_rtsGameLayer])
                    JR.call(l_assignWaypointsUtil, :jm_set, [JR.lget(f, :unitLayer), l_rtsGameLayer])
                end
                jloop_n79099.(jloop_n79099, JR.int32(l_index - 1))
              end
            end
            jloop_n79099.(jloop_n79099, JR.int32(JR.call(l_list, :jm_size, []) - 1)))
        end
        throw({:jreturn, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)})
    end)
  end
end


