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
# package org.allbinary.data.tables.user

defmodule UserEntityInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [BasicDataTableInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getStoreManagers), do: StoreFrontInterface
  def jparam_type(:jm_getUsersWithRole), do: UserRole
  def jparam_type(:jm_getUsers), do: StoreFrontInterface
  def jparam_type(:jm_getUser), do: String
  def jparam_type(:jm_insert), do: BasicArrayList
  def jparam_type(_), do: nil



  def jm_getAdministrators(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getAdministrators")})
    end)
  end


  def jm_getStoreManagers(this, p_storeFrontInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getStoreManagers")})
    end)
  end


  def jm_getCustomers(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getCustomers")})
    end)
  end


  def jm_getUsersWithRole(this, p_userRole) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getUsersWithRole")})
    end)
  end


  def jm_getUsers(this, p_storeFrontInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getUsers")})
    end)
  end


  def jm_getUser(this, p_userName) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getUser")})
    end)
  end


  def jm_login(this, p_userName, p_password) when (is_binary(p_userName) or is_nil(p_userName)) and (is_binary(p_password) or is_nil(p_password)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "login")})
    end)
  end


  def jm_deleteWhere(this, p_key, p_value) when (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "deleteWhere")})
    end)
  end


  def jm_insert(this, p_values) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "insert")})
    end)
  end


  def jm_update(this, p_userName, p_updatedValues) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "update")})
    end)
  end
end


