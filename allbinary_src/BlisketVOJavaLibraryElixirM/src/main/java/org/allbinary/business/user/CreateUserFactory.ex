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
# package org.allbinary.business.user

defmodule CreateUserFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 1), do: true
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
        nil
    end)
  end


  def jm_getInstance(p_hashMap) do
    JR.method(fn ->
      _ = nil
        if (p_hashMap != nil) do
            l_roleString = JR.call(p_hashMap, :jm_get, [JR.call(UserRoleData.jstatic_NAME(), :jm_toString, [])])
            if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_roleString]) do
                l_role = UserRoleB.jm_getRole(l_roleString)
                throw({:jreturn, JR.call(JR.call(l_role, :jm_getUserFactory, []), :jm_getInstance, [p_hashMap])})
            else
                throw({:jexception, JR.exception("Exception", "No Role Specified")})
            end
        else
            throw({:jexception, JR.exception("Exception", "Null HashMap")})
        end
    end)
  end
end


