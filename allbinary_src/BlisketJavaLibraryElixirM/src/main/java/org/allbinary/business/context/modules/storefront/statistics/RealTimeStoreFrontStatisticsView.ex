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
# package org.allbinary.business.context.modules.storefront.statistics

defmodule RealTimeStoreFrontStatisticsView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :storeFrontStatisticsInterface, nil)
    JR.put(this, :userRole, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_storeFrontStatisticsInterface, p_userRole) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_storeFrontStatisticsInterface, p_userRole)
    this
  end

  def jinit(this, p_storeFrontStatisticsInterface, p_userRole) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :storeFrontStatisticsInterface, p_storeFrontStatisticsInterface)
        JR.rput(this, :userRole, p_userRole)
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.call(p_document, :jm_createElement, [JR.get(StoreFrontStatisticsData.jm_getInstance(), :NAME)])
        l_storeFrontAdvertisementsStatisticsInterface = JR.call(JR.get(this, :storeFrontStatisticsInterface), :jm_getAdvertisements, [])
        l_storeFrontAdvertisementsStatisticsDomNodeInterface = StoreFrontAdvertisementsStatisticsView.jnew(l_storeFrontAdvertisementsStatisticsInterface)
        JR.call(l_node, :jm_appendChild, [JR.call(l_storeFrontAdvertisementsStatisticsDomNodeInterface, :jm_toXmlNode, [p_document])])
        l_storeFrontInventoryStatisticsInterface = JR.call(JR.get(this, :storeFrontStatisticsInterface), :jm_getInventory, [])
        l_storeFrontInventoryStatisticsDomNodeInterface = StoreFrontInventoryStatisticsView.jnew(l_storeFrontInventoryStatisticsInterface)
        JR.call(l_node, :jm_appendChild, [JR.call(l_storeFrontInventoryStatisticsDomNodeInterface, :jm_toXmlNode, [p_document])])
        l_storeFrontOrdersHistoryStatisticsInterface = JR.call(JR.get(this, :storeFrontStatisticsInterface), :jm_getOrders, [])
        l_storeFrontOrdersHistoryStatisticsDomNodeInterface = StoreFrontOrdersHistoryStatisticsView.jnew(l_storeFrontOrdersHistoryStatisticsInterface)
        JR.call(l_node, :jm_appendChild, [JR.call(l_storeFrontOrdersHistoryStatisticsDomNodeInterface, :jm_toXmlNode, [p_document])])
        if (JR.get(this, :userRole) == JR.get(UserRoleFactory.jm_getInstance(), :ADMINISTRATOR)) do
            l_storeFrontUsersStatisticsInterface = JR.call(JR.get(this, :storeFrontStatisticsInterface), :jm_getUsers, [])
            l_storeFrontUsersStatisticsDomNodeInterface = StoreFrontUsersStatisticsView.jnew(l_storeFrontUsersStatisticsInterface)
            JR.call(l_node, :jm_appendChild, [JR.call(l_storeFrontUsersStatisticsDomNodeInterface, :jm_toXmlNode, [p_document])])
        end
        throw({:jreturn, l_node})
    end)
  end
end


