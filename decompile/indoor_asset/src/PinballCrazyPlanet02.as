package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2162")]
   public dynamic class PinballCrazyPlanet02 extends MovieClip
   {
      
      public function PinballCrazyPlanet02()
      {
         super();
         addFrameScript(1,frame2,3,frame4,21,frame22);
      }
      
      internal function frame22() : *
      {
         gotoAndPlay("on");
      }
      
      internal function frame4() : *
      {
         stop();
      }
      
      internal function frame2() : *
      {
         stop();
      }
   }
}

