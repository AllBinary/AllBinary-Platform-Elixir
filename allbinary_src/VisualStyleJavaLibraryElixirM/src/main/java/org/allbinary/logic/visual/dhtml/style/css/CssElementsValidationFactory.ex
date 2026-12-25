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
# package org.allbinary.logic.visual.dhtml.style.css

defmodule CssElementsValidationFactory do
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


  def jm_getInstance(p_cssElementStyleNodeList) do
    cond do
      JR.instance_of(p_cssElementStyleNodeList, BasicArrayList) -> jm_getInstance__LBasicArrayList_2(p_cssElementStyleNodeList)
      true -> jm_getInstance__LHashMap_2(p_cssElementStyleNodeList)
    end
  end

  # Java overload getInstance(HashMap hashMap) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_getInstance__LBasicArrayList_2(p_cssElementStyleNodeList) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_styles = BasicArrayListD.jnew()
        l_size = JR.call(p_cssElementStyleNodeList, :jm_size, [])
        JR.lset(f, :cssElementStyleNode, nil)
        JR.lset(f, :cssValidationInterface, nil)
        (jloop_n69564 = fn jloop_n69564, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :cssElementStyleNode, JR.call(p_cssElementStyleNodeList, :jm_get, [l_index]))
            JR.lset(f, :cssValidationInterface, CssElementValidationFactory.jm_getInstance(JR.lget(f, :cssElementStyleNode)))
            JR.call(l_styles, :jm_add, [JR.lget(f, :cssValidationInterface)])
            jloop_n69564.(jloop_n69564, JR.int32(l_index + 1))
          end
        end
        jloop_n69564.(jloop_n69564, 0))
        throw({:jreturn, l_styles})
    end)
  end

  def jm_getInstance__LHashMap_2(p_hashMap) do
    JR.method(fn ->
      _ = nil
        l_styles = BasicArrayListD.jnew()
        throw({:jreturn, l_styles})
    end)
  end

end


