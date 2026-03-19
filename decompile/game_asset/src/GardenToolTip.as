package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1847")]
   public dynamic class GardenToolTip extends MovieClip
   {
      
      public var mc_content:GardenToolTipAsset;
      
      public function GardenToolTip()
      {
         super();
         addFrameScript(28,frame29);
      }
      
      internal function frame29() : *
      {
         gotoAndPlay("idle");
      }
   }
}

