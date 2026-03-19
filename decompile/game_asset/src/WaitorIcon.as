package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1419")]
   public dynamic class WaitorIcon extends MovieClip
   {
      
      public function WaitorIcon()
      {
         super();
         addFrameScript(0,frame1,17,frame18);
      }
      
      internal function frame18() : *
      {
         gotoAndPlay("on");
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}

