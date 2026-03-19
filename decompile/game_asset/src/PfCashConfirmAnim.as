package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1727")]
   public dynamic class PfCashConfirmAnim extends MovieClip
   {
      
      public var mc_content:PfCashConfirm;
      
      public function PfCashConfirmAnim()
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

