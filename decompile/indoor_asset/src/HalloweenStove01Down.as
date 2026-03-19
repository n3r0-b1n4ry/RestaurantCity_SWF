package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2070")]
   public dynamic class HalloweenStove01Down extends MovieClip
   {
      
      public function HalloweenStove01Down()
      {
         super();
         addFrameScript(5,frame6,14,frame15,19,frame20);
      }
      
      internal function frame6() : *
      {
         gotoAndPlay("idle");
      }
      
      internal function frame20() : *
      {
         gotoAndPlay("done");
      }
      
      internal function frame15() : *
      {
         gotoAndPlay("cooking");
      }
   }
}

