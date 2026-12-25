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
# package views.admin.storefront

defmodule AddValidationStoreFrontView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HttpContextView
  def jinterfaces(), do: [ValidationComponentInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :newStoreFrontInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_transformInfoInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_transformInfoInterface)
    this
  end

  def jinit(this, p_transformInfoInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HttpContextView.jinit(this, p_transformInfoInterface)
        AddValidationStoreFrontView.jinitfields(this)
        JR.rput(this, :newStoreFrontInterface, StoreFront.jnew(JR.call(JR.call(this, :jm_getPageContext, []), :jm_getRequest, [])))
        if (JR.call(JR.get(this, :newStoreFrontInterface), :jm_getName, []) == nil) do
            JR.call(JR.get(this, :newStoreFrontInterface), :jm_setName, [JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getStoreName, [])])
        end
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :valid, true)
            if (JR.call(JR.get(this, :newStoreFrontInterface), :jm_isValid, []) == false) do
                JR.lset(f, :valid, false)
            end
            if (StoreFrontFactory.jm_getInstance(JR.call(JR.get(this, :newStoreFrontInterface), :jm_getName, [])) != nil) do
                JR.lset(f, :valid, false)
            end
            if JR.call(AbFile.jm_createAbFileFromAbPath(AbPath.jnew(__MODULE__.jm_getStoreViewsPath(this), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))), :jm_isFile, []) do
                JR.lset(f, :valid, false)
            end
            throw({:jreturn, JR.lget(f, :valid)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to validate form", this, JR.get(JR.get(this, :commonStrings), :IS_VALID), JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getStoreViewsPath(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [URLGLOBALS.jm_getMainPath()])
        JR.call(l_stringBuffer, :jm_append, [JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance(), :XSLPATH)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :newStoreFrontInterface), :jm_getName, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_validationInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringBuffer = StringMaker.jnew()
            if (JR.call(JR.get(this, :newStoreFrontInterface), :jm_isValid, []) == false) do
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :newStoreFrontInterface), :jm_validationInfo, [])])
            end
            if (StoreFrontFactory.jm_getInstance(JR.call(JR.get(this, :newStoreFrontInterface), :jm_getName, [])) != nil) do
                JR.call(l_stringBuffer, :jm_append, ["Store name already used<br/>"])
            end
            if JR.call(AbFile.jm_createAbFileFromAbPath(AbPath.jnew(__MODULE__.jm_getStoreViewsPath(this), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))), :jm_isFile, []) do
                JR.call(l_stringBuffer, :jm_append, ["Store name clashes with template name<br/>"])
            end
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to generate validation error info", this, "validationInfo()", JR.lget(f, :e)])
            end
            throw({:jreturn, "Error Validating Form"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toValidationInfoDoc(this) do
    _ = this
    nil
  end


  def jm_toValidationInfoNode(this, p_document) do
    _ = this
    nil
  end


  def jm_view(this) do
    _ = this
    JR.call(ValidationOnlyTempUtil.jm_getInstance(), :jm_view, [this])
  end


  def jm_getTransformInfoInterface(this) do
    _ = this
    JR.scall(HttpContextView, :jm_getTransformInfoInterface, [this])
  end
end


