package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1116")]
   public dynamic class ItemContainerIngredient extends MovieClip
   {
      
      public var tf_count:TextField;
      
      public var mc_lock:MovieClip;
      
      public var mc_rarity:StarRating;
      
      public var mc_crate:InventoryCrate;
      
      public var mc_base:IndredientContainer;
      
      public function ItemContainerIngredient()
      {
         super();
      }
   }
}

