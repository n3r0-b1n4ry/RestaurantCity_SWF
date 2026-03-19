package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1583")]
   public dynamic class BuyDishPopup extends MovieClip
   {
      
      public var tf_price:TextField;
      
      public var mc_cancel:ButtonCancel;
      
      public var mc_ingredient1:IngredientContainer;
      
      public var mc_ingredient0:IngredientContainer;
      
      public var mc_ingredient2:IngredientContainer;
      
      public var tf_title:TextField;
      
      public var mc_recipe:DishSelectButton;
      
      public var mc_ingredient3:IngredientContainer;
      
      public var mc_buy:BuyRecipeButton;
      
      public var tf_redPrice:TextField;
      
      public var tf_missing:TextField;
      
      public var tf_captionPrice:TextField;
      
      public var mc_addCash:AddPfCashButton;
      
      public var mc_cashIcon:MovieClip;
      
      public function BuyDishPopup()
      {
         super();
      }
   }
}

