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
# package org.allbinary.game.media.graphics.geography.map.racetrack

defmodule SimplePathFinderGraphVisitorFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: PathFinderGraphVisitorFactoryBase
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstance), do: BasicGeographicMap
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :edgeMinimum, 0)
    JR.put(this, :minPathWeight, 0)
    JR.put(this, :maxPathWeight, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_edgeMinimum, p_minPathWeight, p_maxPathWeight) when is_integer(p_edgeMinimum) and is_integer(p_minPathWeight) and is_integer(p_maxPathWeight) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_edgeMinimum, p_minPathWeight, p_maxPathWeight)
    this
  end

  def jinit(this, p_edgeMinimum, p_minPathWeight, p_maxPathWeight) when is_integer(p_edgeMinimum) and is_integer(p_minPathWeight) and is_integer(p_maxPathWeight) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :edgeMinimum, p_edgeMinimum)
      JR.lset(f, :minPathWeight, p_minPathWeight)
      JR.lset(f, :maxPathWeight, p_maxPathWeight)
      PathFinderGraphVisitorFactoryBase.jinit(this)
      jinitfields(this)
        JR.put(this, :edgeMinimum, JR.lget(f, :edgeMinimum))
        JR.put(this, :minPathWeight, JR.lget(f, :minPathWeight))
        JR.put(this, :maxPathWeight, JR.lget(f, :maxPathWeight))
    end)
  end


  def jm_getInstance(this, p_geographicMapInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
        throw({:jreturn, BasePathFinderGraphVisitor.jnew(JR.lget(f, :geographicMapInterface), JR.get(this, :edgeMinimum), JR.get(this, :minPathWeight), JR.get(this, :maxPathWeight))})
    end)
  end
end


