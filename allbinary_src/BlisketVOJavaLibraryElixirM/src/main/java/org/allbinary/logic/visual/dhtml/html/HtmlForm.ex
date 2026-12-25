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
# package org.allbinary.logic.visual.dhtml.html

defmodule HtmlForm do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addInput), do: HtmlInput
  def jparam_type(:jm_addTable), do: HtmlTable
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :FORMBEGIN, nil)
    JR.put(this, :END, nil)
    JR.put(this, :FORMEND, nil)
    JR.put(this, :ACTION, nil)
    JR.put(this, :GET, nil)
    JR.put(this, :POST, nil)
    JR.put(this, :METHODS, nil)
    JR.put(this, :METHOD, nil)
    JR.put(this, :method, nil)
    JR.put(this, :action, nil)
    JR.put(this, :inputs, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :FORMBEGIN, "<form ")
        JR.rput(this, :END, ">")
        JR.rput(this, :FORMEND, "</form>")
        JR.rput(this, :ACTION, "ACTION=\"")
        JR.rput(this, :GET, "GET\"")
        JR.rput(this, :POST, "POST\"")
        JR.rput(this, :METHODS, JR.afrom([JR.get(this, :GET), JR.get(this, :POST)]))
        JR.rput(this, :METHOD, "METHOD=\"")
        
        
        
    nil
  end


  def jnew(p_action) when (is_binary(p_action) or is_nil(p_action)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_action)
    this
  end

  def jinit(this, p_action) when (is_binary(p_action) or is_nil(p_action)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :action, p_action)
        JR.rput(this, :inputs, BasicArrayListD.jnew())
    end)
  end


  def jm_setPost(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :method, JR.get(this, :POST))
    end)
  end


  def jm_setGet(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :method, JR.get(this, :GET))
    end)
  end


  def jm_addInput(this, p_htmlInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :inputs), :jm_add, [p_htmlInput])
    end)
  end


  def jm_addTable(this, p_htmlTable) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :inputs), :jm_add, [p_htmlTable])
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringUtil = StringUtil.jm_getInstance()
        JR.lset(f, :result, JR.get(l_stringUtil, :EMPTY_STRING))
        l_inputArray = JR.call(JR.get(this, :inputs), :jm_toArray, [])
        l_inputSize = JR.alength(l_inputArray)
        JR.lset(f, :result, JR.get(this, :FORMBEGIN))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :METHOD)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :method)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str("\" "))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :ACTION)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :action)))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str("\" "))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :END)))
        (jloop_n69079 = fn jloop_n69079, l_i ->
          if (l_i < l_inputSize) do
            JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.call(JR.aget(l_inputArray, l_i), :jm_toString, [])))
            JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(" "))
            jloop_n69079.(jloop_n69079, JR.int32(l_i + 1))
          end
        end
        jloop_n69079.(jloop_n69079, 0))
        JR.lset(f, :result, JR.str(JR.lget(f, :result)) <> JR.str(JR.get(this, :FORMEND)))
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end
end


