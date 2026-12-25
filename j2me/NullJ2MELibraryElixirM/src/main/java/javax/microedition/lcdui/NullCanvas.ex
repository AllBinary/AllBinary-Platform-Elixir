# Generated Code Do Not Modify
# package javax.microedition.lcdui

defmodule NullCanvas do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MidpCanvas
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isCommand), do: Command
  def jparam_type(:jm_addCommand), do: Command
  def jparam_type(:jm_removeCommand), do: Command
  def jparam_type(:jm_setCommandListener), do: CommandListener
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil

def jstatic_NULL_CANVAS(), do: JR.static_get(__MODULE__, :NULL_CANVAS, fn -> nil end)
  def jstatic_set_NULL_CANVAS(value), do: JR.static_put(__MODULE__, :NULL_CANVAS, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_CANVAS, fn -> jstatic_set_NULL_CANVAS(NullCanvas.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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
      MidpCanvas.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_setFullScreenMode(this, p_mode) when is_boolean(p_mode) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setFullScreenMode(this, a1), do: JR.scall(MidpCanvas, :jm_setFullScreenMode, [this, a1])


  def jm_sizeChanged(this, p_w, p_h) when is_integer(p_w) and is_integer(p_h) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_sizeChanged(this, a1, a2), do: JR.scall(MidpCanvas, :jm_sizeChanged, [this, a1, a2])


  def jm_getCommandStack(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_isCommand(this, p_command) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_addCommand(this, p_command) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_removeCommand(this, p_command) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_removeAllCommands(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setCommandListener(this, p_l) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getCustomCommandListener(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_isPaused(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_removePauseCommand(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_pause(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_unPause(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_destroy(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setPaused(this, p_isPaused) when is_boolean(p_isPaused) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_setPaused(this, a1), do: JR.scall(MidpCanvas, :jm_setPaused, [this, a1])


  def jm_pointerDragged(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_pointerDragged(this, a1, a2), do: JR.scall(MidpCanvas, :jm_pointerDragged, [this, a1, a2])


  def jm_pointerPressed(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_pointerPressed(this, a1, a2), do: JR.scall(MidpCanvas, :jm_pointerPressed, [this, a1, a2])


  def jm_pointerReleased(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_pointerReleased(this, a1, a2), do: JR.scall(MidpCanvas, :jm_pointerReleased, [this, a1, a2])
end


