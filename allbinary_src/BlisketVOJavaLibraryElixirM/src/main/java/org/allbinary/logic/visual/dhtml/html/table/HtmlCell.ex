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
# package org.allbinary.logic.visual.dhtml.html.table

defmodule HtmlCell do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HtmlTag
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addText), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :END, nil)
    JR.put(this, :START, nil)
    JR.put(this, :ENDTAG, nil)
    JR.put(this, :HEIGHT, nil)
    JR.put(this, :WIDTH, nil)
    JR.put(this, :height, nil)
    JR.put(this, :width, nil)
    JR.put(this, :before, nil)
    JR.put(this, :body, nil)
    JR.put(this, :after, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :END, ">")
        JR.rput(this, :START, "<td ")
        JR.rput(this, :ENDTAG, "</td>")
        JR.rput(this, :HEIGHT, "height")
        JR.rput(this, :WIDTH, "width")
        
        
        
        
        
    nil
  end


  def jnew(p_before, p_width, p_height, p_after) when (is_binary(p_before) or is_nil(p_before)) and (is_binary(p_width) or is_nil(p_width)) and (is_binary(p_height) or is_nil(p_height)) and (is_binary(p_after) or is_nil(p_after)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_before, p_width, p_height, p_after)
    this
  end

  def jinit(this, p_before, p_width, p_height, p_after) when (is_binary(p_before) or is_nil(p_before)) and (is_binary(p_width) or is_nil(p_width)) and (is_binary(p_height) or is_nil(p_height)) and (is_binary(p_after) or is_nil(p_after)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      HtmlTag.jinit(this)
      jinitfields(this)
        JR.rput(this, :before, JR.new_string(p_before))
        JR.rput(this, :after, JR.new_string(p_after))
        JR.rput(this, :height, JR.new_string(p_height))
        JR.rput(this, :width, JR.new_string(p_width))
        JR.implicit(this, __MODULE__, :jm_addAttribute, [JR.get(this, :HEIGHT), JR.get(this, :height)])
        JR.implicit(this, __MODULE__, :jm_addAttribute, [JR.get(this, :WIDTH), JR.get(this, :width)])
    end)
  end


  def jm_addText(this, p_body) when (is_binary(p_body) or is_nil(p_body)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :body, p_body)
    end)
  end

  def jm_addText(this, a1), do: JR.scall(HtmlTag, :jm_addText, [this, a1])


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
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :START)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(" "))
        (jloop_n67300 = fn jloop_n67300, l_i ->
          if (l_i < l_attributeSize) do
            l_key = JR.aget(l_attributeKeys, l_i)
            l_value = JR.call(JR.get(this, :otherAttributes), :jm_get, [l_key])
            if ((l_value != nil) && (JR.call(l_value, :jm_compareTo, [JR.get(l_stringUtil, :EMPTY_STRING)]) != 0)) do
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(l_key))
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str("=\""))
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(l_value))
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str("\" "))
            end
            jloop_n67300.(jloop_n67300, JR.int32(l_i + 1))
          end
        end
        jloop_n67300.(jloop_n67300, 0))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :END)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :body)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :ENDTAG)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :after)))
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end
end


