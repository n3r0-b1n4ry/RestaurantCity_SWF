package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1877")]
   public dynamic class OutsideAreaPopupAnim extends MovieClip
   {
      
      public var mc_content:MovieClip;
      
      public function OutsideAreaPopupAnim()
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

