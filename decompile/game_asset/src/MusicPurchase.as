package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1793")]
   public dynamic class MusicPurchase extends MovieClip
   {
      
      public var mc_cancel:ButtonCancel;
      
      public var tf_title:TextField;
      
      public var mc_track:CdButton;
      
      public var mc_addCoins:ButtonCoin;
      
      public var mc_tick:ButtonOk;
      
      public function MusicPurchase()
      {
         super();
      }
   }
}

