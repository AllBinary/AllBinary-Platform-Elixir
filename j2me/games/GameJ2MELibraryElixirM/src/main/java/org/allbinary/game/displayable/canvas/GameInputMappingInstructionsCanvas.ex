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

defmodule GameInputMappingInstructionsCanvas do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GameCommandCanvas
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initCommands), do: CommandListener
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil

def jstatic_DISPLAY(), do: JR.static_get(__MODULE__, :DISPLAY, fn -> nil end)
  def jstatic_set_DISPLAY(value), do: JR.static_put(__MODULE__, :DISPLAY, value)
def jstatic_CLOSE(), do: JR.static_get(__MODULE__, :CLOSE, fn -> nil end)
  def jstatic_set_CLOSE(value), do: JR.static_put(__MODULE__, :CLOSE, value)
def jstatic_NAME(), do: "GameInputMappingInstructionsCanvas"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :DISPLAY, fn -> jstatic_set_DISPLAY(Command.jnew("Help", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :CLOSE, fn -> jstatic_set_CLOSE(Command.jnew("Close", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), Command.jstatic_SCREEN(), 1)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :drawStringUtil, nil)
    JR.put(this, :TITLE, nil)
    JR.put(this, :instructions, nil)
    JR.put(this, :colorFillPaintable, nil)
    JR.put(this, :anchor, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :drawStringUtil, DrawStringUtil.jm_getInstance())
        JR.rput(this, :TITLE, "Input Instructions")
        JR.rput(this, :instructions, JR.afrom(["Add Input Mapping:", "1. Select the desired action by generating a currently defined input for a given action.", "(Example: Press the '1' key to select the Fire action)", "2. Make the newly desired input for the selected action.", "(Example: Press 'f' to add it to the selected action)", "Note: If the input is already mapped to another action then it will not be added. You", "will need to deleted from the other action before adding it to another.", "Warning: Not all keys map for a given platform and show as Unknown.", JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), "Remove Input Mapping:", "1. Select the desired action by generating a currently defined input for a given action.", "(Example: Press the key '1' to select the Fire action)", "2. Select a mapped input for the selected action.", "(Example: Press the key '1' to select the '1' key input for the selected Fire action)", "3. Press the Delete Key."]))
        
        JR.put(this, :anchor, Anchor.jstatic_TOP_LEFT())
    nil
  end


  def jnew(p_commandListener, p_allBinaryGameLayerManager) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_commandListener, p_allBinaryGameLayerManager)
    this
  end

  def jinit(this, p_commandListener, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GameCommandCanvas.jinit(this, p_commandListener, GameInputMappingInstructionsCanvas.jstatic_NAME(), JR.call(p_allBinaryGameLayerManager, :jm_getBackgroundBasicColor, []), JR.call(p_allBinaryGameLayerManager, :jm_getForegroundBasicColor, []))
        GameInputMappingInstructionsCanvas.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.rput(this, :colorFillPaintable, JR.call(ColorFillPaintableFactory.jm_getInstance(), :jm_getInstance, [JR.call(p_allBinaryGameLayerManager, :jm_getBackgroundBasicColor, []), false]))
    end)
  end


  def jm_initCommands(this, p_cmdListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_removeAllCommands, [])
        JR.call(this, :jm_addCommand, [GameInputMappingInstructionsCanvas.jstatic_CLOSE()])
        JR.call(this, :jm_setCommandListener, [p_cmdListener])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        JR.call(JR.get(this, :colorFillPaintable), :jm_paint, [p_graphics])
        l_halfWidth = JR.call(JR.get(this, :displayInfo), :jm_getLastHalfWidth, [])
        l_beginWidth = (Bitwise.bsr(JR.call(JR.call(p_graphics, :jm_getFont, []), :jm_stringWidth, [JR.get(this, :TITLE)]), 1))
        JR.call(p_graphics, :jm_setColor, [JR.get(this, :foregroundColor)])
        JR.call(p_graphics, :jm_drawString, [JR.get(this, :TITLE), JR.int32(l_halfWidth - l_beginWidth), JR.get(this, :fontHeight), JR.get(this, :anchor)])
        JR.call(JR.get(this, :drawStringUtil), :jm_drawCenterStrings, [p_graphics, JR.get(this, :instructions), JR.call(JR.get(this, :displayInfo), :jm_getLastWidth, []), JR.get(this, :fontHeight), l_halfWidth, (3 * JR.get(this, :fontHeight))])
        JR.scall(GameCommandCanvas, :jm_paint, [this, p_graphics])
    end)
  end
end


