// Inherit the parent event
event_inherited();

AddTelemetryData("deadGrub", 1);
if (GetTelemetryData("deadGrub") == 11)
{
	SpawnEnemy(0, 0, oGiantGrub);
}

