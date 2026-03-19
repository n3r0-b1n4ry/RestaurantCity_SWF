package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2394")]
   public dynamic class ClawMachine01 extends MovieClip
   {
      
      public function ClawMachine01()
      {
         super();
         addFrameScript(1,frame2,3,frame4,53,frame54);
      }
      
      internal function frame4() : *
      {
         stop();
      }
      
      internal function frame2() : *
      {
         stop();
      }
      
      internal function frame54() : *
      {
         gotoAndPlay("on");
      }
   }
}

