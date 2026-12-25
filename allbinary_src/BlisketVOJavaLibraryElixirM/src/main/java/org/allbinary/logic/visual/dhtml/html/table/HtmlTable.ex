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

defmodule HtmlTable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HtmlTag
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addRow), do: HtmlRow
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :END, nil)
    JR.put(this, :START, nil)
    JR.put(this, :ENDTAG, nil)
    JR.put(this, :CLASS, nil)
    JR.put(this, :DIRECTION, nil)
    JR.put(this, :ID, nil)
    JR.put(this, :LANG, nil)
    JR.put(this, :UNITS, nil)
    JR.put(this, :BORDER, nil)
    JR.put(this, :CELLPADDING, nil)
    JR.put(this, :CELLSPACING, nil)
    JR.put(this, :COLS, nil)
    JR.put(this, :FLOAT, nil)
    JR.put(this, :FRAME, nil)
    JR.put(this, :RULES, nil)
    JR.put(this, :STYLE, nil)
    JR.put(this, :BORDERCOLLAPSE, nil)
    JR.put(this, :numberOfColumns, 0)
    JR.put(this, :before, nil)
    JR.put(this, :border, nil)
    JR.put(this, :cellpadding, nil)
    JR.put(this, :cellspacing, nil)
    JR.put(this, :style, nil)
    JR.put(this, :name, nil)
    JR.put(this, :after, nil)
    JR.put(this, :htmlRowsVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :END, ">")
        JR.rput(this, :START, "<table ")
        JR.rput(this, :ENDTAG, "</table>")
        JR.rput(this, :CLASS, "class")
        JR.rput(this, :DIRECTION, "dir")
        JR.rput(this, :ID, "id")
        JR.rput(this, :LANG, "lang")
        JR.rput(this, :UNITS, "units")
        JR.rput(this, :BORDER, "border")
        JR.rput(this, :CELLPADDING, "cellpadding")
        JR.rput(this, :CELLSPACING, "cellspacing")
        JR.rput(this, :COLS, "cols")
        JR.rput(this, :FLOAT, "float")
        JR.rput(this, :FRAME, "frame")
        JR.rput(this, :RULES, "rules")
        JR.rput(this, :STYLE, "style")
        JR.rput(this, :BORDERCOLLAPSE, "border-collapse: collapse")
        JR.put(this, :numberOfColumns, 0)
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_before, p_cellpadding, p_cellspacing, p_after) when (is_binary(p_before) or is_nil(p_before)) and (is_binary(p_cellpadding) or is_nil(p_cellpadding)) and (is_binary(p_cellspacing) or is_nil(p_cellspacing)) and (is_binary(p_after) or is_nil(p_after)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_before, p_cellpadding, p_cellspacing, p_after)
    this
  end

  def jinit(this, p_before, p_cellpadding, p_cellspacing, p_after) when (is_binary(p_before) or is_nil(p_before)) and (is_binary(p_cellpadding) or is_nil(p_cellpadding)) and (is_binary(p_cellspacing) or is_nil(p_cellspacing)) and (is_binary(p_after) or is_nil(p_after)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      HtmlTag.jinit(this)
      jinitfields(this)
        JR.rput(this, :before, p_before)
        JR.rput(this, :cellpadding, p_cellpadding)
        JR.rput(this, :cellspacing, p_cellspacing)
        JR.rput(this, :after, p_after)
        JR.rput(this, :htmlRowsVector, BasicArrayListD.jnew())
        JR.implicit(this, __MODULE__, :jm_addAttribute, [JR.get(this, :BORDER), JR.get(CommonPhoneStrings.jm_getInstance(), :ZERO)])
        JR.implicit(this, __MODULE__, :jm_addAttribute, [JR.get(this, :CELLPADDING), JR.get(this, :cellpadding)])
        JR.implicit(this, __MODULE__, :jm_addAttribute, [JR.get(this, :CELLSPACING), JR.get(this, :cellspacing)])
        JR.implicit(this, __MODULE__, :jm_addAttribute, [JR.get(this, :STYLE), JR.get(this, :BORDERCOLLAPSE)])
    end)
  end


  def jm_addRow(this, p_htmlRow) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :numberOfColumns) < JR.call(p_htmlRow, :jm_getNumberOfColumns, [])) do
            JR.put(this, :numberOfColumns, JR.call(p_htmlRow, :jm_getNumberOfColumns, []))
        end
        JR.call(JR.get(this, :htmlRowsVector), :jm_add, [p_htmlRow])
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
        JR.lset(f, :result, JR.get(this, :before))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :START)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(" "))
        (jloop_n69636 = fn jloop_n69636, l_i ->
          if (l_i < JR.alength(l_attributeKeys)) do
            l_key = JR.aget(l_attributeKeys, l_i)
            l_value = JR.call(JR.get(this, :otherAttributes), :jm_get, [l_key])
            if ((l_value != nil) && (JR.call(l_value, :jm_compareTo, [JR.get(l_stringUtil, :EMPTY_STRING)]) != 0)) do
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(l_key))
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str("=\""))
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(l_value))
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str("\" "))
            end
            jloop_n69636.(jloop_n69636, JR.int32(l_i + 1))
          end
        end
        jloop_n69636.(jloop_n69636, 0))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :END)))
        l_size = JR.call(JR.get(this, :htmlRowsVector), :jm_size, [])
        (jloop_n70088 = fn jloop_n70088, l_i ->
          if (l_i < l_size) do
            JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.call(JR.call(JR.get(this, :htmlRowsVector), :jm_get, [l_i]), :jm_toString, [])))
            JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(" "))
            jloop_n70088.(jloop_n70088, JR.int32(l_i + 1))
          end
        end
        jloop_n70088.(jloop_n70088, 0))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :ENDTAG)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :after)))
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end
end


