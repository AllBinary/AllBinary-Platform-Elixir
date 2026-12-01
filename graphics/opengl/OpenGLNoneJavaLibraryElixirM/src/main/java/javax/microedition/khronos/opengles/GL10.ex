# Generated Code Do Not Modify
# package javax.microedition.khronos.opengles

defmodule GL10 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [GL]
  def jparam_type(:jm_glLoadMatrixf), do: FloatBuffer
  def jparam_type(:jm_glMultMatrixf), do: FloatBuffer
  def jparam_type(_), do: nil

def jstatic_GL_ADD(), do: JR.static_get(__MODULE__, :GL_ADD, fn -> 260 end)
  def jstatic_set_GL_ADD(value), do: JR.static_put(__MODULE__, :GL_ADD, value)
def jstatic_GL_ALIASED_LINE_WIDTH_RANGE(), do: JR.static_get(__MODULE__, :GL_ALIASED_LINE_WIDTH_RANGE, fn -> 33902 end)
  def jstatic_set_GL_ALIASED_LINE_WIDTH_RANGE(value), do: JR.static_put(__MODULE__, :GL_ALIASED_LINE_WIDTH_RANGE, value)
def jstatic_GL_ALIASED_POINT_SIZE_RANGE(), do: JR.static_get(__MODULE__, :GL_ALIASED_POINT_SIZE_RANGE, fn -> 33901 end)
  def jstatic_set_GL_ALIASED_POINT_SIZE_RANGE(value), do: JR.static_put(__MODULE__, :GL_ALIASED_POINT_SIZE_RANGE, value)
def jstatic_GL_ALPHA(), do: JR.static_get(__MODULE__, :GL_ALPHA, fn -> 6406 end)
  def jstatic_set_GL_ALPHA(value), do: JR.static_put(__MODULE__, :GL_ALPHA, value)
def jstatic_GL_ALPHA_BITS(), do: JR.static_get(__MODULE__, :GL_ALPHA_BITS, fn -> 3413 end)
  def jstatic_set_GL_ALPHA_BITS(value), do: JR.static_put(__MODULE__, :GL_ALPHA_BITS, value)
def jstatic_GL_ALPHA_TEST(), do: JR.static_get(__MODULE__, :GL_ALPHA_TEST, fn -> 3008 end)
  def jstatic_set_GL_ALPHA_TEST(value), do: JR.static_put(__MODULE__, :GL_ALPHA_TEST, value)
def jstatic_GL_ALWAYS(), do: JR.static_get(__MODULE__, :GL_ALWAYS, fn -> 519 end)
  def jstatic_set_GL_ALWAYS(value), do: JR.static_put(__MODULE__, :GL_ALWAYS, value)
def jstatic_GL_AMBIENT(), do: JR.static_get(__MODULE__, :GL_AMBIENT, fn -> 4608 end)
  def jstatic_set_GL_AMBIENT(value), do: JR.static_put(__MODULE__, :GL_AMBIENT, value)
def jstatic_GL_AMBIENT_AND_DIFFUSE(), do: JR.static_get(__MODULE__, :GL_AMBIENT_AND_DIFFUSE, fn -> 5634 end)
  def jstatic_set_GL_AMBIENT_AND_DIFFUSE(value), do: JR.static_put(__MODULE__, :GL_AMBIENT_AND_DIFFUSE, value)
def jstatic_GL_AND(), do: JR.static_get(__MODULE__, :GL_AND, fn -> 5377 end)
  def jstatic_set_GL_AND(value), do: JR.static_put(__MODULE__, :GL_AND, value)
def jstatic_GL_AND_INVERTED(), do: JR.static_get(__MODULE__, :GL_AND_INVERTED, fn -> 5380 end)
  def jstatic_set_GL_AND_INVERTED(value), do: JR.static_put(__MODULE__, :GL_AND_INVERTED, value)
def jstatic_GL_AND_REVERSE(), do: JR.static_get(__MODULE__, :GL_AND_REVERSE, fn -> 5378 end)
  def jstatic_set_GL_AND_REVERSE(value), do: JR.static_put(__MODULE__, :GL_AND_REVERSE, value)
def jstatic_GL_BACK(), do: JR.static_get(__MODULE__, :GL_BACK, fn -> 1029 end)
  def jstatic_set_GL_BACK(value), do: JR.static_put(__MODULE__, :GL_BACK, value)
def jstatic_GL_BLEND(), do: JR.static_get(__MODULE__, :GL_BLEND, fn -> 3042 end)
  def jstatic_set_GL_BLEND(value), do: JR.static_put(__MODULE__, :GL_BLEND, value)
def jstatic_GL_BLUE_BITS(), do: JR.static_get(__MODULE__, :GL_BLUE_BITS, fn -> 3412 end)
  def jstatic_set_GL_BLUE_BITS(value), do: JR.static_put(__MODULE__, :GL_BLUE_BITS, value)
def jstatic_GL_BYTE(), do: JR.static_get(__MODULE__, :GL_BYTE, fn -> 5120 end)
  def jstatic_set_GL_BYTE(value), do: JR.static_put(__MODULE__, :GL_BYTE, value)
def jstatic_GL_CCW(), do: JR.static_get(__MODULE__, :GL_CCW, fn -> 2305 end)
  def jstatic_set_GL_CCW(value), do: JR.static_put(__MODULE__, :GL_CCW, value)
def jstatic_GL_CLAMP_TO_EDGE(), do: JR.static_get(__MODULE__, :GL_CLAMP_TO_EDGE, fn -> 33071 end)
  def jstatic_set_GL_CLAMP_TO_EDGE(value), do: JR.static_put(__MODULE__, :GL_CLAMP_TO_EDGE, value)
def jstatic_GL_CLEAR(), do: JR.static_get(__MODULE__, :GL_CLEAR, fn -> 5376 end)
  def jstatic_set_GL_CLEAR(value), do: JR.static_put(__MODULE__, :GL_CLEAR, value)
def jstatic_GL_COLOR_ARRAY(), do: JR.static_get(__MODULE__, :GL_COLOR_ARRAY, fn -> 32886 end)
  def jstatic_set_GL_COLOR_ARRAY(value), do: JR.static_put(__MODULE__, :GL_COLOR_ARRAY, value)
def jstatic_GL_COLOR_BUFFER_BIT(), do: JR.static_get(__MODULE__, :GL_COLOR_BUFFER_BIT, fn -> 16384 end)
  def jstatic_set_GL_COLOR_BUFFER_BIT(value), do: JR.static_put(__MODULE__, :GL_COLOR_BUFFER_BIT, value)
def jstatic_GL_COLOR_LOGIC_OP(), do: JR.static_get(__MODULE__, :GL_COLOR_LOGIC_OP, fn -> 3058 end)
  def jstatic_set_GL_COLOR_LOGIC_OP(value), do: JR.static_put(__MODULE__, :GL_COLOR_LOGIC_OP, value)
def jstatic_GL_COLOR_MATERIAL(), do: JR.static_get(__MODULE__, :GL_COLOR_MATERIAL, fn -> 2903 end)
  def jstatic_set_GL_COLOR_MATERIAL(value), do: JR.static_put(__MODULE__, :GL_COLOR_MATERIAL, value)
def jstatic_GL_COMPRESSED_TEXTURE_FORMATS(), do: JR.static_get(__MODULE__, :GL_COMPRESSED_TEXTURE_FORMATS, fn -> 34467 end)
  def jstatic_set_GL_COMPRESSED_TEXTURE_FORMATS(value), do: JR.static_put(__MODULE__, :GL_COMPRESSED_TEXTURE_FORMATS, value)
def jstatic_GL_CONSTANT_ATTENUATION(), do: JR.static_get(__MODULE__, :GL_CONSTANT_ATTENUATION, fn -> 4615 end)
  def jstatic_set_GL_CONSTANT_ATTENUATION(value), do: JR.static_put(__MODULE__, :GL_CONSTANT_ATTENUATION, value)
def jstatic_GL_COPY(), do: JR.static_get(__MODULE__, :GL_COPY, fn -> 5379 end)
  def jstatic_set_GL_COPY(value), do: JR.static_put(__MODULE__, :GL_COPY, value)
def jstatic_GL_COPY_INVERTED(), do: JR.static_get(__MODULE__, :GL_COPY_INVERTED, fn -> 5388 end)
  def jstatic_set_GL_COPY_INVERTED(value), do: JR.static_put(__MODULE__, :GL_COPY_INVERTED, value)
def jstatic_GL_CULL_FACE(), do: JR.static_get(__MODULE__, :GL_CULL_FACE, fn -> 2884 end)
  def jstatic_set_GL_CULL_FACE(value), do: JR.static_put(__MODULE__, :GL_CULL_FACE, value)
def jstatic_GL_CW(), do: JR.static_get(__MODULE__, :GL_CW, fn -> 2304 end)
  def jstatic_set_GL_CW(value), do: JR.static_put(__MODULE__, :GL_CW, value)
def jstatic_GL_DECAL(), do: JR.static_get(__MODULE__, :GL_DECAL, fn -> 8449 end)
  def jstatic_set_GL_DECAL(value), do: JR.static_put(__MODULE__, :GL_DECAL, value)
def jstatic_GL_DECR(), do: JR.static_get(__MODULE__, :GL_DECR, fn -> 7683 end)
  def jstatic_set_GL_DECR(value), do: JR.static_put(__MODULE__, :GL_DECR, value)
def jstatic_GL_DEPTH_BITS(), do: JR.static_get(__MODULE__, :GL_DEPTH_BITS, fn -> 3414 end)
  def jstatic_set_GL_DEPTH_BITS(value), do: JR.static_put(__MODULE__, :GL_DEPTH_BITS, value)
def jstatic_GL_DEPTH_BUFFER_BIT(), do: JR.static_get(__MODULE__, :GL_DEPTH_BUFFER_BIT, fn -> 256 end)
  def jstatic_set_GL_DEPTH_BUFFER_BIT(value), do: JR.static_put(__MODULE__, :GL_DEPTH_BUFFER_BIT, value)
def jstatic_GL_DEPTH_TEST(), do: JR.static_get(__MODULE__, :GL_DEPTH_TEST, fn -> 2929 end)
  def jstatic_set_GL_DEPTH_TEST(value), do: JR.static_put(__MODULE__, :GL_DEPTH_TEST, value)
def jstatic_GL_DIFFUSE(), do: JR.static_get(__MODULE__, :GL_DIFFUSE, fn -> 4609 end)
  def jstatic_set_GL_DIFFUSE(value), do: JR.static_put(__MODULE__, :GL_DIFFUSE, value)
def jstatic_GL_DITHER(), do: JR.static_get(__MODULE__, :GL_DITHER, fn -> 3024 end)
  def jstatic_set_GL_DITHER(value), do: JR.static_put(__MODULE__, :GL_DITHER, value)
def jstatic_GL_DONT_CARE(), do: JR.static_get(__MODULE__, :GL_DONT_CARE, fn -> 4352 end)
  def jstatic_set_GL_DONT_CARE(value), do: JR.static_put(__MODULE__, :GL_DONT_CARE, value)
def jstatic_GL_DST_ALPHA(), do: JR.static_get(__MODULE__, :GL_DST_ALPHA, fn -> 772 end)
  def jstatic_set_GL_DST_ALPHA(value), do: JR.static_put(__MODULE__, :GL_DST_ALPHA, value)
def jstatic_GL_DST_COLOR(), do: JR.static_get(__MODULE__, :GL_DST_COLOR, fn -> 774 end)
  def jstatic_set_GL_DST_COLOR(value), do: JR.static_put(__MODULE__, :GL_DST_COLOR, value)
def jstatic_GL_EMISSION(), do: JR.static_get(__MODULE__, :GL_EMISSION, fn -> 5632 end)
  def jstatic_set_GL_EMISSION(value), do: JR.static_put(__MODULE__, :GL_EMISSION, value)
def jstatic_GL_EQUAL(), do: JR.static_get(__MODULE__, :GL_EQUAL, fn -> 514 end)
  def jstatic_set_GL_EQUAL(value), do: JR.static_put(__MODULE__, :GL_EQUAL, value)
