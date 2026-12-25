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
# package views.admin.customizers

defmodule CustomizersView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HttpStoreComponentView
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :customizersVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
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
        HttpStoreComponentView.jinit(this, p_transformInfoInterface)
        CustomizersView.jinitfields(this)
        JR.rput(this, :customizersVector, JR.call(TransformInfoEntityBuilder.jm_getInstance(), :jm_getNames, [JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getStoreName, [])]))
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_node = JR.call(p_document, :jm_createElement, [TransformTemplateCustomizersData.jstatic_NAME()])
            l_unsortedCustomizerViewVector = BasicArrayListD.jnew()
            l_size = JR.call(JR.get(this, :customizersVector), :jm_size, [])
            (jloop_n74547 = fn jloop_n74547, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :viewName, JR.call(JR.get(this, :customizersVector), :jm_get, [l_index]))
                if ((((JR.index_of(JR.lget(f, :viewName), CustomizerTransformInfoData.jstatic_NAME()) > 0) && (JR.index_of(JR.lget(f, :viewName), GLOBALS2.jstatic_EDIT()) > 0)) && (JR.index_of(JR.lget(f, :viewName), JR.get(BodyData.jm_getInstance(), :VIEWNAMEKEY)) > 0)) && (JR.index_of(JR.lget(f, :viewName), JR.get(TitleData.jm_getInstance(), :VIEWNAMEKEY)) > 0)) do
                    JR.call(l_unsortedCustomizerViewVector, :jm_add, [JR.lget(f, :viewName)])
                end
                jloop_n74547.(jloop_n74547, JR.int32(l_index + 1))
              end
            end
            jloop_n74547.(jloop_n74547, 0))
            l_objectArray = JR.call(l_unsortedCustomizerViewVector, :jm_toArray, [])
            Arrays.jm_sort(l_objectArray, StringComparator.jnew())
            (jloop_n75069 = fn jloop_n75069, l_index ->
              if (l_index < JR.alength(l_objectArray)) do
                JR.lset(f, :viewName, JR.aget(l_objectArray, l_index))
                l_viewNameNode = ModDomHelper.jm_createNameValueNodes(p_document, TransformTemplateCustomizerData.jstatic_NAME(), JR.lget(f, :viewName), JR.call(TransformTemplateCustomizerUtil.jm_getInstance(), :jm_getPageNameHack, [JR.lget(f, :viewName), JR.call(JR.call(this, :jm_getWeblisketSession, []), :jm_getStoreName, [])]))
                JR.call(l_node, :jm_appendChild, [l_viewNameNode])
                jloop_n75069.(jloop_n75069, JR.int32(l_index + 1))
              end
            end
            jloop_n75069.(jloop_n75069, 0))
            throw({:jreturn, l_node})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :XSLLOGGINGERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :FAILURE), this, "toXmlNode", JR.lget(f, :e)])
            end
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_addDomNodeInterfaces(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_addDomNodeInterface, [this])
    end)
  end


  def jm_view(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(this, :jm_addDomNodeInterfaces, [])
            throw({:jreturn, JR.scall(HttpStoreComponentView, :jm_view, [this])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :TAGHELPERERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "view()", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


