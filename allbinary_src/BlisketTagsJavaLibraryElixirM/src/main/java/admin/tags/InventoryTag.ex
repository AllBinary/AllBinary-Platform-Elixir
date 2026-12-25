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
# package admin.tags

defmodule InventoryTag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TableTag
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setStoreName), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :storeName, nil)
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
        TableTag.jinit(this)
        InventoryTag.jinitfields(this)
        JR.call(this, :jm_setTagHelperFactory, [InventoryHelperFactory.jnew()])
        JR.call(this, :jm_setTagRequestHelperFactory, [InventoryRequestHelperFactory.jnew()])
    end)
  end


  def jm_setStoreName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :storeName, p_value)
    end)
  end

  def jm_setStoreName(this, a1), do: JR.scall(TableTag, :jm_setStoreName, [this, a1])


  def jm_doStartTag(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(this, :jm_isEnabled, []) do
                if (JR.call(this, :jm_getCommand, []) != nil) do
                    if ((((JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [GLOBALS2.jstatic_BACKUP()]) != 0) && (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [GLOBALS2.jstatic_RESTORE()]) != 0)) && (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :CREATE)]) != 0)) && (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [JR.get(JR.get(this, :commonStrings), :DROP)]) != 0)) do
                        l_parentTag = JR.call(this, :jm_getParent, [])
                        JR.call(ParentInventoryTagHelper.jm_getInstance(), :jm_isValid, [this, l_parentTag])
                        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [AbTagData.jstatic_PARENT(), l_parentTag])
                        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [JR.get(StoreFrontData.jm_getInstance(), :NAME), JR.get(this, :storeName)])
                    end
                    throw({:jreturn, JR.scall(TableTag, :jm_doStartTag, [this])})
                end
            end
            throw({:jreturn, TableTag.jstatic_SKIP_BODY()})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, TableTag.jstatic_SKIP_BODY()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


