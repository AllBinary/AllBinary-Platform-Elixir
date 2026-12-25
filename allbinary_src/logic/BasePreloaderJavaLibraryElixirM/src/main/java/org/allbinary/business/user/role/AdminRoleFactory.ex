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

defmodule AdminRoleFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AdminRoleFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :adminRoles, nil)
    JR.put(this, :storeAdminRoles, nil)
    JR.put(this, :storeManagementRoles, nil)
    JR.put(this, :productManagementRoles, nil)
    JR.put(this, :reviewManagementRoles, nil)
    JR.put(this, :customerManagementRoles, nil)
    JR.put(this, :workflowManagementRoles, nil)
    JR.put(this, :orderManagementRoles, nil)
    JR.put(this, :adjusterManagementRoles, nil)
    JR.put(this, :shippingManagementRoles, nil)
    JR.put(this, :webManagementRoles, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :adminRoles, BasicArrayListD.jnew())
        JR.rput(this, :storeAdminRoles, BasicArrayListD.jnew())
        JR.rput(this, :storeManagementRoles, BasicArrayListD.jnew())
        JR.rput(this, :productManagementRoles, BasicArrayListD.jnew())
        JR.rput(this, :reviewManagementRoles, BasicArrayListD.jnew())
        JR.rput(this, :customerManagementRoles, BasicArrayListD.jnew())
        JR.rput(this, :workflowManagementRoles, BasicArrayListD.jnew())
        JR.rput(this, :orderManagementRoles, BasicArrayListD.jnew())
        JR.rput(this, :adjusterManagementRoles, BasicArrayListD.jnew())
        JR.rput(this, :shippingManagementRoles, BasicArrayListD.jnew())
        JR.rput(this, :webManagementRoles, BasicArrayListD.jnew())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AdminRoleFactory.jstatic_instance()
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
        JR.call(JR.get(this, :adminRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :ADMINISTRATOR)])
        JR.call(JR.get(this, :storeAdminRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :ADMINISTRATOR)])
        JR.call(JR.get(this, :storeAdminRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :STOREMANAGER)])
        JR.call(JR.get(this, :storeManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :ADMINISTRATOR)])
        JR.call(JR.get(this, :storeManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :STOREMANAGER)])
        JR.call(JR.get(this, :storeManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :CUSTOMERMANAGER)])
        JR.call(JR.get(this, :storeManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :ADJUSTER)])
        JR.call(JR.get(this, :storeManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :PRODUCTMANAGER)])
        JR.call(JR.get(this, :storeManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :REVIEWER)])
        JR.call(JR.get(this, :storeManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :SHIPPING)])
        JR.call(JR.get(this, :productManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :ADMINISTRATOR)])
        JR.call(JR.get(this, :productManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :STOREMANAGER)])
        JR.call(JR.get(this, :productManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :PRODUCTMANAGER)])
        JR.call(JR.get(this, :reviewManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :ADMINISTRATOR)])
        JR.call(JR.get(this, :reviewManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :STOREMANAGER)])
        JR.call(JR.get(this, :reviewManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :REVIEWER)])
        JR.call(JR.get(this, :customerManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :ADMINISTRATOR)])
        JR.call(JR.get(this, :customerManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :STOREMANAGER)])
        JR.call(JR.get(this, :customerManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :CUSTOMERMANAGER)])
        JR.call(JR.get(this, :workflowManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :ADMINISTRATOR)])
        JR.call(JR.get(this, :workflowManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :STOREMANAGER)])
        JR.call(JR.get(this, :workflowManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :WORKFLOWEDITOR)])
        JR.call(JR.get(this, :orderManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :ADMINISTRATOR)])
        JR.call(JR.get(this, :orderManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :STOREMANAGER)])
        JR.call(JR.get(this, :adjusterManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :ADMINISTRATOR)])
        JR.call(JR.get(this, :adjusterManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :STOREMANAGER)])
        JR.call(JR.get(this, :adjusterManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :ADJUSTER)])
        JR.call(JR.get(this, :shippingManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :ADMINISTRATOR)])
        JR.call(JR.get(this, :shippingManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :STOREMANAGER)])
        JR.call(JR.get(this, :shippingManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :SHIPPING)])
        JR.call(JR.get(this, :webManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :ADMINISTRATOR)])
        JR.call(JR.get(this, :webManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :STOREMANAGER)])
        JR.call(JR.get(this, :webManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :WEBMANAGER)])
        JR.call(JR.get(this, :webManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :WORKFLOWEDITOR)])
        JR.call(JR.get(this, :webManagementRoles), :jm_add, [JR.get(l_basicUserRoleFactory, :VIEWEDITOR)])
    end)
  end


  def jm_getProductManagementRoles(this) do
    _ = this
    JR.get(this, :productManagementRoles)
  end


  def jm_getAdminRoles(this) do
    _ = this
    JR.get(this, :adminRoles)
  end


  def jm_getStoreAdminRoles(this) do
    _ = this
    JR.get(this, :storeAdminRoles)
  end


  def jm_getStoreManagementRoles(this) do
    _ = this
    JR.get(this, :storeManagementRoles)
  end


  def jm_getReviewManagementRoles(this) do
    _ = this
    JR.get(this, :reviewManagementRoles)
  end


  def jm_getCustomerManagementRoles(this) do
    _ = this
    JR.get(this, :customerManagementRoles)
  end


  def jm_getWorkflowManagementRoles(this) do
    _ = this
    JR.get(this, :workflowManagementRoles)
  end


  def jm_getWebManagementRoles(this) do
    _ = this
    JR.get(this, :webManagementRoles)
  end


  def jm_getShippingManagementRoles(this) do
    _ = this
    JR.get(this, :shippingManagementRoles)
  end


  def jm_getAdjusterManagementRoles(this) do
    _ = this
    JR.get(this, :adjusterManagementRoles)
  end


  def jm_getOrderManagementRoles(this) do
    _ = this
    JR.get(this, :orderManagementRoles)
  end
end


