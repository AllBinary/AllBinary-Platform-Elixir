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
# package org.allbinary.game.input

defmodule TestingInputSingleton do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryGameLayer
  def jinterfaces(), do: [GameInputInterface]
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initInputProcessorsForTestInput), do: TestInputInterface
  def jparam_type(:jm_processInput), do: AllBinaryLayerManager
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TestingInputSingleton.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :lockObject, nil)
    JR.put(this, :inputProcessorArray, nil)
    JR.put(this, :testInputPaintable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, SynchObject.jnew())
        JR.rput(this, :inputProcessorArray, JR.anew(JR.get(InputFactory.jm_getInstance(), :MAX), nil))
        JR.rput(this, :testInputPaintable, NullPaintable.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    TestingInputSingleton.jstatic_instance()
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
        AllBinaryGameLayer.jinit(this, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), RectangleFactory.jstatic_SINGLETON(), ViewPosition.jm_getInstanceD())
        TestingInputSingleton.jinitfields(this)
        GameInputProcessorUtil.jm_init(JR.get(this, :inputProcessorArray))
    end)
  end


  def jm_initInputProcessors(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_initInputProcessorsForTestInput(this, p_aTestInputInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_testInputInterface = p_aTestInputInterface
        JR.rput(this, :testInputPaintable, l_testInputInterface)
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_UP(), TestingInputSingleton_Anon_initInputProcessorsForTestInput_1.jnew(l_testInputInterface))
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_DOWN(), TestingInputSingleton_Anon_initInputProcessorsForTestInput_2.jnew(l_testInputInterface))
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_LEFT(), TestingInputSingleton_Anon_initInputProcessorsForTestInput_3.jnew(l_testInputInterface))
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_RIGHT(), TestingInputSingleton_Anon_initInputProcessorsForTestInput_4.jnew(l_testInputInterface))
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_KEY_NUM7(), TestingInputSingleton_Anon_initInputProcessorsForTestInput_5.jnew(l_testInputInterface))
        JR.aset(JR.get(this, :inputProcessorArray), MidpCanvas.jstatic_KEY_NUM9(), TestingInputSingleton_Anon_initInputProcessorsForTestInput_6.jnew(l_testInputInterface))
        GameInputProcessorUtil.jm_init(JR.get(this, :inputProcessorArray))
    end)
  end


  def jm_processInputList(this, p_allbinaryLayerManager, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.lset(f, :key, 0)
            JR.lset(f, :gameKeyEvent, nil)
            l_size = JR.call(p_list, :jm_size, [])
            (jloop_n73209 = fn jloop_n73209, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :gameKeyEvent, (JR.aget(JR.get(p_list, :objectArray), l_index)))
                JR.lset(f, :key, JR.call(JR.lget(f, :gameKeyEvent), :jm_getKey, []))
                JR.call(JR.aget(JR.get(this, :inputProcessorArray), JR.lget(f, :key)), :jm_processEvent, [p_allbinaryLayerManager, GameKeyEvent.jstatic_NONE()])
                jloop_n73209.(jloop_n73209, JR.int32(l_index + 1))
              end
            end
            jloop_n73209.(jloop_n73209, 0))
        end)
    end)
  end


  def jm_processInput(this, p_allbinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(this, :jm_processInputList, [p_allbinaryLayerManager, JR.call(this, :jm_getGameKeyEventList, [])])
            JR.call(JR.call(this, :jm_getGameKeyEventList, []), :jm_clear, [])
        end)
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :testInputPaintable), :jm_paint, [p_graphics])
    end)
  end


  def jm_implmentsGameInputInterface(this) do
    _ = this
    true
  end
end


