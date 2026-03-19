package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1550")]
   public dynamic class TradeConfirmationPopup extends MovieClip
   {
      
      public var mc_content:TradeConfirmation;
      
      public function TradeConfirmationPopup()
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

