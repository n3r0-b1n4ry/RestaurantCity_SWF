package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2318")]
   public dynamic class FreeBonusAnim extends MovieClip
   {
      
      public var mc_content:FreeBonus;
      
      public function FreeBonusAnim()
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

