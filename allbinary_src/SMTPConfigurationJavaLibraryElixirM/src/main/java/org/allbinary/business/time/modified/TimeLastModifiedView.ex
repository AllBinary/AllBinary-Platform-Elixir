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
# package org.allbinary.business.time.modified

defmodule TimeLastModifiedView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(:jm_setTimeLastModified), do: TimeLastModified
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :timeLastModified, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_timeLastModified) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_timeLastModified)
    this
  end

  def jinit(this, p_timeLastModified) do
    cond do
      JR.instance_of(p_timeLastModified, TimeLastModified) -> jctor_N68436(this, p_timeLastModified)
      true -> jctor_N68504(this, p_timeLastModified)
    end
  end
  def jctors_1(), do: [{:jctor_N68436, [TimeLastModified]}, {:jctor_N68504, [Node]}]


  def jctor_N68436(this, p_timeLastModified) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setTimeLastModified, [p_timeLastModified])
    end)
  end

  def jctor_N68504(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setTimeLastModified, [TimeLastModified.jnew(DomNodeHelper.jm_getTextNodeValue(p_node))])
    end)
  end



  def jm_toXmlNode(this, p_document) do
    _ = this
    ModDomHelper.jm_createTextNode(p_document, JR.get(EntryData.jm_getInstance(), :TIMECREATED), JR.call(JR.call(this, :jm_getTimeLastModified, []), :jm_toString, []))
  end


  def jm_getTimeLastModified(this) do
    _ = this
    JR.get(this, :timeLastModified)
  end


  def jm_setTimeLastModified(this, p_timeLastModified) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :timeLastModified, p_timeLastModified)
    end)
  end
end


