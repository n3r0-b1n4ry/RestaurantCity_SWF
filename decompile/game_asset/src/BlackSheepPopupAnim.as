package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol45")]
   public dynamic class BlackSheepPopupAnim extends MovieClip
   {
      
      public var mc_content:BlackSheepFeedPopup;
      
      public function BlackSheepPopupAnim()
      {
         super();
         addFrameScript(12,frame13);
      }
      
      internal function frame13() : *
      {
         stop();
      }
   }
}

