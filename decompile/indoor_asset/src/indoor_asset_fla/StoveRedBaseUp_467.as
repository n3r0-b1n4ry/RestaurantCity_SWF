package indoor_asset_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2116")]
   public dynamic class StoveRedBaseUp_467 extends MovieClip
   {
      
      public function StoveRedBaseUp_467()
      {
         super();
         addFrameScript(8,frame9,16,frame17,22,frame23);
      }
      
      internal function frame17() : *
      {
         gotoAndPlay("cooking");
      }
      
      internal function frame23() : *
      {
         gotoAndPlay("done");
      }
      
      internal function frame9() : *
      {
         gotoAndPlay("idle");
      }
   }
}

