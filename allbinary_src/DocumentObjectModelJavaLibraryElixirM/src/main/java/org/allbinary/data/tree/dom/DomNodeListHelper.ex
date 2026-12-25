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
# package org.allbinary.data.tree.dom

defmodule DomNodeListHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getVector, 1), do: true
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getVector(p_nodeList) do
    JR.method(fn ->
      _ = nil
        l_vector = BasicArrayListD.jnew()
        l_size = JR.call(p_nodeList, :jm_getLength, [])
        (jloop_n67713 = fn jloop_n67713, l_index ->
          if (l_index < l_size) do
            JR.call(l_vector, :jm_add, [DomNodeHelper.jm_getTextNodeValue(JR.call(p_nodeList, :jm_item, [l_index]))])
            jloop_n67713.(jloop_n67713, JR.int32(l_index + 1))
          end
        end
        jloop_n67713.(jloop_n67713, 0))
        throw({:jreturn, l_vector})
    end)
  end
end


