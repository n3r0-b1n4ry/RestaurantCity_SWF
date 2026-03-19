package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1865")]
   public dynamic class HarvestPopup extends MovieClip
   {
      
      public var tf_name:TextField;
      
      public var mc_cancel:ButtonCancel;
      
      public var mc_rarity:StarRating;
      
      public var mc_icon:MovieClip;
      
      public var mc_tick:ButtonOk;
      
      public var tf_text:TextField;
      
      public function HarvestPopup()
      {
         super();
      }
   }
}

