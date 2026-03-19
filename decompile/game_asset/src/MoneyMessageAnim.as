package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1519")]
   public dynamic class MoneyMessageAnim extends MovieClip
   {
      
      public var mc_content:MoneyMessage;
      
      public function MoneyMessageAnim()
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