def jstatic_GL_EQUIV(), do: JR.static_get(__MODULE__, :GL_EQUIV, fn -> 5385 end)
  def jstatic_set_GL_EQUIV(value), do: JR.static_put(__MODULE__, :GL_EQUIV, value)
def jstatic_GL_EXP(), do: JR.static_get(__MODULE__, :GL_EXP, fn -> 2048 end)
  def jstatic_set_GL_EXP(value), do: JR.static_put(__MODULE__, :GL_EXP, value)
def jstatic_GL_EXP2(), do: JR.static_get(__MODULE__, :GL_EXP2, fn -> 2049 end)
  def jstatic_set_GL_EXP2(value), do: JR.static_put(__MODULE__, :GL_EXP2, value)
def jstatic_GL_EXTENSIONS(), do: JR.static_get(__MODULE__, :GL_EXTENSIONS, fn -> 7939 end)
  def jstatic_set_GL_EXTENSIONS(value), do: JR.static_put(__MODULE__, :GL_EXTENSIONS, value)
def jstatic_GL_FALSE(), do: JR.static_get(__MODULE__, :GL_FALSE, fn -> 0 end)
  def jstatic_set_GL_FALSE(value), do: JR.static_put(__MODULE__, :GL_FALSE, value)
def jstatic_GL_FASTEST(), do: JR.static_get(__MODULE__, :GL_FASTEST, fn -> 4353 end)
  def jstatic_set_GL_FASTEST(value), do: JR.static_put(__MODULE__, :GL_FASTEST, value)
def jstatic_GL_FIXED(), do: JR.static_get(__MODULE__, :GL_FIXED, fn -> 5132 end)
  def jstatic_set_GL_FIXED(value), do: JR.static_put(__MODULE__, :GL_FIXED, value)
def jstatic_GL_FLAT(), do: JR.static_get(__MODULE__, :GL_FLAT, fn -> 7424 end)
  def jstatic_set_GL_FLAT(value), do: JR.static_put(__MODULE__, :GL_FLAT, value)
def jstatic_GL_FLOAT(), do: JR.static_get(__MODULE__, :GL_FLOAT, fn -> 5126 end)
  def jstatic_set_GL_FLOAT(value), do: JR.static_put(__MODULE__, :GL_FLOAT, value)
def jstatic_GL_FOG(), do: JR.static_get(__MODULE__, :GL_FOG, fn -> 2912 end)
  def jstatic_set_GL_FOG(value), do: JR.static_put(__MODULE__, :GL_FOG, value)
def jstatic_GL_FOG_COLOR(), do: JR.static_get(__MODULE__, :GL_FOG_COLOR, fn -> 2918 end)
  def jstatic_set_GL_FOG_COLOR(value), do: JR.static_put(__MODULE__, :GL_FOG_COLOR, value)
def jstatic_GL_FOG_DENSITY(), do: JR.static_get(__MODULE__, :GL_FOG_DENSITY, fn -> 2914 end)
  def jstatic_set_GL_FOG_DENSITY(value), do: JR.static_put(__MODULE__, :GL_FOG_DENSITY, value)
def jstatic_GL_FOG_END(), do: JR.static_get(__MODULE__, :GL_FOG_END, fn -> 2916 end)
  def jstatic_set_GL_FOG_END(value), do: JR.static_put(__MODULE__, :GL_FOG_END, value)
def jstatic_GL_FOG_HINT(), do: JR.static_get(__MODULE__, :GL_FOG_HINT, fn -> 3156 end)
  def jstatic_set_GL_FOG_HINT(value), do: JR.static_put(__MODULE__, :GL_FOG_HINT, value)
def jstatic_GL_FOG_MODE(), do: JR.static_get(__MODULE__, :GL_FOG_MODE, fn -> 2917 end)
  def jstatic_set_GL_FOG_MODE(value), do: JR.static_put(__MODULE__, :GL_FOG_MODE, value)
def jstatic_GL_FOG_START(), do: JR.static_get(__MODULE__, :GL_FOG_START, fn -> 2915 end)
  def jstatic_set_GL_FOG_START(value), do: JR.static_put(__MODULE__, :GL_FOG_START, value)
def jstatic_GL_FRONT(), do: JR.static_get(__MODULE__, :GL_FRONT, fn -> 1028 end)
  def jstatic_set_GL_FRONT(value), do: JR.static_put(__MODULE__, :GL_FRONT, value)
def jstatic_GL_FRONT_AND_BACK(), do: JR.static_get(__MODULE__, :GL_FRONT_AND_BACK, fn -> 1032 end)
  def jstatic_set_GL_FRONT_AND_BACK(value), do: JR.static_put(__MODULE__, :GL_FRONT_AND_BACK, value)
def jstatic_GL_GEQUAL(), do: JR.static_get(__MODULE__, :GL_GEQUAL, fn -> 518 end)
  def jstatic_set_GL_GEQUAL(value), do: JR.static_put(__MODULE__, :GL_GEQUAL, value)
def jstatic_GL_GREATER(), do: JR.static_get(__MODULE__, :GL_GREATER, fn -> 516 end)
  def jstatic_set_GL_GREATER(value), do: JR.static_put(__MODULE__, :GL_GREATER, value)
def jstatic_GL_GREEN_BITS(), do: JR.static_get(__MODULE__, :GL_GREEN_BITS, fn -> 3411 end)
  def jstatic_set_GL_GREEN_BITS(value), do: JR.static_put(__MODULE__, :GL_GREEN_BITS, value)
def jstatic_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES(), do: JR.static_get(__MODULE__, :GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES, fn -> 35739 end)
  def jstatic_set_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES(value), do: JR.static_put(__MODULE__, :GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES, value)
def jstatic_GL_IMPLEMENTATION_COLOR_READ_TYPE_OES(), do: JR.static_get(__MODULE__, :GL_IMPLEMENTATION_COLOR_READ_TYPE_OES, fn -> 35738 end)
  def jstatic_set_GL_IMPLEMENTATION_COLOR_READ_TYPE_OES(value), do: JR.static_put(__MODULE__, :GL_IMPLEMENTATION_COLOR_READ_TYPE_OES, value)
def jstatic_GL_INCR(), do: JR.static_get(__MODULE__, :GL_INCR, fn -> 7682 end)
  def jstatic_set_GL_INCR(value), do: JR.static_put(__MODULE__, :GL_INCR, value)
def jstatic_GL_INVALID_ENUM(), do: JR.static_get(__MODULE__, :GL_INVALID_ENUM, fn -> 1280 end)
  def jstatic_set_GL_INVALID_ENUM(value), do: JR.static_put(__MODULE__, :GL_INVALID_ENUM, value)
def jstatic_GL_INVALID_OPERATION(), do: JR.static_get(__MODULE__, :GL_INVALID_OPERATION, fn -> 1282 end)
  def jstatic_set_GL_INVALID_OPERATION(value), do: JR.static_put(__MODULE__, :GL_INVALID_OPERATION, value)
def jstatic_GL_INVALID_VALUE(), do: JR.static_get(__MODULE__, :GL_INVALID_VALUE, fn -> 1281 end)
  def jstatic_set_GL_INVALID_VALUE(value), do: JR.static_put(__MODULE__, :GL_INVALID_VALUE, value)
def jstatic_GL_INVERT(), do: JR.static_get(__MODULE__, :GL_INVERT, fn -> 5386 end)
  def jstatic_set_GL_INVERT(value), do: JR.static_put(__MODULE__, :GL_INVERT, value)
def jstatic_GL_KEEP(), do: JR.static_get(__MODULE__, :GL_KEEP, fn -> 7680 end)
  def jstatic_set_GL_KEEP(value), do: JR.static_put(__MODULE__, :GL_KEEP, value)
def jstatic_GL_LEQUAL(), do: JR.static_get(__MODULE__, :GL_LEQUAL, fn -> 515 end)
  def jstatic_set_GL_LEQUAL(value), do: JR.static_put(__MODULE__, :GL_LEQUAL, value)
def jstatic_GL_LESS(), do: JR.static_get(__MODULE__, :GL_LESS, fn -> 513 end)
  def jstatic_set_GL_LESS(value), do: JR.static_put(__MODULE__, :GL_LESS, value)
def jstatic_GL_LIGHT_MODEL_AMBIENT(), do: JR.static_get(__MODULE__, :GL_LIGHT_MODEL_AMBIENT, fn -> 2899 end)
  def jstatic_set_GL_LIGHT_MODEL_AMBIENT(value), do: JR.static_put(__MODULE__, :GL_LIGHT_MODEL_AMBIENT, value)
def jstatic_GL_LIGHT_MODEL_TWO_SIDE(), do: JR.static_get(__MODULE__, :GL_LIGHT_MODEL_TWO_SIDE, fn -> 2898 end)
  def jstatic_set_GL_LIGHT_MODEL_TWO_SIDE(value), do: JR.static_put(__MODULE__, :GL_LIGHT_MODEL_TWO_SIDE, value)
def jstatic_GL_LIGHT0(), do: JR.static_get(__MODULE__, :GL_LIGHT0, fn -> 16384 end)
  def jstatic_set_GL_LIGHT0(value), do: JR.static_put(__MODULE__, :GL_LIGHT0, value)
def jstatic_GL_LIGHT1(), do: JR.static_get(__MODULE__, :GL_LIGHT1, fn -> 16385 end)
  def jstatic_set_GL_LIGHT1(value), do: JR.static_put(__MODULE__, :GL_LIGHT1, value)
def jstatic_GL_LIGHT2(), do: JR.static_get(__MODULE__, :GL_LIGHT2, fn -> 16386 end)
  def jstatic_set_GL_LIGHT2(value), do: JR.static_put(__MODULE__, :GL_LIGHT2, value)
def jstatic_GL_LIGHT3(), do: JR.static_get(__MODULE__, :GL_LIGHT3, fn -> 16387 end)
  def jstatic_set_GL_LIGHT3(value), do: JR.static_put(__MODULE__, :GL_LIGHT3, value)
def jstatic_GL_LIGHT4(), do: JR.static_get(__MODULE__, :GL_LIGHT4, fn -> 16388 end)
  def jstatic_set_GL_LIGHT4(value), do: JR.static_put(__MODULE__, :GL_LIGHT4, value)
def jstatic_GL_LIGHT5(), do: JR.static_get(__MODULE__, :GL_LIGHT5, fn -> 16389 end)
  def jstatic_set_GL_LIGHT5(value), do: JR.static_put(__MODULE__, :GL_LIGHT5, value)
def jstatic_GL_LIGHT6(), do: JR.static_get(__MODULE__, :GL_LIGHT6, fn -> 16390 end)
  def jstatic_set_GL_LIGHT6(value), do: JR.static_put(__MODULE__, :GL_LIGHT6, value)
def jstatic_GL_LIGHT7(), do: JR.static_get(__MODULE__, :GL_LIGHT7, fn -> 16391 end)
  def jstatic_set_GL_LIGHT7(value), do: JR.static_put(__MODULE__, :GL_LIGHT7, value)
def jstatic_GL_LIGHTING(), do: JR.static_get(__MODULE__, :GL_LIGHTING, fn -> 2896 end)
  def jstatic_set_GL_LIGHTING(value), do: JR.static_put(__MODULE__, :GL_LIGHTING, value)
def jstatic_GL_LINE_LOOP(), do: JR.static_get(__MODULE__, :GL_LINE_LOOP, fn -> 2 end)
  def jstatic_set_GL_LINE_LOOP(value), do: JR.static_put(__MODULE__, :GL_LINE_LOOP, value)
def jstatic_GL_LINE_SMOOTH(), do: JR.static_get(__MODULE__, :GL_LINE_SMOOTH, fn -> 2848 end)
  def jstatic_set_GL_LINE_SMOOTH(value), do: JR.static_put(__MODULE__, :GL_LINE_SMOOTH, value)
def jstatic_GL_LINE_SMOOTH_HINT(), do: JR.static_get(__MODULE__, :GL_LINE_SMOOTH_HINT, fn -> 3154 end)
  def jstatic_set_GL_LINE_SMOOTH_HINT(value), do: JR.static_put(__MODULE__, :GL_LINE_SMOOTH_HINT, value)
