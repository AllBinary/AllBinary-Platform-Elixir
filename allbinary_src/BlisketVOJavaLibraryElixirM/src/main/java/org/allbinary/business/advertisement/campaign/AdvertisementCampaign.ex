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
# package org.allbinary.business.advertisement.campaign

defmodule AdvertisementCampaign do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AdvertisementCampaignInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setComponentName), do: String
  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_search), do: AdvertisementSearchInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :hashMap, nil)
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
        JR.rput(this, :hashMap, p_hashMap)
    end)
  end


  def jm_getComponent(this) do
    _ = this
    nil
  end


  def jm_getName(this) do
    _ = this
    JR.call(JR.get(this, :hashMap), :jm_get, [JR.get(AdvertisementCampaignData.jm_getInstance(), :NAME)])
  end


  def jm_setComponentName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :hashMap), :jm_put, [DynamicObjectData.jstatic_NAME(), p_name])
    end)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :hashMap), :jm_put, [JR.get(AdvertisementCampaignData.jm_getInstance(), :NAME), p_name])
    end)
  end


  def jm_search(this, p_advertisementSearchInterface) do
    _ = this
    nil
  end
end


