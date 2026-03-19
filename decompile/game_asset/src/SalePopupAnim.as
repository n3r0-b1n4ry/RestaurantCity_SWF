package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1805")]
   public dynamic class SalePopupAnim extends MovieClip
   {
      
      public var mc_content:SalePopup;
      
      public function SalePopupAnim()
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