def jstatic_GL_LINE_STRIP(), do: JR.static_get(__MODULE__, :GL_LINE_STRIP, fn -> 3 end)
  def jstatic_set_GL_LINE_STRIP(value), do: JR.static_put(__MODULE__, :GL_LINE_STRIP, value)
def jstatic_GL_LINEAR(), do: JR.static_get(__MODULE__, :GL_LINEAR, fn -> 9729 end)
  def jstatic_set_GL_LINEAR(value), do: JR.static_put(__MODULE__, :GL_LINEAR, value)
def jstatic_GL_LINEAR_ATTENUATION(), do: JR.static_get(__MODULE__, :GL_LINEAR_ATTENUATION, fn -> 4616 end)
  def jstatic_set_GL_LINEAR_ATTENUATION(value), do: JR.static_put(__MODULE__, :GL_LINEAR_ATTENUATION, value)
def jstatic_GL_LINEAR_MIPMAP_LINEAR(), do: JR.static_get(__MODULE__, :GL_LINEAR_MIPMAP_LINEAR, fn -> 9987 end)
  def jstatic_set_GL_LINEAR_MIPMAP_LINEAR(value), do: JR.static_put(__MODULE__, :GL_LINEAR_MIPMAP_LINEAR, value)
def jstatic_GL_LINEAR_MIPMAP_NEAREST(), do: JR.static_get(__MODULE__, :GL_LINEAR_MIPMAP_NEAREST, fn -> 9985 end)
  def jstatic_set_GL_LINEAR_MIPMAP_NEAREST(value), do: JR.static_put(__MODULE__, :GL_LINEAR_MIPMAP_NEAREST, value)
def jstatic_GL_LINES(), do: JR.static_get(__MODULE__, :GL_LINES, fn -> 1 end)
  def jstatic_set_GL_LINES(value), do: JR.static_put(__MODULE__, :GL_LINES, value)
def jstatic_GL_LUMINANCE(), do: JR.static_get(__MODULE__, :GL_LUMINANCE, fn -> 6409 end)
  def jstatic_set_GL_LUMINANCE(value), do: JR.static_put(__MODULE__, :GL_LUMINANCE, value)
def jstatic_GL_LUMINANCE_ALPHA(), do: JR.static_get(__MODULE__, :GL_LUMINANCE_ALPHA, fn -> 6410 end)
  def jstatic_set_GL_LUMINANCE_ALPHA(value), do: JR.static_put(__MODULE__, :GL_LUMINANCE_ALPHA, value)
def jstatic_GL_MAX_ELEMENTS_INDICES(), do: JR.static_get(__MODULE__, :GL_MAX_ELEMENTS_INDICES, fn -> 33001 end)
  def jstatic_set_GL_MAX_ELEMENTS_INDICES(value), do: JR.static_put(__MODULE__, :GL_MAX_ELEMENTS_INDICES, value)
def jstatic_GL_MAX_ELEMENTS_VERTICES(), do: JR.static_get(__MODULE__, :GL_MAX_ELEMENTS_VERTICES, fn -> 33000 end)
  def jstatic_set_GL_MAX_ELEMENTS_VERTICES(value), do: JR.static_put(__MODULE__, :GL_MAX_ELEMENTS_VERTICES, value)
def jstatic_GL_MAX_LIGHTS(), do: JR.static_get(__MODULE__, :GL_MAX_LIGHTS, fn -> 3377 end)
  def jstatic_set_GL_MAX_LIGHTS(value), do: JR.static_put(__MODULE__, :GL_MAX_LIGHTS, value)
def jstatic_GL_MAX_MODELVIEW_STACK_DEPTH(), do: JR.static_get(__MODULE__, :GL_MAX_MODELVIEW_STACK_DEPTH, fn -> 3382 end)
  def jstatic_set_GL_MAX_MODELVIEW_STACK_DEPTH(value), do: JR.static_put(__MODULE__, :GL_MAX_MODELVIEW_STACK_DEPTH, value)
def jstatic_GL_MAX_PROJECTION_STACK_DEPTH(), do: JR.static_get(__MODULE__, :GL_MAX_PROJECTION_STACK_DEPTH, fn -> 3384 end)
  def jstatic_set_GL_MAX_PROJECTION_STACK_DEPTH(value), do: JR.static_put(__MODULE__, :GL_MAX_PROJECTION_STACK_DEPTH, value)
def jstatic_GL_MAX_TEXTURE_SIZE(), do: JR.static_get(__MODULE__, :GL_MAX_TEXTURE_SIZE, fn -> 3379 end)
  def jstatic_set_GL_MAX_TEXTURE_SIZE(value), do: JR.static_put(__MODULE__, :GL_MAX_TEXTURE_SIZE, value)
def jstatic_GL_MAX_TEXTURE_STACK_DEPTH(), do: JR.static_get(__MODULE__, :GL_MAX_TEXTURE_STACK_DEPTH, fn -> 3385 end)
  def jstatic_set_GL_MAX_TEXTURE_STACK_DEPTH(value), do: JR.static_put(__MODULE__, :GL_MAX_TEXTURE_STACK_DEPTH, value)
def jstatic_GL_MAX_TEXTURE_UNITS(), do: JR.static_get(__MODULE__, :GL_MAX_TEXTURE_UNITS, fn -> 34018 end)
  def jstatic_set_GL_MAX_TEXTURE_UNITS(value), do: JR.static_put(__MODULE__, :GL_MAX_TEXTURE_UNITS, value)
def jstatic_GL_MAX_VIEWPORT_DIMS(), do: JR.static_get(__MODULE__, :GL_MAX_VIEWPORT_DIMS, fn -> 3386 end)
  def jstatic_set_GL_MAX_VIEWPORT_DIMS(value), do: JR.static_put(__MODULE__, :GL_MAX_VIEWPORT_DIMS, value)
def jstatic_GL_MODELVIEW(), do: JR.static_get(__MODULE__, :GL_MODELVIEW, fn -> 5888 end)
  def jstatic_set_GL_MODELVIEW(value), do: JR.static_put(__MODULE__, :GL_MODELVIEW, value)
def jstatic_GL_MODULATE(), do: JR.static_get(__MODULE__, :GL_MODULATE, fn -> 8448 end)
  def jstatic_set_GL_MODULATE(value), do: JR.static_put(__MODULE__, :GL_MODULATE, value)
def jstatic_GL_MULTISAMPLE(), do: JR.static_get(__MODULE__, :GL_MULTISAMPLE, fn -> 32925 end)
  def jstatic_set_GL_MULTISAMPLE(value), do: JR.static_put(__MODULE__, :GL_MULTISAMPLE, value)
def jstatic_GL_NAND(), do: JR.static_get(__MODULE__, :GL_NAND, fn -> 5390 end)
  def jstatic_set_GL_NAND(value), do: JR.static_put(__MODULE__, :GL_NAND, value)
def jstatic_GL_NEAREST(), do: JR.static_get(__MODULE__, :GL_NEAREST, fn -> 9728 end)
  def jstatic_set_GL_NEAREST(value), do: JR.static_put(__MODULE__, :GL_NEAREST, value)
def jstatic_GL_NEAREST_MIPMAP_LINEAR(), do: JR.static_get(__MODULE__, :GL_NEAREST_MIPMAP_LINEAR, fn -> 9986 end)
  def jstatic_set_GL_NEAREST_MIPMAP_LINEAR(value), do: JR.static_put(__MODULE__, :GL_NEAREST_MIPMAP_LINEAR, value)
def jstatic_GL_NEAREST_MIPMAP_NEAREST(), do: JR.static_get(__MODULE__, :GL_NEAREST_MIPMAP_NEAREST, fn -> 9984 end)
  def jstatic_set_GL_NEAREST_MIPMAP_NEAREST(value), do: JR.static_put(__MODULE__, :GL_NEAREST_MIPMAP_NEAREST, value)
def jstatic_GL_NEVER(), do: JR.static_get(__MODULE__, :GL_NEVER, fn -> 512 end)
  def jstatic_set_GL_NEVER(value), do: JR.static_put(__MODULE__, :GL_NEVER, value)
def jstatic_GL_NICEST(), do: JR.static_get(__MODULE__, :GL_NICEST, fn -> 4354 end)
  def jstatic_set_GL_NICEST(value), do: JR.static_put(__MODULE__, :GL_NICEST, value)
def jstatic_GL_NO_ERROR(), do: JR.static_get(__MODULE__, :GL_NO_ERROR, fn -> 0 end)
  def jstatic_set_GL_NO_ERROR(value), do: JR.static_put(__MODULE__, :GL_NO_ERROR, value)
def jstatic_GL_NOOP(), do: JR.static_get(__MODULE__, :GL_NOOP, fn -> 5381 end)
  def jstatic_set_GL_NOOP(value), do: JR.static_put(__MODULE__, :GL_NOOP, value)
def jstatic_GL_NOR(), do: JR.static_get(__MODULE__, :GL_NOR, fn -> 5384 end)
  def jstatic_set_GL_NOR(value), do: JR.static_put(__MODULE__, :GL_NOR, value)
def jstatic_GL_NORMAL_ARRAY(), do: JR.static_get(__MODULE__, :GL_NORMAL_ARRAY, fn -> 32885 end)
  def jstatic_set_GL_NORMAL_ARRAY(value), do: JR.static_put(__MODULE__, :GL_NORMAL_ARRAY, value)
def jstatic_GL_NORMALIZE(), do: JR.static_get(__MODULE__, :GL_NORMALIZE, fn -> 2977 end)
  def jstatic_set_GL_NORMALIZE(value), do: JR.static_put(__MODULE__, :GL_NORMALIZE, value)
def jstatic_GL_NOTEQUAL(), do: JR.static_get(__MODULE__, :GL_NOTEQUAL, fn -> 517 end)
  def jstatic_set_GL_NOTEQUAL(value), do: JR.static_put(__MODULE__, :GL_NOTEQUAL, value)
def jstatic_GL_NUM_COMPRESSED_TEXTURE_FORMATS(), do: JR.static_get(__MODULE__, :GL_NUM_COMPRESSED_TEXTURE_FORMATS, fn -> 34466 end)
  def jstatic_set_GL_NUM_COMPRESSED_TEXTURE_FORMATS(value), do: JR.static_put(__MODULE__, :GL_NUM_COMPRESSED_TEXTURE_FORMATS, value)
def jstatic_GL_ONE(), do: JR.static_get(__MODULE__, :GL_ONE, fn -> 1 end)
  def jstatic_set_GL_ONE(value), do: JR.static_put(__MODULE__, :GL_ONE, value)
def jstatic_GL_ONE_MINUS_DST_ALPHA(), do: JR.static_get(__MODULE__, :GL_ONE_MINUS_DST_ALPHA, fn -> 773 end)
  def jstatic_set_GL_ONE_MINUS_DST_ALPHA(value), do: JR.static_put(__MODULE__, :GL_ONE_MINUS_DST_ALPHA, value)
def jstatic_GL_ONE_MINUS_DST_COLOR(), do: JR.static_get(__MODULE__, :GL_ONE_MINUS_DST_COLOR, fn -> 775 end)
  def jstatic_set_GL_ONE_MINUS_DST_COLOR(value), do: JR.static_put(__MODULE__, :GL_ONE_MINUS_DST_COLOR, value)
def jstatic_GL_ONE_MINUS_SRC_ALPHA(), do: JR.static_get(__MODULE__, :GL_ONE_MINUS_SRC_ALPHA, fn -> 771 end)
  def jstatic_set_GL_ONE_MINUS_SRC_ALPHA(value), do: JR.static_put(__MODULE__, :GL_ONE_MINUS_SRC_ALPHA, value)
def jstatic_GL_ONE_MINUS_SRC_COLOR(), do: JR.static_get(__MODULE__, :GL_ONE_MINUS_SRC_COLOR, fn -> 769 end)
  def jstatic_set_GL_ONE_MINUS_SRC_COLOR(value), do: JR.static_put(__MODULE__, :GL_ONE_MINUS_SRC_COLOR, value)
