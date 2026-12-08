shader_type canvas_item;
render_mode unshaded;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_linear;

uniform float master_intensity : hint_range(0.0, 1.0) = 1.0;
uniform int quality_level = 2;

uniform float vignette_strength : hint_range(0.0, 2.0) = 0.45;
uniform float vignette_softness : hint_range(0.01, 1.0) = 0.45;
uniform float grain_strength : hint_range(0.0, 1.0) = 0.08;
uniform float scanline_strength : hint_range(0.0, 1.0) = 0.08;
uniform float scanline_density : hint_range(40.0, 1200.0) = 360.0;
uniform float chromatic_aberration : hint_range(0.0, 0.04) = 0.002;
uniform float distortion_strength : hint_range(0.0, 0.08) = 0.002;
uniform float jitter_strength : hint_range(0.0, 0.08) = 0.001;

uniform float breathing_strength : hint_range(0.0, 0.12) = 0.0;
uniform float breathing_speed : hint_range(0.0, 12.0) = 1.0;
uniform float radial_warp_strength : hint_range(-0.15, 0.15) = 0.0;
uniform float pulse_strength : hint_range(0.0, 1.0) = 0.0;
uniform float pulse_speed : hint_range(0.0, 16.0) = 1.5;

uniform float flicker_strength : hint_range(0.0, 1.0) = 0.0;
uniform float flicker_speed : hint_range(0.0, 30.0) = 12.0;
uniform float glitch_strength : hint_range(0.0, 1.0) = 0.0;
uniform float glitch_rate : hint_range(0.0, 30.0) = 8.0;
uniform float glitch_blocks : hint_range(4.0, 100.0) = 28.0;
uniform float tracking_strength : hint_range(0.0, 1.0) = 0.0;
uniform float tracking_speed : hint_range(-3.0, 3.0) = 0.35;
uniform float tracking_width : hint_range(0.005, 0.35) = 0.08;

uniform float dream_smear_strength : hint_range(0.0, 1.0) = 0.0;
uniform float dream_smear_radius : hint_range(0.0, 0.04) = 0.008;
uniform float contamination_strength : hint_range(0.0, 1.0) = 0.0;
uniform float contamination_scale : hint_range(1.0, 24.0) = 7.0;
uniform float contamination_speed : hint_range(-3.0, 3.0) = 0.15;
uniform vec4 contamination_color : source_color = vec4(0.28, 0.015, 0.025, 1.0);

uniform float saturation : hint_range(0.0, 2.0) = 0.85;
uniform float contrast : hint_range(0.25, 2.5) = 1.05;
uniform float brightness : hint_range(-0.5, 0.5) = 0.0;
uniform vec4 tint_color : source_color = vec4(0.78, 0.88, 1.0, 1.0);
uniform float tint_strength : hint_range(0.0, 1.0) = 0.06;
uniform vec4 edge_tint_color : source_color = vec4(0.8, 0.05, 0.08, 1.0);
uniform float edge_tint_strength : hint_range(0.0, 1.0) = 0.0;

uniform float fear_level : hint_range(0.0, 1.0) = 0.0;
uniform float insanity_level : hint_range(0.0, 1.0) = 0.0;
uniform float signal_loss_level : hint_range(0.0, 1.0) = 0.0;
uniform float damage_flash : hint_range(0.0, 1.0) = 0.0;
uniform vec4 damage_color : source_color = vec4(0.95, 0.025, 0.035, 1.0);
uniform float damage_exposure : hint_range(0.0, 2.0) = 0.65;
uniform float blackout_level : hint_range(0.0, 1.0) = 0.0;
uniform vec4 blackout_color : source_color = vec4(0.0, 0.0, 0.0, 1.0);

uniform float time_offset = 0.0;


float hash12(vec2 value) {
    vec3 p3 = fract(vec3(value.xyx) * 0.1031);
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.x + p3.y) * p3.z);
}


float value_noise(vec2 position) {
    vec2 cell = floor(position);
    vec2 fractional = fract(position);
    fractional = fractional * fractional * (3.0 - 2.0 * fractional);

    float a = hash12(cell);
    float b = hash12(cell + vec2(1.0, 0.0));
    float c = hash12(cell + vec2(0.0, 1.0));
    float d = hash12(cell + vec2(1.0, 1.0));
    return mix(mix(a, b, fractional.x), mix(c, d, fractional.x), fractional.y);
}


float quality_noise(vec2 position, int quality) {
    float result = value_noise(position);
    float weight = 1.0;

    if (quality >= 1) {
        result += value_noise(position * 2.07 + 11.3) * 0.50;
        weight += 0.50;
    }
    if (quality >= 2) {
        result += value_noise(position * 4.13 - 7.1) * 0.25;
        weight += 0.25;
    }
    return result / weight;
}


