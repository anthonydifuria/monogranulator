; MonoGranulator - Anthony Di Furia
; Registra 6 secondi dall'ingresso (REC) e li granula.
; Versione Cabbage 2 del motore Csound iOS v12 (AUv3).
; I punti cambiati rispetto all'originale sono segnati con "CABBAGE".
<Cabbage>
form caption("MonoGranulator") size(950, 678), colour(0, 0, 0), guiMode("queue"), pluginId("MGrR"), bundle("MonoGranulator.snaps")
; ---- titolo e preset
label bounds(10, 10, 420, 28), text("MonoGranulator"), fontColour(0, 255, 255), align("left"), fontSize(26)
combobox bounds(560, 12, 220, 25), populate("*.snaps"), channelType("string"), channel("presets"), colour(16, 20, 20), fontColour(0, 255, 255), outlineColour(0, 128, 128)
filebutton bounds(790, 12, 70, 25), channel("savePreset"), text("Save"), populate("*.snaps"), mode("named preset"), colour(16, 20, 20), fontColour(0, 255, 255), outlineColour(0, 128, 128)
filebutton bounds(870, 12, 70, 25), channel("delPreset"), text("Remove"), populate("*.snaps"), mode("remove preset"), colour(16, 20, 20), fontColour(0, 255, 255), outlineColour(0, 128, 128)
; ---- suono registrato (6 secondi) e punto di lettura dei grani
gentable bounds(10, 48, 930, 110), channel("wave"), tableNumber(100), ampRange(0, 1, 100, 0.01), tableColour:0(0, 255, 255), tableBackgroundColour(26, 26, 26), tableGridColour(26, 26, 26), outlineThickness(1), fill(1)
hslider bounds(10, 162, 930, 24), channel("phase"), range(0, 1, 0, 1, 0.001), colour(0, 255, 255), trackerColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
; ---- livelli, posizione, meter
groupbox bounds(10, 192, 500, 118), text(""), colour(16, 20, 20), outlineColour(0, 128, 128), fontColour(0, 255, 255)
label bounds(14, 196, 492, 14), text("MASTER"), fontColour(0, 255, 255), align("centre"), fontSize(13)
button bounds(20, 230, 70, 36), channel("rec"), text("REC", "REC"), latched(0), automatable(0), presetIgnore(1), corners(4), colour:0(0, 70, 70), colour:1(180, 30, 30), fontColour:0(0, 255, 255), fontColour:1(255, 255, 255)
label bounds(14, 272, 82, 14), channel("recState"), text("press REC"), fontColour(0, 255, 255), align("centre"), fontSize(12)
rslider bounds(98, 214, 80, 92), channel("in_original"), range(0, 1, 1, 1, 0.001), text("INPUT"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(179, 214, 80, 92), channel("p1"), range(0, 1, 0, 1, 0.001), text("RESON"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(260, 214, 80, 92), channel("AM_amp"), range(0, 1, 0, 1, 0.001), text("AM"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(341, 214, 80, 92), channel("revAmp"), range(0, 1, 0, 1, 0.001), text("REVERB"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(422, 214, 80, 92), channel("output"), range(0, 1, 1, 1, 0.001), text("OUTPUT"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
groupbox bounds(520, 192, 336, 118), text(""), colour(16, 20, 20), outlineColour(0, 128, 128), fontColour(0, 255, 255)
label bounds(524, 196, 328, 14), text("LOCALIZATION"), fontColour(0, 255, 255), align("centre"), fontSize(13)
rslider bounds(526, 214, 80, 92), channel("width"), range(0, 1, 0.5, 1, 0.001), text("Pan"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(607, 214, 80, 92), channel("spreadPAN"), range(0, 1, 1, 1, 0.001), text("Pan Spread"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(688, 214, 80, 92), channel("depth"), range(0, 1, 0, 1, 0.001), text("Distance"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(769, 214, 80, 92), channel("spreadDist"), range(0, 1, 0, 1, 0.001), text("Dist Spread"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
groupbox bounds(866, 192, 74, 118), text(""), colour(16, 20, 20), outlineColour(0, 128, 128), fontColour(0, 255, 255)
label bounds(870, 196, 66, 14), text("OUT"), fontColour(0, 255, 255), align("centre"), fontSize(13)
vmeter bounds(881, 218, 16, 70), channel("meterL"), value(0), outlineColour(0, 128, 128), overlayColour(10, 14, 14), meterColour:0(255, 60, 60), meterColour:1(0, 255, 255), meterColour:2(0, 128, 128), outlineThickness(1)
label bounds(879, 290, 20, 13), text("L"), fontColour(0, 255, 255), fontSize(12)
vmeter bounds(907, 218, 16, 70), channel("meterR"), value(0), outlineColour(0, 128, 128), overlayColour(10, 14, 14), meterColour:0(255, 60, 60), meterColour:1(0, 255, 255), meterColour:2(0, 128, 128), outlineThickness(1)
label bounds(905, 290, 20, 13), text("R"), fontColour(0, 255, 255), fontSize(12)
; ---- grani
groupbox bounds(10, 316, 180, 118), text(""), colour(16, 20, 20), outlineColour(0, 128, 128), fontColour(0, 255, 255)
label bounds(14, 320, 172, 14), text("GRAIN DENSITY"), fontColour(0, 255, 255), align("centre"), fontSize(13)
rslider bounds(18, 338, 80, 92), channel("dens"), range(0.5, 150, 8.8, 0.5, 0.01), text("Grain/sec"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(102, 338, 80, 92), channel("dens_rand"), range(0, 1, 0, 1, 0.001), text("Random"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
groupbox bounds(10, 440, 180, 118), text(""), colour(16, 20, 20), outlineColour(0, 128, 128), fontColour(0, 255, 255)
label bounds(14, 444, 172, 14), text("GRAIN DURATION"), fontColour(0, 255, 255), align("centre"), fontSize(13)
rslider bounds(18, 462, 80, 92), channel("dur"), range(1, 500, 500, 0.5, 0.1), text("Time"), valueTextBox(1), valuePostfix(" ms"), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(102, 462, 80, 92), channel("dur_rand"), range(0, 1000, 1000, 0.5, 0.1), text("Random"), valueTextBox(1), valuePostfix(" ms"), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
groupbox bounds(200, 316, 365, 242), text(""), colour(16, 20, 20), outlineColour(0, 128, 128), fontColour(0, 255, 255)
label bounds(204, 320, 357, 14), text("GRAIN ENVELOPE"), fontColour(0, 255, 255), align("centre"), fontSize(13)
rslider bounds(208, 342, 84, 98), channel("att"), range(0.01, 1, 0.01, 1, 0.001), text("Attack Time"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(296, 342, 84, 98), channel("amp_att"), range(0, 1, 1, 1, 0.001), text("Attack Amp"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(384, 342, 84, 98), channel("dec"), range(0.01, 1, 0.33, 1, 0.001), text("Decay Time"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(472, 342, 84, 98), channel("amp_dec"), range(0, 1, 0.5, 1, 0.001), text("Decay Amp"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(208, 450, 84, 98), channel("sus"), range(0.01, 1, 0.33, 1, 0.001), text("Sustain Time"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(296, 450, 84, 98), channel("amp_sus"), range(0, 1, 0.5, 1, 0.001), text("Sustain Amp"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(384, 450, 84, 98), channel("rel"), range(0.01, 1, 0.33, 1, 0.001), text("Release Time"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(472, 450, 84, 98), channel("amp_rel"), range(0, 1, 0, 1, 0.001), text("Release Amp"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
groupbox bounds(575, 316, 365, 242), text(""), colour(16, 20, 20), outlineColour(0, 128, 128), fontColour(0, 255, 255)
label bounds(579, 320, 357, 14), text("FREQUENCY"), fontColour(0, 255, 255), align("centre"), fontSize(13)
rslider bounds(583, 342, 84, 98), channel("freq_oct"), range(-4, 4, 0, 1, 0.001), text("Octave"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(671, 342, 84, 98), channel("freq_rand"), range(0, 1, 0, 1, 0.001), text("Random"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(759, 342, 84, 98), channel("amp_FM"), range(0, 1, 0, 0.5, 0.001), text("FM Signal"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(847, 342, 84, 98), channel("freq_FM"), range(0, 200, 0, 0.5, 0.01), text("FM Carrier"), valueTextBox(1), valuePostfix(" Hz"), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(583, 450, 84, 98), channel("num"), range(1, 10, 1, 1, 0.01), text("Geo Num"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(671, 450, 84, 98), channel("den"), range(1, 10, 1, 1, 0.01), text("Geo Den"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(759, 450, 84, 98), channel("res_ratio"), range(0, 9, 0, 1, 1), text("Geo Add"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
; ---- filtro risonante, AM, riverbero
groupbox bounds(10, 564, 336, 108), text(""), colour(16, 20, 20), outlineColour(0, 128, 128), fontColour(0, 255, 255)
label bounds(14, 568, 328, 14), text("RESON FILTER"), fontColour(0, 255, 255), align("centre"), fontSize(13)
rslider bounds(16, 583, 80, 86), channel("fond_eq"), range(20, 2000, 20, 0.5, 0.1), text("Freq"), valueTextBox(1), valuePostfix(" Hz"), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(97, 583, 80, 86), channel("rand_harmonic"), range(0, 9, 0, 1, 1), text("Harm"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(178, 583, 80, 86), channel("feedback"), range(0, 0.99, 0.6, 1, 0.001), text("Reson"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(259, 583, 80, 86), channel("cut"), range(20, 20000, 1000, 0.4, 1), text("Cut"), valueTextBox(1), valuePostfix(" Hz"), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
groupbox bounds(356, 564, 412, 108), text(""), colour(16, 20, 20), outlineColour(0, 128, 128), fontColour(0, 255, 255)
label bounds(360, 568, 404, 14), text("AMP MODULATION"), fontColour(0, 255, 255), align("centre"), fontSize(13)
rslider bounds(362, 583, 80, 86), channel("AM_freq"), range(0, 100, 0, 0.5, 0.01), text("Freq"), valueTextBox(1), valuePostfix(" Hz"), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(443, 583, 80, 86), channel("min_rand_AM"), range(0, 200, 0, 0.5, 0.1), text("Rand Min"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(524, 583, 80, 86), channel("max_rand_AM"), range(0, 200, 100, 0.5, 0.1), text("Rand Max"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(605, 583, 80, 86), channel("rate_rand_AM"), range(0, 100, 0.1, 0.4, 0.01), text("Rand Rate"), valueTextBox(1), valuePostfix(" Hz"), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(686, 583, 80, 86), channel("AM_rand"), range(0, 10, 0, 1, 0.01), text("Rand Add"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
groupbox bounds(778, 564, 162, 108), text(""), colour(16, 20, 20), outlineColour(0, 128, 128), fontColour(0, 255, 255)
label bounds(782, 568, 154, 14), text("REVERB"), fontColour(0, 255, 255), align("centre"), fontSize(13)
rslider bounds(780, 583, 78, 86), channel("room"), range(0, 1, 0, 1, 0.001), text("Room"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
rslider bounds(860, 583, 78, 86), channel("damp"), range(0, 1, 0.5, 1, 0.001), text("Damp"), valueTextBox(1), colour(40, 60, 60), trackerColour(0, 255, 255), outlineColour(0, 128, 128), textColour(0, 255, 255), fontColour(0, 255, 255)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -m0d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; sr lo decide il DAW
ksmps = 64


nchnls = 2
0dbfs = 1

;------------------------------------------------------------
;to make sure does not plays everything...
;------------------------------------------------------------
massign 0, 0   ; il MIDI non deve far partire gli strumenti

pgmassign 0, 0

seed 0
giLiveBuf1    ftgen     0, 0, 1024*1024, -2, 0
giLiveBuf2    ftgen     0, 0, 1024*1024, -2, 0
giphasfreq1 = 1 / (ftlen(giLiveBuf1) / sr)
giphasfreq2 = 1 / (ftlen(giLiveBuf2) / sr)

giWave ftgen 100, 0, 512, -2, 0   ; solo per il disegno della forma d'onda

gares1 init 0
gaoutL init 0
gaoutR init 0
gaoutRevL init 0
gaoutRevR init 0
girand init 0
gidens_rand init 0
giperiodic_dens init 0
giratio_wave init 0
gkwidth init 0
gkdepth init 1
gkpeak_reset init 0
gkpeakinitL init 0
gkpeakinitR init 0
giPanMeter init 0
giamp0 init 0

;POSITION
gkvelPosition init 0


gaMeterL init 0
gaMeterR init 0
gagrainmono init 0

;--------------------------------------------- CABBAGE: pulsante REC e cursore
instr 1

kRec chnget "rec"
kPress trigger kRec, 0.5, 0
kBusy active 3
if (kPress == 1 && kBusy == 0) then
 event "i", 8, 0, 0.1      ; ferma i grani e li fa ripartire dopo 6 secondi
 event "i", 3, 0, 6        ; ingresso
 event "i", 13, 0, 6       ; scrittura nel buffer
 event "i", 2, 0, 0.1      ; pulisce il disegno
endif

kOn trigger kBusy, 0.5, 0
kOff trigger kBusy, 0.5, 1
cabbageSet kOn, "recState", "text", "recording 6 s"
cabbageSet kOff, "recState", "text", "ready"
cabbageSet kOff, "wave", "tableNumber", 100

kPos chnget "phase"
kMove changed kPos
cabbageSet kMove, "wave", "scrubberPosition", kPos*512, 100

endin

instr 2
kndx = 0
while kndx < 512 do
 tablew 0, kndx, giWave
 kndx += 1
od
turnoff
endin

instr 3 ;INPUT LIVE

aL inch 1

; CABBAGE: picchi per il disegno, 512 fette in 6 secondi
kslice = int(timeinstk()*ksmps/(sr*6)*512)
kslice = (kslice > 511 ? 511 : kslice)
knew changed kslice
kpk max_k aL, knew, 1
if (knew == 1) then
 kwr = (kslice < 1 ? 0 : kslice-1)
 tablew kpk, kwr, giWave
endif
cabbageSet metro(12), "wave", "tableNumber", 100

gagrainmono = aL

endin

instr 8
event_i "i", 9, 0, 0.05
event_i "i", 40, 6, 360000000000
event_i "i", 14, 6, 360000000000
endin

;init grain
instr 9

turnoff2 14,0,0
turnoff2 17,0,0
turnoff2 40,0,0

endin

instr 11

;amplitude original
kamp_original chnget "in_original"
gkamp_original = kamp_original*kamp_original*kamp_original

;phase
gkvel1 chnget "phase"

;duration
kdur1 chnget "dur"

kdur = kdur1

gkdur1 = kdur/1000

kdur_rand1 chnget "dur_rand"

kdur_rand = kdur_rand1
gkdur_rand = kdur_rand/1000

;env
; CABBAGE: nell'app iOS i quattro tempi sommavano sempre a 1, qui li normalizzo
katt chnget "att"
kdec chnget "dec"
ksus chnget "sus"
krel chnget "rel"
ksum_env = katt+kdec+ksus+krel
ksum_env = (ksum_env <= 0 ? 1 : ksum_env)
gka_env = katt/ksum_env
gkd_env = kdec/ksum_env
gks_env = ksus/ksum_env
gkr_env = krel/ksum_env

gkamp_Aenv chnget "amp_att"
gkamp_Denv chnget "amp_dec"
gkamp_Senv chnget "amp_sus"
gkamp_Renv chnget "amp_rel"

;dens
kdens1 chnget "dens"

kdens = kdens1

gkdens = 1/(kdens <= 0 ? 0.5 : kdens)

kdens_rand1 chnget "dens_rand"

gkdens_rand = kdens_rand1

;freq
gkfreq_rand chnget "freq_rand"

;Effect
kfond_eq1 chnget "fond_eq"
gkfond_eq = kfond_eq1

gkcut chnget "cut"
gkfeedback chnget "feedback"
kp1 chnget "p1"
gkp1 = kp1*kp1*kp1

gkrand_harmonic chnget "rand_harmonic"

kam_freq1 chnget "AM_freq"
gkam_freq = kam_freq1

kam_rand chnget "AM_rand"
kmin_rand chnget "min_rand_AM"
kmax_rand chnget "max_rand_AM"
krate_rand chnget "rate_rand_AM"
krand_AM randomh kmin_rand, kmax_rand, krate_rand
krand_AM portk krand_AM, 0.1

gkrand_AM = krand_AM*kam_rand
kam_amp chnget "AM_amp"
gkam_amp = kam_amp*kam_amp*kam_amp

;SPACE
gkwidth chnget "width"
gkdepth chnget "depth"
gkspreadPAN chnget "spreadPAN"
gkspreadDIST chnget "spreadDist"
gkairfilter chnget "air"

endin


instr 13;INITIALITATION GRANULATION 1

awritpnt    phasor        giphasfreq1

ptablew        gagrainmono, awritpnt, giLiveBuf1, 1, 0, 1

gagrainmono = 0

endin


instr 14

clock:
gidens_rand = rnd((i(gkdens)-0.01)*i(gkdens_rand))


timout 0, (i(gkdens)-gidens_rand), time
reinit clock

time:
girand = rnd(i(gkdur_rand))

event_i "i", 17, 0, i(gkdur1)+girand

;freq
kfreq_oct1 chnget "freq_oct"
gkfreq_oct pow 2, kfreq_oct1

endin


instr 16

kamp_FM1 chnget "amp_FM"
kamp_FM2 chnget "amp_FM2"
kamp_FM3 chnget "amp_FM3"
kamp_FM = kamp_FM1+kamp_FM2+kamp_FM3

kfreq_FM1 chnget "freq_FM"
kfreq_FM2 chnget "freq_FM2"
kfreq_FM3 chnget "freq_FM3"
kfreq_FM = kfreq_FM1+kfreq_FM2+kfreq_FM3

kfFM oscili kamp_FM, kfreq_FM, 1

gkfFM = abs(kfFM)

endin


instr 17

;dur
idur_sum = (i(gkdur1)+girand)

;env
iadsr = idur_sum/4

iattack = 4*iadsr*i(gka_env)
idecay = 4*iadsr*i(gkd_env)
isustain = 4*iadsr*i(gks_env)
irelease = 4*iadsr*i(gkr_env)
iampatt = i(gkamp_Aenv)
iampdec = i(gkamp_Denv)
iampsus = i(gkamp_Senv)
iamprel = i(gkamp_Renv)


;freq
irand_freq = rnd(3)*i(gkfreq_rand)

; CABBAGE: letti a i-time, cosi' ogni grano usa il valore attuale e non quello del grano precedente
inum chnget "num"
iden chnget "den"
iden = (iden == 0 ? 1 : iden)
ires_ratio chnget "res_ratio"

irand_freq_ratio = int(rnd(ires_ratio))
irand_ratio = inum/iden

if(irand_freq_ratio = 0)then

ifreq_r = 1*1

elseif(irand_freq_ratio = 1)then

ifreq_r = irand_ratio

elseif(irand_freq_ratio = 2)then

ifreq_r = irand_ratio*irand_ratio

elseif(irand_freq_ratio = 3)then

ifreq_r = irand_ratio*irand_ratio*irand_ratio

elseif(irand_freq_ratio = 4)then

ifreq_r = irand_ratio*irand_ratio*irand_ratio*irand_ratio

elseif(irand_freq_ratio = 5)then

ifreq_r = irand_ratio*irand_ratio*irand_ratio*irand_ratio*irand_ratio

elseif(irand_freq_ratio = 6)then

ifreq_r = irand_ratio*irand_ratio*irand_ratio*irand_ratio*irand_ratio*irand_ratio

elseif(irand_freq_ratio = 7)then

ifreq_r = irand_ratio*irand_ratio*irand_ratio*irand_ratio*irand_ratio*irand_ratio

elseif(irand_freq_ratio = 8)then

ifreq_r = irand_ratio*irand_ratio*irand_ratio*irand_ratio*irand_ratio*irand_ratio*irand_ratio

elseif(irand_freq_ratio = 9)then

ifreq_r = irand_ratio*irand_ratio*irand_ratio*irand_ratio*irand_ratio*irand_ratio*irand_ratio*irand_ratio

endif


;generation
aenv linseg 0, iattack, iampatt, idecay, iampdec, isustain, iampsus, irelease, iamprel

aoriginal oscili 1, giphasfreq1, giLiveBuf1, i(gkvel1)*((sr*6)/(1024*1024))

awritpnt    phasor        giphasfreq2

ptablew        aoriginal, awritpnt, giLiveBuf2, 1, 0, 1

aresInit oscili 1, (giphasfreq2*(i(gkfreq_oct)+irand_freq)*ifreq_r)+gkfFM, giLiveBuf2, 0

ares = aresInit

;Amplitude Original
ares_original = ares*aenv*gkamp_original

;Amplitude modulation
aAM oscili gkam_amp,gkam_freq+gkrand_AM,1
aAM_out = ares*aenv*aAM


;Waveguide
irand_harm = int(rnd(i(gkrand_harmonic)))
ipar1 = irand_harm+1

ares1 wguide1 ares, gkfond_eq*ipar1, gkcut, gkfeedback
ares_guide = ares1*aenv*gkp1

aspatial = ares_original+aAM_out+ares_guide

;SPATIAL
istereo = (rnd(2)-1)*i(gkspreadPAN)

ipanMeter0 = i(gkwidth)+istereo


if(ipanMeter0 > 1) then

ipanMeter  = 1

elseif(ipanMeter0 < 0) then

ipanMeter  = 0

else

ipanMeter  = ipanMeter0

endif

ares_pan_sum = aspatial


idepth = sqrt(i(gkdepth))
ispreadDIST = sqrt(i(gkspreadDIST))

idist = (rnd(1)*(idepth))*(ispreadDIST)
iamp0 = (idepth)-idist

iamp = abs(iamp0-1)

giamp0 = iamp0
giPanMeter = ipanMeter

aoutL, aoutR pan2 ares_pan_sum*iamp, ipanMeter
aoutRevL, aoutRevR pan2 ares_pan_sum, ipanMeter


goto sumout

sumout:

gaoutRevL = gaoutRevL + aoutRevL
gaoutRevR = gaoutRevR + aoutRevR

gaoutL = gaoutL + aoutL
gaoutR = gaoutR + aoutR

endin


instr 40; CONTROLLO USCITE

;OUT
kroom chnget "room"
kdamp chnget "damp"
kampRev0 chnget "revAmp"
kampRev = kampRev0*kampRev0*kampRev0

;REV
arevL, arevR freeverb gaoutRevL*kampRev, gaoutRevR*kampRev, kroom, kdamp

;METER
koutput0 chnget "output"
koutput = koutput0*koutput0*koutput0

asigL = (gaoutL+arevL)*koutput
asigR = (gaoutR+arevR)*koutput

gaMeterL = asigL
gaMeterR = asigR

outs asigL,asigR

gaoutL = 0
gaoutR = 0
gaoutRevL = 0
gaoutRevR = 0
gares1 = 0

endin

;--------------------------------------------- CABBAGE: meter
instr 99

ktick metro 20
kpkL max_k gaMeterL, ktick, 1
kpkR max_k gaMeterR, ktick, 1
cabbageSetValue "meterL", limit(portk(kpkL, 0.05), 0, 1), ktick
cabbageSetValue "meterR", limit(portk(kpkR, 0.05), 0, 1), ktick
gaMeterL = 0
gaMeterR = 0

endin

</CsInstruments>
<CsScore>
f 1 0 1024 10 1

i 11 0 360000000000
i 16 0 360000000000
i 99 0 360000000000
i 1 0 360000000000

</CsScore>
</CsoundSynthesizer>
