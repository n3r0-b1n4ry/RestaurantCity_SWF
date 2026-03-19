package indoor_asset_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2031")]
   public dynamic class Stove14Down_518 extends MovieClip
   {
      
      public function Stove14Down_518()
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

