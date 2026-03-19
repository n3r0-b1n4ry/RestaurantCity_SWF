package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2372")]
   public dynamic class AwardUiAnim extends MovieClip
   {
      
      public var mc_content:AwardUi;
      
      public function AwardUiAnim()
      {
         super();
         addFrameScript(8,frame9);
      }
      
      internal function frame9() : *
      {
         stop();
      }
   }
}

