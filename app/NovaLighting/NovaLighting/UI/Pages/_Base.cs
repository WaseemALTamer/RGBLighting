using Avalonia;
using Avalonia.Controls;
using Avalonia.Media;







namespace NovaLighting.UI.Pages
{
    public class Base : Border{

        public Canvas MainCanvas = new Canvas();

        public Base(){
            BorderBrush = new SolidColorBrush(Color.Parse(NovaLighting.Setting.Themes.Border));
            BorderThickness = new Thickness(NovaLighting.Setting.Config.BorderThickness);
            CornerRadius = new CornerRadius(NovaLighting.Setting.Config.CornerRadius);

            Background = new LinearGradientBrush
            {
                StartPoint = new RelativePoint(0, 0, RelativeUnit.Relative),
                EndPoint = new RelativePoint(1, 1, RelativeUnit.Relative),
                GradientStops = new GradientStops
                {
                    new GradientStop { Color = Color.Parse(NovaLighting.Setting.Themes.GradientStart), Offset = 0.0 },
                    new GradientStop { Color = Color.Parse(NovaLighting.Setting.Themes.GradientStart), Offset = 0.2 },
                    new GradientStop { Color = Color.Parse(NovaLighting.Setting.Themes.GradientMiddle), Offset = 0.5 },
                    new GradientStop { Color = Color.Parse(NovaLighting.Setting.Themes.GradientStart), Offset = 0.8 },
                    new GradientStop { Color = Color.Parse(NovaLighting.Setting.Themes.GradientEnd), Offset = 1.0 },
                }
            };
            
            Child = MainCanvas;
        }

    }
}
