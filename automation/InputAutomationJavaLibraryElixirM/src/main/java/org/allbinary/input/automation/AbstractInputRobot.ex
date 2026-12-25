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
# package org.allbinary.input.automation

defmodule AbstractInputRobot do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_mouseMove), do: J.Point
  def jparam_type(:jm_mouseMoveToTarget), do: J.Rectangle
  def jparam_type(:jm_setHelpSet), do: HelpSet
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :helpSet, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_helpSet) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_helpSet)
    this
  end

  def jinit(this, p_helpSet) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        __MODULE__.jm_setHelpSet(this, p_helpSet)
    end)
  end


  def jm_getHelpSet(this) do
    _ = this
    JR.get(this, :helpSet)
  end


  def jm_mouseMove(this, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_mouseMove, [JR.get(p_point, :x), JR.get(p_point, :y)])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Moved Mouse To: x: " <> JR.str(JR.get(p_point, :x)) <> " y: " <> JR.str(JR.get(p_point, :y)), this, "moveMouse"])
    end)
  end


  def jm_mouseMoveToTarget(this, p_rectangle, p_x, p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_point = PointHelper.jm_getCenterPoint(p_rectangle)
        JR.call(this, :jm_mouseMove, [JR.add(JR.get(l_point, :x), p_x), JR.add(JR.get(l_point, :y), p_y)])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Moved Mouse To: x: " <> JR.str(JR.get(l_point, :x)) <> " y: " <> JR.str(JR.get(l_point, :y)) <> " in the middle of: " <> JR.str(p_rectangle), this, "moveMouseToTarget"])
    end)
  end


  def jm_mouseMoveToTarget(this, p_rectangle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_mouseMoveToTarget, [p_rectangle, 0, 0])
    end)
  end


  def jm_mouseMove(this, p_x, p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_setHelpSet(this, p_helpSet) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :helpSet, p_helpSet)
    end)
  end
end


