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
# package org.allbinary.data.tables.user.address.shipping

defmodule ShippingAddressesEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: StreetAddressesEntity
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :TABLENAME, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :TABLENAME, "shipping")
    nil
  end


  def jnew(p_userName) when (is_binary(p_userName) or is_nil(p_userName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_userName)
    this
  end

  def jinit(this, p_userName) when (is_binary(p_userName) or is_nil(p_userName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        StreetAddressesEntity.jinit(this, p_userName)
        ShippingAddressesEntity.jinitfields(this)
        JR.implicit(this, __MODULE__, :jm_setTableName, [JR.get(this, :TABLENAME)])
    end)
  end
end


