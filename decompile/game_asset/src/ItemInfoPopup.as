package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1858")]
   public dynamic class ItemInfoPopup extends MovieClip
   {
      
      public var tf_function:TextField;
      
      public var tf_name:TextField;
      
      public var mc_icon:MovieClip;
      
      public var mc_tick:ButtonOk;
      
      public var tf_description:TextField;
      
      public var mc_playGame:PlayGameButton;
      
      public function ItemInfoPopup()
      {
         super();
      }
   }
}

