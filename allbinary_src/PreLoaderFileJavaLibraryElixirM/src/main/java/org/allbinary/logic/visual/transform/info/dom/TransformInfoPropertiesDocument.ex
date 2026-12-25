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
# package org.allbinary.logic.visual.transform.info.dom

defmodule TransformInfoPropertiesDocument do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :document, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_filePath)
    this
  end

  def jinit(this, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_xmlFile = AbFile.jm_createAbFile(p_filePath)
        JR.rput(this, :document, DomDocumentFileHelper.jm_createDocument(l_xmlFile))
    end)
  end


  def jm_toTransformInfoPropertiesHashMap(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_transformInfoPropertiesHashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
            l_transformInfosNode = JR.call(JR.call(JR.get(this, :document), :jm_getElementsByTagName, [JR.get(TransformInfosData.jm_getInstance(), :NAME)]), :jm_item, [0])
            l_transformInfosChildNodeList = JR.call(l_transformInfosNode, :jm_getChildNodes, [])
            l_transformInfoNodeVector = DomSearchHelper.jm_getAllNodes(JR.get(TransformInfoData.jm_getInstance(), :NAME), l_transformInfosChildNodeList)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEW)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Size: " <> JR.str(JR.call(l_transformInfoNodeVector, :jm_size, [])), this, "toTransformInfoPropertiesHashMap()"])
            end
            l_size = JR.call(l_transformInfoNodeVector, :jm_size, [])
            JR.lset(f, :node, nil)
            JR.lset(f, :transformInfoProperties, nil)
            (jloop_n73214 = fn jloop_n73214, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :node, JR.call(l_transformInfoNodeVector, :jm_get, [l_index]))
                JR.lset(f, :transformInfoProperties, JR.call(TransformInfoPropertiesFactory.jm_getInstance(), :jm_getInstance, [JR.lget(f, :node)]))
                JR.call(l_transformInfoPropertiesHashMap, :jm_put, [JR.call(JR.lget(f, :transformInfoProperties), :jm_getName, []), JR.lget(f, :transformInfoProperties)])
                jloop_n73214.(jloop_n73214, JR.int32(l_index + 1))
              end
            end
            jloop_n73214.(jloop_n73214, 0))
            throw({:jreturn, l_transformInfoPropertiesHashMap})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :VIEWERROR)]) do
                l_commonStrings = CommonStrings.jm_getInstance()
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "toTransformInfoPropertiesHashMap()", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


