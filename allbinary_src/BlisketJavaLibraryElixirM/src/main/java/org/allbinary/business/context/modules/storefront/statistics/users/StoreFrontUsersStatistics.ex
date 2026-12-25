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
# package org.allbinary.business.context.modules.storefront.statistics.users

defmodule StoreFrontUsersStatistics do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [StoreFrontUsersStatisticsInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getNewTotal), do: UserRole
  def jparam_type(:jm_getNumberOfUsersByRole), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :totalNumberOfUsers, nil)
    JR.put(this, :totalUsersByRoleHashMap, nil)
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
        JR.rput(this, :totalUsersByRoleHashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
        l_userEntityInterface = UserEntityFactory.jm_getInstance()
        l_userVector = JR.call(l_userEntityInterface, :jm_getCustomers, [])
        JR.rput(this, :totalNumberOfUsers, JR.call(l_userVector, :jm_size, []))
        l_size = JR.call(l_userVector, :jm_size, [])
        (jloop_n70198 = fn jloop_n70198, l_index ->
          if (l_index < l_size) do
            l_userInterface = JR.call(l_userVector, :jm_get, [l_index])
            l_nextUserRole = JR.call(l_userInterface, :jm_getRole, [])
            l_currentNumberOfUsersForRole = __MODULE__.jm_getNewTotal(this, l_nextUserRole)
            JR.call(JR.get(this, :totalUsersByRoleHashMap), :jm_put, [l_nextUserRole, l_currentNumberOfUsersForRole])
            jloop_n70198.(jloop_n70198, JR.int32(l_index + 1))
          end
        end
        jloop_n70198.(jloop_n70198, 0))
    end)
  end


  def jm_getNewTotal(this, p_userRole) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :numberOfUsersForRoleLong, JR.call(JR.get(this, :totalUsersByRoleHashMap), :jm_get, [p_userRole]))
        if (JR.lget(f, :numberOfUsersForRoleLong) == nil) do
            JR.lset(f, :numberOfUsersForRoleLong, 0)
        end
        throw({:jreturn, JR.int64(JR.call(JR.lget(f, :numberOfUsersForRoleLong), :jm_longValue, []) + 1)})
    end)
  end


  def jm_getNumberOfUsers(this) do
    _ = this
    JR.get(this, :totalNumberOfUsers)
  end


  def jm_getNumberOfUsersByRole(this, p_role) when (is_binary(p_role) or is_nil(p_role)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_totalForRole = JR.call(JR.get(this, :totalUsersByRoleHashMap), :jm_get, [p_role])
        throw({:jreturn, l_totalForRole})
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [JR.get(StoreFrontUsersStatisticsData.jm_getInstance(), :NUMBEROFUSERS), JR.call(JR.call(this, :jm_getNumberOfUsers, []), :jm_toString, [])])
        l_setOfUserRoles = JR.call(JR.get(this, :totalUsersByRoleHashMap), :jm_keySet, [])
        JR.lset(f, :nextUserRole, nil)
        l_userRoleArray = JR.call(l_setOfUserRoles, :jm_toArray, [])
        l_size = JR.alength(l_userRoleArray)
        (jloop_n71218 = fn jloop_n71218, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :nextUserRole, JR.aget(l_userRoleArray, l_index))
            l_totalForRole = JR.call(JR.get(this, :totalUsersByRoleHashMap), :jm_get, [JR.lget(f, :nextUserRole)])
            JR.call(l_hashMap, :jm_put, [JR.call(JR.lget(f, :nextUserRole), :jm_toString, []), JR.call(l_totalForRole, :jm_toString, [])])
            jloop_n71218.(jloop_n71218, JR.int32(l_index + 1))
          end
        end
        jloop_n71218.(jloop_n71218, 0))
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toVector(this) do
    _ = this
    nil
  end


  def jm_getKey(this) do
    _ = this
    nil
  end
end


