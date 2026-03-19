package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1731")]
   public dynamic class RetryPopupAnim extends MovieClip
   {
      
      public var mc_content:RetryPopup;
      
      public function RetryPopupAnim()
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

