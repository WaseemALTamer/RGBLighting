using NovaLighting.UI.Animations.Transations;
using NovaLighting.UI.Animations;
using Avalonia.Controls;
using Avalonia.Input;
using Avalonia.Media;
using Avalonia;
using System;




namespace NovaLighting.UI
{
    public class PageManager : Canvas{

        Visual? ParentVisual;

        Pages.Base[] Pages ={
            new Pages.Discovery(),
            new Pages.Home(),
            new Pages.Setting()
        };

        private TranslateTransform Viewpoint = new TranslateTransform();

        private EaseOut EaseOutAnimation = new EaseOut{
            Duration = Setting.Config.TransitionDuration,
        };

        public PageManager(){
            AnimationManager.Initialize(); // responsible for the animation

            ParentVisual = Parent as Visual;     
            foreach (var page in Pages){
                page.Width = Width;
                page.Height = Height;
                page.IsVisible = false; // set page to not show up
                Children.Add(page);
                
            }

            PlacePages();

            RenderTransform = Viewpoint;

            SizeChanged += OnSizeChanged;
            PointerPressed += OnPointerPressed;
            PointerReleased += OnPointerReleased;
            PointerMoved += OnPointerMoved;

            EaseOutAnimation.Trigger += EaseOutAnimationTrigger; // add the animation trigger
        }


        private double SwipeThreshold = Setting.Config.SwipeThreshold;


        bool IsPointerPressed;
        int PressedPointerId;
        DateTime PressedPointerTimeStamp;
        Point PressedPointerPos;
        Point PressedPointViewPointLocation;

        void OnPointerPressed(object? sender, PointerPressedEventArgs e){
            if (!IsPointerPressed)// only store the pointer id if pointer is not pressed
            {
                EaseOutAnimation.Reset();
                PressedPointerId = e.Pointer.Id;
                PressedPointerPos = e.GetPosition(ParentVisual);
                PressedPointerTimeStamp = DateTime.Now;

                PressedPointViewPointLocation = new Point(Viewpoint.X, Viewpoint.Y);
            }
                
            
            IsPointerPressed = true;
        }

        void OnPointerReleased(object? sender, PointerReleasedEventArgs e){

            Point CurrentPointerPos = e.GetPosition(ParentVisual);

            if (IsPointerPressed && 
                PressedPointerId == e.Pointer.Id)
            {
                IsPointerPressed = false;

                if (double.IsNaN(Viewpoint.X) || 
                    double.IsNaN(Pages[0].Width)) 
                    return;

                // pages width are all the same
                double PageWidth = Pages[0].Width;
                int PageNum = (int)Math.Floor(Viewpoint.X / PageWidth); // we assume Page start from 0 index wise

                double FirstPageXPos = PageNum * PageWidth;
                double SecondPageXPos = (PageNum + 1) * PageWidth;
                
                double ClosestValue = Math.Abs(Viewpoint.X - FirstPageXPos) < Math.Abs(Viewpoint.X - SecondPageXPos) 
                    ? FirstPageXPos 
                    : SecondPageXPos;

                // this will apply a speed bais
                var currentTime = DateTime.Now;
                double timeDelta = (currentTime - PressedPointerTimeStamp).TotalMilliseconds;
                if (timeDelta > 0){
                    double deltaX = CurrentPointerPos.X - PressedPointerPos.X;  
                    double velocity = deltaX / timeDelta;
                    if (SwipeThreshold < Math.Abs(velocity)){
                        if (velocity < 0){
                            ClosestValue = FirstPageXPos;
                        }
                        else{
                            ClosestValue = SecondPageXPos;
                        }
                    }
                }

                EaseOutAnimation.Reset();
                EaseOutAnimation.StartingValue = Viewpoint.X;
                EaseOutAnimation.EndingValue = ClosestValue;
                EaseOutAnimation.TranslateForward();
            }
        }

        void OnPointerMoved(object? sender, PointerEventArgs e){
            if (IsPointerPressed && 
                PressedPointerId == e.Pointer.Id)
            {
                PressedPointerTimeStamp = DateTime.Now;
                
                var CurrentPos = e.GetPosition(ParentVisual);
                var dx = PressedPointerPos.X - CurrentPos.X;

                Viewpoint.X = PressedPointViewPointLocation.X - dx;
                PlacePages(); // update pages position
            }
        }


        void EaseOutAnimationTrigger(double value){
            Viewpoint.X = value;
        }

        void OnSizeChanged(object? sender, SizeChangedEventArgs e){   
            Width = e.NewSize.Width;
            Height = e.NewSize.Height;


            // this handles the children/pages placement
            foreach (var page in Pages){
                page.Width = Width;
                page.Height = Height;
            }

            

            // resizing the window don't change the view point to be
            // pointing in the exact same place this corrects it

            if (e.PreviousSize.Width  == 0){ // if the previous width is zero it means we just loaded up 
                PlacePages();
                return; 
            } 
            double RatioX = e.NewSize.Width / e.PreviousSize.Width;
            Viewpoint.X *= RatioX;

            PlacePages();

        }


        int GetCircularIndex(int index){
            return ((index % Pages.Length) + Pages.Length) % Pages.Length;
        } 

        void PlacePages(){
            if (double.IsNaN(Viewpoint.X) || 
                double.IsNaN(Pages[0].Width)) 
                return;

            // hid all the pages
            foreach (var page in Pages){
                page.IsVisible = false;
            }

            // pages width are all the same
            double PageWidth = Pages[0].Width;
            int PageNum = (int)Math.Floor(-Viewpoint.X / PageWidth); // we assume Page start from 0 index wise

            int FirstPageIndex = GetCircularIndex(PageNum);
            int SecondPageIndex = GetCircularIndex(PageNum + 1);

            double FirstPageXPos = PageNum * PageWidth;
            double SecondPageXPos = (PageNum + 1) * PageWidth;

            SetLeft(Pages[SecondPageIndex], SecondPageXPos);
            SetLeft(Pages[FirstPageIndex], FirstPageXPos);
            
            Pages[FirstPageIndex].IsVisible = true;
            Pages[SecondPageIndex].IsVisible = true;
        }

    }
}
