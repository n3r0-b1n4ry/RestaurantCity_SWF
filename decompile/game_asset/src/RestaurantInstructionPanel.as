package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1987")]
   public dynamic class RestaurantInstructionPanel extends MovieClip
   {
      
      public var tf_itemText:TextField;
      
      public var mc_left:Arrow;
      
      public var mc_right:Arrow;
      
      public var tf_name:TextField;
      
      public var mc_cancel:ButtonCancel;
      
      public var mc_item1:ItemButton;
      
      public var mc_item3:ItemButton;
      
      public var mc_item2:ItemButton;
      
      public var mc_item0:ItemButton;
      
      public function RestaurantInstructionPanel()
      {
         super();
      }
   }
}

