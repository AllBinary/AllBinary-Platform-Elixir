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
# package org.allbinary.data.tree.dom.XslHelper

# Caches a single stylesheet and recompiles it when the selected processor changes. 
defmodule TemplatesCache do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_get), do: Callable
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :resolver, nil)
    JR.put(this, :processor, nil)
    JR.put(this, :templates, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_resolver) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_resolver)
    this
  end

  def jinit(this, p_resolver) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :resolver, p_resolver)
    end)
  end


  def jm_get(this, p_stylesheet) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_selected = JR.call(XslHelper.jm_getInstance(), :jm_getProcessor, [])
        if ((JR.get(this, :templates) == nil) || (JR.get(this, :processor) != l_selected)) do
            l_factory = JR.call(l_selected, :jm_newTransformerFactory, [])
            JR.call(l_factory, :jm_setURIResolver, [JR.get(this, :resolver)])
            JR.rput(this, :templates, JR.call(l_factory, :jm_newTemplates, [JR.call(p_stylesheet, :jm_call, [])]))
            JR.rput(this, :processor, l_selected)
        end
        throw({:jreturn, JR.get(this, :templates)})
    end)
  end
end


