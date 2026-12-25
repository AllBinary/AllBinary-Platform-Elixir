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
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail

defmodule EditCssStyleValidation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CssStyleValidation
  def jinterfaces(), do: [ValidationInterface, DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(:jm_toXmlNode), do: Document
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
      CssStyleValidation.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jnew(p_document) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_document)
    this
  end

  def jinit(this, p_document) do
    cond do
      JR.instance_of(p_document, Document) -> jctor_N69218(this, p_document)
      true -> jctor_N69287(this, p_document)
    end
  end
  def jctors_1(), do: [{:jctor_N69218, [Document]}, {:jctor_N69287, [J.HashMap]}]


  def jctor_N69218(this, p_document) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CssStyleValidation.jinit(this, p_document)
        EditCssStyleValidation.jinitfields(this)
    end)
  end

  def jctor_N69287(this, p_hashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CssStyleValidation.jinit(this, p_hashMap)
        EditCssStyleValidation.jinitfields(this)
    end)
  end



  def jm_isValid(this) do
    _ = this
    JR.scall(CssStyleValidation, :jm_isValid, [this])
  end


  def jm_validationInfo(this) do
    _ = this
    JR.scall(CssStyleValidation, :jm_validationInfo, [this])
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
        l_node = JR.call(p_document, :jm_createElement, [JR.get(StylesData.jm_getInstance(), :NAME)])
        l_styleNode = JR.call(p_document, :jm_createElement, [JR.get(StyleData.jm_getInstance(), :NAME)])
        JR.call(l_node, :jm_appendChild, [l_styleNode])
        JR.call(l_styleNode, :jm_appendChild, [JR.call(ColorsView.jnew(), :jm_toXmlNode, [p_document])])
        l_size = JR.call(JR.get(this, :cssStyleElementVector), :jm_size, [])
        (jloop_n69815 = fn jloop_n69815, l_i ->
          if (l_i < l_size) do
            l_styleDomNodeInterface = JR.call(JR.get(this, :cssStyleElementVector), :jm_get, [l_i])
            JR.call(l_styleNode, :jm_appendChild, [JR.call(l_styleDomNodeInterface, :jm_toXmlNode, [p_document])])
            jloop_n69815.(jloop_n69815, JR.int32(l_i + 1))
          end
        end
        jloop_n69815.(jloop_n69815, 0))
        throw({:jreturn, l_node})
    end)
  end
end


