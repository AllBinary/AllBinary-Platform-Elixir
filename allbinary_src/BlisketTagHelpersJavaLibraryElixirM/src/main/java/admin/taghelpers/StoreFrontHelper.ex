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

defmodule StoreFrontHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TagHelper
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :storeFrontInterface, nil)
    JR.put(this, :currentLocation, nil)
    JR.put(this, :currentHomeLocation, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_hashMap, p_pageContext) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap, p_pageContext)
    this
  end

  def jinit(this, p_hashMap, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      TagHelper.jinit(this)
      jinitfields(this)
        l_storeName = JR.call(p_hashMap, :jm_get, [JR.get(StoreFrontData.jm_getInstance(), :NAME)])
        if (l_storeName != nil) do
            JR.rput(this, :storeFrontInterface, StoreFrontFactory.jm_getInstance(l_storeName))
            JR.rput(this, :currentLocation, JR.call(Replace.jnew(JR.get(CommonSeps.jm_getInstance(), :SPACE), "%20"), :jm_all, [JR.str(JR.call(JR.get(this, :storeFrontInterface), :jm_getCurrentHostName, [])) <> JR.str(JR.call(JR.get(this, :storeFrontInterface), :jm_getCurrentHostNamePath, []))]))
            JR.rput(this, :currentHomeLocation, JR.call(Replace.jnew(JR.get(CommonSeps.jm_getInstance(), :SPACE), "%20"), :jm_all, [JR.str(JR.call(JR.get(this, :storeFrontInterface), :jm_getCurrentHomeHostName, [])) <> JR.str(JR.call(JR.get(this, :storeFrontInterface), :jm_getCurrentHomeHostNamePath, []))]))
        else
            l_stringUtil = StringUtil.jm_getInstance()
            JR.rput(this, :storeFrontInterface, StoreFront.jnew())
            JR.rput(this, :currentLocation, JR.get(l_stringUtil, :EMPTY_STRING))
            JR.rput(this, :currentHomeLocation, JR.get(l_stringUtil, :EMPTY_STRING))
        end
    end)
  end


  def jm_getCurrentLocation(this) do
    _ = this
    JR.get(this, :currentLocation)
  end


  def jm_getCurrentHomeLocation(this) do
    _ = this
    JR.get(this, :currentHomeLocation)
  end
end


