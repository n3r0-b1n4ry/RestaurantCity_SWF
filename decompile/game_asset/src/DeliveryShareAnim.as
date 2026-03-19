package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1838")]
   public dynamic class DeliveryShareAnim extends MovieClip
   {
      
      public var mc_content:DeliveryShare;
      
      public function DeliveryShareAnim()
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

