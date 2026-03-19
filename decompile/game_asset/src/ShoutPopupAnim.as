package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1605")]
   public dynamic class ShoutPopupAnim extends MovieClip
   {
      
      public var mc_content:ShoutPopup;
      
      public function ShoutPopupAnim()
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

