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

defmodule StoreRoleFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(StoreRoleFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :roles, nil)
    JR.put(this, :subscriberRoles, nil)
    JR.put(this, :wholesaleRoles, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :roles, BasicArrayListD.jnew())
        JR.rput(this, :subscriberRoles, BasicArrayListD.jnew())
        JR.rput(this, :wholesaleRoles, BasicArrayListD.jnew())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    StoreRoleFactory.jstatic_instance()
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_basicUserRoleFactory = BasicUserRoleFactory.jm_getInstance()
        JR.call(JR.get(this, :roles), :jm_add, [JR.get(l_basicUserRoleFactory, :CUSTOMER)])
        JR.call(JR.get(this, :roles), :jm_add, [JR.get(l_basicUserRoleFactory, :SUBSCRIBERCUSTOMER)])
        JR.call(JR.get(this, :roles), :jm_add, [JR.get(l_basicUserRoleFactory, :WHOLESALECUSTOMER)])
        JR.call(JR.get(this, :subscriberRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :SUBSCRIBERCUSTOMER)])
        JR.call(JR.get(this, :wholesaleRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :WHOLESALECUSTOMER)])
    end)
  end


  def jm_getRoles(this) do
    _ = this
    JR.get(this, :roles)
  end


  def jm_getSubscriberRoles(this) do
    _ = this
    JR.get(this, :subscriberRoles)
  end


  def jm_getWholesaleRoles(this) do
    _ = this
    JR.get(this, :wholesaleRoles)
  end
end


