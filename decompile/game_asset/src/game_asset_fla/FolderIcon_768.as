package game_asset_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1026")]
   public dynamic class FolderIcon_768 extends MovieClip
   {
      
      public var buttonAvatar:MovieClip;
      
      public var buttonAward:AchievementButton;
      
      public var buttonMusicPlayer:ButtonMusicPlayer;
      
      public function FolderIcon_768()
      {
         super();
         addFrameScript(1,frame2,12,frame13);
      }
      
      internal function frame13() : *
      {
         stop();
      }
      
      internal function frame2() : *
      {
         stop();
      }
   }
}

