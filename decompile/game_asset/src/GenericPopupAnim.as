package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1771")]
   public dynamic class GenericPopupAnim extends MovieClip
   {
      
      public var mc_content:GenericPopup;
      
      public function GenericPopupAnim()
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

