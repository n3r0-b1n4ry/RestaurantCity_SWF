package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1598")]
   public dynamic class DishPopupAnim extends MovieClip
   {
      
      public var mc_content:DishPopup;
      
      public function DishPopupAnim()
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

