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
# package org.allbinary.business.context.modules.storefronts

defmodule BasicStoreFrontsEntity do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: InitSql
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getStoreFrontInterface), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :tableName, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :tableName, "storefronts")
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
        InitSql.jinit(this, UserDbInitInfo.jnew())
        BasicStoreFrontsEntity.jinitfields(this)
        JR.call(this, :jm_setTable, [JR.get(this, :tableName)])
    end)
  end


  def jm_getStoreFrontInterface(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_keysAndValues = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_keysAndValues, :jm_put, [JR.get(StoreFrontData.jm_getInstance(), :NAME), p_name])
        l_storeHashMap = JR.scall(InitSql, :jm_getRow, [this, l_keysAndValues])
        if (l_storeHashMap == nil) do
            throw({:jexception, JR.exception("Exception", "No Such Store: " <> JR.str(p_name))})
        end
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :FACTORYERROR)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["StoreFront: " <> JR.str(JR.call(l_storeHashMap, :jm_toString, [])), this, "getStore()"])
        end
        throw({:jreturn, BasicStoreFront.jnew(l_storeHashMap)})
    end)
  end

  def jm_getStoreFrontInterface(this, a1), do: JR.scall(InitSql, :jm_getStoreFrontInterface, [this, a1])
end


