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

defmodule AdvertisementArea do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AdvertisementAreaInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setStoreName), do: String
  def jparam_type(:jm_setDescription), do: String
  def jparam_type(:jm_setConstraints), do: AdvertisementAreaConstraintsInterface
  def jparam_type(:jm_setCampaign), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :storeName, nil)
    JR.put(this, :description, nil)
    JR.put(this, :advertisementAreaConstraintsInterface, nil)
    JR.put(this, :campaign, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_hashMap) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap)
    this
  end

  def jinit(this, p_hashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, JR.call(p_hashMap, :jm_get, [JR.get(AdvertisementAreaData.jm_getInstance(), :NAME)]))
        JR.rput(this, :storeName, JR.call(p_hashMap, :jm_get, [JR.get(StoreFrontData.jm_getInstance(), :NAME)]))
        JR.rput(this, :description, JR.call(p_hashMap, :jm_get, [JR.get(AdvertisementAreaData.jm_getInstance(), :DESCRIPTION)]))
        l_constraintsDomString = JR.call(p_hashMap, :jm_get, [JR.get(AdvertisementAreaData.jm_getInstance(), :CONSTRAINTS)])
        l_document = DomDocumentHelper.jm_create(l_constraintsDomString)
        JR.rput(this, :advertisementAreaConstraintsInterface, AdvertisementAreaConstraints.jnew(l_document))
        JR.rput(this, :campaign, JR.call(p_hashMap, :jm_get, [JR.get(AdvertisementCampaignData.jm_getInstance(), :NAME)]))
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getStoreName(this) do
    _ = this
    JR.get(this, :storeName)
  end


  def jm_getDescription(this) do
    _ = this
    JR.get(this, :description)
  end


  def jm_getConstraints(this) do
    _ = this
    JR.get(this, :advertisementAreaConstraintsInterface)
  end


  def jm_getCampaign(this) do
    _ = this
    JR.get(this, :campaign)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_name)
    end)
  end


  def jm_setStoreName(this, p_storeName) when (is_binary(p_storeName) or is_nil(p_storeName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :storeName, p_storeName)
    end)
  end


  def jm_setDescription(this, p_description) when (is_binary(p_description) or is_nil(p_description)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :description, p_description)
    end)
  end


  def jm_setConstraints(this, p_advertisementConstraintsInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :advertisementAreaConstraintsInterface, JR.get(this, :advertisementAreaConstraintsInterface))
    end)
  end


  def jm_setCampaign(this, p_campaign) when (is_binary(p_campaign) or is_nil(p_campaign)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :campaign, p_campaign)
    end)
  end
end


