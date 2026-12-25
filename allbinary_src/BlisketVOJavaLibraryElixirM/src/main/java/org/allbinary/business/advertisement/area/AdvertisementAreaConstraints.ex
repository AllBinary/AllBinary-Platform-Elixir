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
# package org.allbinary.business.advertisement.area

defmodule AdvertisementAreaConstraints do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AdvertisementAreaConstraintsInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setDisplayInBrowserContraints), do: DisplayInBrowserContraintsInterface
  def jparam_type(:jm_getTwoDimensionContraints), do: TwoDimensionalConstraintInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :displayInBrowserContraintsInterface, nil)
    JR.put(this, :twoDimensionConstraintsInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_document) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_document)
    this
  end

  def jinit(this, p_document) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_node = DomSearchHelper.jm_getNode(JR.get(AdvertisementAreaData.jm_getInstance(), :NAME), JR.call(p_document, :jm_getChildNodes, []))
        JR.rput(this, :displayInBrowserContraintsInterface, DisplayInBrowserContraints.jnew(l_node))
        JR.rput(this, :twoDimensionConstraintsInterface, TwoDimensionalConstraint.jnew(l_node))
    end)
  end


  def jm_setDisplayInBrowserContraints(this, p_displayInBrowserContraintsInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :displayInBrowserContraintsInterface, p_displayInBrowserContraintsInterface)
    end)
  end


  def jm_getTwoDimensionContraints(this, p_twoDimensionConstraintsInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :twoDimensionConstraintsInterface, p_twoDimensionConstraintsInterface)
    end)
  end


  def jm_getDisplayInBrowserContraints(this) do
    _ = this
    JR.get(this, :displayInBrowserContraintsInterface)
  end


  def jm_getTwoDimensionContraints(this) do
    _ = this
    JR.get(this, :twoDimensionConstraintsInterface)
  end
end


