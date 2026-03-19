package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1724")]
   public dynamic class GourmetPointPopupAnim extends MovieClip
   {
      
      public var mc_content:GourmetPointsPopup;
      
      public function GourmetPointPopupAnim()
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