def jstatic_GL_OR(), do: JR.static_get(__MODULE__, :GL_OR, fn -> 5383 end)
  def jstatic_set_GL_OR(value), do: JR.static_put(__MODULE__, :GL_OR, value)
def jstatic_GL_OR_INVERTED(), do: JR.static_get(__MODULE__, :GL_OR_INVERTED, fn -> 5389 end)
  def jstatic_set_GL_OR_INVERTED(value), do: JR.static_put(__MODULE__, :GL_OR_INVERTED, value)
def jstatic_GL_OR_REVERSE(), do: JR.static_get(__MODULE__, :GL_OR_REVERSE, fn -> 5387 end)
  def jstatic_set_GL_OR_REVERSE(value), do: JR.static_put(__MODULE__, :GL_OR_REVERSE, value)
def jstatic_GL_OUT_OF_MEMORY(), do: JR.static_get(__MODULE__, :GL_OUT_OF_MEMORY, fn -> 1285 end)
  def jstatic_set_GL_OUT_OF_MEMORY(value), do: JR.static_put(__MODULE__, :GL_OUT_OF_MEMORY, value)
def jstatic_GL_PACK_ALIGNMENT(), do: JR.static_get(__MODULE__, :GL_PACK_ALIGNMENT, fn -> 3333 end)
  def jstatic_set_GL_PACK_ALIGNMENT(value), do: JR.static_put(__MODULE__, :GL_PACK_ALIGNMENT, value)
def jstatic_GL_PALETTE4_R5_G6_B5_OES(), do: JR.static_get(__MODULE__, :GL_PALETTE4_R5_G6_B5_OES, fn -> 35730 end)
  def jstatic_set_GL_PALETTE4_R5_G6_B5_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE4_R5_G6_B5_OES, value)
def jstatic_GL_PALETTE4_RGB5_A1_OES(), do: JR.static_get(__MODULE__, :GL_PALETTE4_RGB5_A1_OES, fn -> 35732 end)
  def jstatic_set_GL_PALETTE4_RGB5_A1_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE4_RGB5_A1_OES, value)
def jstatic_GL_PALETTE4_RGB8_OES(), do: JR.static_get(__MODULE__, :GL_PALETTE4_RGB8_OES, fn -> 35728 end)
  def jstatic_set_GL_PALETTE4_RGB8_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE4_RGB8_OES, value)
def jstatic_GL_PALETTE4_RGBA4_OES(), do: JR.static_get(__MODULE__, :GL_PALETTE4_RGBA4_OES, fn -> 35731 end)
  def jstatic_set_GL_PALETTE4_RGBA4_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE4_RGBA4_OES, value)
def jstatic_GL_PALETTE4_RGBA8_OES(), do: JR.static_get(__MODULE__, :GL_PALETTE4_RGBA8_OES, fn -> 35729 end)
  def jstatic_set_GL_PALETTE4_RGBA8_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE4_RGBA8_OES, value)
def jstatic_GL_PALETTE8_R5_G6_B5_OES(), do: JR.static_get(__MODULE__, :GL_PALETTE8_R5_G6_B5_OES, fn -> 35735 end)
  def jstatic_set_GL_PALETTE8_R5_G6_B5_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE8_R5_G6_B5_OES, value)
def jstatic_GL_PALETTE8_RGB5_A1_OES(), do: JR.static_get(__MODULE__, :GL_PALETTE8_RGB5_A1_OES, fn -> 35737 end)
  def jstatic_set_GL_PALETTE8_RGB5_A1_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE8_RGB5_A1_OES, value)
def jstatic_GL_PALETTE8_RGB8_OES(), do: JR.static_get(__MODULE__, :GL_PALETTE8_RGB8_OES, fn -> 35733 end)
  def jstatic_set_GL_PALETTE8_RGB8_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE8_RGB8_OES, value)
def jstatic_GL_PALETTE8_RGBA4_OES(), do: JR.static_get(__MODULE__, :GL_PALETTE8_RGBA4_OES, fn -> 35736 end)
  def jstatic_set_GL_PALETTE8_RGBA4_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE8_RGBA4_OES, value)
def jstatic_GL_PALETTE8_RGBA8_OES(), do: JR.static_get(__MODULE__, :GL_PALETTE8_RGBA8_OES, fn -> 35734 end)
  def jstatic_set_GL_PALETTE8_RGBA8_OES(value), do: JR.static_put(__MODULE__, :GL_PALETTE8_RGBA8_OES, value)
def jstatic_GL_PERSPECTIVE_CORRECTION_HINT(), do: JR.static_get(__MODULE__, :GL_PERSPECTIVE_CORRECTION_HINT, fn -> 3152 end)
  def jstatic_set_GL_PERSPECTIVE_CORRECTION_HINT(value), do: JR.static_put(__MODULE__, :GL_PERSPECTIVE_CORRECTION_HINT, value)
def jstatic_GL_POINT_SMOOTH(), do: JR.static_get(__MODULE__, :GL_POINT_SMOOTH, fn -> 2832 end)
  def jstatic_set_GL_POINT_SMOOTH(value), do: JR.static_put(__MODULE__, :GL_POINT_SMOOTH, value)
def jstatic_GL_POINT_SMOOTH_HINT(), do: JR.static_get(__MODULE__, :GL_POINT_SMOOTH_HINT, fn -> 3153 end)
  def jstatic_set_GL_POINT_SMOOTH_HINT(value), do: JR.static_put(__MODULE__, :GL_POINT_SMOOTH_HINT, value)
def jstatic_GL_POINTS(), do: JR.static_get(__MODULE__, :GL_POINTS, fn -> 0 end)
  def jstatic_set_GL_POINTS(value), do: JR.static_put(__MODULE__, :GL_POINTS, value)
def jstatic_GL_POINT_FADE_THRESHOLD_SIZE(), do: JR.static_get(__MODULE__, :GL_POINT_FADE_THRESHOLD_SIZE, fn -> 33064 end)
  def jstatic_set_GL_POINT_FADE_THRESHOLD_SIZE(value), do: JR.static_put(__MODULE__, :GL_POINT_FADE_THRESHOLD_SIZE, value)
def jstatic_GL_POINT_SIZE(), do: JR.static_get(__MODULE__, :GL_POINT_SIZE, fn -> 2833 end)
  def jstatic_set_GL_POINT_SIZE(value), do: JR.static_put(__MODULE__, :GL_POINT_SIZE, value)
def jstatic_GL_POLYGON_OFFSET_FILL(), do: JR.static_get(__MODULE__, :GL_POLYGON_OFFSET_FILL, fn -> 32823 end)
  def jstatic_set_GL_POLYGON_OFFSET_FILL(value), do: JR.static_put(__MODULE__, :GL_POLYGON_OFFSET_FILL, value)
def jstatic_GL_POLYGON_SMOOTH_HINT(), do: JR.static_get(__MODULE__, :GL_POLYGON_SMOOTH_HINT, fn -> 3155 end)
  def jstatic_set_GL_POLYGON_SMOOTH_HINT(value), do: JR.static_put(__MODULE__, :GL_POLYGON_SMOOTH_HINT, value)
def jstatic_GL_POSITION(), do: JR.static_get(__MODULE__, :GL_POSITION, fn -> 4611 end)
  def jstatic_set_GL_POSITION(value), do: JR.static_put(__MODULE__, :GL_POSITION, value)
def jstatic_GL_PROJECTION(), do: JR.static_get(__MODULE__, :GL_PROJECTION, fn -> 5889 end)
  def jstatic_set_GL_PROJECTION(value), do: JR.static_put(__MODULE__, :GL_PROJECTION, value)
def jstatic_GL_QUADRATIC_ATTENUATION(), do: JR.static_get(__MODULE__, :GL_QUADRATIC_ATTENUATION, fn -> 4617 end)
  def jstatic_set_GL_QUADRATIC_ATTENUATION(value), do: JR.static_put(__MODULE__, :GL_QUADRATIC_ATTENUATION, value)
def jstatic_GL_RED_BITS(), do: JR.static_get(__MODULE__, :GL_RED_BITS, fn -> 3410 end)
  def jstatic_set_GL_RED_BITS(value), do: JR.static_put(__MODULE__, :GL_RED_BITS, value)
def jstatic_GL_RENDERER(), do: JR.static_get(__MODULE__, :GL_RENDERER, fn -> 7937 end)
  def jstatic_set_GL_RENDERER(value), do: JR.static_put(__MODULE__, :GL_RENDERER, value)
def jstatic_GL_REPEAT(), do: JR.static_get(__MODULE__, :GL_REPEAT, fn -> 10497 end)
  def jstatic_set_GL_REPEAT(value), do: JR.static_put(__MODULE__, :GL_REPEAT, value)
def jstatic_GL_REPLACE(), do: JR.static_get(__MODULE__, :GL_REPLACE, fn -> 7681 end)
  def jstatic_set_GL_REPLACE(value), do: JR.static_put(__MODULE__, :GL_REPLACE, value)
def jstatic_GL_RESCALE_NORMAL(), do: JR.static_get(__MODULE__, :GL_RESCALE_NORMAL, fn -> 32826 end)
  def jstatic_set_GL_RESCALE_NORMAL(value), do: JR.static_put(__MODULE__, :GL_RESCALE_NORMAL, value)
def jstatic_GL_RGB(), do: JR.static_get(__MODULE__, :GL_RGB, fn -> 6407 end)
  def jstatic_set_GL_RGB(value), do: JR.static_put(__MODULE__, :GL_RGB, value)
def jstatic_GL_RGBA(), do: JR.static_get(__MODULE__, :GL_RGBA, fn -> 6408 end)
  def jstatic_set_GL_RGBA(value), do: JR.static_put(__MODULE__, :GL_RGBA, value)
def jstatic_GL_SAMPLE_ALPHA_TO_COVERAGE(), do: JR.static_get(__MODULE__, :GL_SAMPLE_ALPHA_TO_COVERAGE, fn -> 32926 end)
  def jstatic_set_GL_SAMPLE_ALPHA_TO_COVERAGE(value), do: JR.static_put(__MODULE__, :GL_SAMPLE_ALPHA_TO_COVERAGE, value)
def jstatic_GL_SAMPLE_ALPHA_TO_ONE(), do: JR.static_get(__MODULE__, :GL_SAMPLE_ALPHA_TO_ONE, fn -> 32927 end)
  def jstatic_set_GL_SAMPLE_ALPHA_TO_ONE(value), do: JR.static_put(__MODULE__, :GL_SAMPLE_ALPHA_TO_ONE, value)
def jstatic_GL_SAMPLE_COVERAGE(), do: JR.static_get(__MODULE__, :GL_SAMPLE_COVERAGE, fn -> 32928 end)
  def jstatic_set_GL_SAMPLE_COVERAGE(value), do: JR.static_put(__MODULE__, :GL_SAMPLE_COVERAGE, value)
def jstatic_GL_SCISSOR_TEST(), do: JR.static_get(__MODULE__, :GL_SCISSOR_TEST, fn -> 3089 end)
  def jstatic_set_GL_SCISSOR_TEST(value), do: JR.static_put(__MODULE__, :GL_SCISSOR_TEST, value)
def jstatic_GL_SET(), do: JR.static_get(__MODULE__, :GL_SET, fn -> 5391 end)
  def jstatic_set_GL_SET(value), do: JR.static_put(__MODULE__, :GL_SET, value)
def jstatic_GL_SHININESS(), do: JR.static_get(__MODULE__, :GL_SHININESS, fn -> 5633 end)
  def jstatic_set_GL_SHININESS(value), do: JR.static_put(__MODULE__, :GL_SHININESS, value)
def jstatic_GL_SHORT(), do: JR.static_get(__MODULE__, :GL_SHORT, fn -> 5122 end)
  def jstatic_set_GL_SHORT(value), do: JR.static_put(__MODULE__, :GL_SHORT, value)
def jstatic_GL_SMOOTH(), do: JR.static_get(__MODULE__, :GL_SMOOTH, fn -> 7425 end)
  def jstatic_set_GL_SMOOTH(value), do: JR.static_put(__MODULE__, :GL_SMOOTH, value)
