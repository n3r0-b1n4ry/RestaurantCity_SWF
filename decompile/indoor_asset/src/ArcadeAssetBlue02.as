package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol116")]
   public dynamic class ArcadeAssetBlue02 extends MovieClip
   {
      
      public function ArcadeAssetBlue02()
      {
         super();
         addFrameScript(1,frame2,3,frame4,5,frame6);
      }
      
      internal function frame6() : *
      {
         stop();
      }
      
      internal function frame4() : *
      {
         gotoAndPlay("on");
      }
      
      internal function frame2() : *
      {
         stop();
      }
   }
}

