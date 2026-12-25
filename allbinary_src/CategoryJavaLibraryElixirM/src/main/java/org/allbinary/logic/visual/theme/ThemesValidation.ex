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
# package org.allbinary.logic.visual.theme

defmodule ThemesValidation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Validation
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :themeVector, nil)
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
      Validation.jinit(this)
      jinitfields(this)
        JR.rput(this, :themeVector, BasicArrayListD.jnew())
    end)
  end


  def jnew(p_node) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_node)
    this
  end

  def jinit(this, p_node) do
    cond do
      JR.instance_of(p_node, Node) -> jctor_N69876(this, p_node)
      true -> jctor_N69925(this, p_node)
    end
  end
  def jctors_1(), do: [{:jctor_N69876, [Node]}, {:jctor_N69925, [J.HashMap]}]


  def jctor_N69876(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Validation.jinit(this)
      jinitfields(this)
        nil
    end)
  end

  def jctor_N69925(this, p_hashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Validation.jinit(this)
      jinitfields(this)
        nil
    end)
  end



  def jm_isValid(this) do
    _ = this
    true
  end


  def jm_validationInfo(this) do
    _ = this
    nil
  end


  def jm_toValidationInfoDoc(this) do
    _ = this
    nil
  end


  def jm_toValidationInfoNode(this, p_document) do
    _ = this
    nil
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.call(p_document, :jm_createElement, [JR.get(ThemesData.jm_getInstance(), :NAME)])
        l_size = JR.call(JR.get(this, :themeVector), :jm_size, [])
        (jloop_n70275 = fn jloop_n70275, l_i ->
          if (l_i < l_size) do
            l_themeDomNodeInterface = JR.call(JR.get(this, :themeVector), :jm_get, [l_i])
            JR.call(l_node, :jm_appendChild, [JR.call(l_themeDomNodeInterface, :jm_toXmlNode, [p_document])])
            jloop_n70275.(jloop_n70275, JR.int32(l_i + 1))
          end
        end
        jloop_n70275.(jloop_n70275, 0))
        throw({:jreturn, l_node})
    end)
  end
end


