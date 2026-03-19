package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2343")]
   public dynamic class NextLevelPopupAnim extends MovieClip
   {
      
      public var mc_content:NextLevelPopup;
      
      public function NextLevelPopupAnim()
      {
         super();
         addFrameScript(10,frame11);
      }
      
      internal function frame11() : *
      {
         stop();
      }
   }
}

