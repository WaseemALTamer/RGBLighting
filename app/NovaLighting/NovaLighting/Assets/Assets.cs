using System.Threading.Tasks;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Media.Imaging;
using Avalonia.Platform;
using Avalonia.Threading;
using System;




namespace NovaLighting
{




    // this class is made so we can load all the assets using it and access the assets through it
    // by giving it the function that you want to use the asset if the function requires a certain
    // asset and it does not exist it will wait until all of the assets loaded in then it runs all
    // the functions that you gave it

    // assets are loaded using avares:// URIs which are embedded resources
    // this works on all platforms (desktop, android, ios) because the images
    // are packed inside the app, not read from the file system

    public static class Assets
    {

        // the assembly name is used to build the avares URI
        private const string AssemblyName = "NovaLighting";


        public static Action? AwaitedActions;

        // we load all the assents as a public
        public static WindowIcon? Icon;
        public static Bitmap? BackButtonBitmap;
        public static Bitmap? CloseButtonBitmap;
        public static Bitmap? SettingButtonBitmap;
        public static Bitmap? WifiBitmap;
        public static Bitmap? SearchBitmap;
        public static Bitmap? ChainsBitmap;
        public static Bitmap? MouseBitmap;
        public static Bitmap? KeyboardBitmap;
        public static Bitmap? AudioBitmap;
        public static Bitmap? LockBitmap;
        public static Bitmap? MiniLockBitmap;
        public static Bitmap? WarningBitmap;
        public static Bitmap? TrashBinBitmap;
        public static Bitmap? ConnectorBitmap;
        public static Bitmap? NoConnectorBitmap;

        public static Bitmap? RefreshBitmap;



        public static bool AssetsLoaded = false;

        static Assets() {
            Task.Run(LoadAssets); // we need to be carfull though as we may want to only create certin
                                  // containers when we have its assets ready
        }


        // helper that loads an embedded image using its avares URI
        private static Bitmap LoadImage(string relativePath) {
            var uri = new Uri($"avares://{AssemblyName}/Assets/Images/{relativePath}");
            return new Bitmap(AssetLoader.Open(uri));
        }


        public static void AddAwaitedAction(Action action) {
            if (AssetsLoaded){
                action();
            }
            else {
                AwaitedActions += action;
            }
        }

        async public static void LoadAssets() {
            AssetsLoaded = false;
            // we load all the assets here


            Icon = new WindowIcon(
                AssetLoader.Open(new Uri($"avares://{AssemblyName}/Assets/Icons/logo.ico")));

            BackButtonBitmap = LoadImage("BackButton.png");

            CloseButtonBitmap = LoadImage("CloseButton.png");

            SettingButtonBitmap = LoadImage("SettingButton.png");

            WifiBitmap = LoadImage("Wifi.png");

            SearchBitmap = LoadImage("Search.png");

            ChainsBitmap = LoadImage("Chains.png");

            MouseBitmap = LoadImage("Mouse.png");

            KeyboardBitmap = LoadImage("Keyboard.png");

            AudioBitmap = LoadImage("Audio.png");

            LockBitmap = LoadImage("Lock.png");

            MiniLockBitmap = LoadImage("MiniLock.png");

            WarningBitmap = LoadImage("Warning.png");

            TrashBinBitmap = LoadImage("TrashBin.png");

            ConnectorBitmap = LoadImage("Connector.png");

            NoConnectorBitmap = LoadImage("NoConnector.png");

            RefreshBitmap = LoadImage("Refresh.png");


            // we finnish loading the assests here
            AssetsLoaded = true;

            if (AwaitedActions != null){
                foreach (var action in AwaitedActions.GetInvocationList()){
                    if (action is Action validAction){
                        Dispatcher.UIThread.Post(validAction);
                    }
                }
                AwaitedActions = null;
            }
        }
    }
}