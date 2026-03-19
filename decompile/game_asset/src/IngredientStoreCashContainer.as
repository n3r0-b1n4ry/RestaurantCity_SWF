package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1706")]
   public dynamic class IngredientStoreCashContainer extends MovieClip
   {
      
      public var tf_name:TextField;
      
      public var tf_price:TextField;
      
      public var mc_priceOld:MovieClip;
      
      public var mc_cashIcon:MovieClip;
      
      public var mc_base:IndredientContainer;
      
      public function IngredientStoreCashContainer()
      {
         super();
      }
   }
}

