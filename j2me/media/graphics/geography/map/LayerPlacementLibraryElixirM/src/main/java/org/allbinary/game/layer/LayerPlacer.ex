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
# package org.allbinary.game.layer

defmodule LayerPlacer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processList), do: BasicArrayList
  def jparam_type(:jm_process), do: LayerPlacementInterface
  def jparam_type(:jm_getPoint), do: LayerPlacementInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :enumerationUtil, nil)
    JR.put(this, :layerInterfaceVisitor, nil)
    JR.put(this, :dimension, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :enumerationUtil, EnumerationUtil.jm_getInstance())
        
        
    nil
  end


  def jnew(p_layerInterfaceVisitor, p_dimension) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layerInterfaceVisitor, p_dimension)
    this
  end

  def jinit(this, p_layerInterfaceVisitor, p_dimension) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :layerInterfaceVisitor, p_layerInterfaceVisitor)
        JR.rput(this, :dimension, p_dimension)
    end)
  end


  def jm_processList(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.call(p_list, :jm_size, [])
        JR.lset(f, :layerPlacementInterface, nil)
        (jloop_n70193 = fn jloop_n70193, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :layerPlacementInterface, JR.aget(JR.get(p_list, :objectArray), l_index))
            JR.call(this, :jm_process, [JR.lget(f, :layerPlacementInterface)])
            jloop_n70193.(jloop_n70193, JR.int32(l_index + 1))
          end
        end
        jloop_n70193.(jloop_n70193, 0))
    end)
  end


  def jm_process(this, p_layerPlacementInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_relativePoint = JR.call(this, :jm_getPoint, [p_layerPlacementInterface])
        l_layerInterfaceFactory = LayerInterfaceFactory.jm_getInstance()
        l_hashtable = JR.call(p_layerPlacementInterface, :jm_getInstance, [])
        l_enumeration = JR.call(l_hashtable, :jm_keys, [])
        JR.lset(f, :point, nil)
        JR.lset(f, :layerHashtable, nil)
        JR.lset(f, :x, 0)
        JR.lset(f, :y, 0)
        JR.lset(f, :z, 0)
        JR.lset(f, :layerInterface, nil)
        JR.jwhile(fn -> JR.call(JR.get(this, :enumerationUtil), :jm_hasMoreElements, [l_enumeration]) end, fn ->
            JR.lset(f, :point, JR.call(JR.get(this, :enumerationUtil), :jm_nextElement, [l_enumeration]))
            JR.lset(f, :layerHashtable, JR.call(l_hashtable, :jm_get, [JR.lget(f, :point)]))
            JR.lset(f, :x, JR.int32(JR.call(JR.lget(f, :point), :jm_getX, []) + JR.call(l_relativePoint, :jm_getX, [])))
            JR.lset(f, :y, JR.int32(JR.call(JR.lget(f, :point), :jm_getY, []) + JR.call(l_relativePoint, :jm_getY, [])))
            JR.lset(f, :z, JR.int32(JR.call(JR.lget(f, :point), :jm_getZ, []) + JR.call(l_relativePoint, :jm_getZ, [])))
            JR.lset(f, :layerInterface, JR.call(l_layerInterfaceFactory, :jm_getNexInstance, [JR.lget(f, :layerHashtable), JR.lget(f, :x), JR.lget(f, :y), JR.lget(f, :z)]))
            JR.call(JR.get(this, :layerInterfaceVisitor), :jm_visit, [JR.lget(f, :layerInterface)])
        end)
    end)
  end


  def jm_getPoint(this, p_layerPlacementInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_pointFactory = PointFactory.jm_getInstance()
        l_layerPlacementType = JR.call(p_layerPlacementInterface, :jm_getLayerType, [])
        if (l_layerPlacementType == JR.get(LayerPlacementTypeFactory.jm_getInstance(), :MAP)) do
            JR.lset(f, :width, JR.call(p_layerPlacementInterface, :jm_getWidth, []))
            JR.lset(f, :height, JR.call(p_layerPlacementInterface, :jm_getHeight, []))
            JR.lset(f, :x, (div((JR.int32(JR.call(JR.get(this, :dimension), :jm_getX, []) - JR.lget(f, :width))), 2)))
            JR.lset(f, :y, (div((JR.int32(JR.call(JR.get(this, :dimension), :jm_getY, []) - JR.lget(f, :height))), 2)))
            throw({:jreturn, JR.call(l_pointFactory, :jm_createXY, [JR.lget(f, :x), JR.lget(f, :y)])})
        else
            if (l_layerPlacementType == JR.get(LayerPlacementTypeFactory.jm_getInstance(), :UP)) do
            JR.lset(f, :width, JR.call(p_layerPlacementInterface, :jm_getWidth, []))
            JR.lset(f, :height, JR.call(p_layerPlacementInterface, :jm_getHeight, []))
            JR.lset(f, :x, (div((JR.int32(JR.call(JR.get(this, :dimension), :jm_getX, []) - JR.lget(f, :width))), 2)))
            JR.lset(f, :y, JR.int32(-JR.lget(f, :height)))
            throw({:jreturn, JR.call(l_pointFactory, :jm_createXY, [JR.lget(f, :x), JR.lget(f, :y)])})
        else
            throw({:jexception, JR.exception("Exception", "PlacementType Not Recognized")})
        end
        end
    end)
  end
end


