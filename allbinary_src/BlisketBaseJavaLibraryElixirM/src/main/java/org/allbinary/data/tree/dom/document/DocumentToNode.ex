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
# package org.allbinary.data.tree.dom.document

defmodule DocumentToNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_convertDocumentToNodeString, 1), do: true
  def jstatic_method?(:jm_removeXmlDefinitionFromDocumentString, 1), do: true
  def jstatic_method?(:jm_remove, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_XMLROOT(), do: "<?xml version=\"1.0\" encoding=\"UTF-8\"?>"
  def jstatic_set_XMLROOT(value), do: JR.static_put(__MODULE__, :XMLROOT, value)
def jstatic_XMLROOTSTART(), do: "<?xml"
  def jstatic_set_XMLROOTSTART(value), do: JR.static_put(__MODULE__, :XMLROOTSTART, value)
def jstatic_XMLROOTEND(), do: "?>"
  def jstatic_set_XMLROOTEND(value), do: JR.static_put(__MODULE__, :XMLROOTEND, value)
def jstatic_XMLJSPROOTSTART(), do: "<jsp:root"
  def jstatic_set_XMLJSPROOTSTART(value), do: JR.static_put(__MODULE__, :XMLJSPROOTSTART, value)
def jstatic_XMLEND(), do: ">"
  def jstatic_set_XMLEND(value), do: JR.static_put(__MODULE__, :XMLEND, value)
def jstatic_XMLJSPROOTENDSTART(), do: "</jsp:root"
  def jstatic_set_XMLJSPROOTENDSTART(value), do: JR.static_put(__MODULE__, :XMLJSPROOTENDSTART, value)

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


  def jm_convertDocumentToNodeString(p_documentString) when (is_binary(p_documentString) or is_nil(p_documentString)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :documentString, p_documentString)
        JR.lset(f, :documentString, DocumentToNode.jm_remove(JR.lget(f, :documentString), DocumentToNode.jstatic_XMLJSPROOTSTART(), DocumentToNode.jstatic_XMLEND()))
        JR.lset(f, :documentString, DocumentToNode.jm_remove(JR.lget(f, :documentString), DocumentToNode.jstatic_XMLJSPROOTENDSTART(), DocumentToNode.jstatic_XMLEND()))
        l_replaceXmlRoot = Replace.jnew(DocumentToNode.jstatic_XMLROOT(), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        throw({:jreturn, JR.call(l_replaceXmlRoot, :jm_all, [JR.lget(f, :documentString)])})
    end)
  end


  def jm_removeXmlDefinitionFromDocumentString(p_documentString) when (is_binary(p_documentString) or is_nil(p_documentString)) do
    DocumentToNode.jm_remove(p_documentString, DocumentToNode.jstatic_XMLROOTSTART(), DocumentToNode.jstatic_XMLROOTEND())
  end


  def jm_remove(p_documentString, p_start, p_end) when (is_binary(p_documentString) or is_nil(p_documentString)) and (is_binary(p_start) or is_nil(p_start)) and (is_binary(p_end) or is_nil(p_end)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :startIndex, 0)
        JR.jwhile(fn -> ((JR.lset(f, :startIndex, JR.index_of(p_documentString, p_start))) != -1) end, fn ->
            if (JR.lget(f, :startIndex) >= 0) do
                l_endIndex = JR.index_of(p_documentString, p_end)
                if (l_endIndex >= 0) do
                    l_startString = JR.substring(p_documentString, 0, JR.lget(f, :startIndex))
                    l_resultString = JR.substring(p_documentString, JR.int32(l_endIndex + 1))
                    throw({:jreturn, JR.str(l_startString) <> JR.str(l_resultString)})
                end
            end
        end)
        throw({:jreturn, p_documentString})
    end)
  end
end


