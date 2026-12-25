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
# package org.allbinary.logic.visual.dhtml.style.css.property

defmodule CssPropertiesValidationFactory do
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


  def jm_getInstance(p_nodeList) do
    cond do
      JR.instance_of(p_nodeList, NodeList) -> jm_getInstance__LNodeList_2(p_nodeList)
      true -> jm_getInstance__LHashMap_2(p_nodeList)
    end
  end

  # Java overload getInstance(HashMap hashMap) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_getInstance__LNodeList_2(p_nodeList) do
    JR.method(fn ->
      _ = nil
        l_propertiesVector = BasicArrayListD.jnew()
        (jloop_n69521 = fn jloop_n69521, l_index ->
          if (l_index < JR.call(p_nodeList, :jm_getLength, [])) do
            l_node = JR.call(p_nodeList, :jm_item, [l_index])
            if (JR.call(JR.call(l_node, :jm_getNodeName, []), :jm_compareTo, [JR.get(CssPropertyData.jm_getInstance(), :NAME)]) == 0) do
                l_cssPropertyValidationInterface = CssPropertyValidationFactory.jm_getInstance(l_node)
                JR.call(l_propertiesVector, :jm_add, [l_cssPropertyValidationInterface])
            end
            jloop_n69521.(jloop_n69521, JR.int32(l_index + 1))
          end
        end
        jloop_n69521.(jloop_n69521, 0))
        throw({:jreturn, l_propertiesVector})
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


