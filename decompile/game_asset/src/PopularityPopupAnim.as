package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1720")]
   public dynamic class PopularityPopupAnim extends MovieClip
   {
      
      public var mc_content:PopularityPopup;
      
      public function PopularityPopupAnim()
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

