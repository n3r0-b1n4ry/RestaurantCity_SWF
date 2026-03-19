package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1859")]
   public dynamic class ItemInfoPopupAnim extends MovieClip
   {
      
      public var mc_content:ItemInfoPopup;
      
      public function ItemInfoPopupAnim()
      {
         super();
         addFrameScript(7,frame8);
      }
      
      internal function frame8() : *
      {
         stop();
      }
   }
}

