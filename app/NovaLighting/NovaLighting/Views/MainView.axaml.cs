namespace NovaLighting.Views;
using Avalonia.Controls;
using Avalonia.Media;
using NovaLighting;






using NovaLighting.UI;

public partial class MainView : UserControl
{


    public PageManager UI = new PageManager();

    public MainView()
    {
        InitializeComponent();

        var _ = Assets.AssetsLoaded; // kick start loading the assets
        Background = new SolidColorBrush(Color.Parse(Setting.Themes.Border));

        SizeChanged += OnSizeChanged;

        Content = UI; // this will contain the PageManager holding our whole UI
    }



    void OnSizeChanged(object? sender, SizeChangedEventArgs e){   
        UI.Width = e.NewSize.Width;
        UI.Height = e.NewSize.Height;
    }
}