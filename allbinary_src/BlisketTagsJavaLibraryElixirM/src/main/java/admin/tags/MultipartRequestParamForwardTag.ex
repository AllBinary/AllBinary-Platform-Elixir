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

defmodule MultipartRequestParamForwardTag do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CustomTagSupport
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setPage), do: String
  def jparam_type(:jm_setCommand), do: String
  def jparam_type(:jm_setParamVector), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :page, nil)
    JR.put(this, :command, nil)
    JR.put(this, :paramVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end

  def jinit(this) do
    CustomTagSupport.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_setPage(this, p_page) when (is_binary(p_page) or is_nil(p_page)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :page, p_page)
    end)
  end

  def jm_setPage(this, a1), do: JR.scall(CustomTagSupport, :jm_setPage, [this, a1])


  def jm_setCommand(this, p_command) when (is_binary(p_command) or is_nil(p_command)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :command, p_command)
    end)
  end

  def jm_setCommand(this, a1), do: JR.scall(CustomTagSupport, :jm_setCommand, [this, a1])


  def jm_setParamVector(this, p_paramVector) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :paramVector, p_paramVector)
    end)
  end


  def jm_doStartTag(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_parentTag = JR.call(this, :jm_getParent, [])
            JR.call(ParentInventoryTagHelper.jm_getInstance(), :jm_isValid, [this, l_parentTag])
            l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            JR.call(l_hashMap, :jm_put, [AbTagData.jstatic_PARENT(), l_parentTag])
            l_multipartRequestParamForwardHelper = MultipartRequestParamForwardHelper.jnew(l_parentTag, JR.get(this, :page), JR.get(this, :command), JR.get(this, :paramVector), JR.get(this, :pageContext))
            JR.call(l_multipartRequestParamForwardHelper, :jm_forward, [])
            throw({:jreturn, J.Tag.jstatic_SKIP_BODY()})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "LicensingException", LicensingException) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagLicensingRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, J.Tag.jstatic_SKIP_BODY()})
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            AbResponseHandler.jm_sendJspTagRedirect(JR.get(this, :pageContext), JR.lget(f, :e))
            throw({:jreturn, J.Tag.jstatic_SKIP_BODY()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


