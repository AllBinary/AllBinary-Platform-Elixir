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
# package workflows.template.data

defmodule BasicStoreWorkFlow do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicWorkFlow
  def jinterfaces(), do: [StoreWorkFlowInterface]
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


  def jnew(p_propertiesHashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_propertiesHashMap, p_pageContext)
    this
  end

  def jinit(this, p_propertiesHashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicWorkFlow.jinit(this, p_propertiesHashMap, p_pageContext)
        BasicStoreWorkFlow.jinitfields(this)
    end)
  end


  def jm_getStoreName(this) do
    _ = this
    JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_get, [JR.get(StoreFrontData.jm_getInstance(), :NAME)])
  end
end


