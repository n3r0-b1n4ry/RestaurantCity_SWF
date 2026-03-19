package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1764")]
   public dynamic class BookmarkPopUpAnim extends MovieClip
   {
      
      public var mc_content:BookmarkPopup;
      
      public function BookmarkPopUpAnim()
      {
         super();
         addFrameScript(8,frame9);
      }
      
      internal function frame9() : *
      {
         stop();
      }
   }
}

