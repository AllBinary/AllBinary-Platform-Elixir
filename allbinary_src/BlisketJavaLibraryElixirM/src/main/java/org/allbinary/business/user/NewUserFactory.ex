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

defmodule NewUserFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_getInstance, 1), do: true
  def jstatic_method?(:jm_getInstance, 2), do: true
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


  def jm_getInstance() do
    User.jnew()
  end


  def jm_getInstance(p_transformInfoInterface) do
    JR.method(fn ->
      _ = nil
        l_httpTransformInfoInterface = p_transformInfoInterface
        l_httpServletRequest = JR.call(JR.call(l_httpTransformInfoInterface, :jm_getPageContext, []), :jm_getRequest, [])
        l_hashMap = JR.call(RequestParams.jnew(l_httpServletRequest), :jm_toHashMap, [])
        l_role = JR.call(JR.call(l_httpTransformInfoInterface, :jm_getPropertiesHashMap, []), :jm_get, [JR.call(UserRoleData.jstatic_NAME(), :jm_toString, [])])
        JR.call(l_hashMap, :jm_put, [JR.call(UserRoleData.jstatic_NAME(), :jm_toString, []), l_role])
        throw({:jreturn, CreateUserFactory.jm_getInstance(l_hashMap)})
    end)
  end


  def jm_getInstance(p_httpServletRequest, p_propertiesHashMap) do
    JR.method(fn ->
      _ = nil
        if (p_propertiesHashMap != nil) do
            l_requestHashMap = JR.call(RequestParams.jnew(p_httpServletRequest), :jm_toHashMap, [])
            l_roleString = JR.call(p_propertiesHashMap, :jm_get, [JR.call(UserRoleData.jstatic_NAME(), :jm_toString, [])])
            JR.call(l_requestHashMap, :jm_put, [JR.call(UserRoleData.jstatic_NAME(), :jm_toString, []), l_roleString])
            throw({:jreturn, CreateUserFactory.jm_getInstance(l_requestHashMap)})
        else
            throw({:jexception, JR.exception("Exception", "Null HashMap")})
        end
    end)
  end
end


