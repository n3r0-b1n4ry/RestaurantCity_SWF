package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol100")]
   public dynamic class GenericRewardPopupAnim extends MovieClip
   {
      
      public var mc_content:MovieClip;
      
      public function GenericRewardPopupAnim()
      {
         super();
         addFrameScript(12,frame13);
      }
      
      internal function frame13() : *
      {
         stop();
      }
   }
}

