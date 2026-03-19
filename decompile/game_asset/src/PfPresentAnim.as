package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1484")]
   public dynamic class PfPresentAnim extends MovieClip
   {
      
      public var mc_content:MovieClip;
      
      public function PfPresentAnim()
      {
         super();
         addFrameScript(13,frame14);
      }
      
      internal function frame14() : *
      {
         stop();
      }
   }
}

