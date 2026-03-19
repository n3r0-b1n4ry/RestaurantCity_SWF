package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1831")]
   public dynamic class CancelDeliveryAnim extends MovieClip
   {
      
      public var mc_content:CancelDelivery;
      
      public function CancelDeliveryAnim()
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

