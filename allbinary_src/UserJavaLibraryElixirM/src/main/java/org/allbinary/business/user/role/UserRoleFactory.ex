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

defmodule UserRoleFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(UserRoleFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :basicUserRoleFactory, nil)
    JR.put(this, :INSTALLER, nil)
    JR.put(this, :ADMINISTRATOR, nil)
    JR.put(this, :CUSTOMER, nil)
    JR.put(this, :SUBSCRIBERCUSTOMER, nil)
    JR.put(this, :WHOLESALECUSTOMER, nil)
    JR.put(this, :STOREMANAGER, nil)
    JR.put(this, :PRODUCTMANAGER, nil)
    JR.put(this, :CUSTOMERMANAGER, nil)
    JR.put(this, :PAYMENTMANAGER, nil)
    JR.put(this, :ORDERMANAGER, nil)
    JR.put(this, :WEBMANAGER, nil)
    JR.put(this, :REVIEWER, nil)
    JR.put(this, :SHIPPING, nil)
    JR.put(this, :ADJUSTER, nil)
    JR.put(this, :WORKFLOWEDITOR, nil)
    JR.put(this, :WIZARD, nil)
    JR.put(this, :VIEWEDITOR, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :basicUserRoleFactory, BasicUserRoleFactory.jm_getInstance())
        JR.rput(this, :INSTALLER, UserRoleB.jnew(JR.get(JR.get(this, :basicUserRoleFactory), :INSTALLER), nil))
        JR.rput(this, :ADMINISTRATOR, UserRoleB.jnew(JR.get(JR.get(this, :basicUserRoleFactory), :ADMINISTRATOR), AdminUserFactory.jnew()))
        JR.rput(this, :CUSTOMER, UserRoleB.jnew(JR.get(JR.get(this, :basicUserRoleFactory), :CUSTOMER), UserFactory.jnew()))
        JR.rput(this, :SUBSCRIBERCUSTOMER, UserRoleB.jnew(JR.get(JR.get(this, :basicUserRoleFactory), :SUBSCRIBERCUSTOMER), SubscriberUserFactory.jnew()))
        JR.rput(this, :WHOLESALECUSTOMER, UserRoleB.jnew(JR.get(JR.get(this, :basicUserRoleFactory), :WHOLESALECUSTOMER), WholesaleUserFactory.jnew()))
        JR.rput(this, :STOREMANAGER, UserRoleB.jnew(JR.get(JR.get(this, :basicUserRoleFactory), :STOREMANAGER), StoreAdminUserFactory.jnew()))
        JR.rput(this, :PRODUCTMANAGER, UserRoleB.jnew(JR.get(JR.get(this, :basicUserRoleFactory), :PRODUCTMANAGER), ProductStoreAdminUserFactory.jnew()))
        JR.rput(this, :CUSTOMERMANAGER, UserRoleB.jnew(JR.get(JR.get(this, :basicUserRoleFactory), :CUSTOMERMANAGER), CustomerStoreAdminUserFactory.jnew()))
        JR.rput(this, :PAYMENTMANAGER, UserRoleB.jnew(JR.get(JR.get(this, :basicUserRoleFactory), :PAYMENTMANAGER), PaymentStoreAdminUserFactory.jnew()))
        JR.rput(this, :ORDERMANAGER, UserRoleB.jnew(JR.get(JR.get(this, :basicUserRoleFactory), :ORDERMANAGER), OrderStoreAdminUserFactory.jnew()))
        JR.rput(this, :WEBMANAGER, UserRoleB.jnew(JR.get(JR.get(this, :basicUserRoleFactory), :WEBMANAGER), WebStoreAdminUserFactory.jnew()))
        JR.rput(this, :REVIEWER, UserRoleB.jnew(JR.get(JR.get(this, :basicUserRoleFactory), :REVIEWER), ReviewOrderStoreAdminUserFactory.jnew()))
        JR.rput(this, :SHIPPING, UserRoleB.jnew(JR.get(JR.get(this, :basicUserRoleFactory), :SHIPPING), ShipOrderStoreAdminUserFactory.jnew()))
        JR.rput(this, :ADJUSTER, UserRoleB.jnew(JR.get(JR.get(this, :basicUserRoleFactory), :ADJUSTER), AdjustOrderStoreAdminUserFactory.jnew()))
        JR.rput(this, :WORKFLOWEDITOR, UserRoleB.jnew(JR.get(JR.get(this, :basicUserRoleFactory), :WORKFLOWEDITOR), WorkflowEditorWebStoreAdminUserFactory.jnew()))
        JR.rput(this, :WIZARD, UserRoleB.jnew(JR.get(JR.get(this, :basicUserRoleFactory), :WIZARD), WizardWebStoreAdminUserFactory.jnew()))
        JR.rput(this, :VIEWEDITOR, UserRoleB.jnew(JR.get(JR.get(this, :basicUserRoleFactory), :VIEWEDITOR), ViewEditorWebStoreAdminUserFactory.jnew()))
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    UserRoleFactory.jstatic_instance()
  end
end


