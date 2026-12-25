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
# package org.allbinary.logic.communication.http.request

#Note: if request is destroyed or messed up this will not work. Use fileRequestParams
defmodule RequestParams do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setMap), do: Map
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :map, nil)
    JR.put(this, :KEY, nil)
    JR.put(this, :VALUE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        JR.rput(this, :KEY, "Key: ")
        JR.rput(this, :VALUE, " Value: ")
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
        JR.call(JR.get(this, :logUtil), :jm_putF, ["New RequestParams Size: 0", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
    end)
  end


  def jnew(p_request) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_request)
    this
  end

  def jinit(this, p_request) do
    cond do
      JR.instance_of(p_request, HttpServletRequest) -> jctor_N70921(this, p_request)
      true -> jctor_N71083(this, p_request)
    end
  end
  def jctors_1(), do: [{:jctor_N70921, [HttpServletRequest]}, {:jctor_N71083, [PageContext]}]


  def jctor_N70921(this, p_request) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :map, JR.call(p_request, :jm_getParameterMap, []))
        JR.call(JR.get(this, :logUtil), :jm_putF, ["RequestParams Size: " <> JR.str(JR.call(JR.call(JR.call(this, :jm_getMap, []), :jm_keySet, []), :jm_size, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
    end)
  end

  def jctor_N71083(this, p_pageContext) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :map, JR.call(JR.call(p_pageContext, :jm_getRequest, []), :jm_getParameterMap, []))
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Request Params Size: " <> JR.str(JR.call(JR.call(JR.call(this, :jm_getMap, []), :jm_keySet, []), :jm_size, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
    end)
  end



  def jm_setMap(this, p_map) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :map, p_map)
    end)
  end


  def jm_getMap(this) do
    _ = this
    JR.get(this, :map)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_node = JR.call(p_document, :jm_createElement, [RequestData.jstatic_REQUEST()])
            l_stringBuffer = StringMaker.jnew()
            l_keys = JR.call(JR.get(this, :map), :jm_keySet, [])
            l_keyArray = JR.call(l_keys, :jm_toArray, [])
            l_size = JR.alength(l_keyArray)
            (jloop_n71732 = fn jloop_n71732, l_i ->
              if (l_i < l_size) do
                l_key = JR.aget(l_keyArray, l_i)
                l_values = JR.call(JR.get(this, :map), :jm_get, [l_key])
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :KEY)])
                JR.call(l_stringBuffer, :jm_append, [l_key])
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :VALUE)])
                JR.call(l_stringBuffer, :jm_append, [JR.aget(l_values, 0)])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "toXmlNode(document)"])
                JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, RequestData.jstatic_PARAMETER(), JR.new_string(l_key), JR.new_string(JR.aget(l_values, 0)))])
                jloop_n71732.(jloop_n71732, JR.int32(l_i + 1))
              end
            end
            jloop_n71732.(jloop_n71732, 0))
            throw({:jreturn, l_node})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "toXmlNode(document)", JR.lget(f, :e)])
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        l_keys = JR.call(JR.get(this, :map), :jm_keySet, [])
        l_keyArray = JR.call(l_keys, :jm_toArray, [])
        l_size = JR.alength(l_keyArray)
        l_stringBuffer = StringMaker.jnew()
        (jloop_n72684 = fn jloop_n72684, l_i ->
          if (l_i < l_size) do
            l_key = JR.aget(l_keyArray, l_i)
            l_values = JR.call(JR.get(this, :map), :jm_get, [l_key])
            JR.call(l_hashMap, :jm_put, [JR.new_string(l_key), JR.new_string(JR.aget(l_values, 0))])
            jloop_n72684.(jloop_n72684, JR.int32(l_i + 1))
          end
        end
        jloop_n72684.(jloop_n72684, 0))
        JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
        JR.call(l_stringBuffer, :jm_append, ["RequestParams: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :map), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, ["\ntoHashMap: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_hashMap, :jm_toString, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "toHashMap()"])
        throw({:jreturn, l_hashMap})
    end)
  end
end


