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

defmodule UserRole do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [J.Serializable]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :basicUserRole, nil)
    JR.put(this, :userFactoryInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_aBasicUserRole, p_aUserFactoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_aBasicUserRole, p_aUserFactoryInterface)
    this
  end

  def jinit(this, p_aBasicUserRole, p_aUserFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :basicUserRole, p_aBasicUserRole)
        JR.rput(this, :userFactoryInterface, p_aUserFactoryInterface)
    end)
  end


  def jm_toString(this) do
    _ = this
    JR.call(JR.get(this, :basicUserRole), :jm_toString, [])
  end


  def jm_getBasicUserRole(this) do
    _ = this
    JR.get(this, :basicUserRole)
  end


  def jm_getUserFactory(this) do
    _ = this
    JR.get(this, :userFactoryInterface)
  end


  def jm_getSessionTimeout(this) do
    _ = this
    JR.call(JR.get(this, :basicUserRole), :jm_getSessionTimeout, [])
  end


  def jm_getSessionInactivityTimeout(this) do
    _ = this
    JR.call(JR.get(this, :basicUserRole), :jm_getSessionInactivityTimeout, [])
  end
end


