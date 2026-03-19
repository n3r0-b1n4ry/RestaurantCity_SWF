package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1936")]
   public dynamic class CookIcon extends MovieClip
   {
      
      public function CookIcon()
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

