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
# package org.allbinary.game.displayable.canvas

defmodule GameInputMappingCanvas do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GameCommandCanvas
  def jinterfaces(), do: [InputMappingInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initCommands), do: CommandListener
  def jparam_type(:jm_setSelectedAction), do: GameKey
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil

def jstatic_NAME(), do: "GameInputMappingCanvas"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)
def jstatic_DISPLAY(), do: JR.static_get(__MODULE__, :DISPLAY, fn -> nil end)
  def jstatic_set_DISPLAY(value), do: JR.static_put(__MODULE__, :DISPLAY, value)
def jstatic_DEFAULT(), do: JR.static_get(__MODULE__, :DEFAULT, fn -> nil end)
  def jstatic_set_DEFAULT(value), do: JR.static_put(__MODULE__, :DEFAULT, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :DISPLAY, fn -> jstatic_set_DISPLAY(Command.jnew("Controls", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 2)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :DEFAULT, fn -> jstatic_set_DEFAULT(Command.jnew("Default", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 2)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :paintable, nil)
    JR.put(this, :helpPaintable, nil)
    JR.put(this, :colorFillPaintable, nil)
    JR.put(this, :inputMapping, nil)
    JR.put(this, :NONE, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :selectedGameKey, nil)
    JR.put(this, :selectedInput, nil)
    JR.put(this, :inputFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        JR.rput(this, :NONE, JR.get(GameKeyFactory.jm_getInstance(), :NONE))
        
        JR.rput(this, :selectedGameKey, JR.get(this, :NONE))
        JR.rput(this, :selectedInput, JR.get(this, :NONE))
        JR.rput(this, :inputFactory, InputFactory.jm_getInstance())
    nil
  end


  def jnew(p_abeClientInformation, p_commandListener, p_allBinaryGameLayerManager, p_helpPaintable) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_abeClientInformation, p_commandListener, p_allBinaryGameLayerManager, p_helpPaintable)
    this
  end

  def jinit(this, p_abeClientInformation, p_commandListener, p_allBinaryGameLayerManager, p_helpPaintable) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GameCommandCanvas.jinit(this, p_commandListener, GameInputMappingCanvas.jstatic_NAME(), JR.call(p_allBinaryGameLayerManager, :jm_getBackgroundBasicColor, []), JR.call(p_allBinaryGameLayerManager, :jm_getForegroundBasicColor, []))
        GameInputMappingCanvas.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        if (p_helpPaintable == nil) do
            throw({:jexception, JR.exception("Exception", "Help Paintable Exception")})
        end
        JR.rput(this, :abeClientInformation, p_abeClientInformation)
        JR.rput(this, :helpPaintable, p_helpPaintable)
        JR.rput(this, :inputMapping, JR.call(PlatformInputMappingFactory.jm_getInstance(), :jm_getPersistentInputMappingInstance, []))
        JR.rput(this, :paintable, ProcessPaintable.jnew())
        JR.rput(this, :colorFillPaintable, JR.call(ColorFillPaintableFactory.jm_getInstance(), :jm_getInstance, [JR.call(p_allBinaryGameLayerManager, :jm_getBackgroundBasicColor, []), false]))
    end)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(GameCommandCanvas, :jm_close, [this])
        JR.call(JR.get(this, :paintable), :jm_process, [])
        JR.rput(this, :selectedGameKey, JR.get(this, :NONE))
        JR.rput(this, :selectedInput, JR.get(this, :NONE))
        JR.call(this, :jm_update, [])
    end)
  end


  def jm_initCommands(this, p_cmdListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_removeAllCommands, [])
        JR.call(this, :jm_addCommand, [JR.get(GameCommandsFactory.jm_getInstance(), :CLOSE_AND_SHOW_GAME_CANVAS)])
        JR.call(this, :jm_addCommand, [GameInputMappingCanvas.jstatic_DEFAULT()])
        JR.call(this, :jm_addCommand, [GameInputMappingInstructionsCanvas.jstatic_DISPLAY()])
        JR.call(this, :jm_setCommandListener, [p_cmdListener])
    end)
  end


  def jm_keyPressed(this, p_keyCode) when is_integer(p_keyCode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_keyPressedByDevice, [p_keyCode, 0])
    end)
  end

  def jm_keyPressed(this, a1), do: JR.scall(GameCommandCanvas, :jm_keyPressed, [this, a1])


  def jm_keyReleased(this, p_keyCode) when is_integer(p_keyCode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_keyReleasedByDevice, [p_keyCode, 0])
    end)
  end

  def jm_keyReleased(this, a1), do: JR.scall(GameCommandCanvas, :jm_keyReleased, [this, a1])


  def jm_keyRepeated(this, p_keyCode) when is_integer(p_keyCode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_keyRepeatedByDevice, [p_keyCode, 0])
    end)
  end

  def jm_keyRepeated(this, a1), do: JR.scall(GameCommandCanvas, :jm_keyRepeated, [this, a1])


  def jm_keyPressedByDevice(this, p_keyCode, p_deviceId) when is_integer(p_keyCode) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_addGameKey(this, p_keyCode, false)
        JR.scall(GameCommandCanvas, :jm_keyPressedByDevice, [this, p_keyCode, 0])
    end)
  end

  def jm_keyPressedByDevice(this, a1, a2), do: JR.scall(GameCommandCanvas, :jm_keyPressedByDevice, [this, a1, a2])


  def jm_addGameKey(this, p_keyCode, p_repeated) when is_integer(p_keyCode) and is_boolean(p_repeated) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Raw Device Key Code: "]), :jm_append, [J.Integer.jm_toHexString(p_keyCode)]), :jm_toString, []), this, JR.get(JR.get(this, :gameInputStrings), :ADD_KEY_EVENT)])
            l_gameKey = JR.call(JR.get(this, :inputToGameKeyMapping), :jm_getInstanceForCanvas, [this, p_keyCode])
            l_input = JR.call(JR.get(this, :inputFactory), :jm_getInstanceById, [p_keyCode])
            JR.call(this, :jm_processInputMapping, [l_gameKey, l_input])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["Key Event Error", this, JR.get(JR.get(this, :gameInputStrings), :ADD_KEY_EVENT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_addGameKey(this, a1, a2), do: JR.scall(GameCommandCanvas, :jm_addGameKey, [this, a1, a2])


  def jm_processInputMapping(this, p_gameKey, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Start Passed GameKey: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [p_gameKey])])
        JR.call(l_stringBuffer, :jm_append, [" Input: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [p_input])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
        if (JR.get(this, :selectedGameKey) != JR.get(this, :NONE)) do
            __MODULE__.jm_gameActionCrud(this, p_gameKey, p_input)
        else
            __MODULE__.jm_setSelectedAction(this, p_gameKey)
        end
    end)
  end


  def jm_setSelectedAction(this, p_gameKey) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Selected GameKey: "]), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [p_gameKey])]), :jm_toString, []), this, "setSelectedAction"])
        JR.rput(this, :selectedGameKey, p_gameKey)
        JR.rput(this, :selectedInput, JR.get(this, :NONE))
        JR.call(JR.get(this, :helpPaintable), :jm_update, [JR.get(this, :selectedGameKey), JR.get(this, :selectedInput)])
        JR.call(JR.get(this, :repaintBehavior), :jm_onChangeRepaint, [this])
    end)
  end


  def jm_gameActionCrud(this, p_gameKey, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Start GameKey: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.get(this, :selectedGameKey)])])
        JR.call(l_stringBuffer, :jm_append, [" Input: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.get(this, :selectedInput)])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "gameActionCrud"])
        if (JR.get(this, :selectedInput) == JR.get(this, :NONE)) do
            l_list = JR.call(JR.call(JR.get(this, :inputMapping), :jm_getInputMapping, []), :jm_getMappedInput, [JR.get(this, :selectedGameKey)])
            l_isInputAlreadyMappedToSelectedAction = JR.call(l_list, :jm_contains, [p_input])
            if l_isInputAlreadyMappedToSelectedAction do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Already Mapped Input: "]), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [p_input])]), :jm_toString, []), this, "gameActionCrud"])
                JR.rput(this, :selectedInput, p_input)
                JR.call(JR.get(this, :helpPaintable), :jm_update, [JR.get(this, :selectedGameKey), JR.get(this, :selectedInput)])
                JR.call(JR.get(this, :repaintBehavior), :jm_onChangeRepaint, [this])
            else
                __MODULE__.jm_addNewMapping(this, p_gameKey, p_input)
            end
        else
            if JR.call(JR.get(this, :inputMapping), :jm_isDelete, [p_input]) do
            __MODULE__.jm_deleteCurrentMapping(this)
        else
            __MODULE__.jm_setSelectedAction(this, p_gameKey)
        end
        end
    end)
  end


  def jm_addNewMapping(this, p_gameKey, p_input) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_METHOD_NAME = "addNewMapping"
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, l_METHOD_NAME])
        l_isInputAlreadyMapped = JR.call(JR.call(JR.get(this, :inputMapping), :jm_getInputMapping, []), :jm_isMapped, [p_input])
        if (!l_isInputAlreadyMapped && !JR.call(JR.get(this, :inputMapping), :jm_isSystemInput, [p_input])) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["Add Key Mapping : GameKey: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.get(this, :selectedGameKey)])])
            JR.call(l_stringBuffer, :jm_append, [" Input: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.get(this, :selectedInput)])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, l_METHOD_NAME])
            JR.call(JR.call(JR.get(this, :inputMapping), :jm_getInputMapping, []), :jm_add, [JR.get(this, :selectedGameKey), p_input])
            JR.rput(this, :selectedInput, p_input)
            JR.call(this, :jm_update, [])
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to", this, l_METHOD_NAME])
            __MODULE__.jm_setSelectedAction(this, p_gameKey)
        end
    end)
  end


  def jm_deleteCurrentMapping(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_METHOD_NAME = "deleteCurrentMapping"
        l_list = JR.call(JR.call(JR.get(this, :inputMapping), :jm_getInputMapping, []), :jm_getMappedInput, [JR.get(this, :selectedGameKey)])
        if (JR.call(l_list, :jm_size, []) > 1) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, ["Start GameKey: "])
            JR.call(l_stringBuffer, :jm_append, ["Remove Key Mapping: GameKey: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.get(this, :selectedGameKey)])])
            JR.call(l_stringBuffer, :jm_append, [" Input: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.get(this, :selectedInput)])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, l_METHOD_NAME])
            JR.call(JR.call(JR.get(this, :inputMapping), :jm_getInputMapping, []), :jm_remove, [JR.get(this, :selectedGameKey), JR.get(this, :selectedInput)])
            JR.rput(this, :selectedInput, JR.get(this, :NONE))
            JR.call(this, :jm_update, [])
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Can't Remove Last Key Mapping", this, l_METHOD_NAME])
        end
    end)
  end


  def jm_setDefault(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :inputMapping), :jm_setDefault, [JR.get(this, :abeClientInformation)])
        JR.call(JR.get(this, :helpPaintable), :jm_update, [JR.get(this, :NONE), JR.get(this, :NONE)])
        JR.call(JR.get(this, :repaintBehavior), :jm_onChangeRepaint, [this])
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :inputMapping), :jm_update, [JR.get(this, :abeClientInformation)])
        JR.call(JR.get(this, :helpPaintable), :jm_update, [JR.get(this, :selectedGameKey), JR.get(this, :selectedInput)])
        JR.call(JR.get(this, :repaintBehavior), :jm_onChangeRepaint, [this])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :colorFillPaintable), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :helpPaintable), :jm_paint, [p_graphics])
        JR.call(JR.get(this, :paintable), :jm_paint, [p_graphics])
        JR.scall(GameCommandCanvas, :jm_paint, [this, p_graphics])
    end)
  end
end