def jstatic_GL_SMOOTH_LINE_WIDTH_RANGE(), do: JR.static_get(__MODULE__, :GL_SMOOTH_LINE_WIDTH_RANGE, fn -> 2850 end)
  def jstatic_set_GL_SMOOTH_LINE_WIDTH_RANGE(value), do: JR.static_put(__MODULE__, :GL_SMOOTH_LINE_WIDTH_RANGE, value)
def jstatic_GL_SMOOTH_POINT_SIZE_RANGE(), do: JR.static_get(__MODULE__, :GL_SMOOTH_POINT_SIZE_RANGE, fn -> 2834 end)
  def jstatic_set_GL_SMOOTH_POINT_SIZE_RANGE(value), do: JR.static_put(__MODULE__, :GL_SMOOTH_POINT_SIZE_RANGE, value)
def jstatic_GL_SPECULAR(), do: JR.static_get(__MODULE__, :GL_SPECULAR, fn -> 4610 end)
  def jstatic_set_GL_SPECULAR(value), do: JR.static_put(__MODULE__, :GL_SPECULAR, value)
def jstatic_GL_SPOT_CUTOFF(), do: JR.static_get(__MODULE__, :GL_SPOT_CUTOFF, fn -> 4614 end)
  def jstatic_set_GL_SPOT_CUTOFF(value), do: JR.static_put(__MODULE__, :GL_SPOT_CUTOFF, value)
def jstatic_GL_SPOT_DIRECTION(), do: JR.static_get(__MODULE__, :GL_SPOT_DIRECTION, fn -> 4612 end)
  def jstatic_set_GL_SPOT_DIRECTION(value), do: JR.static_put(__MODULE__, :GL_SPOT_DIRECTION, value)
def jstatic_GL_SPOT_EXPONENT(), do: JR.static_get(__MODULE__, :GL_SPOT_EXPONENT, fn -> 4613 end)
  def jstatic_set_GL_SPOT_EXPONENT(value), do: JR.static_put(__MODULE__, :GL_SPOT_EXPONENT, value)
def jstatic_GL_SRC_ALPHA(), do: JR.static_get(__MODULE__, :GL_SRC_ALPHA, fn -> 770 end)
  def jstatic_set_GL_SRC_ALPHA(value), do: JR.static_put(__MODULE__, :GL_SRC_ALPHA, value)
def jstatic_GL_SRC_ALPHA_SATURATE(), do: JR.static_get(__MODULE__, :GL_SRC_ALPHA_SATURATE, fn -> 776 end)
  def jstatic_set_GL_SRC_ALPHA_SATURATE(value), do: JR.static_put(__MODULE__, :GL_SRC_ALPHA_SATURATE, value)
def jstatic_GL_SRC_COLOR(), do: JR.static_get(__MODULE__, :GL_SRC_COLOR, fn -> 768 end)
  def jstatic_set_GL_SRC_COLOR(value), do: JR.static_put(__MODULE__, :GL_SRC_COLOR, value)
def jstatic_GL_STACK_OVERFLOW(), do: JR.static_get(__MODULE__, :GL_STACK_OVERFLOW, fn -> 1283 end)
  def jstatic_set_GL_STACK_OVERFLOW(value), do: JR.static_put(__MODULE__, :GL_STACK_OVERFLOW, value)
def jstatic_GL_STACK_UNDERFLOW(), do: JR.static_get(__MODULE__, :GL_STACK_UNDERFLOW, fn -> 1284 end)
  def jstatic_set_GL_STACK_UNDERFLOW(value), do: JR.static_put(__MODULE__, :GL_STACK_UNDERFLOW, value)
def jstatic_GL_STENCIL_BITS(), do: JR.static_get(__MODULE__, :GL_STENCIL_BITS, fn -> 3415 end)
  def jstatic_set_GL_STENCIL_BITS(value), do: JR.static_put(__MODULE__, :GL_STENCIL_BITS, value)
def jstatic_GL_STENCIL_BUFFER_BIT(), do: JR.static_get(__MODULE__, :GL_STENCIL_BUFFER_BIT, fn -> 1024 end)
  def jstatic_set_GL_STENCIL_BUFFER_BIT(value), do: JR.static_put(__MODULE__, :GL_STENCIL_BUFFER_BIT, value)
def jstatic_GL_STENCIL_TEST(), do: JR.static_get(__MODULE__, :GL_STENCIL_TEST, fn -> 2960 end)
  def jstatic_set_GL_STENCIL_TEST(value), do: JR.static_put(__MODULE__, :GL_STENCIL_TEST, value)
def jstatic_GL_SUBPIXEL_BITS(), do: JR.static_get(__MODULE__, :GL_SUBPIXEL_BITS, fn -> 3408 end)
  def jstatic_set_GL_SUBPIXEL_BITS(value), do: JR.static_put(__MODULE__, :GL_SUBPIXEL_BITS, value)
def jstatic_GL_TEXTURE(), do: JR.static_get(__MODULE__, :GL_TEXTURE, fn -> 5890 end)
  def jstatic_set_GL_TEXTURE(value), do: JR.static_put(__MODULE__, :GL_TEXTURE, value)
def jstatic_GL_TEXTURE_2D(), do: JR.static_get(__MODULE__, :GL_TEXTURE_2D, fn -> 3553 end)
  def jstatic_set_GL_TEXTURE_2D(value), do: JR.static_put(__MODULE__, :GL_TEXTURE_2D, value)
def jstatic_GL_TEXTURE_COORD_ARRAY(), do: JR.static_get(__MODULE__, :GL_TEXTURE_COORD_ARRAY, fn -> 32888 end)
  def jstatic_set_GL_TEXTURE_COORD_ARRAY(value), do: JR.static_put(__MODULE__, :GL_TEXTURE_COORD_ARRAY, value)
def jstatic_GL_TEXTURE_ENV(), do: JR.static_get(__MODULE__, :GL_TEXTURE_ENV, fn -> 8960 end)
  def jstatic_set_GL_TEXTURE_ENV(value), do: JR.static_put(__MODULE__, :GL_TEXTURE_ENV, value)
def jstatic_GL_TEXTURE_ENV_COLOR(), do: JR.static_get(__MODULE__, :GL_TEXTURE_ENV_COLOR, fn -> 8705 end)
  def jstatic_set_GL_TEXTURE_ENV_COLOR(value), do: JR.static_put(__MODULE__, :GL_TEXTURE_ENV_COLOR, value)
def jstatic_GL_TEXTURE_ENV_MODE(), do: JR.static_get(__MODULE__, :GL_TEXTURE_ENV_MODE, fn -> 8704 end)
  def jstatic_set_GL_TEXTURE_ENV_MODE(value), do: JR.static_put(__MODULE__, :GL_TEXTURE_ENV_MODE, value)
def jstatic_GL_TEXTURE_MAG_FILTER(), do: JR.static_get(__MODULE__, :GL_TEXTURE_MAG_FILTER, fn -> 10240 end)
  def jstatic_set_GL_TEXTURE_MAG_FILTER(value), do: JR.static_put(__MODULE__, :GL_TEXTURE_MAG_FILTER, value)
def jstatic_GL_TEXTURE_MIN_FILTER(), do: JR.static_get(__MODULE__, :GL_TEXTURE_MIN_FILTER, fn -> 10241 end)
  def jstatic_set_GL_TEXTURE_MIN_FILTER(value), do: JR.static_put(__MODULE__, :GL_TEXTURE_MIN_FILTER, value)
def jstatic_GL_TEXTURE_WRAP_S(), do: JR.static_get(__MODULE__, :GL_TEXTURE_WRAP_S, fn -> 10242 end)
  def jstatic_set_GL_TEXTURE_WRAP_S(value), do: JR.static_put(__MODULE__, :GL_TEXTURE_WRAP_S, value)
def jstatic_GL_TEXTURE_WRAP_T(), do: JR.static_get(__MODULE__, :GL_TEXTURE_WRAP_T, fn -> 10243 end)
  def jstatic_set_GL_TEXTURE_WRAP_T(value), do: JR.static_put(__MODULE__, :GL_TEXTURE_WRAP_T, value)
def jstatic_GL_TEXTURE0(), do: JR.static_get(__MODULE__, :GL_TEXTURE0, fn -> 33984 end)
  def jstatic_set_GL_TEXTURE0(value), do: JR.static_put(__MODULE__, :GL_TEXTURE0, value)
def jstatic_GL_TEXTURE1(), do: JR.static_get(__MODULE__, :GL_TEXTURE1, fn -> 33985 end)
  def jstatic_set_GL_TEXTURE1(value), do: JR.static_put(__MODULE__, :GL_TEXTURE1, value)
def jstatic_GL_TEXTURE2(), do: JR.static_get(__MODULE__, :GL_TEXTURE2, fn -> 33986 end)
  def jstatic_set_GL_TEXTURE2(value), do: JR.static_put(__MODULE__, :GL_TEXTURE2, value)
def jstatic_GL_TEXTURE3(), do: JR.static_get(__MODULE__, :GL_TEXTURE3, fn -> 33987 end)
  def jstatic_set_GL_TEXTURE3(value), do: JR.static_put(__MODULE__, :GL_TEXTURE3, value)
def jstatic_GL_TEXTURE4(), do: JR.static_get(__MODULE__, :GL_TEXTURE4, fn -> 33988 end)
  def jstatic_set_GL_TEXTURE4(value), do: JR.static_put(__MODULE__, :GL_TEXTURE4, value)
def jstatic_GL_TEXTURE5(), do: JR.static_get(__MODULE__, :GL_TEXTURE5, fn -> 33989 end)
  def jstatic_set_GL_TEXTURE5(value), do: JR.static_put(__MODULE__, :GL_TEXTURE5, value)
def jstatic_GL_TEXTURE6(), do: JR.static_get(__MODULE__, :GL_TEXTURE6, fn -> 33990 end)
  def jstatic_set_GL_TEXTURE6(value), do: JR.static_put(__MODULE__, :GL_TEXTURE6, value)
def jstatic_GL_TEXTURE7(), do: JR.static_get(__MODULE__, :GL_TEXTURE7, fn -> 33991 end)
  def jstatic_set_GL_TEXTURE7(value), do: JR.static_put(__MODULE__, :GL_TEXTURE7, value)
def jstatic_GL_TEXTURE8(), do: JR.static_get(__MODULE__, :GL_TEXTURE8, fn -> 33992 end)
  def jstatic_set_GL_TEXTURE8(value), do: JR.static_put(__MODULE__, :GL_TEXTURE8, value)
def jstatic_GL_TEXTURE9(), do: JR.static_get(__MODULE__, :GL_TEXTURE9, fn -> 33993 end)
  def jstatic_set_GL_TEXTURE9(value), do: JR.static_put(__MODULE__, :GL_TEXTURE9, value)
def jstatic_GL_TEXTURE10(), do: JR.static_get(__MODULE__, :GL_TEXTURE10, fn -> 33994 end)
  def jstatic_set_GL_TEXTURE10(value), do: JR.static_put(__MODULE__, :GL_TEXTURE10, value)
def jstatic_GL_TEXTURE11(), do: JR.static_get(__MODULE__, :GL_TEXTURE11, fn -> 33995 end)
  def jstatic_set_GL_TEXTURE11(value), do: JR.static_put(__MODULE__, :GL_TEXTURE11, value)
def jstatic_GL_TEXTURE12(), do: JR.static_get(__MODULE__, :GL_TEXTURE12, fn -> 33996 end)
  def jstatic_set_GL_TEXTURE12(value), do: JR.static_put(__MODULE__, :GL_TEXTURE12, value)
def jstatic_GL_TEXTURE13(), do: JR.static_get(__MODULE__, :GL_TEXTURE13, fn -> 33997 end)
  def jstatic_set_GL_TEXTURE13(value), do: JR.static_put(__MODULE__, :GL_TEXTURE13, value)
def jstatic_GL_TEXTURE14(), do: JR.static_get(__MODULE__, :GL_TEXTURE14, fn -> 33998 end)
  def jstatic_set_GL_TEXTURE14(value), do: JR.static_put(__MODULE__, :GL_TEXTURE14, value)
