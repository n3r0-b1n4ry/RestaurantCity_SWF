package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1828")]
   public dynamic class IngredientMenuAnim extends MovieClip
   {
      
      public var mc_content:IngredientMenu;
      
      public function IngredientMenuAnim()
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

