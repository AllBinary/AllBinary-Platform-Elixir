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
# package org.allbinary.data.tree.category

defmodule CategoryPrivateTree do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_save), do: CategoryInterface
  def jparam_type(:jm_delete), do: CategoryInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :categoryFactoryInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_categoryFactoryInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_categoryFactoryInterface)
    this
  end

  def jinit(this, p_categoryFactoryInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :CATEGORY)]) do
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(l_commonStrings, :START), this, "CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)"])
        end
        JR.rput(this, :categoryFactoryInterface, p_categoryFactoryInterface)
    end)
  end


  def jm_save(this, p_categoryInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Saving Category File: " <> JR.str(JR.call(p_categoryInterface, :jm_getFilePath, [])), this, "save()"])
        end
        l_document = JR.call(CategoryComponent.jnew(p_categoryInterface), :jm_toXmlDoc, [])
        l_cryptFileWriter = CryptFileWriter.jnew(JR.get(CategoryData.jm_getInstance(), :UNCRYPTED_EXTENSION), JR.get(CategoryData.jm_getInstance(), :ENCRYPTED_EXTENSION))
        JR.call(l_cryptFileWriter, :jm_write, [JR.call(p_categoryInterface, :jm_getFilePath, []), l_document])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["end", this, "save()"])
        end
    end)
  end


  def jm_delete(this, p_categoryInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(p_categoryInterface, :jm_isLeaf, []) do
            l_categoryFile = AbFile.jm_createAbFileFromAbPath(JR.call(p_categoryInterface, :jm_getFilePath, []))
            if JR.call(l_categoryFile, :jm_delete, []) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Removed: " <> JR.str(JR.call(p_categoryInterface, :jm_getFilePath, [])), this, "delete(CategoryInterface)"])
                end
            end
        else
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLLOGGING)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Not a leaf unable to remove", this, "delete(CategoryInterface)"])
            end
        end
    end)
  end
end


