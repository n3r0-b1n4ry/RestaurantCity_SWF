package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1322")]
   public dynamic class DoorwayAnimation extends MovieClip
   {
      
      public function DoorwayAnimation()
      {
         super();
         addFrameScript(1,frame2,22,frame23);
      }
      
      internal function frame23() : *
      {
         stop();
      }
      
      internal function frame2() : *
      {
         stop();
      }
   }
}

