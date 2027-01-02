using System.Text.Json.Serialization;


namespace NovaLighting.SettingStruct
{
    public class ThemesStruct
    {
        [JsonPropertyName("Background")]
        public string Background = "#1f1f1f";

        [JsonPropertyName("Border")]
        public string Border = "#000000";

        [JsonPropertyName("GradientStart")]
        public string GradientStart = "#0a0a0a";

        [JsonPropertyName("GradientMiddle")]
        public string GradientMiddle = "#1a1a1a";

        [JsonPropertyName("GradientEnd")]
        public string GradientEnd = "#0a0a0a";

        [JsonPropertyName("FontColor")]
        public string FontColor = "#ffffff";
    }
}
