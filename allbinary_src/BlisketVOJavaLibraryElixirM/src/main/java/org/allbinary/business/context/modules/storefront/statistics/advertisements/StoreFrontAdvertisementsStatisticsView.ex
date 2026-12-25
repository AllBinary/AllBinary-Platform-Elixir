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
# package org.allbinary.business.context.modules.storefront.statistics.advertisements

defmodule StoreFrontAdvertisementsStatisticsView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :storeFrontAdvertisementsStatisticsInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_storeFrontAdvertisementsStatisticsInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_storeFrontAdvertisementsStatisticsInterface)
    this
  end

  def jinit(this, p_storeFrontAdvertisementsStatisticsInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :storeFrontAdvertisementsStatisticsInterface, p_storeFrontAdvertisementsStatisticsInterface)
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(JR.get(this, :storeFrontAdvertisementsStatisticsInterface), :jm_toHashMap, [])
        l_node = ModDomHelper.jm_createNameValueNodes(p_document, JR.get(StoreFrontAdvertisementsStatisticsData.jm_getInstance(), :NAME), l_hashMap)
        throw({:jreturn, l_node})
    end)
  end
end


