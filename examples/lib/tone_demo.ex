defmodule ToneDemo do
  @moduledoc """
  P0: a circuit that runs in the FPGA on its own from reset: 48 kHz ticks -> an oscillator in Elixir (its
  phase is the state of `transform`) -> I2S. The CPU only stops it.
  """
  use EHLS, blocks: [EHLS.I2S]

  # 440 Hz triangle wave: phase advances 2^32 * 440 / 48000 per sample; both channels
  @spec tone_wave(u32, u32) :: {[u32], u32}
  def tone_wave(_tick, phase) do
    t = phase >>> 15
    tri = if t < 65536, do: t, else: 131_071 - t
    s = (tri - 32768) >>> 5          # quiet: +-1024 of +-32768
    {[(s &&& 0xFFFF) ||| (s &&& 0xFFFF) <<< 16], phase + 39_370_534 &&& 0xFFFF_FFFF}
  end

  definstance tone do
    ticks(48_000) |> transform(0, &tone_wave/2) |> i2s_out()
  end

  def start do
    IO.puts("tone: 440 Hz for 10 s, from the FPGA alone")
    :timer.sleep(10_000)
    tone(:stop)
    IO.puts("tone: stopped")
    :ok
  end
end
