package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1800")]
   public dynamic class MusicPopupAnim extends MovieClip
   {
      
      public var mc_content:MusicPopup;
      
      public function MusicPopupAnim()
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

