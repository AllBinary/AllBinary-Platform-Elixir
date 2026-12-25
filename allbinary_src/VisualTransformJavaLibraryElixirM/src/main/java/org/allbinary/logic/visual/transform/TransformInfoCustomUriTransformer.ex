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
# package org.allbinary.logic.visual.transform

defmodule TransformInfoCustomUriTransformer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicTransformer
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


  def jnew(p_abeClientInformation, p_transformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_transformInfoInterface)
    this
  end

  def jinit(this, p_abeClientInformation, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicTransformer.jinit(this, p_abeClientInformation, p_transformInfoInterface)
        TransformInfoCustomUriTransformer.jinitfields(this)
        l_transformInfoObjectConfigInterface = JR.call(TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance(), :jm_getInstance, [p_abeClientInformation, p_transformInfoInterface])
        JR.call(this, :jm_setURIResolver, [CustomUriResolver.jnew(JR.call(l_transformInfoObjectConfigInterface, :jm_getImportUriPath, []), JR.call(this, :jm_getURIResolver, []))])
    end)
  end
end