def jstatic_GL_TEXTURE15(), do: JR.static_get(__MODULE__, :GL_TEXTURE15, fn -> 33999 end)
  def jstatic_set_GL_TEXTURE15(value), do: JR.static_put(__MODULE__, :GL_TEXTURE15, value)
def jstatic_GL_TEXTURE16(), do: JR.static_get(__MODULE__, :GL_TEXTURE16, fn -> 34000 end)
  def jstatic_set_GL_TEXTURE16(value), do: JR.static_put(__MODULE__, :GL_TEXTURE16, value)
def jstatic_GL_TEXTURE17(), do: JR.static_get(__MODULE__, :GL_TEXTURE17, fn -> 34001 end)
  def jstatic_set_GL_TEXTURE17(value), do: JR.static_put(__MODULE__, :GL_TEXTURE17, value)
def jstatic_GL_TEXTURE18(), do: JR.static_get(__MODULE__, :GL_TEXTURE18, fn -> 34002 end)
  def jstatic_set_GL_TEXTURE18(value), do: JR.static_put(__MODULE__, :GL_TEXTURE18, value)
def jstatic_GL_TEXTURE19(), do: JR.static_get(__MODULE__, :GL_TEXTURE19, fn -> 34003 end)
  def jstatic_set_GL_TEXTURE19(value), do: JR.static_put(__MODULE__, :GL_TEXTURE19, value)
def jstatic_GL_TEXTURE20(), do: JR.static_get(__MODULE__, :GL_TEXTURE20, fn -> 34004 end)
  def jstatic_set_GL_TEXTURE20(value), do: JR.static_put(__MODULE__, :GL_TEXTURE20, value)
def jstatic_GL_TEXTURE21(), do: JR.static_get(__MODULE__, :GL_TEXTURE21, fn -> 34005 end)
  def jstatic_set_GL_TEXTURE21(value), do: JR.static_put(__MODULE__, :GL_TEXTURE21, value)
def jstatic_GL_TEXTURE22(), do: JR.static_get(__MODULE__, :GL_TEXTURE22, fn -> 34006 end)
  def jstatic_set_GL_TEXTURE22(value), do: JR.static_put(__MODULE__, :GL_TEXTURE22, value)
def jstatic_GL_TEXTURE23(), do: JR.static_get(__MODULE__, :GL_TEXTURE23, fn -> 34007 end)
  def jstatic_set_GL_TEXTURE23(value), do: JR.static_put(__MODULE__, :GL_TEXTURE23, value)
def jstatic_GL_TEXTURE24(), do: JR.static_get(__MODULE__, :GL_TEXTURE24, fn -> 34008 end)
  def jstatic_set_GL_TEXTURE24(value), do: JR.static_put(__MODULE__, :GL_TEXTURE24, value)
def jstatic_GL_TEXTURE25(), do: JR.static_get(__MODULE__, :GL_TEXTURE25, fn -> 34009 end)
  def jstatic_set_GL_TEXTURE25(value), do: JR.static_put(__MODULE__, :GL_TEXTURE25, value)
def jstatic_GL_TEXTURE26(), do: JR.static_get(__MODULE__, :GL_TEXTURE26, fn -> 34010 end)
  def jstatic_set_GL_TEXTURE26(value), do: JR.static_put(__MODULE__, :GL_TEXTURE26, value)
def jstatic_GL_TEXTURE27(), do: JR.static_get(__MODULE__, :GL_TEXTURE27, fn -> 34011 end)
  def jstatic_set_GL_TEXTURE27(value), do: JR.static_put(__MODULE__, :GL_TEXTURE27, value)
def jstatic_GL_TEXTURE28(), do: JR.static_get(__MODULE__, :GL_TEXTURE28, fn -> 34012 end)
  def jstatic_set_GL_TEXTURE28(value), do: JR.static_put(__MODULE__, :GL_TEXTURE28, value)
def jstatic_GL_TEXTURE29(), do: JR.static_get(__MODULE__, :GL_TEXTURE29, fn -> 34013 end)
  def jstatic_set_GL_TEXTURE29(value), do: JR.static_put(__MODULE__, :GL_TEXTURE29, value)
def jstatic_GL_TEXTURE30(), do: JR.static_get(__MODULE__, :GL_TEXTURE30, fn -> 34014 end)
  def jstatic_set_GL_TEXTURE30(value), do: JR.static_put(__MODULE__, :GL_TEXTURE30, value)
def jstatic_GL_TEXTURE31(), do: JR.static_get(__MODULE__, :GL_TEXTURE31, fn -> 34015 end)
  def jstatic_set_GL_TEXTURE31(value), do: JR.static_put(__MODULE__, :GL_TEXTURE31, value)
def jstatic_GL_TRIANGLE_FAN(), do: JR.static_get(__MODULE__, :GL_TRIANGLE_FAN, fn -> 6 end)
  def jstatic_set_GL_TRIANGLE_FAN(value), do: JR.static_put(__MODULE__, :GL_TRIANGLE_FAN, value)
def jstatic_GL_TRIANGLE_STRIP(), do: JR.static_get(__MODULE__, :GL_TRIANGLE_STRIP, fn -> 5 end)
  def jstatic_set_GL_TRIANGLE_STRIP(value), do: JR.static_put(__MODULE__, :GL_TRIANGLE_STRIP, value)
def jstatic_GL_TRIANGLES(), do: JR.static_get(__MODULE__, :GL_TRIANGLES, fn -> 4 end)
  def jstatic_set_GL_TRIANGLES(value), do: JR.static_put(__MODULE__, :GL_TRIANGLES, value)
def jstatic_GL_TRUE(), do: JR.static_get(__MODULE__, :GL_TRUE, fn -> 1 end)
  def jstatic_set_GL_TRUE(value), do: JR.static_put(__MODULE__, :GL_TRUE, value)
def jstatic_GL_UNPACK_ALIGNMENT(), do: JR.static_get(__MODULE__, :GL_UNPACK_ALIGNMENT, fn -> 3317 end)
  def jstatic_set_GL_UNPACK_ALIGNMENT(value), do: JR.static_put(__MODULE__, :GL_UNPACK_ALIGNMENT, value)
def jstatic_GL_UNSIGNED_BYTE(), do: JR.static_get(__MODULE__, :GL_UNSIGNED_BYTE, fn -> 5121 end)
  def jstatic_set_GL_UNSIGNED_BYTE(value), do: JR.static_put(__MODULE__, :GL_UNSIGNED_BYTE, value)
def jstatic_GL_UNSIGNED_SHORT(), do: JR.static_get(__MODULE__, :GL_UNSIGNED_SHORT, fn -> 5123 end)
  def jstatic_set_GL_UNSIGNED_SHORT(value), do: JR.static_put(__MODULE__, :GL_UNSIGNED_SHORT, value)
def jstatic_GL_UNSIGNED_SHORT_4_4_4_4(), do: JR.static_get(__MODULE__, :GL_UNSIGNED_SHORT_4_4_4_4, fn -> 32819 end)
  def jstatic_set_GL_UNSIGNED_SHORT_4_4_4_4(value), do: JR.static_put(__MODULE__, :GL_UNSIGNED_SHORT_4_4_4_4, value)
def jstatic_GL_UNSIGNED_SHORT_5_5_5_1(), do: JR.static_get(__MODULE__, :GL_UNSIGNED_SHORT_5_5_5_1, fn -> 32820 end)
  def jstatic_set_GL_UNSIGNED_SHORT_5_5_5_1(value), do: JR.static_put(__MODULE__, :GL_UNSIGNED_SHORT_5_5_5_1, value)
def jstatic_GL_UNSIGNED_SHORT_5_6_5(), do: JR.static_get(__MODULE__, :GL_UNSIGNED_SHORT_5_6_5, fn -> 33635 end)
  def jstatic_set_GL_UNSIGNED_SHORT_5_6_5(value), do: JR.static_put(__MODULE__, :GL_UNSIGNED_SHORT_5_6_5, value)
def jstatic_GL_VENDOR(), do: JR.static_get(__MODULE__, :GL_VENDOR, fn -> 7936 end)
  def jstatic_set_GL_VENDOR(value), do: JR.static_put(__MODULE__, :GL_VENDOR, value)
def jstatic_GL_VERSION(), do: JR.static_get(__MODULE__, :GL_VERSION, fn -> 7938 end)
  def jstatic_set_GL_VERSION(value), do: JR.static_put(__MODULE__, :GL_VERSION, value)
def jstatic_GL_VERTEX_ARRAY(), do: JR.static_get(__MODULE__, :GL_VERTEX_ARRAY, fn -> 32884 end)
  def jstatic_set_GL_VERTEX_ARRAY(value), do: JR.static_put(__MODULE__, :GL_VERTEX_ARRAY, value)
def jstatic_GL_XOR(), do: JR.static_get(__MODULE__, :GL_XOR, fn -> 5382 end)
  def jstatic_set_GL_XOR(value), do: JR.static_put(__MODULE__, :GL_XOR, value)
