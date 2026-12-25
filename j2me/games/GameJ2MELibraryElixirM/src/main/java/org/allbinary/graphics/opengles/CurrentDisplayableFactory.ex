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
# package org.allbinary.graphics.opengles

defmodule CurrentDisplayableFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setMyCanvas), do: MyCanvas
  def jparam_type(:jm_setDisplayable), do: Displayable
  def jparam_type(:jm_setOpenGlReadydisplayable), do: Displayable
  def jparam_type(:jm_setRunnable), do: GameRunnable
  def jparam_type(:jm_setUsedRunnable), do: GameRunnable
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CurrentDisplayableFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    JR.put(this, :canvasStrings, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :SET_DISPLAYABLE, nil)
    JR.put(this, :SET_RUNNABLE, nil)
    JR.put(this, :CLEAR_RUNNABLE, nil)
    JR.put(this, :SET_USED_RUNNABLE, nil)
    JR.put(this, :RUNNABLE, nil)
    JR.put(this, :RUNNABLE_WAS_ALREADY_IN_USE, nil)
    JR.put(this, :DEFAULT_CHILD_NAME_LIST, nil)
    JR.put(this, :displayable, nil)
    JR.put(this, :openGlReadydisplayable, nil)
    JR.put(this, :runnable, nil)
    JR.put(this, :usedRunnable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :canvasStrings, CanvasStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :SET_DISPLAYABLE, "setDisplayable")
        JR.rput(this, :SET_RUNNABLE, "setRunnable")
        JR.rput(this, :CLEAR_RUNNABLE, "clearRunnable")
        JR.rput(this, :SET_USED_RUNNABLE, "setUsedRunnable")
        JR.rput(this, :RUNNABLE, "Runnable: ")
        JR.rput(this, :RUNNABLE_WAS_ALREADY_IN_USE, "Runnable was already in use: ")
        JR.rput(this, :DEFAULT_CHILD_NAME_LIST, BasicArrayListD.jnew())
        JR.rput(this, :displayable, NullDisplayable.jm_getInstance())
        JR.rput(this, :openGlReadydisplayable, NullDisplayable.jm_getInstance())
        JR.rput(this, :runnable, NullWaitGameRunnable.jm_getInstance())
        JR.rput(this, :usedRunnable, NullWaitGameRunnable.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    CurrentDisplayableFactory.jstatic_instance()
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
        JR.call(JR.get(this, :DEFAULT_CHILD_NAME_LIST), :jm_add, [JR.get(JR.get(this, :canvasStrings), :ABOUT)])
        JR.call(JR.get(this, :DEFAULT_CHILD_NAME_LIST), :jm_add, [JR.get(JR.get(this, :canvasStrings), :OPTIONS)])
        JR.call(JR.get(this, :DEFAULT_CHILD_NAME_LIST), :jm_add, [GameInputMappingCanvas.jstatic_NAME()])
        JR.call(JR.get(this, :DEFAULT_CHILD_NAME_LIST), :jm_add, [GameInputMappingInstructionsCanvas.jstatic_NAME()])
        JR.call(JR.get(this, :DEFAULT_CHILD_NAME_LIST), :jm_add, [HighScoresCanvas.jstatic_NAME()])
    end)
  end


  def jm_setMyCanvas(this, p_displayable) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.instance_of(JR.get(this, :displayable), MyCanvas) do
            if JR.call(p_displayable, :jm_hasChild, [JR.get(this, :displayable)]) do
                PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Child Displayable is already set for: "]), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [p_displayable])]), :jm_toString, []), this, JR.get(this, :SET_DISPLAYABLE))
                throw({:jreturn, nil})
            end
        end
        JR.call(this, :jm_setDisplayable, [p_displayable])
    end)
  end


  def jm_setDisplayable(this, p_displayable) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :displayable, p_displayable)
        JR.call(this, :jm_setOpenGlReadydisplayable, [p_displayable])
    end)
  end


  def jm_setOpenGlReadydisplayable(this, p_openGlReadydisplayable) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :openGlReadydisplayable, p_openGlReadydisplayable)
        __MODULE__.jm_update(this)
    end)
  end


  def jm_getOpenGlReadydisplayable(this) do
    _ = this
    JR.get(this, :openGlReadydisplayable)
  end


  def jm_setRunnable(this, p_runnable) do
    JR.method(fn ->
      _ = this
      _ = nil
        PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :RUNNABLE)]), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [p_runnable])]), :jm_toString, []), this, JR.get(this, :SET_RUNNABLE))
        JR.rput(this, :runnable, p_runnable)
        if (JR.get(this, :usedRunnable) != JR.get(this, :runnable)) do
            __MODULE__.jm_update(this)
        else
            PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :RUNNABLE_WAS_ALREADY_IN_USE)]), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [p_runnable])]), :jm_toString, []), this, JR.get(this, :SET_RUNNABLE))
        end
    end)
  end


  def jm_clearRunnable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :RUNNABLE)]), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [NullRunnable.jm_getInstance()])]), :jm_toString, []), this, JR.get(this, :CLEAR_RUNNABLE))
        JR.call(this, :jm_setUsedRunnable, [NullWaitGameRunnable.jm_getInstance()])
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(this, fn ->
            l_commonSeps = CommonSeps.jm_getInstance()
            l_features = Features.jm_getInstance()
            l_stringMaker = StringMaker.jnew()
            JR.call(l_stringMaker, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.get(this, :openGlReadydisplayable)])])
            if (SWTUtil.jstatic_isSWT() && !JR.call(l_features, :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)])) do
                PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [SWTUtil.jstatic_SWT()]), :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [JR.get(this, :RUNNABLE)]), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [NullRunnable.jm_getInstance()])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :UPDATE))
                JR.call(this, :jm_setUsedRunnable, [NullWaitGameRunnable.jm_getInstance()])
            else
                if J2MEUtil.jm_isHTML() do
                PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [JR.get(GraphicsStrings.jm_getInstance(), :HTML)]), :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [JR.get(this, :RUNNABLE)]), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.get(this, :runnable)])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :UPDATE))
                JR.call(this, :jm_setUsedRunnable, [JR.get(this, :runnable)])
            else
                if ((JR.instance_of(JR.get(this, :openGlReadydisplayable), DemoCanvas) || JR.instance_of(JR.get(this, :openGlReadydisplayable), AllBinaryGameCanvas)) || JR.call(l_features, :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)])) do
                PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [JR.call(JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL), :jm_toString, [])]), :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [JR.get(this, :RUNNABLE)]), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.get(this, :runnable)])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :UPDATE))
                JR.call(this, :jm_setUsedRunnable, [JR.get(this, :runnable)])
            else
                PreLogUtil.jm_put(JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.get(this, :RUNNABLE)]), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [NullRunnable.jm_getInstance()])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :UPDATE))
                JR.call(this, :jm_setUsedRunnable, [NullWaitGameRunnable.jm_getInstance()])
            end
            end
            end
        end)
    end)
  end


  def jm_getDisplayable(this) do
    _ = this
    JR.get(this, :displayable)
  end


  def jm_getUsedRunnable(this) do
    _ = this
    JR.get(this, :usedRunnable)
  end


  def jm_setUsedRunnable(this, p_usedRunnable) do
    JR.method(fn ->
      _ = this
      _ = nil
        PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :RUNNABLE)]), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.get(this, :runnable)])]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COLON_SEP)]), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [p_usedRunnable])]), :jm_toString, []), this, JR.get(this, :SET_USED_RUNNABLE))
        JR.rput(this, :usedRunnable, p_usedRunnable)
    end)
  end
end


