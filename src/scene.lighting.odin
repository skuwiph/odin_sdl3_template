package main
import "core:fmt"
import "core:log"
import "core:math/linalg"
import "core:slice"

import sdl "vendor:sdl3"
import im "shared:imgui"

lighting_init_scene :: proc() {
    log.debug("init_scene()")

    g.initialised = true
}

lighting_update_scene :: proc(delta_time: f32) {
    if g.ui_input_mode {
        // IMGUI Controls
        if im.Begin("Inspector - Lighting") {
            // im.Checkbox("Rotate", &g.rotate)
            // im.Checkbox("Multi-Image Skybox", &g.skybox_use_multi_image)

            // im.SeparatorText("Colors")
            // im.ColorEdit3("Ambient Color", &g.ambient_light_color, { .Float })           

            // im.SeparatorText("Light")
            // im.DragFloat3("Position", &g.light_position, 0.1, -10, 500)
            // im.ColorEdit3("Color", &g.light_color, {.Float})
            // im.DragFloat("Intensity", &g.light_intensity, 0.01, 0, 1000)
            
            // for entity, i in g.entities {
            //     im.PushIDInt(i32(i))

            //     im.SeparatorText(fmt.ctprintf("Object {}", i + 1))
            //     model := &g.models[entity.model_id]
            //     im.ColorEdit3("Specular Color", &model.material.specular_color, {.Float})
            //     im.DragFloat("Shiniess", &model.material.specular_shininess, 1, 1, 1000)

            //     im.PopID()
            // }
        }
        im.End()
    }
    
    update_camera(delta_time)
}

lighting_render_scene :: proc(cmd_buf: ^sdl.GPUCommandBuffer, swapchain_tex: ^sdl.GPUTexture) {

    aspect := f32(g.window_size.x) / f32(g.window_size.y)   
    proj_mat := linalg.matrix4_perspective_f32(linalg.to_radians(f32(70)), aspect, 0.0001, 1000)
    view_mat := linalg.matrix4_look_at_f32(g.camera.position, g.camera.target, {0, 1, 0})
    clear_color : sdl.FColor = 1
    clear_color.rgb = g.ambient_light_color
    
    color_target := sdl.GPUColorTargetInfo {
        texture = swapchain_tex,
        load_op = .CLEAR,
        clear_color = clear_color,
        store_op = .STORE
    }
    depth_target_info := sdl.GPUDepthStencilTargetInfo {    
        texture = g.depth_texture,
        load_op = .CLEAR,
        clear_depth = 1,
        store_op = .DONT_CARE
    }
    render_pass := sdl.BeginGPURenderPass(cmd_buf, &color_target, 1, &depth_target_info)
    sdl.EndGPURenderPass(render_pass)
}


lighting_cleanup_scene :: proc() {
    
    // if sdl.WaitForGPUIdle(g.gpu) {
    // }
}