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
# package admin.taghelpers

defmodule AdminConfigurationRequestHelperFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [TagHelperFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_CLASSNAME(), do: "admin.taghelpers.AdminConfigurationRequestHelper"
  def jstatic_set_CLASSNAME(value), do: JR.static_put(__MODULE__, :CLASSNAME, value)
def jstatic_FACTORYNAME(), do: "AdminConfigurationRequestHelperFactory"
  def jstatic_set_FACTORYNAME(value), do: JR.static_put(__MODULE__, :FACTORYNAME, value)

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


  def jm_getInstance(this, p_hashMap, p_pageContext) do
    _ = this
    HelperFactory.jm_getInstance(AdminConfigurationRequestHelperFactory.jstatic_FACTORYNAME(), AdminConfigurationRequestHelperFactory.jstatic_CLASSNAME(), p_hashMap, p_pageContext)
  end
end


