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
# package org.allbinary.business.user.role

defmodule BasicUserRole do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [J.Serializable]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_equals), do: BasicUserRole
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :m_int_RoleId, 0)
    JR.put(this, :role, nil)
    JR.put(this, :displayValue, nil)
    JR.put(this, :sessionTimeout, 0)
    JR.put(this, :sessionInactivityTimeout, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_aRole, p_a_int_RoleId, p_aSessionTimeout, p_aSessionInactivityTimeout) when (is_binary(p_aRole) or is_nil(p_aRole)) and is_integer(p_a_int_RoleId) and is_integer(p_aSessionTimeout) and is_integer(p_aSessionInactivityTimeout) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_aRole, p_a_int_RoleId, p_aSessionTimeout, p_aSessionInactivityTimeout)
    this
  end

  def jinit(this, p_aRole, p_a_int_RoleId, p_aSessionTimeout, p_aSessionInactivityTimeout) when (is_binary(p_aRole) or is_nil(p_aRole)) and is_integer(p_a_int_RoleId) and is_integer(p_aSessionTimeout) and is_integer(p_aSessionInactivityTimeout) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicUserRole.jinit(this, p_aRole, p_aRole, p_a_int_RoleId, p_aSessionTimeout, p_aSessionInactivityTimeout)
    end)
  end


  def jnew(p_aRole, p_aDisplayValue, p_a_int_RoleId, p_aSessionTimeout, p_aSessionInactivityTimeout) when (is_binary(p_aRole) or is_nil(p_aRole)) and (is_binary(p_aDisplayValue) or is_nil(p_aDisplayValue)) and is_integer(p_a_int_RoleId) and is_integer(p_aSessionTimeout) and is_integer(p_aSessionInactivityTimeout) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_aRole, p_aDisplayValue, p_a_int_RoleId, p_aSessionTimeout, p_aSessionInactivityTimeout)
    this
  end

  def jinit(this, p_aRole, p_aDisplayValue, p_a_int_RoleId, p_aSessionTimeout, p_aSessionInactivityTimeout) when (is_binary(p_aRole) or is_nil(p_aRole)) and (is_binary(p_aDisplayValue) or is_nil(p_aDisplayValue)) and is_integer(p_a_int_RoleId) and is_integer(p_aSessionTimeout) and is_integer(p_aSessionInactivityTimeout) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :m_int_RoleId, p_a_int_RoleId)
        JR.rput(this, :role, p_aRole)
        JR.rput(this, :displayValue, p_aDisplayValue)
        JR.put(this, :sessionTimeout, p_aSessionTimeout)
        JR.put(this, :sessionInactivityTimeout, p_aSessionInactivityTimeout)
        JR.call(JR.get(BasicUserRoles.jm_getInstance(), :roleVector), :jm_add, [this])
    end)
  end


  def jm_getRoleId(this) do
    _ = this
    JR.get(this, :m_int_RoleId)
  end


  def jm_getRole(this) do
    _ = this
    JR.get(this, :role)
  end


  def jm_getSessionTimeout(this) do
    _ = this
    JR.get(this, :sessionTimeout)
  end


  def jm_getSessionInactivityTimeout(this) do
    _ = this
    JR.get(this, :sessionInactivityTimeout)
  end


  def jm_equals(this, p_basicUserRole) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (__MODULE__.jm_getRoleId(this) == JR.call(p_basicUserRole, :jm_getRoleId, [])) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_toString(this) do
    _ = this
    JR.call(this, :jm_getRole, [])
  end
end


