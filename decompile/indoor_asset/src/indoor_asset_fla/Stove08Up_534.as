package indoor_asset_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2009")]
   public dynamic class Stove08Up_534 extends MovieClip
   {
      
      public function Stove08Up_534()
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

