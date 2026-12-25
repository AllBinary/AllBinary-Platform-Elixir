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
# package org.allbinary.logic.visual.dhtml.html.select

defmodule HtmlSelect do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: HtmlTag
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addOption), do: String
  def jparam_type(:jm_addOptions), do: String
  def jparam_type(:jm_setSelected), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :END, nil)
    JR.put(this, :STARTSELECT, nil)
    JR.put(this, :ENDSELECT, nil)
    JR.put(this, :SIZE, nil)
    JR.put(this, :NAME, nil)
    JR.put(this, :STARTOPTION, nil)
    JR.put(this, :SELETED, nil)
    JR.put(this, :ENDOPTION, nil)
    JR.put(this, :before, nil)
    JR.put(this, :name, nil)
    JR.put(this, :after, nil)
    JR.put(this, :size, nil)
    JR.put(this, :selected, nil)
    JR.put(this, :options, nil)
    JR.put(this, :multiple, nil)
    JR.put(this, :isMultipleSelect, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :END, ">")
        JR.rput(this, :STARTSELECT, "<SELECT ")
        JR.rput(this, :ENDSELECT, "</SELECT>")
        JR.rput(this, :SIZE, "SIZE=\"")
        JR.rput(this, :NAME, "NAME=\"")
        JR.rput(this, :STARTOPTION, "<OPTION")
        JR.rput(this, :SELETED, "SELECTED")
        JR.rput(this, :ENDOPTION, "</OPTION>")
        
        
        
        
        
        
        JR.rput(this, :multiple, "multiple")
        JR.put(this, :isMultipleSelect, false)
    nil
  end


  def jnew(p_before, p_size, p_name, p_after) when (is_binary(p_before) or is_nil(p_before)) and (is_binary(p_size) or is_nil(p_size)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_after) or is_nil(p_after)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_before, p_size, p_name, p_after)
    this
  end

  def jinit(this, p_before, p_size, p_name, p_after) when (is_binary(p_before) or is_nil(p_before)) and (is_binary(p_size) or is_nil(p_size)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_after) or is_nil(p_after)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      HtmlTag.jinit(this)
      jinitfields(this)
        JR.rput(this, :before, p_before)
        JR.rput(this, :size, p_size)
        JR.rput(this, :name, p_name)
        JR.rput(this, :after, p_after)
        JR.rput(this, :options, BasicArrayListD.jnew())
    end)
  end


  def jm_addOption(this, p_key) when (is_binary(p_key) or is_nil(p_key)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :options), :jm_add, [p_key])
    end)
  end

  def jm_addOption(this, a1), do: JR.scall(HtmlTag, :jm_addOption, [this, a1])


  def jm_addOptions(this, p_fileName) when (is_binary(p_fileName) or is_nil(p_fileName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_lineReader = LineReader.jnew(p_fileName)
            JR.jwhile(fn -> JR.call(l_lineReader, :jm_hasNext, []) end, fn ->
                l_option = JR.call(l_lineReader, :jm_next, [])
                JR.call(this, :jm_addOption, [l_option])
            end)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(this, :jm_addOption, ["Error"])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_addOptions(this, a1), do: JR.scall(HtmlTag, :jm_addOptions, [this, a1])


  def jm_setSelected(this, p_selected) when (is_binary(p_selected) or is_nil(p_selected)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :selected, p_selected)
    end)
  end

  def jm_setSelected(this, a1), do: JR.scall(HtmlTag, :jm_setSelected, [this, a1])


  def jm_isMultiple(this) do
    _ = this
    JR.get(this, :isMultipleSelect)
  end


  def jm_setMultiple(this, p_value) when is_boolean(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :isMultipleSelect, p_value)
    end)
  end

  def jm_setMultiple(this, a1), do: JR.scall(HtmlTag, :jm_setMultiple, [this, a1])


  def jm_getOptions(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringUtil = StringUtil.jm_getInstance()
        JR.lset(f, :result, JR.get(l_stringUtil, :EMPTY_STRING))
        l_optionsArray = JR.call(JR.get(this, :options), :jm_toArray, [])
        l_optionsSize = JR.alength(l_optionsArray)
        (jloop_n70405 = fn jloop_n70405, l_i ->
          if (l_i < l_optionsSize) do
            l_value = JR.aget(l_optionsArray, l_i)
            if ((l_value != nil) && (JR.call(l_value, :jm_compareTo, [JR.get(l_stringUtil, :EMPTY_STRING)]) != 0)) do
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :STARTOPTION)))
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :END)))
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(l_value))
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :ENDOPTION)))
            end
            jloop_n70405.(jloop_n70405, JR.int32(l_i + 1))
          end
        end
        jloop_n70405.(jloop_n70405, 0))
        throw({:jreturn, JR.lget(f, :result)})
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
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :STARTSELECT)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :NAME)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :name)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str("\" "))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :SIZE)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :size)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str("\" "))
        (jloop_n71166 = fn jloop_n71166, l_i ->
          if (l_i < l_attributeSize) do
            l_key = JR.aget(l_attributeKeys, l_i)
            l_value = JR.call(JR.get(this, :otherAttributes), :jm_get, [l_key])
            if ((l_value != nil) && (JR.call(l_value, :jm_compareTo, [JR.get(l_stringUtil, :EMPTY_STRING)]) != 0)) do
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(l_key))
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str("=\""))
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(l_value))
                JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str("\" "))
            end
            jloop_n71166.(jloop_n71166, JR.int32(l_i + 1))
          end
        end
        jloop_n71166.(jloop_n71166, 0))
        if JR.call(this, :jm_isMultiple, []) do
            JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(" " <> JR.str(JR.get(this, :multiple)) <> " "))
        end
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :END)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(__MODULE__.jm_getOptions(this)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :ENDSELECT)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :after)))
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end
end


