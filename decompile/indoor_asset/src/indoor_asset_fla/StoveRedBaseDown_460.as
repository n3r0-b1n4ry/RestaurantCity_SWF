package indoor_asset_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2114")]
   public dynamic class StoveRedBaseDown_460 extends MovieClip
   {
      
      public function StoveRedBaseDown_460()
      {
         super();
         addFrameScript(8,frame9,16,frame17,21,frame22);
      }
      
      internal function frame17() : *
      {
         gotoAndPlay("cooking");
      }
      
      internal function frame22() : *
      {
         gotoAndPlay("done");
      }
      
      internal function frame9() : *
      {
         gotoAndPlay("idle");
      }
   }
}

