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
# package tags.admin

defmodule DateRangeOrderHistoryTag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: StoreValidationTransformTag
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setStatus), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :status, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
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
        StoreValidationTransformTag.jinit(this)
        DateRangeOrderHistoryTag.jinitfields(this)
    end)
  end


  def jm_setStatus(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :status, p_value)
    end)
  end

  def jm_setStatus(this, a1), do: JR.scall(StoreValidationTransformTag, :jm_setStatus, [this, a1])


  def jm_doStartTag(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :JSPTAG)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Tag Start", this, JR.get(JR.get(this, :tagStrings), :DO_START_TAG)])
            end
            JR.call(this, :jm_setName, ["Range Order History View"])
            JR.call(this, :jm_setObjectFile, ["views.admin.orderhistory.DateRangeOrderHistoryView"])
            if (JR.call(this, :jm_getCommand, []) != nil) do
                if (JR.call(JR.call(this, :jm_getCommand, []), :jm_compareTo, [GLOBALS2.jstatic_VIEW()]) == 0) do
                    nil
                else
                    throw({:jexception, JR.exception("Exception", "No Such View Command: " <> JR.str(JR.call(this, :jm_getCommand, [])))})
                end
                throw({:jreturn, JR.scall(StoreValidationTransformTag, :jm_doStartTag, [this])})
            end
            throw({:jexception, JR.exception("Exception", "Command Null")})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, StoreValidationTransformTag.jstatic_SKIP_BODY()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


