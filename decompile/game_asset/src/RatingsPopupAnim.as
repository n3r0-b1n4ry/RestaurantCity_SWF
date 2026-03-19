package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2607")]
   public dynamic class RatingsPopupAnim extends MovieClip
   {
      
      public var mc_content:RatingsPopup;
      
      public function RatingsPopupAnim()
      {
         super();
         addFrameScript(9,frame10);
      }
      
      internal function frame10() : *
      {
         stop();
      }
   }
}

