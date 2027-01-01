local prefixed_models = {
    "Artemis_Melinoe_Mesh",
    "Assassin_Melinoe_Mesh",
    "Demeter_Melinoe_Mesh",
    "Dionysus_Melinoe_Mesh",
    "Frinos_Melinoe_Mesh",
    "Hades_Melinoe_Mesh",
    "Nemesis_Melinoe_Mesh",
    "Prometheus_Melinoe_Mesh",
    "Skelly_Melinoe_Mesh",
    "YoungMel_Melinoe_Mesh",
    "Zagreus_Melinoe_Mesh",
}

local melinoe_animation_path = rom.path.combine(rom.paths.Content(), "Game/Animations/Model/Hero_Melinoe_Animation.sjson")

sjson.hook(melinoe_animation_path, function(data)
    local base_animation = nil
    for _, anim in ipairs(data.Animations) do
        if anim.Name == "MelinoeBaseAnimation" then
            base_animation = anim
            break
        end
    end
    if not base_animation then
        return data
    end

    for _, model in ipairs(prefixed_models) do
        local name = "MelModelSwap_Masks_" .. model
        table.insert(data.Animations, {
            Name = name,
            GrannyModel = model,
            GrannyAnimation = base_animation.GrannyAnimation,
            Masks = base_animation.Masks,
        })
    end
    return data
end)
