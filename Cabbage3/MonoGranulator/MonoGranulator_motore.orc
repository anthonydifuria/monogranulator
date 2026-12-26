; MonoGranulator - Anthony Di Furia
; MOTORE AUDIO
; Versione Cabbage 3 del motore Csound dell'app iOS (MonoGranulator v12).
; I punti cambiati rispetto all'originale sono segnati con "CABBAGE".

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

giWaveW = 893
giWave ftgen 100, 0, -896, -2, 0   ; solo per il disegno della forma d'onda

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

kRec cabbageGetValue "rec"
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
cabbageSet kOn, "recState", "label.text", "recording"
cabbageSet kOff, "recState", "label.text", "ready"
cabbageSet kOff, "wave", "tableNumber", 100

kPos cabbageGetValue "phase"
kMove changed kPos
cabbageSet kMove, "cursor", "bounds.left", 10+kPos*giWaveW

endin

instr 2
kndx = 0
while kndx < 896 do
 tablew 0, kndx, giWave
 kndx += 1
od
turnoff
endin

instr 3 ;INPUT LIVE

aL inch 1

; CABBAGE: picchi per il disegno, 896 fette (mai meno della larghezza del disegno: Cabbage 3 si blocca) in 6 secondi
kslice = int(timeinstk()*ksmps/(sr*6)*896)
kslice = (kslice > 895 ? 895 : kslice)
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
kamp_original cabbageGetValue "in_original"
gkamp_original = kamp_original*kamp_original*kamp_original

;phase
gkvel1 cabbageGetValue "phase"

;duration
kdur1 cabbageGetValue "dur"

kdur = kdur1

gkdur1 = kdur/1000

kdur_rand1 cabbageGetValue "dur_rand"

kdur_rand = kdur_rand1
gkdur_rand = kdur_rand/1000

;env
; CABBAGE: nell'app iOS i quattro tempi sommavano sempre a 1, qui li normalizzo
katt cabbageGetValue "att"
kdec cabbageGetValue "dec"
ksus cabbageGetValue "sus"
krel cabbageGetValue "rel"
ksum_env = katt+kdec+ksus+krel
ksum_env = (ksum_env <= 0 ? 1 : ksum_env)
gka_env = katt/ksum_env
gkd_env = kdec/ksum_env
gks_env = ksus/ksum_env
gkr_env = krel/ksum_env

gkamp_Aenv cabbageGetValue "amp_att"
gkamp_Denv cabbageGetValue "amp_dec"
gkamp_Senv cabbageGetValue "amp_sus"
gkamp_Renv cabbageGetValue "amp_rel"

;dens
kdens1 cabbageGetValue "dens"

kdens = kdens1

gkdens = 1/(kdens <= 0 ? 0.5 : kdens)

kdens_rand1 cabbageGetValue "dens_rand"

gkdens_rand = kdens_rand1

;freq
gkfreq_rand cabbageGetValue "freq_rand"

;Effect
kfond_eq1 cabbageGetValue "fond_eq"
gkfond_eq = kfond_eq1

gkcut cabbageGetValue "cut"
gkfeedback cabbageGetValue "feedback"
kp1 cabbageGetValue "p1"
gkp1 = kp1*kp1*kp1

gkrand_harmonic cabbageGetValue "rand_harmonic"

kam_freq1 cabbageGetValue "AM_freq"
gkam_freq = kam_freq1

kam_rand cabbageGetValue "AM_rand"
kmin_rand cabbageGetValue "min_rand_AM"
kmax_rand cabbageGetValue "max_rand_AM"
krate_rand cabbageGetValue "rate_rand_AM"
krand_AM randomh kmin_rand, kmax_rand, krate_rand
krand_AM portk krand_AM, 0.1

gkrand_AM = krand_AM*kam_rand
kam_amp cabbageGetValue "AM_amp"
gkam_amp = kam_amp*kam_amp*kam_amp

;SPACE
gkwidth cabbageGetValue "width"
gkdepth cabbageGetValue "depth"
gkspreadPAN cabbageGetValue "spreadPAN"
gkspreadDIST cabbageGetValue "spreadDist"
;gkairfilter chnget "air"   ; CABBAGE: canale mai usato dal motore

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
kfreq_oct1 cabbageGetValue "freq_oct"
gkfreq_oct pow 2, kfreq_oct1

endin


instr 16

kamp_FM1 cabbageGetValue "amp_FM"
kamp_FM2 = 0   ; CABBAGE: era il canale "amp_FM2", senza controllo nell'app
kamp_FM3 = 0   ; CABBAGE: era il canale "amp_FM3", senza controllo nell'app
kamp_FM = kamp_FM1+kamp_FM2+kamp_FM3

kfreq_FM1 cabbageGetValue "freq_FM"
kfreq_FM2 = 0   ; CABBAGE: era il canale "freq_FM2", senza controllo nell'app
kfreq_FM3 = 0   ; CABBAGE: era il canale "freq_FM3", senza controllo nell'app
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
inum cabbageGetValue "num"
iden cabbageGetValue "den"
iden = (iden == 0 ? 1 : iden)
ires_ratio cabbageGetValue "res_ratio"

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
kroom cabbageGetValue "room"
kdamp cabbageGetValue "damp"
kampRev0 cabbageGetValue "revAmp"
kampRev = kampRev0*kampRev0*kampRev0

;REV
arevL, arevR freeverb gaoutRevL*kampRev, gaoutRevR*kampRev, kroom, kdamp

;METER
koutput0 cabbageGetValue "output"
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
