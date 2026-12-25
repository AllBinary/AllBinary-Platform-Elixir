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
# package org.allbinary.business.user.commerce.inventory.item

defmodule ItemFactoryUnused do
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
    cond do
      JR.instance_of(p_hashMap, J.HashMap) -> jm_getInstance__LHashMap_2(p_hashMap)
      true -> jm_getInstance__LHttpServletRequest_2(p_hashMap)
    end
  end

  # Java overload getInstance(HttpServletRequest request) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_getInstance__LHashMap_2(p_hashMap) do
    Item.jnew(p_hashMap)
  end

  def jm_getInstance__LHttpServletRequest_2(p_request) do
    Item.jnew(JR.call(RequestParams.jnew(p_request), :jm_toHashMap, []))
  end

end


