package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1492")]
   public dynamic class PlayfishMessageAnim extends MovieClip
   {
      
      public var mc_content:PlayfishMessage;
      
      public function PlayfishMessageAnim()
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

