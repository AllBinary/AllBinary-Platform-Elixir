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
# package org.allbinary.business.installer

#Warning you must have sql root access
defmodule DynamicInitDb do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: InitDb
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jnew(p_abeClientInformation) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation)
    this
  end

  def jinit(this, p_abeClientInformation) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      InitDb.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setHelper, [InitDbHelperFactory.jm_getInstance(p_abeClientInformation)])
    end)
  end


  def jnew(p_abeClientInformation, p_databaseConnectionInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_databaseConnectionInfoInterface)
    this
  end

  def jinit(this, p_abeClientInformation, p_databaseConnectionInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      InitDb.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setHelper, [InitDbHelperFactory.jm_getInstance(p_abeClientInformation, p_databaseConnectionInfoInterface)])
    end)
  end
end


