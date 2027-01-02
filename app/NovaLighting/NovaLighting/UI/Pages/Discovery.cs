
using NovaLighting.UI.Containers;
using Avalonia.Controls;
using System;





namespace NovaLighting.UI.Pages
{
    public class Discovery : Base{


        SearchSpinnerMessage Spinner = new SearchSpinnerMessage();

        public Discovery()
        {

            MainCanvas.Children.Add(Spinner); // add the spinner
            Spinner.Show();


            SizeChanged += OnSizeChanged;
        }


        void OnSizeChanged(object? sender, SizeChangedEventArgs? e){   
            // place spinner in the middel of the screen



            MainCanvas.Width = Width;
            MainCanvas.Height = Height;

            Spinner.Width = MainCanvas.Width / 2;
            Spinner.Height = MainCanvas.Width / 2;

            if (Spinner.MainCanvas != null){
                Spinner.OnSizeChanged(null, null); // position the children correctly
                Canvas.SetLeft(Spinner, (MainCanvas.Width - Spinner.MainCanvas.Width) / 2);
                Canvas.SetTop(Spinner, MainCanvas.Height - Spinner.MainCanvas.Height - 50);
            }


        }
    }


}
