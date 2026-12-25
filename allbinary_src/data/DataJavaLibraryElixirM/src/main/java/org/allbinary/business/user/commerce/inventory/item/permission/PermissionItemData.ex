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
# package org.allbinary.business.user.commerce.inventory.item.permission

defmodule PermissionItemData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_WHO(), do: "PERMISSIONSITEM_WHO"
  def jstatic_set_WHO(value), do: JR.static_put(__MODULE__, :WHO, value)
def jstatic_WHAT(), do: "PERMISSIONSITEM_WHAT"
  def jstatic_set_WHAT(value), do: JR.static_put(__MODULE__, :WHAT, value)
def jstatic_TYPE(), do: "PERMISSIONSITEM_TYPE"
  def jstatic_set_TYPE(value), do: JR.static_put(__MODULE__, :TYPE, value)
def jstatic_START_TIME(), do: "PERMISSIONSITEM_START_TIME"
  def jstatic_set_START_TIME(value), do: JR.static_put(__MODULE__, :START_TIME, value)
def jstatic_END_TIME(), do: "PERMISSIONSITEM_END_TIME"
  def jstatic_set_END_TIME(value), do: JR.static_put(__MODULE__, :END_TIME, value)
def jstatic_REMOTE_ADDR(), do: "PERMISSIONSITEM_REMOTE_ADDR"
  def jstatic_set_REMOTE_ADDR(value), do: JR.static_put(__MODULE__, :REMOTE_ADDR, value)

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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
end


