const std = @import("std");
const rl = @import("raylib");

const FPS = 60.0;
const DT: f32 = 1.0 / FPS;
const BALL_SPEED: f32 = 400;
const BALL_SIZE: i32 = 15;

var WINDOW_WIDTH: i32 = 800;
var WINDOW_HEIGHT: i32 = 600;

pub fn main() !void {
    rl.SetConfigFlags(rl.FLAG_WINDOW_RESIZABLE);
    rl.InitWindow(WINDOW_WIDTH, WINDOW_HEIGHT, "breakout");
    defer rl.CloseWindow();

    if (!rl.IsWindowReady()) {
        std.log.err("Failed to create raylib window", .{});
        return error.CAN_NOT_OPEN_WINDOW;
    }

    rl.SetTargetFPS(@intFromFloat(FPS));

    var dx: f32 = 1;
    var dy: f32 = 1;
    var x: f32 = 0;
    var y: f32 = 0;

    while (!rl.WindowShouldClose()) {
        if (rl.IsWindowResized()) {
            WINDOW_WIDTH = rl.GetScreenWidth();
            WINDOW_HEIGHT = rl.GetScreenHeight();
        }

        var nx = x + dx * BALL_SPEED * DT;
        var ny = y + dy * BALL_SPEED * DT;

        const width_f: f32 = @floatFromInt(WINDOW_WIDTH);
        if (nx < 0 or nx + @as(f32, @floatFromInt(BALL_SIZE)) > width_f) {
            dx *= -1;
            nx = x + dx * BALL_SPEED * DT;
        }
        const height_f: f32 = @floatFromInt(WINDOW_HEIGHT);
        if (ny < 0 or ny + @as(f32, @floatFromInt(BALL_SIZE)) > height_f) {
            dy *= -1;
            ny = y + dy * BALL_SPEED * DT;
        }
        x = nx;
        y = ny;

        rl.BeginDrawing();
        defer rl.EndDrawing();

        rl.ClearBackground(rl.BLACK);

        rl.DrawCircle(
            @intFromFloat(x),
            @intFromFloat(y),
            BALL_SIZE,
            rl.RED,
        );
    }
}
