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
# package org.allbinary.logic.visual.dhtml.html.input

defmodule HtmlInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HtmlTag
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :END, nil)
    JR.put(this, :STARTINPUT, nil)
    JR.put(this, :ENDINPUT, nil)
    JR.put(this, :TYPE, nil)
    JR.put(this, :NAME, nil)
    JR.put(this, :before, nil)
    JR.put(this, :type, nil)
    JR.put(this, :name, nil)
    JR.put(this, :after, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :END, ">")
        JR.rput(this, :STARTINPUT, "<INPUT ")
        JR.rput(this, :ENDINPUT, "</INPUT>")
        JR.rput(this, :TYPE, "TYPE=\"")
        JR.rput(this, :NAME, "NAME=\"")
        
        
        
        
    nil
  end


  def jnew(p_before, p_type, p_name, p_after) when (is_binary(p_before) or is_nil(p_before)) and (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_after) or is_nil(p_after)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_before, p_type, p_name, p_after)
    this
  end

  def jinit(this, p_before, p_type, p_name, p_after) when (is_binary(p_before) or is_nil(p_before)) and (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_after) or is_nil(p_after)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      HtmlTag.jinit(this)
      jinitfields(this)
        JR.rput(this, :before, p_before)
        JR.rput(this, :type, p_type)
        JR.rput(this, :name, p_name)
        JR.rput(this, :after, p_after)
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringUtil = StringUtil.jm_getInstance()
        JR.lset(f, :result, JR.get(l_stringUtil, :EMPTY_STRING))
        l_attributeKeys = JR.call(JR.call(JR.get(this, :otherAttributes), :jm_keySet, []), :jm_toArray, [])
        l_attributeSize = JR.alength(l_attributeKeys)
        JR.lset(f, :result, JR.get(this, :before))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :STARTINPUT)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :TYPE)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :type)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str("\" "))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :NAME)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :name)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str("\" "))
        (jloop_n67185 = fn jloop_n67185, l_i ->
          if (l_i < l_attributeSize) do
            l_key = JR.aget(l_attributeKeys, l_i)
            l_value = JR.call(JR.get(this, :otherAttributes), :jm_get, [l_key])
            if ((l_value != nil) && (JR.call(l_value, :jm_compareTo, [JR.get(l_stringUtil, :EMPTY_STRING)]) != 0)) do
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(l_key))
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str("=\""))
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(l_value))
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str("\" "))
            end
            jloop_n67185.(jloop_n67185, JR.int32(l_i + 1))
          end
        end
        jloop_n67185.(jloop_n67185, 0))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :END)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :ENDINPUT)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :after)))
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end
end


