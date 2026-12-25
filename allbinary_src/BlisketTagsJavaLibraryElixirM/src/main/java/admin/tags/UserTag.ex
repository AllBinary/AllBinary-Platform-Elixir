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

defmodule UserTag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TableTag
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setRole), do: String
  def jparam_type(:jm_setEnable), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :role, nil)
    JR.put(this, :enable, nil)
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
      jinitfields(this)
        JR.call(this, :jm_setTagHelperFactory, [UserHelperFactory.jnew()])
        JR.call(this, :jm_setTagRequestHelperFactory, [UserHelperFactory.jnew()])
    end)
  end


  def jm_setRole(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :role, p_value)
        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [UserRoleData.jstatic_NAME(), JR.get(this, :role)])
    end)
  end

  def jm_setRole(this, a1), do: JR.scall(TableTag, :jm_setRole, [this, a1])


  def jm_setEnable(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :enable, p_value)
        JR.call(JR.call(this, :jm_getPropertiesHashMap, []), :jm_put, [JR.get(EntryData.jm_getInstance(), :ENABLE), JR.get(this, :enable)])
    end)
  end

  def jm_setEnable(this, a1), do: JR.scall(TableTag, :jm_setEnable, [this, a1])


  def jm_doStartTag(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(this, :jm_isEnabled, []) do
                throw({:jreturn, JR.scall(TableTag, :jm_doStartTag, [this])})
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


