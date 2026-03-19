package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2019")]
   public dynamic class TradePopupAnim extends MovieClip
   {
      
      public var mc_content:TradePopup;
      
      public function TradePopupAnim()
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

