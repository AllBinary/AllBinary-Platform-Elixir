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
# package org.allbinary.logic.control.workflow

defmodule RequestWorkFlowFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 4), do: true
  def jstatic_method?(:jm_getInstance, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getInstance(p_request, p_response, p_servletConfig, p_servletContext) do
    JR.method(fn ->
      _ = nil
        l_httpRequest = p_request
        l_requestCommand = JR.call(l_httpRequest, :jm_getPathInfo, [])
        l_index = JR.index_of(l_requestCommand, JR.get(AbPathData.jm_getInstance(), :SEPARATOR))
        l_storeName = JR.substring(l_requestCommand, 0, l_index)
        l_requestName = JR.substring(l_requestCommand, l_index, JR.string_length(l_requestCommand))
        throw({:jreturn, JR.call(JR.call(WorkFlowEntityFactory.jm_getInstance(), :jm_create2, []), :jm_get, [l_requestName, l_storeName])})
    end)
  end


  def jm_getInstance(p_hashMap, p_pageContext) do
    JR.method(fn ->
      _ = nil
        l_workFlowName = JR.call(JR.call(p_pageContext, :jm_getRequest, []), :jm_getParameter, [JR.get(WorkFlowData.jm_getInstance(), :NAME)])
        l_weblisketSession = WeblisketSession.jnew(p_hashMap, p_pageContext)
        l_storeName = JR.call(l_weblisketSession, :jm_getStoreName, [])
        throw({:jreturn, JR.call(JR.call(WorkFlowEntityFactory.jm_getInstance(), :jm_create2, []), :jm_get, [l_workFlowName, l_storeName])})
    end)
  end
end