vec3 apply_saturation(vec3 color, float amount) {
    float luminance = dot(color, vec3(0.2126, 0.7152, 0.0722));
    return mix(vec3(luminance), color, amount);
}


void fragment() {
    float t = TIME + time_offset;
    int quality = quality_level;
    float amount = clamp(master_intensity, 0.0, 1.0);
    float fear = clamp(fear_level * amount, 0.0, 1.0);
    float insanity = clamp(insanity_level * amount, 0.0, 1.0);
    float signal_loss = clamp(signal_loss_level * amount, 0.0, 1.0);
    float damage = clamp(damage_flash * amount, 0.0, 1.0);
    float blackout = clamp(blackout_level * amount, 0.0, 1.0);
    vec2 uv = SCREEN_UV;

    float reactive_pulse_speed = max(pulse_speed + fear * 4.0, 0.001);
    float pulse_wave = 0.5 + 0.5 * sin(t * reactive_pulse_speed);
    float breathing_wave = sin(t * max(breathing_speed, 0.001));
    float fear_pressure = fear * (0.008 + pulse_wave * 0.026);
    float radial_amount = radial_warp_strength * pulse_wave + breathing_strength * breathing_wave + fear_pressure;
    uv = 0.5 + (uv - 0.5) * (1.0 - radial_amount * amount);

    float effective_distortion = distortion_strength + insanity * 0.014 + signal_loss * 0.007;
    float horizontal_wave = sin((uv.y * 26.0) + (t * 2.1));
    float secondary_wave = sin((uv.y * 93.0) - (t * 5.7));
    uv.x += (horizontal_wave + secondary_wave * 0.25) * effective_distortion * amount;

    float effective_glitch = clamp(glitch_strength + insanity * 0.55 + signal_loss * 0.72, 0.0, 1.0);
    float effective_glitch_rate = max(glitch_rate + signal_loss * 12.0, 0.001);
    float glitch_time = floor(t * effective_glitch_rate);
    float glitch_row = floor(uv.y * glitch_blocks);
    float glitch_random = hash12(vec2(glitch_row, glitch_time));
    float glitch_gate = step(1.0 - effective_glitch * 0.42, glitch_random);
    float glitch_offset = (hash12(vec2(glitch_row + 19.0, glitch_time)) - 0.5) * 0.16;
    uv.x += glitch_offset * effective_glitch * glitch_gate * amount;

    float effective_tracking = clamp(tracking_strength + signal_loss * 0.88, 0.0, 1.0);
    float tracking_position = fract(t * (tracking_speed + signal_loss * 0.17));
    float tracking_distance = abs(fract(uv.y - tracking_position + 0.5) - 0.5);
    float tracking_bar = 1.0 - smoothstep(0.0, tracking_width, tracking_distance);
    float tracking_noise = hash12(vec2(floor(t * 19.0), floor(uv.y * 130.0))) - 0.5;
    uv.x += tracking_noise * tracking_bar * effective_tracking * 0.10 * amount;

    float effective_jitter = jitter_strength + insanity * 0.018 + signal_loss * 0.014 + damage * 0.008;
    float jitter_gate = step(0.92 - signal_loss * 0.12, hash12(vec2(floor(t * 11.0), floor(uv.y * 22.0))));
    uv.x += (hash12(vec2(floor(t * 23.0), uv.y)) - 0.5) * effective_jitter * jitter_gate * amount;
    uv = clamp(uv, vec2(0.0), vec2(1.0));

    vec3 center_sample = texture(screen_texture, uv).rgb;
    vec3 color = center_sample;
    float effective_chroma = chromatic_aberration + insanity * 0.006 + signal_loss * 0.003 + damage * 0.012;
    if (quality >= 1 && effective_chroma > 0.00001) {
        float chroma_glitch = 1.0 + glitch_gate * effective_glitch * 2.5;
        vec2 chroma_offset = vec2(effective_chroma * chroma_glitch * amount, 0.0);
        float red = texture(screen_texture, clamp(uv + chroma_offset, vec2(0.0), vec2(1.0))).r;
        float blue = texture(screen_texture, clamp(uv - chroma_offset, vec2(0.0), vec2(1.0))).b;
        color = vec3(red, center_sample.g, blue);
    }

    float effective_smear = clamp((dream_smear_strength + insanity * 0.48) * amount, 0.0, 1.0);
    if (quality >= 1 && effective_smear > 0.001) {
        vec2 radial_direction = uv - vec2(0.5);
        vec2 smear_step = radial_direction * (dream_smear_radius + insanity * 0.012) * effective_smear;
        vec3 smear_color = texture(screen_texture, clamp(uv - smear_step, vec2(0.0), vec2(1.0))).rgb;
        if (quality >= 2) {
            smear_color += texture(screen_texture, clamp(uv - smear_step * 2.0, vec2(0.0), vec2(1.0))).rgb;
            smear_color += texture(screen_texture, clamp(uv + smear_step * 0.65, vec2(0.0), vec2(1.0))).rgb;
            smear_color *= 0.333333;
        }
        color = mix(color, smear_color, effective_smear * 0.72);
    }

    float target_saturation = saturation * mix(1.0, 0.34, fear) * mix(1.0, 0.58, damage);
    color = apply_saturation(color, mix(1.0, target_saturation, amount));
    float effective_contrast = contrast + insanity * 0.16 + signal_loss * 0.24;
    color = (color - 0.5) * mix(1.0, effective_contrast, amount) + 0.5;
    color += brightness * amount;
    color = mix(color, color * tint_color.rgb, tint_strength * amount);

    float effective_flicker = clamp(flicker_strength + insanity * 0.12 + signal_loss * 0.36, 0.0, 1.0);
    float flicker_random = hash12(vec2(floor(t * max(flicker_speed + signal_loss * 13.0, 0.001)), 71.0));
    float flicker = mix(1.0, 0.50 + flicker_random * 0.50, effective_flicker * amount);
    color *= flicker;

    float effective_grain = clamp(grain_strength + insanity * 0.12 + signal_loss * 0.46, 0.0, 1.0);
    float grain = hash12(FRAGCOORD.xy + vec2(t * 173.0, t * 79.0)) - 0.5;
    color += grain * effective_grain * amount;

    float effective_scanlines = clamp(scanline_strength + signal_loss * 0.52, 0.0, 1.0);
    float scanline = 0.5 + 0.5 * sin((uv.y * scanline_density) + (t * 4.0));
    color *= 1.0 - scanline * effective_scanlines * amount;
    color *= 1.0 - tracking_bar * effective_tracking * 0.42 * amount;

    vec2 centered_uv = SCREEN_UV * 2.0 - 1.0;
    float edge_distance = length(centered_uv * vec2(0.82, 1.0));
    float vignette = smoothstep(vignette_softness, 1.35, edge_distance);

    float active_vignette = vignette_strength + pulse_wave * pulse_strength;
    active_vignette += fear * (0.42 + pulse_wave * 0.72);
    active_vignette += damage * 0.22;
    color *= 1.0 - vignette * active_vignette * amount;

    float active_edge_tint = edge_tint_strength + fear * 0.38 + damage * 0.72;
    float edge_tint_mask = vignette * clamp(active_edge_tint, 0.0, 1.5) * amount;
    color = mix(color, color * edge_tint_color.rgb + edge_tint_color.rgb * 0.08, edge_tint_mask);

    float contamination_amount = clamp(contamination_strength + insanity * 0.66 + fear * 0.12, 0.0, 1.0) * amount;
    vec2 contamination_uv = centered_uv * contamination_scale;
    contamination_uv += vec2(t * contamination_speed, -t * contamination_speed * 0.37);
    float contamination_noise = quality_noise(contamination_uv, quality);
    float contamination_threshold = mix(1.30, 0.24, contamination_amount);
    float contamination_field = edge_distance + (contamination_noise - 0.5) * 0.42;
    float contamination_mask = smoothstep(
        contamination_threshold - 0.14,
        contamination_threshold + 0.18,
        contamination_field
    ) * contamination_amount;
    vec3 contaminated_color = color * contamination_color.rgb * 0.62 + contamination_color.rgb * 0.09;
    color = mix(color, contaminated_color, contamination_mask * 0.92);

    float damage_edge = smoothstep(0.28, 1.22, edge_distance);
    float damage_mask = clamp(damage * (0.30 + damage_edge * 0.70), 0.0, 1.0);
    vec3 exposed_color = color * (1.0 + damage_exposure * damage);
    exposed_color += vec3(damage_exposure * damage * 0.20);
    float exposed_luminance = dot(exposed_color, vec3(0.2126, 0.7152, 0.0722));
    vec3 damage_tinted = damage_color.rgb * (0.28 + exposed_luminance * 0.72);
    color = mix(exposed_color, damage_tinted, damage_mask * 0.78);

    float blackout_edge = smoothstep(
        1.15 - blackout * 1.10,
        1.35 - blackout * 1.10,
        edge_distance
    ) * blackout;
    float blackout_global = blackout * blackout * blackout;
    float blackout_mask = clamp(max(blackout_edge, blackout_global), 0.0, 1.0);
    color = mix(color, blackout_color.rgb, blackout_mask);

    COLOR = vec4(clamp(color, vec3(0.0), vec3(1.0)), 1.0);
}
