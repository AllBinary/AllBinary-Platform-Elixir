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

defmodule RealTimeStoreFrontStatistics do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [StoreFrontStatisticsInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :storeFrontAdvertisementsStatisticsInterface, nil)
    JR.put(this, :storeFrontUsersStatisticsInterface, nil)
    JR.put(this, :storeFrontInventoryStatisticsInterface, nil)
    JR.put(this, :storeFrontOrderHistoryStatisticsInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_storeFrontInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_storeFrontInterface)
    this
  end

  def jinit(this, p_storeFrontInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :storeFrontAdvertisementsStatisticsInterface, StoreFrontAdvertisementsStatistics.jnew(p_storeFrontInterface))
        JR.rput(this, :storeFrontUsersStatisticsInterface, StoreFrontUsersStatistics.jnew(p_storeFrontInterface))
        JR.rput(this, :storeFrontInventoryStatisticsInterface, StoreFrontInventoryStatistics.jnew(p_storeFrontInterface))
        JR.rput(this, :storeFrontOrderHistoryStatisticsInterface, StoreFrontOrdersHistoryStatistics.jnew(p_storeFrontInterface))
    end)
  end


  def jm_getAdvertisements(this) do
    _ = this
    JR.get(this, :storeFrontAdvertisementsStatisticsInterface)
  end


  def jm_getUsers(this) do
    _ = this
    JR.get(this, :storeFrontUsersStatisticsInterface)
  end


  def jm_getInventory(this) do
    _ = this
    JR.get(this, :storeFrontInventoryStatisticsInterface)
  end


  def jm_getOrders(this) do
    _ = this
    JR.get(this, :storeFrontOrderHistoryStatisticsInterface)
  end
end


