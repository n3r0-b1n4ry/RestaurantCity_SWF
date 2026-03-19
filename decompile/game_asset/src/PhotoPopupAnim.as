package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1546")]
   public dynamic class PhotoPopupAnim extends MovieClip
   {
      
      public var mc_content:PhotoPopup;
      
      public function PhotoPopupAnim()
      {
         super();
         addFrameScript(13,frame14);
      }
      
      internal function frame14() : *
      {
         stop();
      }
   }
}

