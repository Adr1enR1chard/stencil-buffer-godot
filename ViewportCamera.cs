using Godot;
using System;

public partial class ViewportCamera : Camera3D
{
    [Export] private Node3D _mainCamera;
    [Export] private Node3D _portalSource;
    [Export] private Node3D _portalTarget;

    private SubViewport _subViewport;

    public override void _Ready()
    {
        _subViewport = GetParent<SubViewport>();
    }

    public override void _Process(double delta)
    {
        if (_mainCamera == null || _portalSource == null || _portalTarget == null)
            return;

        _subViewport.Size = DisplayServer.WindowGetSize();

        Vector3 offset = _mainCamera.GlobalPosition - _portalSource.GlobalTransform.Origin;
        GlobalPosition = _portalTarget.GlobalTransform.Origin + offset;

        GlobalRotation = _mainCamera.GlobalRotation;
    }

}
