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
# package org.allbinary.logic.visual.transform.data

defmodule TransformDocument do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [TransformDocumentInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :baseNode, nil)
    JR.put(this, :document, nil)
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
        try do
            JR.rput(this, :document, DomDocumentHelper.jm_create())
            l_allbinaryNode = JR.call(JR.get(this, :document), :jm_createElement, ["allbinary"])
            JR.rput(this, :baseNode, l_allbinaryNode)
            JR.call(JR.get(this, :document), :jm_appendChild, [JR.get(this, :baseNode)])
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(this, :jm_log, []), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :SQLTAGSERROR)]) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getBaseNode(this) do
    _ = this
    JR.get(this, :baseNode)
  end


  def jm_getDoc(this) do
    _ = this
    JR.get(this, :document)
  end


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        if (JR.get(this, :baseNode) != nil) do
            JR.call(l_stringBuffer, :jm_append, ["BaseNode: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :baseNode), :jm_getNodeName, [])])
        else
            JR.call(l_stringBuffer, :jm_append, ["Log-Error: BaseNode is Null"])
        end
        JR.call(l_stringBuffer, :jm_append, ["\nDocument: "])
        JR.call(l_stringBuffer, :jm_append, [XmlDocumentHelper.jm_toString(JR.get(this, :document))])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


