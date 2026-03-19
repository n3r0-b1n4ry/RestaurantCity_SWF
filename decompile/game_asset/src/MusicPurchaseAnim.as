package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1794")]
   public dynamic class MusicPurchaseAnim extends MovieClip
   {
      
      public var mc_content:MusicPurchase;
      
      public function MusicPurchaseAnim()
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

