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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

defmodule LogoValidation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Validation
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getFormData), do: J.HashMap
  def jparam_type(:jm_toValidationInfoNode), do: Document
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :logoFileItem, nil)
    JR.put(this, :logoAbPath, nil)
    JR.put(this, :logoFile, nil)
    JR.put(this, :isFile, false)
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
      Validation.jinit(this)
      jinitfields(this)
        JR.put(this, :isFile, false)
        JR.rput(this, :logoAbPath, nil)
        JR.rput(this, :logoFile, nil)
    end)
  end


  def jnew(p_node) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_node)
    this
  end

  def jinit(this, p_node) do
    cond do
      JR.instance_of(p_node, Node) -> jctor_N72861(this, p_node)
      true -> jctor_N73151(this, p_node)
    end
  end
  def jctors_1(), do: [{:jctor_N72861, [Node]}, {:jctor_N73151, [J.HashMap]}]


  def jctor_N72861(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Validation.jinit(this)
      jinitfields(this)
        JR.put(this, :isFile, false)
        JR.rput(this, :logoAbPath, AbPath.jnew(JR.call(DomSearchHelper.jm_getNode(JR.get(LogoData.jm_getInstance(), :IMAGEPATH), JR.call(p_node, :jm_getChildNodes, [])), :jm_getNodeValue, []), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
        JR.rput(this, :logoFile, JR.call(DomSearchHelper.jm_getNode(JR.get(LogoData.jm_getInstance(), :IMAGEFILENAME), JR.call(p_node, :jm_getChildNodes, [])), :jm_getNodeValue, []))
    end)
  end

  def jctor_N73151(this, p_hashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Validation.jinit(this)
      jinitfields(this)
        JR.put(this, :isFile, true)
        JR.call(this, :jm_getFormData, [p_hashMap])
    end)
  end



  def jm_getFormData(this, p_hashMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :logoFileItem, JR.call(p_hashMap, :jm_get, [JR.get(LogoData.jm_getInstance(), :IMAGE)]))
        JR.rput(this, :logoAbPath, AbPath.jnew(JR.call(p_hashMap, :jm_get, [JR.get(LogoData.jm_getInstance(), :IMAGEPATH)]), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
        if (JR.get(this, :logoFileItem) != nil) do
            JR.rput(this, :logoFile, JR.call(HttpRequestUtil.jm_getInstance(), :jm_generateFileName, [JR.call(JR.get(this, :logoFileItem), :jm_getName, [])]))
        end
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["HashMap: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(p_hashMap, :jm_toString, [])])
            JR.call(l_stringBuffer, :jm_append, ["\nLogoFileName: "])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :logoFile)])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "getFormData()"])
        end
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_valid = true
            l_fileData = FileData.jm_getInstance()
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["LogoValidation", this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
            end
            if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isValidRequired, [JR.call(JR.get(this, :logoAbPath), :jm_toString, []), 0, 512]) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["logoPath is invalid: " <> JR.str(JR.call(JR.get(this, :logoAbPath), :jm_toString, [])), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                throw({:jreturn, false})
            end
            if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isValidRequired, [JR.get(this, :logoFile), JR.get(l_fileData, :MINLEN), JR.get(l_fileData, :MAXLEN)]) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["logoFile is invalid: " <> JR.str(JR.get(this, :logoFile)), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                end
                throw({:jreturn, false})
            end
            if JR.get(this, :isFile) do
                if (JR.get(this, :logoFileItem) == nil) do
                    throw({:jreturn, false})
                end
                if ((JR.call(JR.get(this, :logoFileItem), :jm_getSize, []) > JR.get(l_fileData, :MAXIMAGEFILESIZE)) || (JR.call(JR.get(this, :logoFileItem), :jm_getSize, []) < JR.get(l_fileData, :MINIMAGEFILESIZE))) do
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Image File Is Not The Right Size. " <> JR.str(JR.get(l_fileData, :MINIMAGEFILESIZE)) <> "< > " <> JR.str(JR.get(l_fileData, :MAXIMAGEFILESIZE)), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
                    end
                    throw({:jreturn, false})
                end
            end
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Logo Validation: " <> JR.str(l_valid), this, JR.get(JR.get(this, :commonStrings), :IS_VALID)])
            end
            throw({:jreturn, l_valid})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, ["Failed to validate form", this, JR.get(JR.get(this, :commonStrings), :IS_VALID), JR.lget(f, :e)])
            end
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_validationInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["Logo is not valid."])
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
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


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringUtil = StringUtil.jm_getInstance()
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [JR.get(LogoData.jm_getInstance(), :IMAGE), JR.get(l_stringUtil, :EMPTY_STRING)])
        if (JR.get(this, :logoFile) != nil) do
            JR.call(l_hashMap, :jm_put, [JR.get(LogoData.jm_getInstance(), :IMAGEPATH), JR.call(JR.get(this, :logoAbPath), :jm_toString, [])])
            JR.call(l_hashMap, :jm_put, [JR.get(LogoData.jm_getInstance(), :IMAGEFILENAME), JR.get(this, :logoFile)])
        else
            JR.call(l_hashMap, :jm_put, [JR.get(LogoData.jm_getInstance(), :IMAGEPATH), nil])
            JR.call(l_hashMap, :jm_put, [JR.get(LogoData.jm_getInstance(), :IMAGEFILENAME), JR.get(this, :logoFile)])
        end
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(this, :jm_toHashMap, [])
        throw({:jreturn, ModDomHelper.jm_createNameValueNodes(p_document, JR.get(LogoData.jm_getInstance(), :NAME), l_hashMap)})
    end)
  end


  def jm_processLogoFile(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["Processing logoFile: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :logoAbPath), :jm_toString, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :logoFile)])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "processLogoFile()"])
        end
        JR.call(LogoImageFileUtil.jnew(JR.get(this, :logoAbPath), JR.get(this, :logoFile)), :jm_saveFiles, [JR.get(this, :logoFileItem)])
    end)
  end
end


