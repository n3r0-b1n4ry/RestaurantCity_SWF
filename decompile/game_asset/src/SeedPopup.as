package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1870")]
   public dynamic class SeedPopup extends MovieClip
   {
      
      public var tf_price:TextField;
      
      public var mc_cancel:ButtonCancel;
      
      public var mc_addCoins:ButtonCoin;
      
      public var mc_tick:ButtonOk;
      
      public var tf_text:TextField;
      
      public function SeedPopup()
      {
         super();
      }
   }
}

