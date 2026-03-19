package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1584")]
   public dynamic class BuyDishPopupAnim extends MovieClip
   {
      
      public var mc_content:BuyDishPopup;
      
      public function BuyDishPopupAnim()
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

