package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1888")]
   public dynamic class SellPopUpAnim extends MovieClip
   {
      
      public var mc_content:SellPopUp;
      
      public function SellPopUpAnim()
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

