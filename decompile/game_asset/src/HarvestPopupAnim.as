package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1866")]
   public dynamic class HarvestPopupAnim extends MovieClip
   {
      
      public var mc_content:HarvestPopup;
      
      public function HarvestPopupAnim()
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

