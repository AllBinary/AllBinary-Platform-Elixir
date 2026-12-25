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

defmodule MultipartRequestParamForwardHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :pageContext, nil)
    JR.put(this, :requestMapInterface, nil)
    JR.put(this, :page, nil)
    JR.put(this, :command, nil)
    JR.put(this, :paramVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
    nil
  end


  def jnew(p_parentHelperTag, p_page, p_command, p_paramVector, p_pageContext) when (is_binary(p_page) or is_nil(p_page)) and (is_binary(p_command) or is_nil(p_command)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_parentHelperTag, p_page, p_command, p_paramVector, p_pageContext)
    this
  end

  def jinit(this, p_parentHelperTag, p_page, p_command, p_paramVector, p_pageContext) when (is_binary(p_page) or is_nil(p_page)) and (is_binary(p_command) or is_nil(p_command)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :pageContext, p_pageContext)
        JR.rput(this, :page, p_page)
        JR.rput(this, :command, p_command)
        JR.rput(this, :paramVector, p_paramVector)
        JR.rput(this, :requestMapInterface, JR.call(InventoryItemViewParentTagHelper.jm_getInstance(), :jm_getRequestMapInterface, [p_parentHelperTag]))
    end)
  end


  def jm_forward(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if __MODULE__.jm_shouldForward(this) do
                l_params = __MODULE__.jm_getParams(this)
                l_stringBuffer = StringMaker.jnew()
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :page)])
                JR.call(l_stringBuffer, :jm_append, [l_params])
                JR.call(JR.get(this, :pageContext), :jm_forward, [JR.call(l_stringBuffer, :jm_toString, [])])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "forward()", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getParams(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonSeps = CommonSeps.jm_getInstance()
        l_AMP = JR.get(l_commonSeps, :AMPERSAND)
        l_QUESTION = JR.get(l_commonSeps, :QUESTION)
        l_EQUALS = JR.get(l_commonSeps, :EQUALS)
        l_hashMap = JR.call(JR.get(this, :requestMapInterface), :jm_getRequestHashMap, [])
        l_stringBuffer = StringMaker.jnew()
        l_size = JR.call(JR.get(this, :paramVector), :jm_size, [])
        (jloop_n71200 = fn jloop_n71200, l_index ->
          if (l_index < l_size) do
            l_key = JR.call(JR.get(this, :paramVector), :jm_get, [l_index])
            l_value = JR.call(l_hashMap, :jm_get, [l_key])
            if (l_index != 0) do
                JR.call(l_stringBuffer, :jm_append, [l_AMP])
            else
                JR.call(l_stringBuffer, :jm_append, [l_QUESTION])
            end
            JR.call(l_stringBuffer, :jm_append, [l_key])
            JR.call(l_stringBuffer, :jm_append, [l_EQUALS])
            JR.call(l_stringBuffer, :jm_append, [l_value])
            jloop_n71200.(jloop_n71200, JR.int32(l_index + 1))
          end
        end
        jloop_n71200.(jloop_n71200, 0))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_shouldForward(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(JR.get(this, :requestMapInterface), :jm_getRequestHashMap, [])
        l_requestCommand = JR.call(l_hashMap, :jm_get, [GLOBALS2.jstatic_ADMINCOMMAND()])
        if (JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [JR.get(this, :command)]) || ((!JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_requestCommand]) && (JR.call(JR.get(this, :command), :jm_compareTo, [l_requestCommand]) == 0)))) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end


