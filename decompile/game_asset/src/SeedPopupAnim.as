package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1871")]
   public dynamic class SeedPopupAnim extends MovieClip
   {
      
      public var mc_content:SeedPopup;
      
      public function SeedPopupAnim()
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

