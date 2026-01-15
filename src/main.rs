use bevy::prelude::*;
use bevy_voxel_world::prelude::*;

#[derive(Resource, Clone, Default)]
struct MyWorld;

impl VoxelWorldConfig for MyWorld {
    type MaterialIndex = u8;
    type ChunkUserBundle = ();
}

fn main() {
    App::new()
        .add_plugins(DefaultPlugins)
        .add_plugins(VoxelWorldPlugin::with_config(MyWorld))
        .insert_resource(MyWorld)
        .add_systems(Startup, setup)
        .run();
}

fn setup(
    mut commands: Commands,
    mut voxel_world: VoxelWorld<MyWorld>,
) {
    // Spawn a camera
    commands.spawn((
        Camera3d::default(),
        Transform::from_xyz(10.0, 10.0, 10.0).looking_at(Vec3::ZERO, Vec3::Y),
    ));

    // Create a simple flat world of grass blocks
    for x in -5..5 {
        for z in -5..5 {
            voxel_world.set_voxel(IVec3::new(x, 0, z), WorldVoxel::Solid(1)); // 1 = grass
        }
    }
}