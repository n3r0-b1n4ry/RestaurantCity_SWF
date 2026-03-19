package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1940")]
   public dynamic class RestaurantContainer extends MovieClip
   {
      
      public var tf_waitorPoint:TextField;
      
      public var mc_perk1:PerkContainer;
      
      public var mc_perk2:PerkContainer;
      
      public var mc_perk0:PerkContainer;
      
      public var tf_name:TextField;
      
      public var tf_demand:TextField;
      
      public var tf_chefPoint:TextField;
      
      public function RestaurantContainer()
      {
         super();
      }
   }
}