def jstatic_GL_ZERO(), do: JR.static_get(__MODULE__, :GL_ZERO, fn -> 0 end)
  def jstatic_set_GL_ZERO(value), do: JR.static_put(__MODULE__, :GL_ZERO, value)


  def jm_glActiveTexture(this, p_texture) when is_integer(p_texture) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :texture, p_texture)
      throw({:jexception, JR.exception("AbstractMethodError", "glActiveTexture")})
    end)
  end


  def jm_glAlphaFunc(this, p_func, p_ref) when is_integer(p_func) and is_number(p_ref) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :func, p_func)
      JR.lset(f, :ref, p_ref)
      throw({:jexception, JR.exception("AbstractMethodError", "glAlphaFunc")})
    end)
  end


  def jm_glBindTexture(this, p_target, p_texture) when is_integer(p_target) and is_integer(p_texture) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :target, p_target)
      JR.lset(f, :texture, p_texture)
      throw({:jexception, JR.exception("AbstractMethodError", "glBindTexture")})
    end)
  end


  def jm_glBlendFunc(this, p_sfactor, p_dfactor) when is_integer(p_sfactor) and is_integer(p_dfactor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :sfactor, p_sfactor)
      JR.lset(f, :dfactor, p_dfactor)
      throw({:jexception, JR.exception("AbstractMethodError", "glBlendFunc")})
    end)
  end


  def jm_glClear(this, p_mask) when is_integer(p_mask) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :mask, p_mask)
      throw({:jexception, JR.exception("AbstractMethodError", "glClear")})
    end)
  end


  def jm_glClearColor(this, p_red, p_green, p_blue, p_alpha) when is_number(p_red) and is_number(p_green) and is_number(p_blue) and is_number(p_alpha) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :red, p_red)
      JR.lset(f, :green, p_green)
      JR.lset(f, :blue, p_blue)
      JR.lset(f, :alpha, p_alpha)
      throw({:jexception, JR.exception("AbstractMethodError", "glClearColor")})
    end)
  end


  def jm_glClearDepthf(this, p_depth) when is_number(p_depth) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :depth, p_depth)
      throw({:jexception, JR.exception("AbstractMethodError", "glClearDepthf")})
    end)
  end


  def jm_glClearStencil(this, p_s) when is_integer(p_s) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :s, p_s)
      throw({:jexception, JR.exception("AbstractMethodError", "glClearStencil")})
    end)
  end


  def jm_glClientActiveTexture(this, p_texture) when is_integer(p_texture) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :texture, p_texture)
      throw({:jexception, JR.exception("AbstractMethodError", "glClientActiveTexture")})
    end)
  end


  def jm_glColor4f(this, p_red, p_green, p_blue, p_alpha) when is_number(p_red) and is_number(p_green) and is_number(p_blue) and is_number(p_alpha) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :red, p_red)
      JR.lset(f, :green, p_green)
      JR.lset(f, :blue, p_blue)
      JR.lset(f, :alpha, p_alpha)
      throw({:jexception, JR.exception("AbstractMethodError", "glColor4f")})
    end)
  end


  def jm_glColorMask(this, p_red, p_green, p_blue, p_alpha) when is_boolean(p_red) and is_boolean(p_green) and is_boolean(p_blue) and is_boolean(p_alpha) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :red, p_red)
      JR.lset(f, :green, p_green)
      JR.lset(f, :blue, p_blue)
      JR.lset(f, :alpha, p_alpha)
      throw({:jexception, JR.exception("AbstractMethodError", "glColorMask")})
    end)
  end


  def jm_glColorPointer(this, p_size, p_type, p_stride, p_pointer) when is_integer(p_size) and is_integer(p_type) and is_integer(p_stride) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :size, p_size)
      JR.lset(f, :type, p_type)
      JR.lset(f, :stride, p_stride)
      JR.lset(f, :pointer, p_pointer)
      throw({:jexception, JR.exception("AbstractMethodError", "glColorPointer")})
    end)
  end


  def jm_glCompressedTexImage2D(this, p_target, p_level, p_internalformat, p_width, p_height, p_border, p_imageSize, p_data) when is_integer(p_target) and is_integer(p_level) and is_integer(p_internalformat) and is_integer(p_width) and is_integer(p_height) and is_integer(p_border) and is_integer(p_imageSize) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :target, p_target)
      JR.lset(f, :level, p_level)
      JR.lset(f, :internalformat, p_internalformat)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
      JR.lset(f, :border, p_border)
      JR.lset(f, :imageSize, p_imageSize)
      JR.lset(f, :data, p_data)
      throw({:jexception, JR.exception("AbstractMethodError", "glCompressedTexImage2D")})
    end)
  end


  def jm_glCompressedTexSubImage2D(this, p_target, p_level, p_xoffset, p_yoffset, p_width, p_height, p_format, p_imageSize, p_data) when is_integer(p_target) and is_integer(p_level) and is_integer(p_xoffset) and is_integer(p_yoffset) and is_integer(p_width) and is_integer(p_height) and is_integer(p_format) and is_integer(p_imageSize) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :target, p_target)
      JR.lset(f, :level, p_level)
      JR.lset(f, :xoffset, p_xoffset)
      JR.lset(f, :yoffset, p_yoffset)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
      JR.lset(f, :format, p_format)
      JR.lset(f, :imageSize, p_imageSize)
      JR.lset(f, :data, p_data)
      throw({:jexception, JR.exception("AbstractMethodError", "glCompressedTexSubImage2D")})
    end)
  end


  def jm_glCopyTexImage2D(this, p_target, p_level, p_internalformat, p_x, p_y, p_width, p_height, p_border) when is_integer(p_target) and is_integer(p_level) and is_integer(p_internalformat) and is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) and is_integer(p_border) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :target, p_target)
      JR.lset(f, :level, p_level)
      JR.lset(f, :internalformat, p_internalformat)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
      JR.lset(f, :border, p_border)
      throw({:jexception, JR.exception("AbstractMethodError", "glCopyTexImage2D")})
    end)
  end


  def jm_glCopyTexSubImage2D(this, p_target, p_level, p_xoffset, p_yoffset, p_x, p_y, p_width, p_height) when is_integer(p_target) and is_integer(p_level) and is_integer(p_xoffset) and is_integer(p_yoffset) and is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :target, p_target)
      JR.lset(f, :level, p_level)
      JR.lset(f, :xoffset, p_xoffset)
      JR.lset(f, :yoffset, p_yoffset)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
      throw({:jexception, JR.exception("AbstractMethodError", "glCopyTexSubImage2D")})
    end)
  end


  def jm_glCullFace(this, p_mode) when is_integer(p_mode) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :mode, p_mode)
      throw({:jexception, JR.exception("AbstractMethodError", "glCullFace")})
    end)
  end


  def jm_glDeleteTextures(this, p_n, p_textures, p_offset) when is_integer(p_n) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :n, p_n)
      JR.lset(f, :textures, p_textures)
      JR.lset(f, :offset, p_offset)
      throw({:jexception, JR.exception("AbstractMethodError", "glDeleteTextures")})
    end)
  end


  def jm_glDeleteTextures(this, p_n, p_textures) when is_integer(p_n) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :n, p_n)
      JR.lset(f, :textures, p_textures)
      throw({:jexception, JR.exception("AbstractMethodError", "glDeleteTextures")})
    end)
  end


  def jm_glDepthFunc(this, p_func) when is_integer(p_func) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :func, p_func)
      throw({:jexception, JR.exception("AbstractMethodError", "glDepthFunc")})
    end)
  end


  def jm_glDepthMask(this, p_flag) when is_boolean(p_flag) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :flag, p_flag)
      throw({:jexception, JR.exception("AbstractMethodError", "glDepthMask")})
    end)
  end


  def jm_glDepthRangef(this, p_zNear, p_zFar) when is_number(p_zNear) and is_number(p_zFar) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :zNear, p_zNear)
      JR.lset(f, :zFar, p_zFar)
      throw({:jexception, JR.exception("AbstractMethodError", "glDepthRangef")})
    end)
  end


  def jm_glDisable(this, p_cap) when is_integer(p_cap) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cap, p_cap)
      throw({:jexception, JR.exception("AbstractMethodError", "glDisable")})
    end)
  end


  def jm_glDisableClientState(this, p_array) when is_integer(p_array) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :array, p_array)
      throw({:jexception, JR.exception("AbstractMethodError", "glDisableClientState")})
    end)
  end


  def jm_glDrawArrays(this, p_mode, p_first, p_count) when is_integer(p_mode) and is_integer(p_first) and is_integer(p_count) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :mode, p_mode)
      JR.lset(f, :first, p_first)
      JR.lset(f, :count, p_count)
      throw({:jexception, JR.exception("AbstractMethodError", "glDrawArrays")})
    end)
  end


  def jm_glDrawElements(this, p_mode, p_count, p_type, p_indices) when is_integer(p_mode) and is_integer(p_count) and is_integer(p_type) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :mode, p_mode)
      JR.lset(f, :count, p_count)
      JR.lset(f, :type, p_type)
      JR.lset(f, :indices, p_indices)
      throw({:jexception, JR.exception("AbstractMethodError", "glDrawElements")})
    end)
  end


  def jm_glEnable(this, p_cap) when is_integer(p_cap) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cap, p_cap)
      throw({:jexception, JR.exception("AbstractMethodError", "glEnable")})
    end)
  end


  def jm_glEnableClientState(this, p_array) when is_integer(p_array) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :array, p_array)
      throw({:jexception, JR.exception("AbstractMethodError", "glEnableClientState")})
    end)
  end


  def jm_glFinish(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glFinish")})
    end)
  end


  def jm_glFlush(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glFlush")})
    end)
  end


  def jm_glFogf(this, p_pname, p_param) when is_integer(p_pname) and is_number(p_param) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :param, p_param)
      throw({:jexception, JR.exception("AbstractMethodError", "glFogf")})
    end)
  end


  def jm_glFogfv(this, p_pname, p_params, p_offset) when is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :params, p_params)
      JR.lset(f, :offset, p_offset)
      throw({:jexception, JR.exception("AbstractMethodError", "glFogfv")})
    end)
  end


  def jm_glFogfv(this, p_pname, p_params) when is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :params, p_params)
      throw({:jexception, JR.exception("AbstractMethodError", "glFogfv")})
    end)
  end


  def jm_glFrontFace(this, p_mode) when is_integer(p_mode) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :mode, p_mode)
      throw({:jexception, JR.exception("AbstractMethodError", "glFrontFace")})
    end)
  end


  def jm_glFrustumf(this, p_left, p_right, p_bottom, p_top, p_zNear, p_zFar) when is_number(p_left) and is_number(p_right) and is_number(p_bottom) and is_number(p_top) and is_number(p_zNear) and is_number(p_zFar) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :left, p_left)
      JR.lset(f, :right, p_right)
      JR.lset(f, :bottom, p_bottom)
      JR.lset(f, :top, p_top)
      JR.lset(f, :zNear, p_zNear)
      JR.lset(f, :zFar, p_zFar)
      throw({:jexception, JR.exception("AbstractMethodError", "glFrustumf")})
    end)
  end


  def jm_glGenTextures(this, p_n, p_textures, p_offset) when is_integer(p_n) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :n, p_n)
      JR.lset(f, :textures, p_textures)
      JR.lset(f, :offset, p_offset)
      throw({:jexception, JR.exception("AbstractMethodError", "glGenTextures")})
    end)
  end


  def jm_glGenTextures(this, p_n, p_textures) when is_integer(p_n) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :n, p_n)
      JR.lset(f, :textures, p_textures)
      throw({:jexception, JR.exception("AbstractMethodError", "glGenTextures")})
    end)
  end


  def jm_glGetError(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glGetError")})
    end)
  end


  def jm_glGetIntegerv(this, p_pname, p_params, p_offset) when is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :params, p_params)
      JR.lset(f, :offset, p_offset)
      throw({:jexception, JR.exception("AbstractMethodError", "glGetIntegerv")})
    end)
  end


  def jm_glGetIntegerv(this, p_pname, p_params) when is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :params, p_params)
      throw({:jexception, JR.exception("AbstractMethodError", "glGetIntegerv")})
    end)
  end


  def jm_glGetString(this, p_name) when is_integer(p_name) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :name, p_name)
      throw({:jexception, JR.exception("AbstractMethodError", "glGetString")})
    end)
  end


  def jm_glHint(this, p_target, p_mode) when is_integer(p_target) and is_integer(p_mode) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :target, p_target)
      JR.lset(f, :mode, p_mode)
      throw({:jexception, JR.exception("AbstractMethodError", "glHint")})
    end)
  end


  def jm_glLightModelf(this, p_pname, p_param) when is_integer(p_pname) and is_number(p_param) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :param, p_param)
      throw({:jexception, JR.exception("AbstractMethodError", "glLightModelf")})
    end)
  end


  def jm_glLightModelfv(this, p_pname, p_params, p_offset) when is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :params, p_params)
      JR.lset(f, :offset, p_offset)
      throw({:jexception, JR.exception("AbstractMethodError", "glLightModelfv")})
    end)
  end


  def jm_glLightModelfv(this, p_pname, p_params) when is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :params, p_params)
      throw({:jexception, JR.exception("AbstractMethodError", "glLightModelfv")})
    end)
  end


  def jm_glLightf(this, p_light, p_pname, p_param) when is_integer(p_light) and is_integer(p_pname) and is_number(p_param) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :light, p_light)
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :param, p_param)
      throw({:jexception, JR.exception("AbstractMethodError", "glLightf")})
    end)
  end


  def jm_glLightfv(this, p_light, p_pname, p_params, p_offset) when is_integer(p_light) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :light, p_light)
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :params, p_params)
      JR.lset(f, :offset, p_offset)
      throw({:jexception, JR.exception("AbstractMethodError", "glLightfv")})
    end)
  end


  def jm_glLightfv(this, p_light, p_pname, p_params) when is_integer(p_light) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :light, p_light)
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :params, p_params)
      throw({:jexception, JR.exception("AbstractMethodError", "glLightfv")})
    end)
  end


  def jm_glLineWidth(this, p_width) when is_number(p_width) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :width, p_width)
      throw({:jexception, JR.exception("AbstractMethodError", "glLineWidth")})
    end)
  end


  def jm_glLoadIdentity(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glLoadIdentity")})
    end)
  end


  def jm_glLoadMatrixf(this, p_m, p_offset) when is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :m, p_m)
      JR.lset(f, :offset, p_offset)
      throw({:jexception, JR.exception("AbstractMethodError", "glLoadMatrixf")})
    end)
  end


  def jm_glLoadMatrixf(this, p_m) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :m, p_m)
      throw({:jexception, JR.exception("AbstractMethodError", "glLoadMatrixf")})
    end)
  end


  def jm_glLogicOp(this, p_opcode) when is_integer(p_opcode) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :opcode, p_opcode)
      throw({:jexception, JR.exception("AbstractMethodError", "glLogicOp")})
    end)
  end


  def jm_glMaterialf(this, p_face, p_pname, p_param) when is_integer(p_face) and is_integer(p_pname) and is_number(p_param) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :face, p_face)
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :param, p_param)
      throw({:jexception, JR.exception("AbstractMethodError", "glMaterialf")})
    end)
  end


  def jm_glMaterialfv(this, p_face, p_pname, p_params, p_offset) when is_integer(p_face) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :face, p_face)
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :params, p_params)
      JR.lset(f, :offset, p_offset)
      throw({:jexception, JR.exception("AbstractMethodError", "glMaterialfv")})
    end)
  end


  def jm_glMaterialfv(this, p_face, p_pname, p_params) when is_integer(p_face) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :face, p_face)
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :params, p_params)
      throw({:jexception, JR.exception("AbstractMethodError", "glMaterialfv")})
    end)
  end


  def jm_glMatrixMode(this, p_mode) when is_integer(p_mode) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :mode, p_mode)
      throw({:jexception, JR.exception("AbstractMethodError", "glMatrixMode")})
    end)
  end


  def jm_glMultMatrixf(this, p_m, p_offset) when is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :m, p_m)
      JR.lset(f, :offset, p_offset)
      throw({:jexception, JR.exception("AbstractMethodError", "glMultMatrixf")})
    end)
  end


  def jm_glMultMatrixf(this, p_m) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :m, p_m)
      throw({:jexception, JR.exception("AbstractMethodError", "glMultMatrixf")})
    end)
  end


  def jm_glMultiTexCoord4f(this, p_target, p_s, p_t, p_r, p_q) when is_integer(p_target) and is_number(p_s) and is_number(p_t) and is_number(p_r) and is_number(p_q) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :target, p_target)
      JR.lset(f, :s, p_s)
      JR.lset(f, :t, p_t)
      JR.lset(f, :r, p_r)
      JR.lset(f, :q, p_q)
      throw({:jexception, JR.exception("AbstractMethodError", "glMultiTexCoord4f")})
    end)
  end


  def jm_glNormal3f(this, p_nx, p_ny, p_nz) when is_number(p_nx) and is_number(p_ny) and is_number(p_nz) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :nx, p_nx)
      JR.lset(f, :ny, p_ny)
      JR.lset(f, :nz, p_nz)
      throw({:jexception, JR.exception("AbstractMethodError", "glNormal3f")})
    end)
  end


  def jm_glNormalPointer(this, p_type, p_stride, p_pointer) when is_integer(p_type) and is_integer(p_stride) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :type, p_type)
      JR.lset(f, :stride, p_stride)
      JR.lset(f, :pointer, p_pointer)
      throw({:jexception, JR.exception("AbstractMethodError", "glNormalPointer")})
    end)
  end


  def jm_glOrthof(this, p_left, p_right, p_bottom, p_top, p_zNear, p_zFar) when is_number(p_left) and is_number(p_right) and is_number(p_bottom) and is_number(p_top) and is_number(p_zNear) and is_number(p_zFar) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :left, p_left)
      JR.lset(f, :right, p_right)
      JR.lset(f, :bottom, p_bottom)
      JR.lset(f, :top, p_top)
      JR.lset(f, :zNear, p_zNear)
      JR.lset(f, :zFar, p_zFar)
      throw({:jexception, JR.exception("AbstractMethodError", "glOrthof")})
    end)
  end


  def jm_glPixelStorei(this, p_pname, p_param) when is_integer(p_pname) and is_integer(p_param) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :param, p_param)
      throw({:jexception, JR.exception("AbstractMethodError", "glPixelStorei")})
    end)
  end


  def jm_glPointSize(this, p_size) when is_number(p_size) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :size, p_size)
      throw({:jexception, JR.exception("AbstractMethodError", "glPointSize")})
    end)
  end


  def jm_glPolygonOffset(this, p_factor, p_units) when is_number(p_factor) and is_number(p_units) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :factor, p_factor)
      JR.lset(f, :units, p_units)
      throw({:jexception, JR.exception("AbstractMethodError", "glPolygonOffset")})
    end)
  end


  def jm_glPopMatrix(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glPopMatrix")})
    end)
  end


  def jm_glPushMatrix(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glPushMatrix")})
    end)
  end


  def jm_glReadPixels(this, p_x, p_y, p_width, p_height, p_format, p_type, p_pixels) when is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) and is_integer(p_format) and is_integer(p_type) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
      JR.lset(f, :format, p_format)
      JR.lset(f, :type, p_type)
      JR.lset(f, :pixels, p_pixels)
      throw({:jexception, JR.exception("AbstractMethodError", "glReadPixels")})
    end)
  end


  def jm_glRotatef(this, p_angle, p_x, p_y, p_z) when is_number(p_angle) and is_number(p_x) and is_number(p_y) and is_number(p_z) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :angle, p_angle)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :z, p_z)
      throw({:jexception, JR.exception("AbstractMethodError", "glRotatef")})
    end)
  end


  def jm_glRotatex(this, p_angle, p_x, p_y, p_z) when is_integer(p_angle) and is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :angle, p_angle)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :z, p_z)
      throw({:jexception, JR.exception("AbstractMethodError", "glRotatex")})
    end)
  end


  def jm_glSampleCoverage(this, p_value, p_invert) when is_number(p_value) and is_boolean(p_invert) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :value, p_value)
      JR.lset(f, :invert, p_invert)
      throw({:jexception, JR.exception("AbstractMethodError", "glSampleCoverage")})
    end)
  end


  def jm_glScalef(this, p_x, p_y, p_z) when is_number(p_x) and is_number(p_y) and is_number(p_z) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :z, p_z)
      throw({:jexception, JR.exception("AbstractMethodError", "glScalef")})
    end)
  end


  def jm_glScalex(this, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :z, p_z)
      throw({:jexception, JR.exception("AbstractMethodError", "glScalex")})
    end)
  end


  def jm_glScissor(this, p_x, p_y, p_width, p_height) when is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
      throw({:jexception, JR.exception("AbstractMethodError", "glScissor")})
    end)
  end


  def jm_glShadeModel(this, p_mode) when is_integer(p_mode) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :mode, p_mode)
      throw({:jexception, JR.exception("AbstractMethodError", "glShadeModel")})
    end)
  end


  def jm_glStencilFunc(this, p_func, p_ref, p_mask) when is_integer(p_func) and is_integer(p_ref) and is_integer(p_mask) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :func, p_func)
      JR.lset(f, :ref, p_ref)
      JR.lset(f, :mask, p_mask)
      throw({:jexception, JR.exception("AbstractMethodError", "glStencilFunc")})
    end)
  end


  def jm_glStencilMask(this, p_mask) when is_integer(p_mask) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :mask, p_mask)
      throw({:jexception, JR.exception("AbstractMethodError", "glStencilMask")})
    end)
  end


  def jm_glStencilOp(this, p_fail, p_zfail, p_zpass) when is_integer(p_fail) and is_integer(p_zfail) and is_integer(p_zpass) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :fail, p_fail)
      JR.lset(f, :zfail, p_zfail)
      JR.lset(f, :zpass, p_zpass)
      throw({:jexception, JR.exception("AbstractMethodError", "glStencilOp")})
    end)
  end


  def jm_glTexCoordPointer(this, p_size, p_type, p_stride, p_pointer) when is_integer(p_size) and is_integer(p_type) and is_integer(p_stride) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :size, p_size)
      JR.lset(f, :type, p_type)
      JR.lset(f, :stride, p_stride)
      JR.lset(f, :pointer, p_pointer)
      throw({:jexception, JR.exception("AbstractMethodError", "glTexCoordPointer")})
    end)
  end


  def jm_glTexEnvf(this, p_target, p_pname, p_param) when is_integer(p_target) and is_integer(p_pname) and is_number(p_param) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :target, p_target)
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :param, p_param)
      throw({:jexception, JR.exception("AbstractMethodError", "glTexEnvf")})
    end)
  end


  def jm_glTexEnvfv(this, p_target, p_pname, p_params, p_offset) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_offset) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :target, p_target)
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :params, p_params)
      JR.lset(f, :offset, p_offset)
      throw({:jexception, JR.exception("AbstractMethodError", "glTexEnvfv")})
    end)
  end


  def jm_glTexEnvfv(this, p_target, p_pname, p_params) when is_integer(p_target) and is_integer(p_pname) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :target, p_target)
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :params, p_params)
      throw({:jexception, JR.exception("AbstractMethodError", "glTexEnvfv")})
    end)
  end


  def jm_glTexImage2D(this, p_target, p_level, p_internalformat, p_width, p_height, p_border, p_format, p_type, p_pixels) when is_integer(p_target) and is_integer(p_level) and is_integer(p_internalformat) and is_integer(p_width) and is_integer(p_height) and is_integer(p_border) and is_integer(p_format) and is_integer(p_type) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :target, p_target)
      JR.lset(f, :level, p_level)
      JR.lset(f, :internalformat, p_internalformat)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
      JR.lset(f, :border, p_border)
      JR.lset(f, :format, p_format)
      JR.lset(f, :type, p_type)
      JR.lset(f, :pixels, p_pixels)
      throw({:jexception, JR.exception("AbstractMethodError", "glTexImage2D")})
    end)
  end


  def jm_glTexParameterf(this, p_target, p_pname, p_param) when is_integer(p_target) and is_integer(p_pname) and is_number(p_param) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :target, p_target)
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :param, p_param)
      throw({:jexception, JR.exception("AbstractMethodError", "glTexParameterf")})
    end)
  end


  def jm_glTexParameteri(this, p_target, p_pname, p_param) when is_integer(p_target) and is_integer(p_pname) and is_integer(p_param) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :target, p_target)
      JR.lset(f, :pname, p_pname)
      JR.lset(f, :param, p_param)
      throw({:jexception, JR.exception("AbstractMethodError", "glTexParameteri")})
    end)
  end


  def jm_glTexSubImage2D(this, p_target, p_level, p_xoffset, p_yoffset, p_width, p_height, p_format, p_type, p_pixels) when is_integer(p_target) and is_integer(p_level) and is_integer(p_xoffset) and is_integer(p_yoffset) and is_integer(p_width) and is_integer(p_height) and is_integer(p_format) and is_integer(p_type) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :target, p_target)
      JR.lset(f, :level, p_level)
      JR.lset(f, :xoffset, p_xoffset)
      JR.lset(f, :yoffset, p_yoffset)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
      JR.lset(f, :format, p_format)
      JR.lset(f, :type, p_type)
      JR.lset(f, :pixels, p_pixels)
      throw({:jexception, JR.exception("AbstractMethodError", "glTexSubImage2D")})
    end)
  end


  def jm_glTranslatef(this, p_x, p_y, p_z) when is_number(p_x) and is_number(p_y) and is_number(p_z) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :z, p_z)
      throw({:jexception, JR.exception("AbstractMethodError", "glTranslatef")})
    end)
  end


  def jm_glVertexPointer(this, p_size, p_type, p_stride, p_pointer) when is_integer(p_size) and is_integer(p_type) and is_integer(p_stride) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :size, p_size)
      JR.lset(f, :type, p_type)
      JR.lset(f, :stride, p_stride)
      JR.lset(f, :pointer, p_pointer)
      throw({:jexception, JR.exception("AbstractMethodError", "glVertexPointer")})
    end)
  end


  def jm_glViewport(this, p_x, p_y, p_width, p_height) when is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
      throw({:jexception, JR.exception("AbstractMethodError", "glViewport")})
    end)
  end


  def jm_glBegin(this, p_i) when is_integer(p_i) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :i, p_i)
      throw({:jexception, JR.exception("AbstractMethodError", "glBegin")})
    end)
  end


  def jm_glEnd(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "glEnd")})
    end)
  end


  def jm_glVertex3f(this, p_f, p_f2, p_f3) when is_number(p_f) and is_number(p_f2) and is_number(p_f3) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :f, p_f)
      JR.lset(f, :f2, p_f2)
      JR.lset(f, :f3, p_f3)
      throw({:jexception, JR.exception("AbstractMethodError", "glVertex3f")})
    end)
  end


  def jm_glPolygonMode(this, p_i, p_i1) when is_integer(p_i) and is_integer(p_i1) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :i, p_i)
      JR.lset(f, :i1, p_i1)
      throw({:jexception, JR.exception("AbstractMethodError", "glPolygonMode")})
    end)
  end
end


