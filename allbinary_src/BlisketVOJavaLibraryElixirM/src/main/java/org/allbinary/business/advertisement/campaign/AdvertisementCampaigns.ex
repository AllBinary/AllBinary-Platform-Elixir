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

defmodule AdvertisementCampaigns do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AdvertisementCampaignsInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: AdvertisementInterface
  def jparam_type(:jm_search), do: AdvertisementSearchInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :advertisementsVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_vector) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_vector)
    this
  end

  def jinit(this, p_vector) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :advertisementsVector, JR.get(this, :advertisementsVector))
    end)
  end


  def jm_add(this, p_advertisementInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :advertisementsVector), :jm_add, [p_advertisementInterface])
    end)
  end


  def jm_get(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.get(this, :advertisementsVector), :jm_get, [p_index])
  end


  def jm_size(this) do
    _ = this
    JR.call(JR.get(this, :advertisementsVector), :jm_size, [])
  end


  def jm_isEnabled(this) do
    _ = this
    true
  end


  def jm_search(this, p_advertisementSearchInterface) do
    _ = this
    nil
  end
end


