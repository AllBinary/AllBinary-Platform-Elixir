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

defmodule HtmlRow do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HtmlTag
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addCell), do: HtmlCell
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :END, nil)
    JR.put(this, :START, nil)
    JR.put(this, :ENDTAG, nil)
    JR.put(this, :numberOfColumns, 0)
    JR.put(this, :before, nil)
    JR.put(this, :after, nil)
    JR.put(this, :htmlCellsVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :END, ">")
        JR.rput(this, :START, "<tr ")
        JR.rput(this, :ENDTAG, "</tr>")
        JR.put(this, :numberOfColumns, 0)
        
        
        
    nil
  end


  def jnew(p_before, p_after) when (is_binary(p_before) or is_nil(p_before)) and (is_binary(p_after) or is_nil(p_after)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_before, p_after)
    this
  end

  def jinit(this, p_before, p_after) when (is_binary(p_before) or is_nil(p_before)) and (is_binary(p_after) or is_nil(p_after)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      HtmlTag.jinit(this)
      jinitfields(this)
        JR.rput(this, :before, JR.new_string(p_before))
        JR.rput(this, :after, JR.new_string(p_after))
        JR.rput(this, :htmlCellsVector, BasicArrayListD.jnew())
    end)
  end


  def jm_addCell(this, p_htmlCell) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :htmlCellsVector), :jm_add, [p_htmlCell])
        JR.postinc(this, :numberOfColumns, 1, :int32)
    end)
  end


  def jm_getNumberOfColumns(this) do
    _ = this
    JR.get(this, :numberOfColumns)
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
        l_cellSize = JR.call(JR.get(this, :htmlCellsVector), :jm_size, [])
        JR.lset(f, :result, JR.get(this, :before))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :START)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(" "))
        (jloop_n68585 = fn jloop_n68585, l_i ->
          if (l_i < l_attributeSize) do
            l_key = JR.aget(l_attributeKeys, l_i)
            l_value = JR.call(JR.get(this, :otherAttributes), :jm_get, [l_key])
            if ((l_value != nil) && (JR.call(l_value, :jm_compareTo, [JR.get(l_stringUtil, :EMPTY_STRING)]) != 0)) do
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(l_key))
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str("=\""))
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(l_value))
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str("\" "))
            end
            jloop_n68585.(jloop_n68585, JR.int32(l_i + 1))
          end
        end
        jloop_n68585.(jloop_n68585, 0))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :END)))
        (jloop_n68980 = fn jloop_n68980, l_i ->
          if (l_i < l_cellSize) do
            JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.call(JR.call(JR.get(this, :htmlCellsVector), :jm_get, [l_i]), :jm_toString, [])))
            JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(" "))
            jloop_n68980.(jloop_n68980, JR.int32(l_i + 1))
          end
        end
        jloop_n68980.(jloop_n68980, 0))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :ENDTAG)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :after)))
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end
end


