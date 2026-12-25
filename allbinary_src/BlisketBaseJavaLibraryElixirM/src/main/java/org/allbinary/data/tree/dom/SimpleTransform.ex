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

defmodule SimpleTransform do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :xsltFilePath, nil)
    JR.put(this, :dataFilePath, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_xsltFilePath, p_dataFilePath) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_xsltFilePath, p_dataFilePath)
    this
  end

  def jinit(this, p_xsltFilePath, p_dataFilePath) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :xsltFilePath, p_xsltFilePath)
        JR.rput(this, :dataFilePath, p_dataFilePath)
    end)
  end


  def jm_transform(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_inputStream = AbFileLocalInputStream.jnew(AbFile.jm_createAbFileFromAbPath(JR.get(this, :xsltFilePath)))
        l_document = DomDocumentHelper.jm_create(AbFileLocalInputStream.jnew(AbFile.jm_createAbFileFromAbPath(JR.get(this, :dataFilePath))))
        l_result = JR.call(XslHelper.jm_getInstance(), :jm_translate, [StreamSource.jnew(l_inputStream), StreamSource.jnew(StringBufferInputStream.jnew(XmlDocumentHelper.jm_toString(l_document)))])
        throw({:jreturn, l_result})
    end)
  end
end


