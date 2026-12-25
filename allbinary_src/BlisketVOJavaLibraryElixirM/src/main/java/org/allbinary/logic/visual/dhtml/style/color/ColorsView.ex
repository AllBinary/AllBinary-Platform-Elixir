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
# package org.allbinary.logic.visual.dhtml.style.color

defmodule ColorsView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :commonPhoneStrings, nil)
    JR.put(this, :HEXRADIX, 0)
    JR.put(this, :MAX, 0)
    JR.put(this, :delta, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonPhoneStrings, CommonPhoneStrings.jm_getInstance())
        JR.put(this, :HEXRADIX, 16)
        JR.put(this, :MAX, 255)
        JR.put(this, :delta, 20)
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


  def jm_getColorNode(this, p_document, p_redIndex, p_greenIndex, p_blueIndex) when is_integer(p_redIndex) and is_integer(p_greenIndex) and is_integer(p_blueIndex) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hexColorStringBuffer = StringMaker.jnew()
        if (p_redIndex < JR.get(this, :HEXRADIX)) do
            JR.call(l_hexColorStringBuffer, :jm_append, [JR.get(JR.get(this, :commonPhoneStrings), :ZERO)])
        end
        JR.call(l_hexColorStringBuffer, :jm_append, [J.Integer.jm_toString(p_redIndex, JR.get(this, :HEXRADIX))])
        if (p_greenIndex < JR.get(this, :HEXRADIX)) do
            JR.call(l_hexColorStringBuffer, :jm_append, [JR.get(JR.get(this, :commonPhoneStrings), :ZERO)])
        end
        JR.call(l_hexColorStringBuffer, :jm_append, [J.Integer.jm_toString(p_greenIndex, JR.get(this, :HEXRADIX))])
        if (p_blueIndex < JR.get(this, :HEXRADIX)) do
            JR.call(l_hexColorStringBuffer, :jm_append, [JR.get(JR.get(this, :commonPhoneStrings), :ZERO)])
        end
        JR.call(l_hexColorStringBuffer, :jm_append, [J.Integer.jm_toString(p_blueIndex, JR.get(this, :HEXRADIX))])
        l_colorNode = ModDomHelper.jm_createNameValueNodes(p_document, JR.get(ColorData.jm_getInstance(), :NAME), JR.call(l_hexColorStringBuffer, :jm_toString, []))
        throw({:jreturn, l_colorNode})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_node = ModDomHelper.jm_createNameValueNodes(p_document, JR.get(ColorsData.jm_getInstance(), :NAME), "RGB Colors In Hex")
        l_blackNode = ModDomHelper.jm_createNameValueNodes(p_document, JR.get(ColorData.jm_getInstance(), :NAME), "000000")
        JR.call(l_node, :jm_appendChild, [l_blackNode])
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.get(this, :MAX)) end, fn -> JR.lset(f, :index, JR.int32(JR.lget(f, :index) + JR.get(this, :delta))) end, fn ->
            l_hexColorStringBuffer = StringMaker.jnew()
            if (JR.lget(f, :index) < JR.get(this, :HEXRADIX)) do
                JR.call(l_hexColorStringBuffer, :jm_append, [JR.get(JR.get(this, :commonPhoneStrings), :ZERO)])
            end
            JR.call(l_hexColorStringBuffer, :jm_append, [J.Integer.jm_toString(JR.lget(f, :index), JR.get(this, :HEXRADIX))])
            if (JR.lget(f, :index) < JR.get(this, :HEXRADIX)) do
                JR.call(l_hexColorStringBuffer, :jm_append, [JR.get(JR.get(this, :commonPhoneStrings), :ZERO)])
            end
            JR.call(l_hexColorStringBuffer, :jm_append, [J.Integer.jm_toString(JR.lget(f, :index), JR.get(this, :HEXRADIX))])
            if (JR.lget(f, :index) < JR.get(this, :HEXRADIX)) do
                JR.call(l_hexColorStringBuffer, :jm_append, [JR.get(JR.get(this, :commonPhoneStrings), :ZERO)])
            end
            JR.call(l_hexColorStringBuffer, :jm_append, [J.Integer.jm_toString(JR.lget(f, :index), JR.get(this, :HEXRADIX))])
            l_colorNode = ModDomHelper.jm_createNameValueNodes(p_document, JR.get(ColorData.jm_getInstance(), :NAME), JR.call(l_hexColorStringBuffer, :jm_toString, []))
            JR.call(l_node, :jm_appendChild, [l_colorNode])
        end)
        l_whiteNode = ModDomHelper.jm_createNameValueNodes(p_document, JR.get(ColorData.jm_getInstance(), :NAME), "FFFFFF")
        JR.call(l_node, :jm_appendChild, [l_whiteNode])
        JR.lset(f, :blueIndex, div(JR.get(this, :MAX), 2))
        JR.jfor(fn -> (JR.lget(f, :blueIndex) < JR.get(this, :MAX)) end, fn -> JR.lset(f, :blueIndex, JR.int32(JR.lget(f, :blueIndex) + JR.get(this, :delta))) end, fn ->
            JR.lset(f, :greenIndex, 0)
            JR.jfor(fn -> (JR.lget(f, :greenIndex) < div(JR.get(this, :MAX), 2)) end, fn -> JR.lset(f, :greenIndex, JR.int32(JR.lget(f, :greenIndex) + JR.get(this, :delta))) end, fn ->
                JR.lset(f, :redIndex, 0)
                JR.jfor(fn -> (JR.lget(f, :redIndex) < div(JR.get(this, :MAX), 2)) end, fn -> JR.lset(f, :redIndex, JR.int32(JR.lget(f, :redIndex) + JR.get(this, :delta))) end, fn ->
                    JR.call(l_node, :jm_appendChild, [JR.call(this, :jm_getColorNode, [p_document, JR.lget(f, :redIndex), JR.lget(f, :greenIndex), JR.lget(f, :blueIndex)])])
                end)
            end)
        end)
        JR.lset(f, :redIndex, div(JR.get(this, :MAX), 2))
        JR.jfor(fn -> (JR.lget(f, :redIndex) < JR.get(this, :MAX)) end, fn -> JR.lset(f, :redIndex, JR.int32(JR.lget(f, :redIndex) + JR.get(this, :delta))) end, fn ->
            JR.lset(f, :greenIndex, 0)
            JR.jfor(fn -> (JR.lget(f, :greenIndex) < div(JR.get(this, :MAX), 2)) end, fn -> JR.lset(f, :greenIndex, JR.int32(JR.lget(f, :greenIndex) + JR.get(this, :delta))) end, fn ->
                JR.lset(f, :blueIndex, 0)
                JR.jfor(fn -> (JR.lget(f, :blueIndex) < div(JR.get(this, :MAX), 2)) end, fn -> JR.lset(f, :blueIndex, JR.int32(JR.lget(f, :blueIndex) + JR.get(this, :delta))) end, fn ->
                    JR.call(l_node, :jm_appendChild, [JR.call(this, :jm_getColorNode, [p_document, JR.lget(f, :redIndex), JR.lget(f, :greenIndex), JR.lget(f, :blueIndex)])])
                end)
            end)
        end)
        JR.lset(f, :greenIndex, div(JR.get(this, :MAX), 2))
        JR.jfor(fn -> (JR.lget(f, :greenIndex) < JR.get(this, :MAX)) end, fn -> JR.lset(f, :greenIndex, JR.int32(JR.lget(f, :greenIndex) + JR.get(this, :delta))) end, fn ->
            JR.lset(f, :redIndex, 0)
            JR.jfor(fn -> (JR.lget(f, :redIndex) < div(JR.get(this, :MAX), 2)) end, fn -> JR.lset(f, :redIndex, JR.int32(JR.lget(f, :redIndex) + JR.get(this, :delta))) end, fn ->
                JR.lset(f, :blueIndex, 0)
                JR.jfor(fn -> (JR.lget(f, :blueIndex) < div(JR.get(this, :MAX), 2)) end, fn -> JR.lset(f, :blueIndex, JR.int32(JR.lget(f, :blueIndex) + JR.get(this, :delta))) end, fn ->
                    JR.call(l_node, :jm_appendChild, [JR.call(this, :jm_getColorNode, [p_document, JR.lget(f, :redIndex), JR.lget(f, :greenIndex), JR.lget(f, :blueIndex)])])
                end)
            end)
        end)
        JR.lset(f, :greenIndex, 0)
        JR.jfor(fn -> (JR.lget(f, :greenIndex) < JR.get(this, :MAX)) end, fn -> JR.lset(f, :greenIndex, JR.int32(JR.lget(f, :greenIndex) + JR.int32(2 * JR.get(this, :delta)))) end, fn ->
            JR.lset(f, :redIndex, 0)
            JR.jfor(fn -> (JR.lget(f, :redIndex) < JR.get(this, :MAX)) end, fn -> JR.lset(f, :redIndex, JR.int32(JR.lget(f, :redIndex) + JR.int32(2 * JR.get(this, :delta)))) end, fn ->
                JR.lset(f, :blueIndex, 0)
                JR.jfor(fn -> (JR.lget(f, :blueIndex) < JR.get(this, :MAX)) end, fn -> JR.lset(f, :blueIndex, JR.int32(JR.lget(f, :blueIndex) + JR.int32(2 * JR.get(this, :delta)))) end, fn ->
                    JR.call(l_node, :jm_appendChild, [JR.call(this, :jm_getColorNode, [p_document, JR.lget(f, :redIndex), JR.lget(f, :greenIndex), JR.lget(f, :blueIndex)])])
                end)
            end)
        end)
        throw({:jreturn, l_node})
    end)
  end
end


