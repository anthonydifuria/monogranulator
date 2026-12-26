<Cabbage>
{
    "pluginId": "MonR",
    "channelConfig": [{"name": "Stereo", "ins": "2", "outs": "2"}],
    "widgets": [
        {"type": "form", "caption": "MonoGranulator", "size": {"width": 916, "height": 650}, "style": {"backgroundColor": "#000000"}},
        {"type": "label", "bounds": {"left": 12, "top": 9, "width": 193, "height": 28}, "channels": [{"id": "txt1"}], "label": {"text": "MonoGranulator"}, "style": {"fontColor": "#00ffff", "fontSize": 20, "textAlign": "center"}},
        {"type": "label", "bounds": {"left": 318, "top": 14, "width": 301, "height": 20}, "channels": [{"id": "txt2"}], "label": {"text": "records 6 seconds and granulates them"}, "style": {"fontColor": "#00ffff", "fontSize": 12, "textAlign": "center"}},
        {"type": "label", "bounds": {"left": 612, "top": 14, "width": 56, "height": 20}, "channels": [{"id": "txt3"}], "label": {"text": "Preset"}, "style": {"fontColor": "#00ffff", "fontSize": 12, "textAlign": "center"}},
        {"type": "comboBox", "bounds": {"left": 676, "top": 11, "width": 230, "height": 26}, "channels": [{"id": "preset", "range": {"min": 0, "max": 20, "defaultValue": 0, "skew": 1, "increment": 1}}], "items": ["INIT", "1 DENSITY 1", "2 DENSITY 2", "3 DENSITY RAND", "4 DURATION RAND", "5 ENVELOPE 1", "6 ENVELOPE 2", "7 OCTAVE", "8 OCTAVE RAND", "9 OCTAVE GEO", "10 OCTAVE FM", "11 RESON", "12 AM", "13 PAN SPREAD", "14 DIST SPREAD", "15 REVERB", "16 MONO 1", "17 MONO 2", "18 MONO 3", "19 MONO 4", "20 MONO 5"], "style": {"backgroundColor": "#000000", "borderColor": "#008080", "borderWidth": 1, "borderRadius": 4, "fontColor": "#00ffff", "fontSize": 11, "textAlign": "center"}, "populate": {"fullFileAndPath": true}, "automatable": false, "persistence": {"preset": false, "session": false}},
        {"type": "groupBox", "id": "box4", "bounds": {"left": 10, "top": 182, "width": 480, "height": 114}, "channels": [{"id": "box4"}], "label": {"text": "MASTER"}, "automatable": false, "style": {"fontSize": 12, "backgroundColor": "#101414", "borderColor": "#008080", "borderWidth": 1, "borderRadius": 6, "fontColor": "#00ffff"}},
        {"type": "button", "bounds": {"left": 20, "top": 224, "width": 70, "height": 32}, "channels": [{"id": "rec", "range": {"min": 0, "max": 1, "defaultValue": 0, "skew": 1, "increment": 1}}], "label": {"text": {"on": "REC", "off": "REC"}}, "style": {"fontSize": 13, "borderWidth": 1, "borderColor": "#008080", "borderRadius": 4, "off": {"backgroundColor": "#000000", "textColor": "#00ffff"}, "on": {"backgroundColor": "#00a0a0", "textColor": "#ffffff"}, "hover": {"backgroundColor": "rgba(255,255,255,0.08)", "textColor": "#ffffff"}, "active": {"backgroundColor": "#00a0a0", "textColor": "#ffffff"}}, "latched": false, "automatable": false, "persistence": {"preset": false, "session": false}},
        {"type": "label", "bounds": {"left": 12, "top": 260, "width": 86, "height": 14}, "channels": [{"id": "recState"}], "label": {"text": "press REC"}, "style": {"fontColor": "#00ffff", "fontSize": 10, "textAlign": "center"}},
        {"type": "rotarySlider", "bounds": {"left": 95, "top": 204, "width": 76, "height": 84}, "channels": [{"id": "in_original", "range": {"min": 0, "max": 1, "defaultValue": 1, "increment": 0.001}}], "label": {"text": "Input"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 173, "top": 204, "width": 76, "height": 84}, "channels": [{"id": "p1", "range": {"min": 0, "max": 1, "defaultValue": 0, "increment": 0.001}}], "label": {"text": "Reson"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 251, "top": 204, "width": 76, "height": 84}, "channels": [{"id": "AM_amp", "range": {"min": 0, "max": 1, "defaultValue": 0, "increment": 0.001}}], "label": {"text": "AM"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 329, "top": 204, "width": 76, "height": 84}, "channels": [{"id": "revAmp", "range": {"min": 0, "max": 1, "defaultValue": 0, "increment": 0.001}}], "label": {"text": "Reverb"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 407, "top": 204, "width": 76, "height": 84}, "channels": [{"id": "output", "range": {"min": 0, "max": 1, "defaultValue": 1, "increment": 0.001}}], "label": {"text": "Output"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "groupBox", "id": "box5", "bounds": {"left": 498, "top": 182, "width": 324, "height": 114}, "channels": [{"id": "box5"}], "label": {"text": "LOCALIZATION"}, "automatable": false, "style": {"fontSize": 12, "backgroundColor": "#101414", "borderColor": "#008080", "borderWidth": 1, "borderRadius": 6, "fontColor": "#00ffff"}},
        {"type": "rotarySlider", "bounds": {"left": 505, "top": 204, "width": 76, "height": 84}, "channels": [{"id": "width", "range": {"min": 0, "max": 1, "defaultValue": 0.5, "increment": 0.001}}], "label": {"text": "Pan"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 583, "top": 204, "width": 76, "height": 84}, "channels": [{"id": "spreadPAN", "range": {"min": 0, "max": 1, "defaultValue": 1, "increment": 0.001}}], "label": {"text": "Pan Spread"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 661, "top": 204, "width": 76, "height": 84}, "channels": [{"id": "depth", "range": {"min": 0, "max": 1, "defaultValue": 0, "increment": 0.001}}], "label": {"text": "Distance"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 739, "top": 204, "width": 76, "height": 84}, "channels": [{"id": "spreadDist", "range": {"min": 0, "max": 1, "defaultValue": 0, "increment": 0.001}}], "label": {"text": "Dist Spread"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "groupBox", "id": "box6", "bounds": {"left": 830, "top": 182, "width": 76, "height": 114}, "channels": [{"id": "box6"}], "label": {"text": "OUT"}, "automatable": false, "style": {"fontSize": 12, "backgroundColor": "#101414", "borderColor": "#008080", "borderWidth": 1, "borderRadius": 6, "fontColor": "#00ffff"}},
        {"type": "verticalSlider", "bounds": {"left": 850, "top": 206, "width": 14, "height": 67}, "channels": [{"id": "meterL", "range": {"min": 0, "max": 1, "defaultValue": 0, "skew": 0.5, "increment": 0.001}}], "active": false, "automatable": false, "persistence": {"preset": false, "session": false}, "label": {"text": ""}, "valueText": {"visible": false}, "style": {"thumb": {"backgroundColor": "#00ffff", "borderColor": "#00ffff", "borderWidth": 0, "height": 2}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}}},
        {"type": "label", "bounds": {"left": 844, "top": 273, "width": 26, "height": 13}, "channels": [{"id": "txt7"}], "label": {"text": "L"}, "style": {"fontColor": "#00ffff", "fontSize": 10, "textAlign": "center"}},
        {"type": "verticalSlider", "bounds": {"left": 872, "top": 206, "width": 14, "height": 67}, "channels": [{"id": "meterR", "range": {"min": 0, "max": 1, "defaultValue": 0, "skew": 0.5, "increment": 0.001}}], "active": false, "automatable": false, "persistence": {"preset": false, "session": false}, "label": {"text": ""}, "valueText": {"visible": false}, "style": {"thumb": {"backgroundColor": "#00ffff", "borderColor": "#00ffff", "borderWidth": 0, "height": 2}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}}},
        {"type": "label", "bounds": {"left": 866, "top": 273, "width": 26, "height": 13}, "channels": [{"id": "txt8"}], "label": {"text": "R"}, "style": {"fontColor": "#00ffff", "fontSize": 10, "textAlign": "center"}},
        {"type": "groupBox", "id": "box9", "bounds": {"left": 10, "top": 304, "width": 93, "height": 212}, "channels": [{"id": "box9"}], "label": {"text": "DENSITY"}, "automatable": false, "style": {"fontSize": 12, "backgroundColor": "#101414", "borderColor": "#008080", "borderWidth": 1, "borderRadius": 6, "fontColor": "#00ffff"}},
        {"type": "rotarySlider", "bounds": {"left": 17, "top": 326, "width": 79, "height": 90}, "channels": [{"id": "dens", "range": {"min": 0.5, "max": 150, "defaultValue": 8.8, "skew": 0.5, "increment": 0.01}}], "label": {"text": "Grain/sec"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 17, "top": 418, "width": 79, "height": 90}, "channels": [{"id": "dens_rand", "range": {"min": 0, "max": 1, "defaultValue": 0, "increment": 0.001}}], "label": {"text": "Random"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "groupBox", "id": "box10", "bounds": {"left": 111, "top": 304, "width": 93, "height": 212}, "channels": [{"id": "box10"}], "label": {"text": "DURATION"}, "automatable": false, "style": {"fontSize": 12, "backgroundColor": "#101414", "borderColor": "#008080", "borderWidth": 1, "borderRadius": 6, "fontColor": "#00ffff"}},
        {"type": "rotarySlider", "bounds": {"left": 118, "top": 326, "width": 79, "height": 90}, "channels": [{"id": "dur", "range": {"min": 1, "max": 500, "defaultValue": 500, "skew": 0.5, "increment": 0.1}}], "label": {"text": "Time ms"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 118, "top": 418, "width": 79, "height": 90}, "channels": [{"id": "dur_rand", "range": {"min": 0, "max": 1000, "defaultValue": 1000, "skew": 0.5, "increment": 0.1}}], "label": {"text": "Random ms"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "groupBox", "id": "box11", "bounds": {"left": 212, "top": 304, "width": 351, "height": 212}, "channels": [{"id": "box11"}], "label": {"text": "GRAIN ENVELOPE"}, "automatable": false, "style": {"fontSize": 12, "backgroundColor": "#101414", "borderColor": "#008080", "borderWidth": 1, "borderRadius": 6, "fontColor": "#00ffff"}},
        {"type": "rotarySlider", "bounds": {"left": 219, "top": 326, "width": 83, "height": 90}, "channels": [{"id": "att", "range": {"min": 0.01, "max": 1, "defaultValue": 0.01, "increment": 0.001}}], "label": {"text": "Attack Time"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 304, "top": 326, "width": 83, "height": 90}, "channels": [{"id": "amp_att", "range": {"min": 0, "max": 1, "defaultValue": 1, "increment": 0.001}}], "label": {"text": "Attack Amp"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 389, "top": 326, "width": 83, "height": 90}, "channels": [{"id": "dec", "range": {"min": 0.01, "max": 1, "defaultValue": 0.33, "increment": 0.001}}], "label": {"text": "Decay Time"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 474, "top": 326, "width": 83, "height": 90}, "channels": [{"id": "amp_dec", "range": {"min": 0, "max": 1, "defaultValue": 0.5, "increment": 0.001}}], "label": {"text": "Decay Amp"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 219, "top": 418, "width": 83, "height": 90}, "channels": [{"id": "sus", "range": {"min": 0.01, "max": 1, "defaultValue": 0.33, "increment": 0.001}}], "label": {"text": "Sustain Time"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 304, "top": 418, "width": 83, "height": 90}, "channels": [{"id": "amp_sus", "range": {"min": 0, "max": 1, "defaultValue": 0.5, "increment": 0.001}}], "label": {"text": "Sustain Amp"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 389, "top": 418, "width": 83, "height": 90}, "channels": [{"id": "rel", "range": {"min": 0.01, "max": 1, "defaultValue": 0.33, "increment": 0.001}}], "label": {"text": "Release Time"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 474, "top": 418, "width": 83, "height": 90}, "channels": [{"id": "amp_rel", "range": {"min": 0, "max": 1, "defaultValue": 0, "increment": 0.001}}], "label": {"text": "Release Amp"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "groupBox", "id": "box12", "bounds": {"left": 572, "top": 304, "width": 334, "height": 212}, "channels": [{"id": "box12"}], "label": {"text": "FREQUENCY"}, "automatable": false, "style": {"fontSize": 12, "backgroundColor": "#101414", "borderColor": "#008080", "borderWidth": 1, "borderRadius": 6, "fontColor": "#00ffff"}},
        {"type": "rotarySlider", "bounds": {"left": 579, "top": 326, "width": 79, "height": 90}, "channels": [{"id": "freq_oct", "range": {"min": -4, "max": 4, "defaultValue": 0, "increment": 0.01}}], "label": {"text": "Octave"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 659, "top": 326, "width": 79, "height": 90}, "channels": [{"id": "freq_rand", "range": {"min": 0, "max": 1, "defaultValue": 0, "increment": 0.001}}], "label": {"text": "Random"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 740, "top": 326, "width": 79, "height": 90}, "channels": [{"id": "amp_FM", "range": {"min": 0, "max": 1, "defaultValue": 0, "skew": 0.5, "increment": 0.001}}], "label": {"text": "FM Signal"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 820, "top": 326, "width": 79, "height": 90}, "channels": [{"id": "freq_FM", "range": {"min": 0, "max": 200, "defaultValue": 0, "skew": 0.5, "increment": 0.01}}], "label": {"text": "FM Carrier"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 579, "top": 418, "width": 79, "height": 90}, "channels": [{"id": "num", "range": {"min": 1, "max": 10, "defaultValue": 1, "increment": 0.01}}], "label": {"text": "Geo Num"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 659, "top": 418, "width": 79, "height": 90}, "channels": [{"id": "den", "range": {"min": 1, "max": 10, "defaultValue": 1, "increment": 0.01}}], "label": {"text": "Geo Den"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 740, "top": 418, "width": 79, "height": 90}, "channels": [{"id": "res_ratio", "range": {"min": 0, "max": 9, "defaultValue": 0, "increment": 1}}], "label": {"text": "Geo Add"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "groupBox", "id": "box13", "bounds": {"left": 10, "top": 524, "width": 319, "height": 114}, "channels": [{"id": "box13"}], "label": {"text": "RESON FILTER"}, "automatable": false, "style": {"fontSize": 12, "backgroundColor": "#101414", "borderColor": "#008080", "borderWidth": 1, "borderRadius": 6, "fontColor": "#00ffff"}},
        {"type": "rotarySlider", "bounds": {"left": 17, "top": 546, "width": 75, "height": 84}, "channels": [{"id": "fond_eq", "range": {"min": 20, "max": 2000, "defaultValue": 20, "skew": 0.5, "increment": 0.1}}], "label": {"text": "Freq"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 94, "top": 546, "width": 75, "height": 84}, "channels": [{"id": "rand_harmonic", "range": {"min": 0, "max": 9, "defaultValue": 0, "increment": 1}}], "label": {"text": "Harm"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 170, "top": 546, "width": 75, "height": 84}, "channels": [{"id": "feedback", "range": {"min": 0, "max": 0.99, "defaultValue": 0.6, "increment": 0.001}}], "label": {"text": "Reson"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 247, "top": 546, "width": 75, "height": 84}, "channels": [{"id": "cut", "range": {"min": 20, "max": 20000, "defaultValue": 1000, "skew": 0.4, "increment": 1}}], "label": {"text": "Cut"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "groupBox", "id": "box14", "bounds": {"left": 337, "top": 524, "width": 395, "height": 114}, "channels": [{"id": "box14"}], "label": {"text": "AMP MODULATION"}, "automatable": false, "style": {"fontSize": 12, "backgroundColor": "#101414", "borderColor": "#008080", "borderWidth": 1, "borderRadius": 6, "fontColor": "#00ffff"}},
        {"type": "rotarySlider", "bounds": {"left": 344, "top": 546, "width": 75, "height": 84}, "channels": [{"id": "AM_freq", "range": {"min": 0, "max": 100, "defaultValue": 0, "skew": 0.5, "increment": 0.01}}], "label": {"text": "Freq Hz"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 421, "top": 546, "width": 75, "height": 84}, "channels": [{"id": "min_rand_AM", "range": {"min": 0, "max": 200, "defaultValue": 0, "skew": 0.5, "increment": 0.1}}], "label": {"text": "Rand Min"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 497, "top": 546, "width": 75, "height": 84}, "channels": [{"id": "max_rand_AM", "range": {"min": 0, "max": 200, "defaultValue": 100, "skew": 0.5, "increment": 0.1}}], "label": {"text": "Rand Max"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 574, "top": 546, "width": 75, "height": 84}, "channels": [{"id": "rate_rand_AM", "range": {"min": 0, "max": 100, "defaultValue": 0.1, "skew": 0.4, "increment": 0.01}}], "label": {"text": "Rand Rate"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 651, "top": 546, "width": 75, "height": 84}, "channels": [{"id": "AM_rand", "range": {"min": 0, "max": 10, "defaultValue": 0, "increment": 0.01}}], "label": {"text": "Rand Add"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "groupBox", "id": "box15", "bounds": {"left": 740, "top": 524, "width": 166, "height": 114}, "channels": [{"id": "box15"}], "label": {"text": "REVERB"}, "automatable": false, "style": {"fontSize": 12, "backgroundColor": "#101414", "borderColor": "#008080", "borderWidth": 1, "borderRadius": 6, "fontColor": "#00ffff"}},
        {"type": "rotarySlider", "bounds": {"left": 747, "top": 546, "width": 75, "height": 84}, "channels": [{"id": "room", "range": {"min": 0, "max": 1, "defaultValue": 0, "increment": 0.001}}], "label": {"text": "Room"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "rotarySlider", "bounds": {"left": 824, "top": 546, "width": 75, "height": 84}, "channels": [{"id": "damp", "range": {"min": 0, "max": 1, "defaultValue": 0.5, "increment": 0.001}}], "label": {"text": "Damp"}, "valueText": {"visible": true, "postfix": ""}, "knobScale": 0.84, "style": {"thumb": {"backgroundColor": "#1c2a2a", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00ffff", "backgroundColor": "#0a3c3c"}, "label": {"fontColor": "#00ffff", "fontSize": 11}, "valueText": {"fontColor": "#00ffff", "fontSize": 11}, "shadow": {"color": "none"}}},
        {"type": "genTable", "id": "wave", "bounds": {"left": 10, "top": 46, "width": 896, "height": 104}, "channels": [{"id": "wave"}], "tableNumber": 100, "range": {"x": {"start": 0, "end": -1}, "y": {"min": 0, "max": 1}}, "fill": 1, "style": {"backgroundColor": "#1a1a1a", "strokeColor": "#00ffff", "fillColor": "#00ffff", "borderColor": "#008080"}},
        {"type": "image", "id": "cursor", "bounds": {"left": 10, "top": 46, "width": 3, "height": 104}, "channels": [{"id": "cursor"}], "zIndex": 50, "style": {"backgroundColor": "#ffffff", "borderWidth": 0, "borderRadius": 0}},
        {"type": "horizontalSlider", "bounds": {"left": 10, "top": 154, "width": 896, "height": 18}, "channels": [{"id": "phase", "range": {"min": 0, "max": 1, "defaultValue": 0, "increment": 0.001}}], "label": {"text": ""}, "valueText": {"visible": false}, "style": {"thumb": {"backgroundColor": "#00ffff", "borderColor": "#008080", "borderWidth": 1}, "track": {"fillColor": "#00a0a0", "backgroundColor": "#0a3c3c"}}}
    ]
}
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -m0d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; MonoGranulator - Anthony Di Furia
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

;--------------------------------------------- CABBAGE: preset (un valore per ogni canale, nello stesso ordine)
giPreLen = 39
gSpre[] fillarray "in_original", "p1", "AM_amp", "revAmp", "output", "width", "spreadPAN", "depth", "spreadDist", "dens", "dens_rand", "dur", "dur_rand", "att",  \
   "amp_att", "dec", "amp_dec", "sus", "amp_sus", "rel", "amp_rel", "freq_oct", "freq_rand", "amp_FM", "freq_FM", "num", "den", "res_ratio", "fond_eq",  \
   "rand_harmonic", "feedback", "cut", "AM_freq", "min_rand_AM", "max_rand_AM", "rate_rand_AM", "AM_rand", "room", "damp"
giPre0 ftgen 200, 0, -39, -2, 1, 0, 0, 0, 1, 0.5, 1, 0, 0, 8.8, 0, 500, 1000, 0.01, 1, 0.33, 0.5, 0.33, 0.5, 0.33, 0, 0, 0, 0, 0, 1, 1, 0, 20, 0, 0.6, 1000, 0, 0, 100, 0.1, 0, 0,  \
   0.5   ; INIT
giPre1 ftgen 201, 0, -39, -2, 1, 0, 0, 0, 1, 0.5, 0, 0, 0, 0.5, 0, 100, 0, 0.25, 1, 0.25, 0.5, 0.25, 0.5, 0.25, 0, 0, 0, 0, 0, 1, 1, 0, 20, 0, 0.6, 1000, 0, 0, 100, 0.1, 0, 0, 0.5   ; 1 DENSITY 1
giPre2 ftgen 202, 0, -39, -2, 1, 0, 0, 0, 1, 0.5, 0, 0, 0, 57.55917, 0, 100, 0, 0.25, 1, 0.25, 0.5, 0.25, 0.5, 0.25, 0, 0, 0, 0, 0, 1, 1, 0, 20, 0, 0.6, 1000, 0, 0, 100, 0.1, 0, 0,  \
   0.5   ; 2 DENSITY 2
giPre3 ftgen 203, 0, -39, -2, 1, 0, 0, 0, 1, 0.5, 0, 0, 0, 57.55917, 0.58148, 100, 0, 0.25, 1, 0.25, 0.5, 0.25, 0.5, 0.25, 0, 0, 0, 0, 0, 1, 1, 0, 20, 0, 0.6, 1000, 0, 0, 100, 0.1,  \
   0, 0, 0.5   ; 3 DENSITY RAND
giPre4 ftgen 204, 0, -39, -2, 1, 0, 0, 0, 1, 0.5, 0, 0, 0, 57.55917, 0.58148, 213.6611, 403.7037, 0.25, 1, 0.25, 0.5, 0.25, 0.5, 0.25, 0, 0, 0, 0, 0, 1, 1, 0, 20, 0, 0.6, 1000, 0,  \
   0, 100, 0.1, 0, 0, 0.5   ; 4 DURATION RAND
giPre5 ftgen 205, 0, -39, -2, 1, 0, 0, 0, 1, 0.5, 0, 0, 0, 57.55917, 0.58148, 213.6611, 403.7037, 0.59256, 0.30185, 0.13581, 0.72037, 0.13581, 1, 0.13581, 0, 0, 0, 0, 0, 1, 1, 0,  \
   20, 0, 0.6, 1000, 0, 0, 100, 0.1, 0, 0, 0.5   ; 5 ENVELOPE 1
giPre6 ftgen 206, 0, -39, -2, 1, 0, 0, 0, 1, 0.5, 0, 0, 0, 57.55917, 0.58148, 213.6611, 403.7037, 0.89744, 0.30185, 0.03419, 0.72037, 0.03419, 1, 0.03419, 0, 0, 0, 0, 0, 1, 1, 0,  \
   20, 0, 0.6, 1000, 0, 0, 100, 0.1, 0, 0, 0.5   ; 6 ENVELOPE 2
giPre7 ftgen 207, 0, -39, -2, 1, 0, 0, 0, 1, 0.5, 0, 0, 0, 57.55917, 0.58148, 213.6611, 403.7037, 0.89744, 0.30185, 0.03419, 0.72037, 0.03419, 1, 0.03419, 0, 0.37699, 0, 0, 0, 1, 1,  \
   0, 20, 0, 0.6, 1000, 0, 0, 100, 0.1, 0, 0, 0.5   ; 7 OCTAVE
giPre8 ftgen 208, 0, -39, -2, 1, 0, 0, 0, 1, 0.5, 0, 0, 0, 57.55917, 0.58148, 213.6611, 403.7037, 0.42196, 0.30185, 0.19268, 0.72037, 0.19268, 1, 0.19268, 0, -2, 0.31852, 0, 0, 1,  \
   1, 0, 20, 0, 0.6, 1000, 0, 0, 100, 0.1, 0, 0, 0.5   ; 8 OCTAVE RAND
giPre9 ftgen 209, 0, -39, -2, 1, 0, 0, 0, 0.65926, 0.5, 0, 0, 0, 57.55917, 0.58148, 203.37222, 403.7037, 0.01, 1, 0.33, 0.46852, 0.33, 0.47778, 0.33, 0, -2, 0, 0, 0, 3.46667, 2.5,  \
   9, 20, 0, 0.6, 1000, 0, 0, 100, 0.1, 0, 0, 0.5   ; 9 OCTAVE GEO
giPre10 ftgen 210, 0, -39, -2, 1, 0, 0, 0, 0.65926, 0.5, 0, 0, 0, 57.55917, 0.58148, 41.65926, 100.00005, 0.01, 1, 0.33, 0.46852, 0.33, 0.47778, 0.33, 0, -2, 0, 0.03519, 20.74074,  \
   3.46667, 2.5, 9, 20, 0, 0.6, 1000, 0, 0, 100, 0.1, 0, 0, 0.5   ; 10 OCTAVE FM
giPre11 ftgen 211, 0, -39, -2, 1, 1, 0, 0, 0.39074, 0.5, 0, 0, 0, 77.85242, 1, 350.29999, 568.51849, 0.01, 1, 0.33, 0.46852, 0.33, 0.47778, 0.33, 0, -3, 0, 0, 0, 3.46667, 2.5, 9, 20,  \
   9, 0.92407, 20000, 0, 0, 100, 0.1, 0, 0, 0.5   ; 11 RESON
giPre12 ftgen 212, 0, -39, -2, 1, 0, 1, 0, 0.39074, 0.5, 0, 0, 0, 77.85242, 1, 350.29999, 568.51849, 0.01, 1, 0.33, 0.46852, 0.33, 0.47778, 0.33, 0, 0, 0, 0, 0, 3.46667, 2.5, 0, 20,  \
   9, 0.92407, 20000, 76.11111, 68.33334, 167.22223, 100, 10, 0, 0.5   ; 12 AM
giPre13 ftgen 213, 0, -39, -2, 1, 0, 0, 0, 0.39074, 0.5, 1, 0, 0, 77.85242, 1, 350.29999, 568.51849, 0.01, 1, 0.33, 0.46852, 0.33, 0.47778, 0.33, 0, 0, 0, 0, 0, 3.46667, 2.5, 0, 20,  \
   9, 0.92407, 20000, 20.92593, 68.33334, 167.22223, 100, 10, 0, 0.5   ; 13 PAN SPREAD
giPre14 ftgen 214, 0, -39, -2, 1, 0, 0, 0, 0.39074, 0.5, 1, 1, 1, 77.85242, 1, 350.29999, 568.51849, 0.01, 1, 0.33, 0.46852, 0.33, 0.47778, 0.33, 0, 0, 0, 0, 0, 3.46667, 2.5, 0, 20,  \
   9, 0.92407, 20000, 20.92593, 68.33334, 167.22223, 100, 10, 0, 0.5   ; 14 DIST SPREAD
giPre15 ftgen 215, 0, -39, -2, 1, 0, 0, 1, 1, 0.5, 1, 1, 1, 77.85242, 1, 46.27963, 62.96302, 0.15756, 1, 0.28081, 0.46852, 0.28081, 0.47778, 0.28081, 0, 0, 0, 0, 0, 3.46667, 2.5, 0,  \
   20, 9, 0.92407, 20000, 20.92593, 68.33334, 167.22223, 100, 10, 1, 0.5   ; 15 REVERB
giPre16 ftgen 216, 0, -39, -2, 1, 1, 0, 0.72963, 0.67593, 0.5, 1, 1, 1, 77.85242, 1, 500, 1000, 0.30763, 1, 0.23079, 0.46852, 0.23079, 0.47778, 0.23079, 0, -4, 0, 0, 0, 3.46667, 2.5,  \
   0, 215.55556, 9, 0.89537, 20000, 20.92593, 68.33334, 167.22223, 100, 10, 1, 0.5   ; 16 MONO 1
giPre17 ftgen 217, 0, -39, -2, 1, 1, 1, 1, 1, 0.5, 1, 1, 1, 17.74788, 1, 1.92407, 70.37037, 0.01, 1, 0.33, 0.46852, 0.33, 0.47778, 0.33, 0, -4, 0.1463, 0.05185, 2.40741, 3.46667,  \
   2.5, 9, 52.59259, 9, 0.89537, 20000, 86.48148, 68.33334, 167.22223, 100, 10, 0.57222, 0.5   ; 17 MONO 2
giPre18 ftgen 218, 0, -39, -2, 1, 1, 1, 1, 1, 0.5, 1, 1, 1, 110.60399, 1, 1.92407, 70.37037, 0.01, 1, 0.33, 0.46852, 0.33, 0.47778, 0.33, 0, -4, 0.1463, 0.05185, 2.40741, 3.46667,  \
   2.5, 9, 52.59259, 9, 0.89537, 20000, 86.48148, 68.33334, 167.22223, 100, 10, 0.57222, 0.5   ; 18 MONO 3
giPre19 ftgen 219, 0, -39, -2, 1, 1, 1, 1, 0.61111, 0.5, 1, 1, 1, 106.20204, 1, 500, 1000, 0.63611, 1, 0.1213, 0.46852, 0.1213, 0.47778, 0.1213, 0, -4, 0.53704, 0.21667, 91.11111,  \
   3.46667, 2.5, 8, 52.59259, 9, 0.97407, 6843.88867, 70.92593, 100, 200, 0, 0, 1, 0.5   ; 19 MONO 4
giPre20 ftgen 220, 0, -39, -2, 1, 1, 1, 1, 0.3537, 0.5, 1, 1, 1, 106.20204, 1, 500, 1000, 0.20419, 1, 0.26527, 0.46852, 0.26527, 0.47778, 0.26527, 0, 2, 0.05741, 0, 0, 3.46667, 2.5,  \
   0, 900, 9, 0.97685, 20000, 70.92593, 100, 200, 0, 0, 1, 0.5   ; 20 MONO 5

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

;--------------------------------------------- CABBAGE: preset dell'app iOS
instr 900
kPre cabbageGetValue "preset"
kOld init 0
if (kPre != kOld) then
 event "i", 901, 0, 0.1, kPre
 kOld = kPre
endif
endin

instr 901
indx = 0
while indx < giPreLen do
 iVal table indx, 200+p4
 Sch strcpy gSpre[indx]
 cabbageSetValue Sch, iVal
 indx += 1
od
turnoff
endin

</CsInstruments>
<CsScore>
f 1 0 1024 10 1

i 11 0 360000000000
i 16 0 360000000000
i 99 0 360000000000
i 1 0 360000000000
i 900 0 z
</CsScore>
</CsoundSynthesizer>
