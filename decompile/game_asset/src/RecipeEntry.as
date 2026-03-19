package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2009")]
   public dynamic class RecipeEntry extends MovieClip
   {
      
      public var tf_name2:TextField;
      
      public var tf_name:TextField;
      
      public var mc_ingredient1:IngredientContainer;
      
      public var mc_learn:LearnButton;
      
      public var mc_ingredient0:IngredientContainer;
      
      public var mc_ingredient2:IngredientContainer;
      
      public var mc_recipe:DishSelectButton;
      
      public var mc_limitedDishCountDown:DishCountdown;
      
      public var mc_ingredient3:IngredientContainer;
      
      public var mc_buy:BuyRecipeButton;
      
      public var mc_levelup:ButtonLevelUp;
      
      public var tf_levelName:TextField;
      
      public var tf_levelName2:TextField;
      
      public function RecipeEntry()
      {
         super();
      }
   }
}

