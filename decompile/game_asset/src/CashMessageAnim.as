package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1499")]
   public dynamic class CashMessageAnim extends MovieClip
   {
      
      public var mc_content:CashMessage;
      
      public function CashMessageAnim()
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

