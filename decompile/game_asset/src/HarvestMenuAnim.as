package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2293")]
   public dynamic class HarvestMenuAnim extends MovieClip
   {
      
      public var mc_content:HarvestMenu;
      
      public function HarvestMenuAnim()
      {
         super();
         addFrameScript(11,frame12);
      }
      
      internal function frame12() : *
      {
         stop();
      }
   }
}

